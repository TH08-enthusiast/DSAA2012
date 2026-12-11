"""Stage A3: sample the second pool wave from the same frozen corpus.

The first wave used a 700-row pool. The second wave asks a different question: can the
core result be reproduced / tightened on a larger independently sampled test
set, using the *frozen* model (no retraining)? So this pool must be disjoint
from every row that was ever inspected before:

    * the 700-row B pool                (A/data/pool_clean.json)
    * the 200-row A1 audit sample        (A/data/sample_cache.json)
    * the 122-row A1 blacklist           (A/data/blacklist_ids.txt)

Sampling protocol is identical to a2_sample (Strategy C, whole-corpus
reservoir, seed-controlled), so the two pools are i.i.d. draws from the same
filtered population.

Run: python scripts/a3_sample.py [--n 700] [--seed 20261212]
Output: A/data/candidates_raw_wave2.json
"""

import argparse
import json
import random
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(ROOT / "src"))

from a1_sample import OPTION_RE, PART_MARKER_RE  # noqa: E402

RAW = ROOT / "A" / "data" / "raw"
OUT_DIR = ROOT / "A" / "data"
OUT_PATH = OUT_DIR / "candidates_raw_wave2.json"
POOL = ROOT / "A" / "data" / "pool_clean.json"
A1_SAMPLE = ROOT / "A" / "data" / "sample_cache.json"
BLACKLIST = ROOT / "A" / "data" / "blacklist_ids.txt"
INFORMAL_MAX_CHARS = 200
FIELDS = ("problem_id", "informal_statement", "formal_statement")


def excluded_ids():
    excluded = set()
    with open(POOL, encoding="utf-8") as handle:
        excluded |= {row["problem_id"] for row in json.load(handle)["rows"]}
    n_pool = len(excluded)
    with open(A1_SAMPLE, encoding="utf-8") as handle:
        payload = json.load(handle)
    rows = payload["rows"] if isinstance(payload, dict) else payload
    excluded |= {row["problem_id"] for row in rows}
    n_a1 = len(excluded) - n_pool
    with open(BLACKLIST, encoding="utf-8") as handle:
        excluded |= {line.strip() for line in handle if line.strip()}
    print(f"excluding {len(excluded)} ids (B pool {n_pool}, A1 sample {n_a1}, blacklist)")
    return excluded


def shard_paths():
    paths = sorted(RAW.glob("train-*-of-*.parquet"))
    if len(paths) != 4:
        raise SystemExit(f"expected 4 shards in {RAW}, found {len(paths)}")
    return paths


def reservoir_scan(paths, pool_size, seed, exclude, max_chars):
    """Uniform reservoir over length-qualified rows not already inspected."""
    import pyarrow.compute as pc
    import pyarrow.parquet as pq

    rng = random.Random(seed)
    reservoir = []
    seen = 0
    total = 0
    skipped = 0
    started = time.time()
    next_report = 200_000

    for path in paths:
        parquet = pq.ParquetFile(path)
        for batch in parquet.iter_batches(batch_size=50_000, columns=list(FIELDS)):
            total += batch.num_rows
            lengths = pc.utf8_length(batch.column("informal_statement"))
            keep = batch.filter(pc.less(lengths, max_chars))
            if keep.num_rows:
                ids = keep.column("problem_id").to_pylist()
                informal = keep.column("informal_statement").to_pylist()
                formal = keep.column("formal_statement").to_pylist()
                for row_id, inf, form in zip(ids, informal, formal):
                    if row_id in exclude:
                        skipped += 1
                        continue
                    seen += 1
                    record = (row_id, inf, form)
                    if len(reservoir) < pool_size:
                        reservoir.append(record)
                    else:
                        slot = rng.randrange(seen)
                        if slot < pool_size:
                            reservoir[slot] = record
            if total >= next_report:
                elapsed = time.time() - started
                print(f"  scanned {total:,} rows, eligible {seen:,} ({elapsed:.0f}s, "
                      f"{total / elapsed:,.0f} rows/s)", flush=True)
                next_report += 200_000
        parquet.close()

    return reservoir, seen, total, skipped, time.time() - started


def main():
    parser = argparse.ArgumentParser(description="Sample the wave-2 pool")
    parser.add_argument("--n", type=int, default=700)
    parser.add_argument("--seed", type=int, default=20261212)
    parser.add_argument("--stage1-pool", type=int, default=8000)
    args = parser.parse_args()
    if not 1 <= args.n <= 2000:
        parser.error("--n must be between 1 and 2000")

    OUT_DIR.mkdir(parents=True, exist_ok=True)
    exclude = excluded_ids()
    paths = shard_paths()
    print(f"shards: {len(paths)} files, {sum(p.stat().st_size for p in paths) / 1e6:.0f} MB")

    reservoir, eligible, total, skipped, elapsed = reservoir_scan(
        paths, args.stage1_pool, args.seed, exclude, INFORMAL_MAX_CHARS)
    print(f"scanned {total:,} rows in {elapsed:.0f}s; eligible {eligible:,}; "
          f"skipped (already inspected) {skipped:,}")

    candidates = []
    for row_id, informal, formal in reservoir:
        part_markers = len(PART_MARKER_RE.findall(informal))
        options = len(OPTION_RE.findall(informal))
        if part_markers > 1 or options >= 2:
            continue
        candidates.append({
            "problem_id": row_id,
            "informal_statement": informal,
            "formal_statement": formal,
            "informal_chars": len(informal),
            "part_marker_count": part_markers,
            "option_marker_count": options,
        })

    seen_ids = set()
    unique = []
    for record in candidates:
        if record["problem_id"] in seen_ids:
            continue
        seen_ids.add(record["problem_id"])
        unique.append(record)

    rng = random.Random(args.seed + 1)
    pool = rng.sample(unique, args.n) if len(unique) > args.n else unique
    pool.sort(key=lambda record: record["problem_id"])
    pass_rate = len(unique) / len(reservoir) if reservoir else 0.0

    meta = {
        "stage": "F",
        "purpose": "independent second pool for an enlarged out-of-sample test set",
        "dataset": "Goedel-LM/Goedel-Pset-v1",
        "split": "train",
        "strategy": "C: single-question, non-multiple-choice, short informal (identical to a2_sample)",
        "created": time.strftime("%Y-%m-%dT%H:%M:%S"),
        "seed": args.seed,
        "pool_size": len(pool),
        "requested": args.n,
        "stage1_pool": args.stage1_pool,
        "filters": {
            "max_informal_chars_exclusive": INFORMAL_MAX_CHARS,
            "max_part_markers": 1,
            "max_option_markers_exclusive": 2,
            "excluded_ids": ["A/data/pool_clean.json (B pool)",
                             "A/data/sample_cache.json (A1 audit sample)",
                             "A/data/blacklist_ids.txt"],
        },
        "counts": {
            "rows_scanned": total,
            "eligible_after_exclusion": eligible,
            "already_inspected_skipped": skipped,
            "stage1_reservoir": len(reservoir),
            "text_filter_pass_rate": round(pass_rate, 4),
            "unique_after_filters": len(unique),
        },
        "scan_seconds": round(elapsed, 1),
    }
    with open(OUT_PATH, "w", encoding="utf-8") as handle:
        json.dump({"meta": meta, "rows": pool}, handle, ensure_ascii=False, indent=1)

    print(f"\ntext filters: {len(unique)}/{len(reservoir)} ({pass_rate:.1%}) passed")
    print(f"wrote {OUT_PATH.relative_to(ROOT)} ({len(pool)} rows, seed={args.seed}, "
          f"scan {elapsed:.0f}s)")
    return 0


if __name__ == "__main__":
    sys.exit(main())

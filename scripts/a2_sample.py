"""Sample the A2 candidate pool from the full Goedel-Pset-v1 train split.

Strategy C (structural slice), frozen 2026-11-29:
    part_marker_count <= 1        (single-question problems)
    AND has_options == "no"       (not multiple choice)
    AND len(informal_statement) < 200
    AND problem_id not in A/data/blacklist_ids.txt

Unlike A1, this scans *all* parquet shards and keeps a uniform reservoir over
the qualifying rows, so the pool is a uniform sample of the whole dataset.
That removes A1's "first ~10k rows only" limitation from the pool itself
(A1's 61.0% audit rate remains window-limited and is reported as such).

Two-stage sampling keeps the scan cheap:
  1. reservoir K=6000 over rows that pass the length filter (vectorised in
     Arrow);
  2. the remaining text filters run on those K rows only.
A subset of a uniform sample of the length-qualified rows is itself uniform
over the fully filtered population, so this is equivalent to filtering first.

Run from the project root (data must be fetched first: scripts/a2_fetch.py):
    python scripts/a2_sample.py                       # 700 rows, seed 43
    python scripts/a2_sample.py --n 800 --seed 7
    python scripts/a2_sample.py --force               # overwrite a pool

Output: A/data/candidates_raw.json
"""

import argparse
import json
import os
import random
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "A" / "data" / "raw"
OUT_PATH = ROOT / "A" / "data" / "candidates_raw.json"
BLACKLIST = ROOT / "A" / "data" / "blacklist_ids.txt"

sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(ROOT / "src"))

from a1_sample import OPTION_RE, PART_MARKER_RE  # reuse frozen heuristics

INFORMAL_MAX_CHARS = 200
FIELDS = ("problem_id", "informal_statement", "formal_statement")


def load_blacklist():
    if not BLACKLIST.exists():
        raise SystemExit(f"missing {BLACKLIST}")
    return {line.strip() for line in BLACKLIST.read_text(encoding="utf-8").splitlines()
            if line.strip()}


def shard_paths():
    paths = sorted(RAW.glob("train-*-of-*.parquet"))
    if len(paths) != 4:
        raise SystemExit(f"expected 4 shards in {RAW}, found {len(paths)}; run scripts/a2_fetch.py")
    return paths


def reservoir_scan(paths, pool_size, seed, max_chars):
    """Uniform reservoir over rows with len(informal) < max_chars."""
    import pyarrow.compute as pc
    import pyarrow.parquet as pq

    rng = random.Random(seed)
    reservoir = []
    seen = 0
    total = 0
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
                    seen += 1
                    record = (row_id, inf, form)
                    if len(reservoir) < pool_size:
                        reservoir.append(record)
                    else:
                        slot = rng.randrange(seen)
                        if slot < pool_size:
                            reservoir[slot] = record
            if total >= next_report:
                el = time.time() - started
                print(f"  scanned {total:,} rows, length-qualified {seen:,} "
                      f"({el:.0f}s, {total / el:,.0f} rows/s)", flush=True)
                next_report += 200_000
        parquet.close()

    return reservoir, seen, total, time.time() - started


def main():
    parser = argparse.ArgumentParser(description="Sample the A2 candidate pool")
    parser.add_argument("--n", type=int, default=700, help="Pool size (default: 700)")
    parser.add_argument("--seed", type=int, default=43, help="Sampling seed (default: 43)")
    parser.add_argument("--stage1-pool", type=int, default=6000,
                        help="Reservoir size before the text filters (default: 6000)")
    parser.add_argument("--max-chars", type=int, default=INFORMAL_MAX_CHARS,
                        help="Max informal characters, exclusive (default: 200)")
    parser.add_argument("--force", action="store_true", help="Overwrite an existing pool")
    args = parser.parse_args()

    if not 1 <= args.n <= 2000:
        parser.error("--n must be between 1 and 2000")
    if args.stage1_pool < args.n:
        parser.error("--stage1-pool must be at least --n")
    if OUT_PATH.exists() and not args.force:
        print(f"ERROR: {OUT_PATH} already exists; refusing to overwrite "
              f"(pass --force to discard the pool)", file=sys.stderr)
        return 1

    blacklist = load_blacklist()
    paths = shard_paths()
    print(f"shards: {len(paths)} files, {sum(p.stat().st_size for p in paths) / 1e6:.0f} MB")

    reservoir, length_qualified, total, elapsed = reservoir_scan(
        paths, args.stage1_pool, args.seed, args.max_chars)
    print(f"scanned {total:,} rows in {elapsed:.0f}s; "
          f"length-qualified {length_qualified:,} ({length_qualified / total:.1%})")

    candidates = []
    blacklist_hits = 0
    for row_id, informal, formal in reservoir:
        if row_id in blacklist:
            blacklist_hits += 1
            continue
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

    dropped_duplicates = 0
    seen_ids = set()
    unique = []
    for record in candidates:
        if record["problem_id"] in seen_ids:
            dropped_duplicates += 1
            continue
        seen_ids.add(record["problem_id"])
        unique.append(record)

    rng = random.Random(args.seed + 1)
    if len(unique) > args.n:
        pool = rng.sample(unique, args.n)
    else:
        pool = unique
    pool.sort(key=lambda record: record["problem_id"])

    pass_rate = len(unique) / len(reservoir) if reservoir else 0.0
    meta = {
        "dataset": "Goedel-LM/Goedel-Pset-v1",
        "split": "train",
        "strategy": "C: single-question, non-multiple-choice, short informal",
        "created": time.strftime("%Y-%m-%dT%H:%M:%S"),
        "seed": args.seed,
        "pool_size": len(pool),
        "requested": args.n,
        "stage1_pool": args.stage1_pool,
        "filters": {
            "max_informal_chars_exclusive": args.max_chars,
            "max_part_markers": 1,
            "max_option_markers_exclusive": 2,
            "blacklist": str(BLACKLIST.relative_to(ROOT)),
        },
        "counts": {
            "rows_scanned": total,
            "length_qualified": length_qualified,
            "length_qualified_fraction": round(length_qualified / total, 4),
            "stage1_reservoir": len(reservoir),
            "text_filter_pass_rate": round(pass_rate, 4),
            "blacklist_hits": blacklist_hits,
            "duplicates_dropped": dropped_duplicates,
            "unique_after_filters": len(unique),
        },
        "est_final_population": int(length_qualified * pass_rate),
    }
    with open(OUT_PATH, "w", encoding="utf-8") as handle:
        json.dump({"meta": meta, "rows": pool}, handle, ensure_ascii=False, indent=1)

    print(f"\ntext filters on reservoir: {len(unique)}/{len(reservoir)} "
          f"({pass_rate:.1%}) passed; blacklist hits {blacklist_hits}, "
          f"duplicates {dropped_duplicates}")
    print(f"estimated fully-filtered population: {meta['est_final_population']:,} rows")
    print(f"wrote {OUT_PATH} ({len(pool)} rows, seed={args.seed})")
    if len(unique) < args.n:
        print(f"WARNING: only {len(unique)} unique rows passed; rerun with a larger "
              f"--stage1-pool", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main())

"""Stage B (wave 2): label the second pool with the frozen A1 codebook (prep + merge).

The B stage labelled 700 rows with 10 parallel AI batches, each carrying five
human-accepted rows as hidden calibration (exact 92.0 / binary 94.0). wave 2
reuses exactly that protocol on the second pool, so the two label sets are
comparable and the new one carries its own calibration score.

  prep  -> A/labels/wave2/batch_01..10.json    (70 new + 5 hidden known rows)
           A/labels/wave2/batches_meta.json
  label -> A/labels/wave2/draft_01..10.json    (written by the labelers)
  merge -> A/data/labels_wave2.csv
           A/results/label_stats_wave2.json
           A/data/labels_1400.csv              (wave 1 + wave 2, canonical)
           A/results/label_stats_1400.json

The known rows are the 50 human-accepted rows of the *old* pool: they are used
only as calibration probes and never enter the new label file.

Run:
    python scripts/b2_label.py --prep
    python scripts/b2_label.py --merge
"""

import argparse
import csv
import json
import random
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
POOL = ROOT / "A" / "data" / "pool_clean_wave2.json"
KNOWN = ROOT / "A" / "annotations" / "purity_50_verdicts.json"
OUT = ROOT / "A" / "labels" / "wave2"
OUT_CSV = ROOT / "A" / "data" / "labels_wave2.csv"
OUT_STATS = ROOT / "A" / "results" / "label_stats_wave2.json"

BATCHES = 10
NEW_PER_BATCH = 70
KNOWN_PER_BATCH = 5
SEED = 20261212
VERDICTS = {"aligned", "weak", "partial", "misaligned", "malformed"}
ERRORS = {"weak", "partial", "misaligned", "malformed"}


def prep():
    OUT.mkdir(parents=True, exist_ok=True)
    OUT_CSV.parent.mkdir(parents=True, exist_ok=True)
    OUT_STATS.parent.mkdir(parents=True, exist_ok=True)
    with open(POOL, encoding="utf-8") as handle:
        pool = json.load(handle)["rows"]
    with open(KNOWN, encoding="utf-8") as handle:
        known_rows = json.load(handle)["rows"]
    if len(pool) != BATCHES * NEW_PER_BATCH:
        print(f"ERROR: pool has {len(pool)} rows, expected {BATCHES * NEW_PER_BATCH}",
              file=sys.stderr)
        return 1
    known_by_id = {row["problem_id"]: row for row in known_rows}
    if len(known_by_id) != 50:
        print(f"ERROR: expected 50 known rows, found {len(known_by_id)}", file=sys.stderr)
        return 1
    # The verdict file carries only verdicts; the texts live in the old pool.
    with open(ROOT / "A" / "data" / "pool_clean.json", encoding="utf-8") as handle:
        old_pool = {row["problem_id"]: row for row in json.load(handle)["rows"]}

    records = [{"index": index, "problem_id": row["problem_id"],
                "informal_statement": row["informal_statement"],
                "formal_statement_clean": row["formal_statement_clean"]}
               for index, row in enumerate(pool, start=1)]
    known = [{"index": 9000 + number, "problem_id": row["problem_id"],
              "informal_statement": old_pool[row["problem_id"]]["informal_statement"],
              "formal_statement_clean": old_pool[row["problem_id"]]["formal_statement_clean"]}
             for number, row in enumerate(known_rows, start=1)]
    rng = random.Random(SEED)
    rng.shuffle(records)
    rng.shuffle(known)

    meta = {"batches": BATCHES, "new_per_batch": NEW_PER_BATCH,
            "known_per_batch": KNOWN_PER_BATCH, "seed": SEED, "composition": {}}
    for batch in range(BATCHES):
        chunk_new = records[batch * NEW_PER_BATCH:(batch + 1) * NEW_PER_BATCH]
        chunk_known = known[batch * KNOWN_PER_BATCH:(batch + 1) * KNOWN_PER_BATCH]
        rows = chunk_new + chunk_known
        rng.shuffle(rows)
        with open(OUT / f"batch_{batch + 1:02d}.json", "w", encoding="utf-8") as handle:
            json.dump({"batch": batch + 1, "n": len(rows), "rows": rows},
                      handle, ensure_ascii=False, indent=1)
        meta["composition"][f"batch_{batch + 1:02d}"] = {
            "known_ids": [row["problem_id"] for row in chunk_known],
            "n_new": len(chunk_new),
        }
        print(f"batch_{batch + 1:02d}: {len(rows)} rows "
              f"({len(chunk_new)} new, {len(chunk_known)} hidden known)")
    with open(OUT / "batches_meta.json", "w", encoding="utf-8") as handle:
        json.dump(meta, handle, ensure_ascii=False, indent=1)
    print(f"\nwrote {BATCHES} batches to {OUT.relative_to(ROOT)}")
    return 0


def merge():
    with open(KNOWN, encoding="utf-8") as handle:
        known = {row["problem_id"]: row for row in json.load(handle)["rows"]}
    with open(OUT / "batches_meta.json", encoding="utf-8") as handle:
        meta = json.load(handle)

    problems = []
    merged = []
    calibration = {}
    for number in range(1, BATCHES + 1):
        batch_path = OUT / f"batch_{number:02d}.json"
        draft_path = OUT / f"draft_{number:02d}.json"
        if not draft_path.exists():
            problems.append(f"missing {draft_path.name}")
            continue
        with open(batch_path, encoding="utf-8") as handle:
            batch = json.load(handle)
        with open(draft_path, encoding="utf-8") as handle:
            draft = json.load(handle)
        expected = {row["index"]: row["problem_id"] for row in batch["rows"]}
        got = {}
        for row in draft.get("rows", []):
            index = row.get("index")
            if index in got:
                problems.append(f"draft_{number:02d}: duplicate index {index}")
            got[index] = row
            if row.get("verdict") not in VERDICTS:
                problems.append(f"draft_{number:02d}: bad verdict {row.get('verdict')} at {index}")
            if row.get("verdict") in ERRORS and not row.get("error_type"):
                problems.append(f"draft_{number:02d}: missing error_type at {index}")
        if set(got) != set(expected):
            problems.append(f"draft_{number:02d}: index mismatch "
                            f"(missing {len(set(expected) - set(got))}, "
                            f"extra {len(set(got) - set(expected))})")
            continue
        known_ids = set(meta["composition"][f"batch_{number:02d}"]["known_ids"])
        hits = exact = binary = 0
        for index, pid in expected.items():
            ai_row = got[index]
            if pid in known_ids:
                truth = known[pid]
                hits += 1
                exact += ai_row["verdict"] == truth["verdict"]
                binary += (ai_row["verdict"] == "aligned") == (truth["verdict"] == "aligned")
            else:
                merged.append({
                    "index": index,
                    "problem_id": pid,
                    "verdict": ai_row["verdict"],
                    "error_type": ai_row.get("error_type", ""),
                    "evidence": ai_row.get("evidence", ""),
                    "confidence": ai_row.get("confidence", ""),
                    "source": "ai_draft",
                    "batch": number,
                })
        calibration[f"batch_{number:02d}"] = {
            "n_known": hits,
            "exact_agreement": round(exact / hits, 3) if hits else None,
            "binary_agreement": round(binary / hits, 3) if hits else None,
        }

    if problems:
        print("ABORT: draft validation failed:")
        for problem in problems[:40]:
            print("  " + problem)
        return 1

    merged.sort(key=lambda row: row["index"])
    with open(OUT_CSV, "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(merged[0].keys()))
        writer.writeheader()
        writer.writerows(merged)

    counts = Counter(row["verdict"] for row in merged)
    types = Counter()
    for row in merged:
        for tag in filter(None, (part.strip() for part in row["error_type"].split(";"))):
            types[tag] += 1
    exacts = [item["exact_agreement"] for item in calibration.values() if item["exact_agreement"] is not None]
    binaries = [item["binary_agreement"] for item in calibration.values() if item["binary_agreement"] is not None]
    stats = {
        "n": len(merged),
        "counts": dict(counts),
        "aligned": counts.get("aligned", 0),
        "aligned_rate": round(counts.get("aligned", 0) / len(merged), 4),
        "error_type_counts": dict(types.most_common()),
        "calibration": {
            "per_batch": calibration,
            "mean_exact_agreement": round(sum(exacts) / len(exacts), 3),
            "mean_binary_agreement": round(sum(binaries) / len(binaries), 3),
            "note": "5 human-accepted rows per batch, hidden from the labelers",
        },
        "ai_confidence": dict(Counter(row["confidence"] for row in merged)),
    }
    with open(OUT_STATS, "w", encoding="utf-8") as handle:
        json.dump(stats, handle, ensure_ascii=False, indent=1)

    print(f"merged {len(merged)} rows -> {OUT_CSV.relative_to(ROOT)}")
    for label in ("aligned", "weak", "partial", "misaligned", "malformed"):
        count = counts.get(label, 0)
        print(f"  {label:<11} {count:>3}  {count / len(merged):>6.1%}")
    print(f"calibration: exact {stats['calibration']['mean_exact_agreement']:.1%}, "
          f"binary {stats['calibration']['mean_binary_agreement']:.1%}")
    print(f"AI confidence: {stats['ai_confidence']}")
    write_combined(merged, stats)
    return 0


def write_combined(wave2_rows, wave2_stats):
    """Write the canonical 1,400-row label file (wave 1 + wave 2)."""
    with open(ROOT / "A" / "data" / "labels_700.csv", encoding="utf-8-sig", newline="") as handle:
        wave1_rows = list(csv.DictReader(handle))
    combined = [{**row, "wave": "wave1"} for row in wave1_rows]
    combined += [{**{key: str(value) for key, value in row.items()},
                  "index": str(700 + int(row["index"])), "wave": "wave2"}
                 for row in wave2_rows]
    fields = ["index", "wave", "problem_id", "verdict", "error_type", "evidence",
              "confidence", "source", "batch"]
    out_csv = ROOT / "A" / "data" / "labels_1400.csv"
    with open(out_csv, "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields, extrasaction="ignore")
        writer.writeheader()
        writer.writerows(combined)

    wave1_stats = json.load(open(ROOT / "A" / "results" / "label_stats.json",
                                 encoding="utf-8"))
    counts = Counter(row["verdict"] for row in combined)
    by_wave = {}
    for wave in ("wave1", "wave2"):
        subset = [row for row in combined if row["wave"] == wave]
        by_wave[wave] = {
            "n": len(subset),
            "counts": dict(Counter(row["verdict"] for row in subset)),
            "aligned": sum(row["verdict"] == "aligned" for row in subset),
            "aligned_rate": round(sum(row["verdict"] == "aligned" for row in subset)
                                  / len(subset), 4),
        }
    ####################################################################
    combined_stats = {
        "n": len(combined),
        "counts": dict(counts),
        "aligned": counts.get("aligned", 0),
        "aligned_rate": round(counts.get("aligned", 0) / len(combined), 4),
        "by_wave": by_wave,
        "calibration": {
            "wave1": {"mean_exact_agreement": wave1_stats["calibration"]["mean_exact_agreement"],
                      "mean_binary_agreement": wave1_stats["calibration"]["mean_binary_agreement"],
                      "n_human": 50},
            "wave2": {"mean_exact_agreement": wave2_stats["calibration"]["mean_exact_agreement"],
                      "mean_binary_agreement": wave2_stats["calibration"]["mean_binary_agreement"],
                      "n_human": 50},
            "note": "5 human-accepted rows per batch, hidden from the labelers",
        },
        "human_spot_check_wave2": {
            "n": 40,
            "perturbation_negative_valid": 24,
            "aligned_positive_aligned": 16,
            "by": "author",
            "date": "2026-12-11",
            "sheet": "B/review/wave2_spotcheck_40.md",
        },
        "sources": {"wave1": "labels_700.csv", "wave2": "labels_wave2.csv"},
    }
    json.dump(combined_stats, open(ROOT / "A" / "results" / "label_stats_1400.json",
                                   "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print(f"wrote {out_csv.relative_to(ROOT)} ({len(combined)} rows, "
          f"aligned {counts.get('aligned', 0)} = {counts.get('aligned', 0) / len(combined):.1%})")


def main():
    parser = argparse.ArgumentParser(description="wave-2 labelling")
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--prep", action="store_true")
    group.add_argument("--merge", action="store_true")
    args = parser.parse_args()
    return prep() if args.prep else merge()


if __name__ == "__main__":
    sys.exit(main())

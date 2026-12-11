"""Merge the ten AI draft batches into the labelled A2 pool and score calibration.

Reads   A/labels/batch_*.json             (rows that were labelled)
        A/labels/draft_*.json             (AI verdicts)
        A/annotations/label_calibration/known_labels.json
        A/annotations/label_calibration/batches_meta.json
Writes  A/data/labels_700.csv             canonical labels (human 50 override AI)
        A/results/label_stats.json        counts + calibration + low-confidence list

The 50 rows from the purity check are human-accepted; their verdicts override
the AI draft and are excluded from the "AI-only" statistics. Calibration is
reported per batch: exact-verdict agreement and aligned-vs-not agreement on
those 5 rows.

Run: python scripts/b_label_merge.py
"""

import csv
import json
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LABELS = ROOT / "A" / "labels"
CALIB = ROOT / "A" / "annotations" / "label_calibration"
OUT_CSV = ROOT / "A" / "data" / "labels_700.csv"
OUT_STATS = ROOT / "A" / "results" / "label_stats.json"

VERDICTS = {"aligned", "weak", "partial", "misaligned", "malformed"}
ERRORS = {"weak", "partial", "misaligned", "malformed"}
BATCHES = 10


def main():
    with open(CALIB / "known_labels.json", encoding="utf-8") as handle:
        known = json.load(handle)
    with open(CALIB / "batches_meta.json", encoding="utf-8") as handle:
        meta = json.load(handle)

    drafts = {}
    problems = []
    batch_files = {}
    for number in range(1, BATCHES + 1):
        batch_path = LABELS / f"batch_{number:02d}.json"
        draft_path = LABELS / f"draft_{number:02d}.json"
        if not draft_path.exists():
            problems.append(f"missing {draft_path.name}")
            continue
        with open(batch_path, encoding="utf-8") as handle:
            batch = json.load(handle)
        with open(draft_path, encoding="utf-8") as handle:
            draft = json.load(handle)
        batch_files[number] = batch

        expected = {row["index"]: row["problem_id"] for row in batch["rows"]}
        rows = draft.get("rows", [])
        got = {}
        for row in rows:
            index = row.get("index")
            if index in got:
                problems.append(f"draft_{number:02d}: duplicate index {index}")
            got[index] = row
            if row.get("verdict") not in VERDICTS:
                problems.append(f"draft_{number:02d}: bad verdict {row.get('verdict')} at {index}")
            if row.get("verdict") in ERRORS and not row.get("error_type"):
                problems.append(f"draft_{number:02d}: missing error_type at {index}")
        if set(got) != set(expected):
            problems.append(f"draft_{number:02d}: index set mismatch "
                            f"(missing {len(set(expected) - set(got))}, "
                            f"extra {len(set(got) - set(expected))})")
        for index, row in got.items():
            if expected.get(index) != row.get("problem_id"):
                problems.append(f"draft_{number:02d}: problem_id mismatch at {index}")
        drafts[number] = got

    if problems:
        print("ABORT: draft validation failed:")
        for problem in problems:
            print("  " + problem)
        return 1

    calibration = {}
    merged = []
    for number in range(1, BATCHES + 1):
        batch = batch_files[number]
        ai = drafts[number]
        known_ids = set(meta["composition"][f"batch_{number:02d}"]["known_ids"])
        hits = exact = binary = 0
        for row in batch["rows"]:
            index = row["index"]
            pid = row["problem_id"]
            ai_row = ai[index]
            if pid in known_ids:
                truth = known[pid]
                hits += 1
                exact += ai_row["verdict"] == truth["verdict"]
                binary += (ai_row["verdict"] == "aligned") == (truth["verdict"] == "aligned")
                merged.append({
                    "index": index,
                    "problem_id": pid,
                    "verdict": truth["verdict"],
                    "error_type": truth.get("error_type", ""),
                    "evidence": truth.get("evidence", ""),
                    "confidence": "human",
                    "source": "human_purity",
                    "batch": number,
                })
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

    known_rows = [row for row in merged if row["source"] == "human_purity"]
    ai_rows = [row for row in merged if row["source"] == "ai_draft"]
    low = [{"index": row["index"], "problem_id": row["problem_id"],
            "verdict": row["verdict"], "evidence": row["evidence"]}
           for row in ai_rows if row["confidence"] == "low"]

    total_exact = sum(item["exact_agreement"] or 0 for item in calibration.values())
    total_binary = sum(item["binary_agreement"] or 0 for item in calibration.values())
    stats = {
        "n": len(merged),
        "counts": dict(counts),
        "aligned": counts.get("aligned", 0),
        "aligned_rate": round(counts.get("aligned", 0) / len(merged), 4),
        "strict_errors": sum(row["verdict"] in ERRORS for row in merged),
        "error_type_counts": dict(types.most_common()),
        "sources": {
            "human_purity": len(known_rows),
            "ai_draft": len(ai_rows),
        },
        "calibration": {
            "per_batch": calibration,
            "mean_exact_agreement": round(total_exact / BATCHES, 3),
            "mean_binary_agreement": round(total_binary / BATCHES, 3),
            "note": "5 human-accepted rows per batch, hidden from the labelers",
        },
        "ai_confidence": dict(Counter(row["confidence"] for row in ai_rows)),
        "low_confidence": low,
    }
    with open(OUT_STATS, "w", encoding="utf-8") as handle:
        json.dump(stats, handle, ensure_ascii=False, indent=1)

    print(f"merged {len(merged)} rows -> {OUT_CSV.name}")
    for label in ("aligned", "weak", "partial", "misaligned", "malformed"):
        print(f"  {label:<11} {counts.get(label, 0):>3}  {counts.get(label, 0) / len(merged):>6.1%}")
    print(f"\ncalibration on {len(known_rows)} human rows:")
    print(f"  mean exact agreement  {stats['calibration']['mean_exact_agreement']:.1%}")
    print(f"  mean binary agreement {stats['calibration']['mean_binary_agreement']:.1%}")
    print(f"AI confidence: {stats['ai_confidence']}")
    print(f"low-confidence rows: {len(low)}")
    print(f"wrote {OUT_STATS.name}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

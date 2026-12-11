"""Prepare batches for full-pool labelling (Stage B prerequisite).

The A2 pool has 700 rows but only 50 audited verdicts (the purity sample). B
needs aligned/not labels for the whole pool: positives for training and, more
importantly, clean anchors for the controlled-perturbation test set.

This script splits the 700 rows into 10 batches. Each batch carries 5 rows with
known (human-accepted) verdicts for calibration; the remaining 65 are the ones
to label. Batch composition is shuffled so known rows do not cluster.

Outputs A/labels/:
    batch_01.json .. batch_10.json   rows to label (index, id, texts)
    known_labels.json                the 50 audited verdicts (NOT given to labelers)
    batches_meta.json                batch composition, for scoring

Run: python scripts/b_label_prep.py
"""

import json
import random
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
POOL = ROOT / "A" / "data" / "pool_clean.json"
KNOWN = ROOT / "A" / "annotations" / "purity_50_verdicts.json"
OUT = ROOT / "A" / "labels"
CALIB = ROOT / "A" / "annotations" / "label_calibration"

BATCHES = 10
KNOWN_PER_BATCH = 5
SEED = 20261205


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    CALIB.mkdir(parents=True, exist_ok=True)
    with open(POOL, encoding="utf-8") as handle:
        pool = json.load(handle)["rows"]
    with open(KNOWN, encoding="utf-8") as handle:
        known_rows = json.load(handle)["rows"]

    known_by_id = {row["problem_id"]: row for row in known_rows}
    records = []
    for index, row in enumerate(pool, start=1):
        records.append({
            "index": index,
            "problem_id": row["problem_id"],
            "informal_statement": row["informal_statement"],
            "formal_statement_clean": row["formal_statement_clean"],
        })

    known = [record for record in records if record["problem_id"] in known_by_id]
    unknown = [record for record in records if record["problem_id"] not in known_by_id]
    rng = random.Random(SEED)
    rng.shuffle(known)
    rng.shuffle(unknown)

    if len(known) != 50:
        print(f"ERROR: expected 50 known rows, found {len(known)}", file=sys.stderr)
        return 1
    if len(unknown) != 650:
        print(f"ERROR: expected 650 unknown rows, found {len(unknown)}", file=sys.stderr)
        return 1
    if len(known) != BATCHES * KNOWN_PER_BATCH:
        print("ERROR: known rows do not divide evenly across batches", file=sys.stderr)
        return 1

    per_batch = len(unknown) // BATCHES
    meta = {"batches": BATCHES, "known_per_batch": KNOWN_PER_BATCH,
            "unknown_per_batch": per_batch, "seed": SEED, "composition": {}}

    for batch in range(BATCHES):
        chunk_known = known[batch * KNOWN_PER_BATCH:(batch + 1) * KNOWN_PER_BATCH]
        chunk_unknown = unknown[batch * per_batch:(batch + 1) * per_batch]
        rows = chunk_known + chunk_unknown
        rng.shuffle(rows)
        payload = {
            "batch": batch + 1,
            "n": len(rows),
            "rows": rows,
        }
        path = OUT / f"batch_{batch + 1:02d}.json"
        with open(path, "w", encoding="utf-8") as handle:
            json.dump(payload, handle, ensure_ascii=False, indent=1)
        meta["composition"][f"batch_{batch + 1:02d}"] = {
            "known_ids": [row["problem_id"] for row in chunk_known],
            "n_unknown": len(chunk_unknown),
        }
        print(f"batch_{batch + 1:02d}: {len(rows)} rows "
              f"({len(chunk_known)} known, {len(chunk_unknown)} unknown)")

    with open(CALIB / "known_labels.json", "w", encoding="utf-8") as handle:
        json.dump({
            row["problem_id"]: {
                "verdict": known_by_id[row["problem_id"]]["verdict"],
                "error_type": known_by_id[row["problem_id"]].get("error_type", ""),
                "evidence": known_by_id[row["problem_id"]].get("evidence", ""),
            } for row in known
        }, handle, ensure_ascii=False, indent=1)
    with open(CALIB / "batches_meta.json", "w", encoding="utf-8") as handle:
        json.dump(meta, handle, ensure_ascii=False, indent=1)

    print(f"\nwrote {BATCHES} batches to {OUT}; calibration files to {CALIB}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

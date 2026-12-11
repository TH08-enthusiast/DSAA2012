"""Finalise the Stage-B test sets after Lean verification.

The build generates 130 anchors per perturbation type. Lean verification
(scripts/b_verify_lean.py) then checks that both the original and the perturbed
statement elaborate under the local Mathlib. Only anchors valid for *both*
chosen types are kept, so the random-mismatch and perturbed conditions are
evaluated on exactly the same positives (paired design).

Reads   B/data/test_perturbed.csv
        B/results/lean_verification.json
        A/data/pool_clean.json
Writes  B/data/test_random_final.csv
        B/data/test_perturbed_final.csv
        B/results/final_stats.json

Run: python scripts/b_finalize.py
"""

import csv
import json
import random
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "B" / "data"
RESULTS = ROOT / "B" / "results"
FIELDS = ["pair_id", "split", "condition", "label", "type",
          "informal_id", "formal_id", "informal", "formal",
          "anchor_id", "edit", "why_not_equivalent"]
MIN_PER_TYPE = 100
SEED = 20261207


def main():
    with open(DATA / "test_perturbed.csv", encoding="utf-8-sig", newline="") as handle:
        test_rows = list(csv.DictReader(handle))
    with open(RESULTS / "lean_verification.json", encoding="utf-8") as handle:
        verification = json.load(handle)
    with open(ROOT / "A" / "data" / "pool_clean.json", encoding="utf-8") as handle:
        pool = {row["problem_id"]: row for row in json.load(handle)["rows"]}

    failures = {item["pair_id"] for item in verification.get("errors", [])}
    negatives = [row for row in test_rows if row["condition"] == "perturbed"]
    types = sorted({row["type"] for row in negatives})

    anchors_by_type = {}
    valid_negatives = {}
    for kind in types:
        valid = [row for row in negatives
                 if row["type"] == kind and row["pair_id"] not in failures]
        anchors_by_type[kind] = {row["anchor_id"] for row in valid}
        valid_negatives[kind] = {row["pair_id"]: row for row in valid}
    for kind, anchors in anchors_by_type.items():
        if len(anchors) < MIN_PER_TYPE:
            print(f"ERROR: {kind} has only {len(anchors)} Lean-valid anchors", file=sys.stderr)
            return 1
    final_anchors = sorted(set.intersection(*anchors_by_type.values()))
    if len(final_anchors) < MIN_PER_TYPE:
        print(f"ERROR: only {len(final_anchors)} anchors valid for every type", file=sys.stderr)
        return 1
    print(f"Lean-valid anchors: " +
          ", ".join(f"{k}={len(v)}" for k, v in anchors_by_type.items()) +
          f"; common={len(final_anchors)}")

    rng = random.Random(SEED)
    anchor_set = set(final_anchors)
    positives = [{
        "pair_id": f"test-final-pos-{number:04d}",
        "split": "test",
        "condition": "positive",
        "label": 1,
        "type": "",
        "informal_id": pid,
        "formal_id": pid,
        "informal": pool[pid]["informal_statement"],
        "formal": pool[pid]["formal_statement_clean"],
        "anchor_id": pid,
        "edit": "",
        "why_not_equivalent": "",
    } for number, pid in enumerate(final_anchors, start=1)]

    pairs = set()
    guard = 0
    while len(pairs) < len(final_anchors) and guard < len(final_anchors) * 200:
        guard += 1
        left, right = rng.sample(final_anchors, 2)
        pairs.add((left, right))
    random_negatives = [{
        "pair_id": f"test-final-rand-{number:04d}",
        "split": "test",
        "condition": "random_mismatch",
        "label": 0,
        "type": "",
        "informal_id": left,
        "formal_id": right,
        "informal": pool[left]["informal_statement"],
        "formal": pool[right]["formal_statement_clean"],
        "anchor_id": "",
        "edit": "",
        "why_not_equivalent": "",
    } for number, (left, right) in enumerate(sorted(pairs), start=1)]

    random_rows = positives + random_negatives
    with open(DATA / "test_random_final.csv", "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=FIELDS)
        writer.writeheader()
        writer.writerows(random_rows)

    perturbed_rows = []
    for kind in types:
        subset_pos = [{**row, "pair_id": row["pair_id"].replace("test-final-pos", f"test-final-{kind}-pos"),
                       "type": kind} for row in positives]
        subset_neg = [row for row in valid_negatives[kind].values()
                      if row["anchor_id"] in anchor_set]
        # sort by anchor id so positives and negatives line up per anchor
        subset_neg.sort(key=lambda row: row["anchor_id"])
        subset_pos.sort(key=lambda row: row["anchor_id"])
        number = 0
        for row in subset_pos:
            number += 1
            row["pair_id"] = f"test-final-{kind}-pos-{number:04d}"
        # Negative pair_ids are kept from the pre-final csv: the perturbed
        # embedding cache is keyed by them.
        perturbed_rows += subset_pos + subset_neg

    with open(DATA / "test_perturbed_final.csv", "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=FIELDS)
        writer.writeheader()
        writer.writerows(perturbed_rows)

    stats = {
        "seed": SEED,
        "lean_verification": {
            "n_generated": verification["n"],
            "both_ok": verification["both_ok"],
            "per_type": verification["per_type"],
            "dropped": sorted({row["anchor_id"] for row in negatives
                               if row["pair_id"] in failures}),
        },
        "types": types,
        "n_anchors": len(final_anchors),
        "test_random": {
            "n": len(random_rows),
            "positives": len(positives),
            "negatives": len(random_negatives),
        },
        "test_perturbed": {
            "n": len(perturbed_rows),
            "per_type": {
                kind: {
                    "positives": sum(1 for row in perturbed_rows
                                     if row["type"] == kind and str(row["label"]) == "1"),
                    "negatives": sum(1 for row in perturbed_rows
                                     if row["type"] == kind and str(row["label"]) == "0"),
                } for kind in types
            },
        },
        "checks": {
            "positive_ids_match": all(row["informal_id"] == row["formal_id"]
                                      for row in positives),
            "anchor_set_size": len(anchor_set),
        },
    }
    with open(RESULTS / "final_stats.json", "w", encoding="utf-8") as handle:
        json.dump(stats, handle, ensure_ascii=False, indent=1)

    print(f"kept {len(final_anchors)} anchors")
    print(f"test_random: {len(random_rows)} pairs")
    for kind in types:
        item = stats["test_perturbed"]["per_type"][kind]
        print(f"  {kind}: {item['positives']} pos + {item['negatives']} neg")
    print(f"wrote test_random_final.csv, test_perturbed_final.csv, final_stats.json")
    return 0


if __name__ == "__main__":
    sys.exit(main())

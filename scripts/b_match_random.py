"""Rebuild test_random with exactly one matched negative per anchor.

The first version drew independent random negatives, so the random and
perturbed conditions could not be compared anchor-by-anchor. One negative per
anchor (informal_i, formal_j) makes the paired bootstrap and the permutation
test valid while keeping the same cross-id mismatch distribution.

Run: python scripts/b_match_random.py
"""

import csv
import json
import random
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "B" / "data"
FIELDS = ["pair_id", "split", "condition", "label", "type",
          "informal_id", "formal_id", "informal", "formal",
          "anchor_id", "edit", "why_not_equivalent"]


def main():
    with open(DATA / "test_random_final.csv", encoding="utf-8-sig", newline="") as handle:
        rows = list(csv.DictReader(handle))
    positives = [row for row in rows if row["condition"] == "positive"]
    positives.sort(key=lambda row: row["informal_id"])
    anchors = [row["informal_id"] for row in positives]
    texts = {row["informal_id"]: row for row in positives}

    rng = random.Random(20261211)
    used = set()
    negatives = []
    for i, anchor in enumerate(anchors, start=1):
        choices = [j for j in anchors if j != anchor]
        rng.shuffle(choices)
        other = next((j for j in choices if (anchor, j) not in used), None)
        if other is None:
            print("ERROR: could not find a unique partner", file=sys.stderr)
            return 1
        used.add((anchor, other))
        negatives.append({
            "pair_id": f"test-final-rand-{i:04d}",
            "split": "test",
            "condition": "random_mismatch",
            "label": 0,
            "type": "",
            "informal_id": anchor,
            "formal_id": other,
            "informal": texts[anchor]["informal"],
            "formal": texts[other]["formal"],
            "anchor_id": "",
            "edit": "",
            "why_not_equivalent": "",
        })

    for number, row in enumerate(positives, start=1):
        row["pair_id"] = f"test-final-pos-{number:04d}"
    output = positives + negatives
    with open(DATA / "test_random_final.csv", "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=FIELDS)
        writer.writeheader()
        writer.writerows(output)

    stats_path = ROOT / "B" / "results" / "final_stats.json"
    with open(stats_path, encoding="utf-8") as handle:
        stats = json.load(handle)
    stats["test_random"] = {"n": len(output), "positives": len(positives),
                            "negatives": len(negatives), "matched": True}
    with open(stats_path, "w", encoding="utf-8") as handle:
        json.dump(stats, handle, ensure_ascii=False, indent=1)

    print(f"anchors {len(anchors)}; positives {len(positives)}; negatives {len(negatives)} (one per anchor)")
    return 0


if __name__ == "__main__":
    sys.exit(main())

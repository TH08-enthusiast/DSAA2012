"""Apply the human anchor review to the Stage-B test sets.

Two anchors were judged vacuous by the reviewer (2026-12-06):

  Goedel-Pset-1288021  base-6 expansion written as `13 * 6^5` (decimal 13),
                       premise unsatisfiable -> vacuous
  Goedel-Pset-877875   `log` resolves to `Nat.log` and `1/2 : ℕ = 0`,
                       so the claim is `0 = 0` -> vacuous

They are removed from both test conditions (the same anchors are the positives
of test_random and test_perturbed). Labels are downgraded to weak/vacuous and
the test sets are rebuilt to 120 paired anchors. Goedel-Pset-258676 is kept:
its Lean asserts completeness (P -> z in {+/-sqrt2, +/-2}) and the four listed
values were checked by substitution, which matches the frozen A1 convention
(one-directional answer implication; documented as a limitation).

Run: python scripts/b_patch_anchors.py
"""

import csv
import json
import random
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "B" / "data"
RESULTS = ROOT / "B" / "results"
ANNOT = ROOT / "B" / "annotations"
LABELS = ROOT / "A" / "data" / "labels_700.csv"
SPLITS = ROOT / "B" / "splits.json"

DROP = {
    "Goedel-Pset-1288021": (
        "weak", "vacuous;encoding_bug",
        "基础 6 展开写成 13*6^5（十进制 13），前提 105158+216m=12710 不可满足，命题空转"),
    "Goedel-Pset-877875": (
        "weak", "vacuous;encoding_bug",
        "log 解析为 Nat.log（两参 ℕ），1/2 在 ℕ 中为 0，命题即 0=0；应为 Real.logb 9 3 = 1/2"),
}
FIELDS = ["pair_id", "split", "condition", "label", "type",
          "informal_id", "formal_id", "informal", "formal",
          "anchor_id", "edit", "why_not_equivalent"]


def main():
    with open(DATA / "test_perturbed_final.csv", encoding="utf-8-sig", newline="") as handle:
        perturbed = list(csv.DictReader(handle))
    with open(DATA / "test_random_final.csv", encoding="utf-8-sig", newline="") as handle:
        random_rows = list(csv.DictReader(handle))

    keep = {row["anchor_id"] for row in perturbed} - set(DROP)
    perturbed = [row for row in perturbed if row["anchor_id"] in keep]

    positives = [row for row in random_rows
                 if row["condition"] == "positive" and row["informal_id"] in keep]
    keep_negatives = [row for row in random_rows
                      if row["condition"] == "random_mismatch"
                      and row["informal_id"] in keep and row["formal_id"] in keep]
    anchors = sorted(keep)
    used = {(row["informal_id"], row["formal_id"]) for row in keep_negatives}
    rng = random.Random(20261209)
    guard = 0
    while len(keep_negatives) < len(anchors) and guard < len(anchors) * 300:
        guard += 1
        left, right = rng.sample(anchors, 2)
        if (left, right) in used:
            continue
        used.add((left, right))
        keep_negatives.append({
            "pair_id": "",
            "split": "test",
            "condition": "random_mismatch",
            "label": 0,
            "type": "",
            "informal_id": left,
            "formal_id": right,
            "informal": next(row["informal"] for row in positives
                             if row["informal_id"] == left),
            "formal": next(row["formal"] for row in positives
                           if row["informal_id"] == right),
            "anchor_id": "",
            "edit": "",
            "why_not_equivalent": "",
        })
    keep_negatives = keep_negatives[:len(anchors)]

    random_rows = []
    for number, row in enumerate(sorted(positives, key=lambda item: item["informal_id"]), start=1):
        row["pair_id"] = f"test-final-pos-{number:04d}"
        random_rows.append(row)
    for number, row in enumerate(keep_negatives, start=1):
        row["pair_id"] = f"test-final-rand-{number:04d}"
        random_rows.append(row)

    with open(DATA / "test_random_final.csv", "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=FIELDS)
        writer.writeheader()
        writer.writerows(random_rows)
    with open(DATA / "test_perturbed_final.csv", "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=FIELDS)
        writer.writeheader()
        writer.writerows(perturbed)

    # downgrade labels
    with open(LABELS, encoding="utf-8-sig", newline="") as handle:
        label_rows = list(csv.DictReader(handle))
    for row in label_rows:
        if row["problem_id"] in DROP:
            verdict, error_type, evidence = DROP[row["problem_id"]]
            row["verdict"] = verdict
            row["error_type"] = error_type
            row["evidence"] = evidence
            row["confidence"] = "human"
    with open(LABELS, "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(label_rows[0].keys()))
        writer.writeheader()
        writer.writerows(label_rows)

    with open(SPLITS, encoding="utf-8") as handle:
        splits = json.load(handle)
    splits["test_ids"] = [pid for pid in splits["test_ids"] if pid not in DROP]
    splits["test_ids_dropped"] = sorted(DROP)
    with open(SPLITS, "w", encoding="utf-8") as handle:
        json.dump(splits, handle, ensure_ascii=False, indent=1)

    with open(RESULTS / "final_stats.json", encoding="utf-8") as handle:
        stats = json.load(handle)
    stats["n_anchors"] = len(anchors)
    stats["test_random"] = {"n": len(random_rows), "positives": len(positives),
                            "negatives": len(keep_negatives)}
    stats["test_perturbed"]["n"] = len(perturbed)
    for kind in stats["test_perturbed"]["per_type"]:
        stats["test_perturbed"]["per_type"][kind] = {
            "positives": sum(1 for row in perturbed
                             if row["type"] == kind and str(row["label"]) == "1"),
            "negatives": sum(1 for row in perturbed
                             if row["type"] == kind and str(row["label"]) == "0"),
        }
    stats["corrections"] = {
        "dropped_anchors": sorted(DROP),
        "reasons": {pid: DROP[pid][2] for pid in DROP},
        "date": "2026-12-06",
    }
    with open(RESULTS / "final_stats.json", "w", encoding="utf-8") as handle:
        json.dump(stats, handle, ensure_ascii=False, indent=1)

    ANNOT.mkdir(parents=True, exist_ok=True)
    with open(ANNOT / "anchor_corrections.json", "w", encoding="utf-8") as handle:
        json.dump({
            "date": "2026-12-06",
            "reviewer": "human",
            "dropped": {pid: {"verdict": DROP[pid][0],
                              "error_type": DROP[pid][1],
                              "evidence": DROP[pid][2]} for pid in DROP},
            "kept_with_note": {
                "Goedel-Pset-258676": (
                    "find all roots: Lean asserts completeness (P -> z in "
                    "{+/-sqrt2, +/-2}); the four candidates were checked by "
                    "substitution. Kept under the frozen one-directional A1 "
                    "convention; noted as a limitation.")
            },
        }, handle, ensure_ascii=False, indent=1)

    print(f"kept {len(anchors)} anchors; dropped {len(DROP)}")
    print(f"test_random: {len(positives)} pos + {len(keep_negatives)} neg")
    for kind, item in stats["test_perturbed"]["per_type"].items():
        print(f"  {kind}: {item['positives']} pos + {item['negatives']} neg")
    return 0


if __name__ == "__main__":
    sys.exit(main())

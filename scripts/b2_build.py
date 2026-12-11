"""Stage B (wave 2): build the second wave of test anchors and perturbations.

Same construction as scripts/b_build.py, except that every eligible anchor of
the new pool is used (no per-type cap): the point of wave 2 is to measure how
far the test set scales. Negatives per anchor:

    random_mismatch  1  (informal from the anchor, formal from another anchor)
    answer_shift     1  (numeric answer edited in the Lean conclusion)
    equality_weaken  1  (asserted `=` replaced by `<=`)

The two perturbation types are the frozen B choice. Positives are repeated once
per type so the paired design holds.

Reads   A/data/pool_clean_wave2.json
        A/data/labels_wave2.csv
Writes  B/data/test_perturbed_wave2.csv
        B/data/test_random_wave2.csv
        B/data/perturbations_raw_wave2.csv
        B/results/build_stats_wave2.json

Run: python scripts/b2_build.py
"""

import csv
import json
import random
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from lean_perturb import (  # noqa: E402
    available_types,
    brackets_balanced,
    make_perturbation,
)

POOL = ROOT / "A" / "data" / "pool_clean_wave2.json"
LABELS = ROOT / "A" / "data" / "labels_wave2.csv"
OUT = ROOT / "B" / "data"
RESULTS = ROOT / "B" / "results"
TYPES = ("answer_shift", "equality_weaken")
SEED = 20261212

FIELDS = ["pair_id", "split", "condition", "label", "type",
          "informal_id", "formal_id", "informal", "formal",
          "anchor_id", "edit", "why_not_equivalent"]


def load_rows():
    with open(POOL, encoding="utf-8") as handle:
        pool = {row["problem_id"]: row for row in json.load(handle)["rows"]}
    with open(LABELS, encoding="utf-8-sig", newline="") as handle:
        labels = {row["problem_id"]: row for row in csv.DictReader(handle)}
    rows = []
    for pid, row in pool.items():
        label = labels[pid]
        rows.append({
            "problem_id": pid,
            "verdict": label["verdict"],
            "informal": row["informal_statement"],
            "formal": row["formal_statement_clean"],
            "types": available_types(row["formal_statement_clean"]),
        })
    return rows


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    RESULTS.mkdir(parents=True, exist_ok=True)
    rows = load_rows()
    aligned = [row for row in rows if row["verdict"] == "aligned"]
    coverage = {kind: sum(kind in row["types"] for row in aligned) for kind in TYPES}
    anchors = [row for row in aligned if all(kind in row["types"] for kind in TYPES)]
    print(f"pool {len(rows)}, aligned {len(aligned)} ({len(aligned) / len(rows):.1%}), "
          f"coverage {coverage}, both-type anchors {len(anchors)}")
    if len(anchors) < 100:
        print("ERROR: fewer than 100 usable anchors", file=sys.stderr)
        return 1

    rng = random.Random(SEED)
    anchor_ids = [row["problem_id"] for row in anchors]

    def positive(row, number, kind=""):
        return {
            "pair_id": f"w2-{kind}-pos-{number:04d}" if kind else f"w2-pos-{number:04d}",
            "split": "test",
            "condition": "positive",
            "label": 1,
            "type": kind,
            "informal_id": row["problem_id"],
            "formal_id": row["problem_id"],
            "informal": row["informal"],
            "formal": row["formal"],
            "anchor_id": row["problem_id"],
            "edit": "",
            "why_not_equivalent": "",
        }

    test_random = [positive(row, number)
                   for number, row in enumerate(anchors, start=1)]
    pairs = set()
    guard = 0
    while len(pairs) < len(anchors) and guard < len(anchors) * 200:
        guard += 1
        left, right = rng.sample(anchor_ids, 2)
        pairs.add((left, right))
    by_id = {row["problem_id"]: row for row in anchors}
    random_negatives = []
    for number, (left, right) in enumerate(sorted(pairs), start=1):
        random_negatives.append({
            "pair_id": f"w2-rand-{number:04d}",
            "split": "test",
            "condition": "random_mismatch",
            "label": 0,
            "type": "",
            "informal_id": left,
            "formal_id": right,
            "informal": by_id[left]["informal"],
            "formal": by_id[right]["formal"],
            "anchor_id": "",
            "edit": "",
            "why_not_equivalent": "",
        })
    test_random += random_negatives

    test_perturbed = []
    perturbations = []
    failures = Counter()
    for kind in TYPES:
        for number, row in enumerate(anchors, start=1):
            test_perturbed.append(positive(row, number, kind))
        for number, row in enumerate(anchors, start=1):
            result = make_perturbation(row["formal"], kind)
            if result is None:
                failures[kind] += 1
                continue
            record = {
                "pair_id": f"w2-{kind}-neg-{number:04d}",
                "split": "test",
                "condition": "perturbed",
                "label": 0,
                "type": kind,
                "informal_id": row["problem_id"],
                "formal_id": row["problem_id"],
                "informal": row["informal"],
                "formal": result["formal"],
                "anchor_id": row["problem_id"],
                "edit": result["edit"],
                "why_not_equivalent": result["why_not_equivalent"],
            }
            test_perturbed.append(record)
            perturbations.append({**record, "original_formal": row["formal"],
                                  "conclusion_old": result["conclusion_old"],
                                  "conclusion_new": result["conclusion_new"]})

    bad_brackets = sum(not brackets_balanced(item["formal"]) for item in perturbations)
    same_text = sum(item["formal"] == item["original_formal"] for item in perturbations)

    def write(name, records, fieldnames=None):
        with open(OUT / name, "w", encoding="utf-8-sig", newline="") as handle:
            writer = csv.DictWriter(handle, fieldnames=fieldnames or FIELDS,
                                    extrasaction="ignore")
            writer.writeheader()
            writer.writerows(records)

    write("test_random_wave2.csv", test_random)
    write("test_perturbed_wave2.csv", test_perturbed)
    write("perturbations_raw_wave2.csv", perturbations,
          FIELDS + ["original_formal", "conclusion_old", "conclusion_new"])

    stats = {
        "seed": SEED,
        "types": list(TYPES),
        "pool": len(rows),
        "aligned": len(aligned),
        "aligned_rate": round(len(aligned) / len(rows), 4),
        "type_coverage_on_aligned": coverage,
        "n_anchors": len(anchors),
        "pair_counts": {
            "test_random_new": len(test_random),
            "test_perturbed_new": len(test_perturbed),
        },
        "perturbation_counts": dict(Counter(item["type"] for item in perturbations)),
        "generation_failures": dict(failures),
        "checks": {
            "unbalanced_brackets": bad_brackets,
            "unchanged_text": same_text,
            "random_pairs_unique": len(pairs) == len(anchors),
        },
    }
    with open(RESULTS / "build_stats_wave2.json", "w", encoding="utf-8") as handle:
        json.dump(stats, handle, ensure_ascii=False, indent=1)

    print(f"anchors {len(anchors)}; random pairs {len(test_random)}; "
          f"perturbed pairs {len(test_perturbed)}")
    print(f"perturbations {dict(Counter(item['type'] for item in perturbations))}")
    print(f"checks: bad_brackets={bad_brackets}, unchanged={same_text}, "
          f"failures={dict(failures)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

"""Build the Stage-B datasets: splits, random mismatches, controlled perturbations.

Design (frozen at build time, recorded in B/results/build_stats.json):

  * split by `problem_id`; a problem id belongs to exactly one split;
  * positives = aligned pairs only;
  * test anchors = aligned rows that support every chosen perturbation type
    (so the same anchor pairs with one negative per type); if that intersection
    is too small, fall back to per-type anchors and report it;
  * random negatives = (informal_A, formal_B) with A != B inside a split;
  * perturbation negatives = one syntactic edit of the anchor's Lean
    conclusion (answer number / relation direction / equality weakening /
    quantifier), recorded with `edit` and `why_not_equivalent`.

Run: python scripts/b_build.py [--per-type 100] [--seed 20261206]
"""

import argparse
import csv
import json
import random
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from lean_perturb import (  # noqa: E402
    PERTURBATION_TYPES,
    available_types,
    brackets_balanced,
    make_perturbation,
)

LABELS = ROOT / "A" / "data" / "labels_700.csv"
POOL = ROOT / "A" / "data" / "pool_clean.json"
OUT = ROOT / "B" / "data"
RESULTS = ROOT / "B" / "results"
SPLITS = ROOT / "B" / "splits.json"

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
            "index": int(label["index"]),
            "verdict": label["verdict"],
            "informal": row["informal_statement"],
            "formal": row["formal_statement_clean"],
            "types": available_types(row["formal_statement_clean"]),
        })
    rows.sort(key=lambda row: row["index"])
    return rows


def pick_types(aligned, per_type):
    coverage = {kind: sum(kind in row["types"] for row in aligned)
                for kind in PERTURBATION_TYPES}
    ranked = sorted(coverage.items(), key=lambda item: -item[1])
    chosen = [kind for kind, count in ranked if count >= per_type][:2]
    return chosen, coverage


def main():
    parser = argparse.ArgumentParser(description="Build Stage-B datasets")
    parser.add_argument("--per-type", type=int, default=100,
                        help="Perturbation items (and anchors) per type (default: 100)")
    parser.add_argument("--seed", type=int, default=20261206)
    parser.add_argument("--val-fraction", type=float, default=0.2,
                        help="Fraction of non-test aligned rows used for validation")
    args = parser.parse_args()
    if args.per_type < 100:
        parser.error("--per-type must be at least 100 (HANDOFF requirement)")

    OUT.mkdir(parents=True, exist_ok=True)
    RESULTS.mkdir(parents=True, exist_ok=True)

    rows = load_rows()
    aligned = [row for row in rows if row["verdict"] == "aligned"]
    chosen, coverage = pick_types(aligned, args.per_type)
    if len(chosen) < 2:
        print(f"ERROR: fewer than two perturbation types reach {args.per_type} "
              f"anchors; coverage={coverage}", file=sys.stderr)
        return 1

    rng = random.Random(args.seed)

    def supports(row):
        return all(kind in row["types"] for kind in chosen)

    intersection = [row for row in aligned if supports(row)]
    method = "intersection"
    if len(intersection) >= args.per_type:
        pool_for_test = intersection[:]
        rng.shuffle(pool_for_test)
        test_rows = pool_for_test[:args.per_type]
    else:
        method = "per_type"
        test_rows = []
        seen = set()
        for kind in chosen:
            candidates = [row for row in aligned if kind in row["types"]]
            rng.shuffle(candidates)
            for row in candidates[:args.per_type]:
                if row["problem_id"] not in seen:
                    seen.add(row["problem_id"])
                    test_rows.append(row)

    test_ids = {row["problem_id"] for row in test_rows}
    remaining = [row for row in aligned if row["problem_id"] not in test_ids]
    rng.shuffle(remaining)
    n_val = max(20, int(round(len(remaining) * args.val_fraction)))
    val_rows = remaining[:n_val]
    train_rows = remaining[n_val:]
    if len(train_rows) < 50:
        print(f"ERROR: only {len(train_rows)} train positives after reserving test/val; "
              f"lower --per-type or enlarge the pool", file=sys.stderr)
        return 1

    by_id = {row["problem_id"]: row for row in rows}
    train_ids = [row["problem_id"] for row in train_rows]
    val_ids = [row["problem_id"] for row in val_rows]

    def random_pairs(ids, count, prefix, split):
        pairs = set()
        guard = 0
        while len(pairs) < count and guard < count * 200:
            guard += 1
            left, right = rng.sample(ids, 2)
            pairs.add((left, right))
        out = []
        for number, (left, right) in enumerate(sorted(pairs), start=1):
            out.append({
                "pair_id": f"{prefix}-{number:04d}",
                "split": split,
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
        return out

    def positive(row, prefix, number, split, kind=""):
        return {
            "pair_id": f"{prefix}-{number:04d}",
            "split": split,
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

    train = [positive(row, "train-pos", i, "train")
             for i, row in enumerate(train_rows, start=1)]
    train += random_pairs(train_ids, len(train_rows), "train-rand", "train")
    val = [positive(row, "val-pos", i, "val")
           for i, row in enumerate(val_rows, start=1)]
    val += random_pairs(val_ids, len(val_rows), "val-rand", "val")
    test_random = [positive(row, "testr-pos", i, "test")
                   for i, row in enumerate(test_rows, start=1)]
    test_random += random_pairs([row["problem_id"] for row in test_rows],
                                len(test_rows), "testr-rand", "test")

    perturbations = []
    test_perturbed = []
    failures = 0
    for kind in chosen:
        anchors = [row for row in test_rows if kind in row["types"]]
        test_perturbed += [positive(row, f"testp-{kind}-pos", i, "test", kind)
                           for i, row in enumerate(anchors, start=1)]
        for i, row in enumerate(anchors, start=1):
            result = make_perturbation(row["formal"], kind)
            if result is None:
                failures += 1
                continue
            record = {
                "pair_id": f"testp-{kind}-neg-{i:04d}",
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

    # validation checks
    id_sets = {
        "train": set(train_ids),
        "val": set(val_ids),
        "test": test_ids,
    }
    overlaps = {}
    names = list(id_sets)
    for i, left in enumerate(names):
        for right in names[i + 1:]:
            overlaps[f"{left}__{right}"] = len(id_sets[left] & id_sets[right])
    bad_brackets = sum(not brackets_balanced(item["formal"]) for item in perturbations)
    same_text = sum(item["formal"] == item["original_formal"] for item in perturbations)

    def write(name, records, fieldnames=None):
        with open(OUT / name, "w", encoding="utf-8-sig", newline="") as handle:
            writer = csv.DictWriter(handle, fieldnames=fieldnames or FIELDS,
                                    extrasaction="ignore")
            writer.writeheader()
            writer.writerows(records)

    write("train.csv", train)
    write("val.csv", val)
    write("test_random.csv", test_random)
    write("test_perturbed.csv", test_perturbed)
    write("perturbations_raw.csv", perturbations,
          FIELDS + ["original_formal", "conclusion_old", "conclusion_new"])
    val_id_set = {row["problem_id"] for row in val_rows}
    with open(OUT / "aligned_pool.csv", "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=["index", "problem_id", "split",
                                                    "informal", "formal"])
        writer.writeheader()
        for row in rows:
            if row["verdict"] != "aligned":
                continue
            split = ("test" if row["problem_id"] in test_ids
                     else "val" if row["problem_id"] in val_id_set
                     else "train")
            writer.writerow({"index": row["index"], "problem_id": row["problem_id"],
                             "split": split, "informal": row["informal"],
                             "formal": row["formal"]})

    with open(SPLITS, "w", encoding="utf-8") as handle:
        json.dump({
            "seed": args.seed,
            "per_type": args.per_type,
            "types": chosen,
            "method": method,
            "train_ids": train_ids,
            "val_ids": val_ids,
            "test_ids": sorted(test_ids),
        }, handle, ensure_ascii=False, indent=1)

    stats = {
        "seed": args.seed,
        "aligned_total": len(aligned),
        "aligned_rate": round(len(aligned) / len(rows), 4),
        "type_coverage": coverage,
        "chosen_types": chosen,
        "anchor_method": method,
        "intersection_size": len(intersection),
        "n_test_anchors": len(test_ids),
        "n_train_pos": len(train_rows),
        "n_val_pos": len(val_rows),
        "split_sizes": {"train": len(train_ids), "val": len(val_ids),
                        "test": len(test_ids)},
        "pair_counts": {
            "train": len(train),
            "val": len(val),
            "test_random": len(test_random),
            "test_perturbed": len(test_perturbed),
        },
        "perturbation_counts": dict(Counter(item["type"] for item in perturbations)),
        "perturbation_edits": dict(Counter(item["edit"] for item in perturbations)),
        "checks": {
            "id_overlaps": overlaps,
            "unbalanced_brackets": bad_brackets,
            "unchanged_text": same_text,
            "generation_failures": failures,
        },
        "files": ["train.csv", "val.csv", "test_random.csv", "test_perturbed.csv",
                  "perturbations_raw.csv", "aligned_pool.csv"],
    }
    with open(RESULTS / "build_stats.json", "w", encoding="utf-8") as handle:
        json.dump(stats, handle, ensure_ascii=False, indent=1)

    print(f"aligned: {len(aligned)}/{len(rows)}")
    print(f"types: {chosen} (coverage {coverage})")
    print(f"test anchors: {len(test_ids)} via {method}; train {len(train_rows)}, "
          f"val {len(val_rows)}")
    print(f"pairs: train {len(train)}, val {len(val)}, "
          f"test_random {len(test_random)}, test_perturbed {len(test_perturbed)}")
    print(f"perturbations: {dict(Counter(item['type'] for item in perturbations))}")
    print(f"checks: overlaps={overlaps}, bad_brackets={bad_brackets}, "
          f"unchanged={same_text}, failures={failures}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

"""Freeze the Stage-B configuration from the generated artifacts.

Reads A/results/label_stats_1400.json, B/results/build_stats.json,
B/results/final_stats.json, B/results/lean_verification.json,
B/results/canonical_split.json, B/vectors/wave2_embed_meta.json and writes
B/B_config.json.

Run: python scripts/b_freeze.py
"""

import csv
import json
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from lean_perturb import PERTURBATION_TYPES, available_types  # noqa: E402

A = ROOT / "A"
B = ROOT / "B"
OUT = B / "B_config.json"


def load(path):
    with open(path, encoding="utf-8") as handle:
        return json.load(handle)


def coverage_for(pool_name, label_name):
    """How many aligned rows support each perturbation type."""
    pool = {row["problem_id"]: row for row in load(A / "data" / pool_name)["rows"]}
    with open(A / "data" / label_name, encoding="utf-8-sig", newline="") as handle:
        labels = list(csv.DictReader(handle))
    covered = {kind: 0 for kind in PERTURBATION_TYPES}
    for row in labels:
        if row["verdict"] != "aligned":
            continue
        for kind in available_types(pool[row["problem_id"]]["formal_statement_clean"]):
            covered[kind] += 1
    return covered


def main():
    labels = load(A / "results" / "label_stats_1400.json")
    build1 = load(B / "results" / "build_stats.json")
    final = load(B / "results" / "final_stats.json")
    lean1 = load(B / "results" / "lean_verification.json")
    lean2 = load(B / "results" / "lean_verification_wave2.json")
    splits = load(B / "results" / "canonical_split.json")
    embed = load(B / "vectors" / "wave2_embed_meta.json")
    coverage1 = coverage_for("pool_clean.json", "labels_700.csv")
    coverage2 = coverage_for("pool_clean_wave2.json", "labels_wave2.csv")

    config = {
        "stage": "B",
        "status": "complete",
        "frozen_at": time.strftime("%Y-%m-%dT%H:%M:%S"),
        "design": final["design"],
        "labels": {
            "source": "AI first pass with the frozen A1 codebook, 5 hidden human rows per batch",
            "n": labels["n"],
            "counts": labels["counts"],
            "aligned_rate": labels["aligned_rate"],
            "by_wave": labels["by_wave"],
            "calibration": labels["calibration"],
            "human_spot_check_wave2": labels["human_spot_check_wave2"],
            "note": "labels_1400.csv is canonical; the wave-1 build record "
                    "(build_stats.json) predates two relabelled anchors",
        },
        "splits": {
            "unit": "problem_id",
            "sizes": splits["sizes"],
            "overlap_checks": splits["overlap_checks"],
            "wave2_reserve_positives": len(splits["wave2_reserve_ids"]),
        },
        "anchors": {
            "total": final["n_anchors"],
            "wave1": final["waves"]["wave1"]["anchors"],
            "wave2": final["waves"]["wave2"]["anchors"],
            "wave1_selection": "130 candidates, Lean-checked, 120 valid for both perturbation types",
            "wave2_candidates": final["waves"]["wave2"]["candidate_anchors"],
        },
        "random_negatives": {
            "construction": "informal from one anchor, formal from another anchor in the same wave",
            "counts": {"test": final["test_random"]["negatives"]},
        },
        "perturbations": {
            "types": build1["chosen_types"],
            "coverage_on_aligned": {"wave1": coverage1, "wave2": coverage2},
            "rejected_types": {
                kind: count for kind, count in coverage1.items()
                if kind not in build1["chosen_types"]
            },
            "reason_rejected": "fewer than 100 anchors in either wave",
            "per_type": final["test_perturbed"]["per_type"],
            "lean_verification": {
                "wave1": {"n_generated": lean1["n"], "both_ok": lean1["both_ok"],
                          "per_type": lean1["per_type"]},
                "wave2": {"n_generated": lean2["n"], "both_ok": lean2["both_ok"],
                          "per_type": lean2["per_type"],
                          "jobs": lean2.get("jobs"),
                          "wall_seconds": lean2.get("wall_seconds")},
            },
        },
        "vectors": {
            "files": ["train.npz", "val.npz", "test_random.npz", "test_perturbed.npz"],
            "feature_dim": 4 * 768,
            "pair_counts": {
                "test_random": embed["test_random"]["n"],
                "test_perturbed": embed["test_perturbed"]["n"],
            },
            "origin_key": "0 = wave 1, 1 = wave 2",
            "wave2_encoding_seconds": embed["encoding_seconds"],
            "archived_wave1": "B/vectors/_wave1/",
        },
        "decisions": [
            "label the whole pool instead of only the 50 purity rows (B needs positives)",
            "split by problem_id: train 188 / val 47 from wave 1",
            "wave 2 of the pool (700 rows) is test-only: the enlarged test set stays "
            "out-of-sample for the model trained on wave 1",
            "random negatives are cross-id pairs inside the same wave",
            "two perturbation types: answer_shift and equality_weaken (highest coverage)",
            "relation_flip (36) and quantifier_swap (43) rejected for <100 anchors",
            "test anchors are conditioned on both perturbations being generatable",
            "every original and perturbed statement is Lean-checked; wave-2 checking runs "
            "in parallel shards after a regression test against the wave-1 verdicts",
        ],
        "open": [
            "AI-drafted positives carry label noise (wave 1: 92% exact / 94% binary on 50 "
            "hidden rows; wave 2: 84% / 88% on 50 hidden rows)",
            "test anchors are selected for perturbation applicability, not uniformly from the pool",
            "perturbations guarantee a syntactic semantic change, not a machine-checked "
            "inequivalence proof",
            "the 71 wave-2 aligned rows that are not anchors are held out and unused",
        ],
    }
    with open(OUT, "w", encoding="utf-8") as handle:
        json.dump(config, handle, ensure_ascii=False, indent=1)
    print(f"wrote {OUT.relative_to(ROOT)}")
    print(f"  labels: {labels['n']} rows, {labels['aligned']} aligned "
          f"({labels['aligned_rate']:.1%})")
    print(f"  anchors: {final['n_anchors']} "
          f"(wave 1 {final['waves']['wave1']['anchors']} + wave 2 "
          f"{final['waves']['wave2']['anchors']})")
    print(f"  test pairs: {final['test_random']['n']} random / "
          f"{final['test_perturbed']['n']} perturbed")
    return 0


if __name__ == "__main__":
    sys.exit(main())

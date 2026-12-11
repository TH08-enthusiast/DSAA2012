"""Stage D: evaluation tables, gap confidence intervals, and error analysis.

Everything is computed from the frozen Stage-C outputs on the canonical test
sets (wave 1 + wave 2). The wave-1 half is reported separately as a
reproduction check, and the cosine baseline is now computed directly from the
cached pair vectors instead of the pool caches, so the script is independent of
how many sampling waves the test set contains.

Reads   C/results/{c_results.json, random_probs.npy, pert_probs.npy, test_rows.json}
        B/data/test_random_final.csv, test_perturbed_final.csv
        B/vectors/test_random.npz, test_perturbed.npz
Writes  D/results/d_analysis.json
        D/results/by_wave.json
        D/results/errors_random.csv
        D/results/errors_perturbed.csv

Run: python scripts/d_analyze.py
"""

import csv
import json
import math
import sys
from pathlib import Path

import numpy as np
from sklearn.metrics import roc_auc_score

ROOT = Path(__file__).resolve().parents[1]
C = ROOT / "C" / "results"
B = ROOT / "B" / "data"
BV = ROOT / "B" / "vectors"
OUT = ROOT / "D" / "results"


def load_csv(path):
    with open(path, encoding="utf-8-sig", newline="") as handle:
        return list(csv.DictReader(handle))


def unit(array):
    return array / np.clip(np.linalg.norm(array, axis=1, keepdims=True), 1e-9, None)


def accuracy(y, scores, threshold):
    return float(((scores >= threshold).astype(int) == y).mean())


def bootstrap(y, scores, threshold, n=2000, seed=0):
    rng = np.random.default_rng(seed)
    accuracies = []
    for _ in range(n):
        idx = rng.integers(0, len(y), len(y))
        accuracies.append(((scores[idx] >= threshold).astype(int) == y[idx]).mean())
    return [round(float(np.quantile(accuracies, 0.025)), 4),
            round(float(np.quantile(accuracies, 0.975)), 4)]


def bootstrap_gap(y_a, s_a, t_a, y_b, s_b, t_b, n=2000, seed=0):
    rng = np.random.default_rng(seed)
    gaps = []
    for _ in range(n):
        ai = rng.integers(0, len(y_a), len(y_a))
        bi = rng.integers(0, len(y_b), len(y_b))
        acc_a = ((s_a[ai] >= t_a).astype(int) == y_a[ai]).mean()
        acc_b = ((s_b[bi] >= t_b).astype(int) == y_b[bi]).mean()
        gaps.append(acc_a - acc_b)
    return {
        "mean": round(float(np.mean(gaps)), 4),
        "ci95": [round(float(np.quantile(gaps, 0.025)), 4),
                 round(float(np.quantile(gaps, 0.975)), 4)],
    }


def confusion(y, scores, threshold):
    pred = (scores >= threshold).astype(int)
    return {
        "tp": int(((pred == 1) & (y == 1)).sum()),
        "fp": int(((pred == 1) & (y == 0)).sum()),
        "tn": int(((pred == 0) & (y == 0)).sum()),
        "fn": int(((pred == 0) & (y == 1)).sum()),
    }


def pair_by_anchor(rows, scores, y, id_field, threshold):
    """Per-anchor accuracy from one positive and its matched negative(s)."""
    groups = {}
    for i, row in enumerate(rows):
        anchor = row[id_field]
        item = groups.setdefault(anchor, {"positive": None, "negatives": []})
        if row["condition"] == "positive":
            if item["positive"] is None:
                item["positive"] = (float(scores[i]), int(y[i]))
        else:
            item["negatives"].append((float(scores[i]), int(y[i])))
    out = {}
    for anchor, item in groups.items():
        pairs = ([item["positive"]] if item["positive"] else []) + item["negatives"]
        correct = [int((score >= threshold) == bool(label)) for score, label in pairs]
        out[anchor] = float(np.mean(correct))
    return out


def paired_test(random_acc, pert_acc, n_boot=2000, seed=0):
    anchors = sorted(set(random_acc) & set(pert_acc))
    r = np.array([random_acc[a] for a in anchors])
    p = np.array([pert_acc[a] for a in anchors])
    diff = r - p
    rng = np.random.default_rng(seed)
    boots = []
    for _ in range(n_boot):
        idx = rng.integers(0, len(anchors), len(anchors))
        boots.append(float(diff[idx].mean()))
    perm = []
    for _ in range(n_boot):
        signs = rng.choice([-1.0, 1.0], size=len(anchors))
        perm.append(float((diff * signs).mean()))
    observed = float(diff.mean())
    return {
        "n_anchors": len(anchors),
        "random_accuracy": round(float(r.mean()), 4),
        "perturbed_accuracy": round(float(p.mean()), 4),
        "gap": round(observed, 4),
        "ci95": [round(float(np.quantile(boots, 0.025)), 4),
                 round(float(np.quantile(boots, 0.975)), 4)],
        "p_bootstrap_one_sided": round(float(np.mean(np.array(boots) <= 0)), 5),
        "p_permutation_two_sided": round(
            float(np.mean(np.abs(np.array(perm)) >= abs(observed))), 5),
    }


def mcnemar(y, pred_a, pred_b):
    """Exact McNemar test on paired correctness (a vs b)."""
    a = pred_a == y
    b = pred_b == y
    n01 = int(((~a) & b).sum())
    n10 = int((a & (~b)).sum())
    total = n01 + n10
    if total == 0:
        return {"n01": n01, "n10": n10, "p_value": 1.0}
    k = min(n01, n10)
    p = 2 * sum(math.comb(total, i) for i in range(k + 1)) / (2 ** total)
    return {"n01": n01, "n10": n10, "p_value": round(min(1.0, p), 5)}


def condition_block(y, scores, threshold, mask):
    return {
        "accuracy": round(accuracy(y[mask], scores[mask], threshold), 4),
        "accuracy_ci95": bootstrap(y[mask], scores[mask], threshold),
        "auroc": round(float(roc_auc_score(y[mask], scores[mask])), 4),
        "confusion": confusion(y[mask], scores[mask], threshold),
        "n": int(mask.sum()),
    }


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    results = json.load(open(C / "c_results.json", encoding="utf-8"))
    random_probs = np.load(C / "random_probs.npy")
    pert_probs = np.load(C / "pert_probs.npy")
    rows = json.load(open(C / "test_rows.json", encoding="utf-8"))

    random_csv = load_csv(B / "test_random_final.csv")
    pert_csv = load_csv(B / "test_perturbed_final.csv")
    random_ids = rows["random"]["pair_id"]
    pert_ids = rows["perturbed"]["pair_id"]
    assert random_ids == [row["pair_id"] for row in random_csv]
    assert pert_ids == [row["pair_id"] for row in pert_csv]
    y_random = np.array(rows["random"]["y"], dtype=np.int64)
    y_pert = np.array(rows["perturbed"]["y"], dtype=np.int64)
    types = np.array(rows["perturbed"]["type"])

    threshold_mlp = float(np.mean([item["threshold"] for item in results["mlp"]["per_seed"]]))
    threshold_cos = float(results["cosine"]["threshold"])

    # cosine baseline straight from the cached pair vectors
    random_vec = np.load(BV / "test_random.npz", allow_pickle=True)
    pert_vec = np.load(BV / "test_perturbed.npz", allow_pickle=True)
    cos_random = np.sum(unit(random_vec["informal"].astype(np.float32))
                        * unit(random_vec["formal"].astype(np.float32)), axis=1)
    cos_pert = np.sum(unit(pert_vec["informal"].astype(np.float32))
                      * unit(pert_vec["formal"].astype(np.float32)), axis=1)

    wave_random = np.array([row["origin"] for row in random_csv])
    wave_pert = np.array([row["origin"] for row in pert_csv])

    analysis = {
        "mlp_threshold": round(threshold_mlp, 4),
        "cosine_threshold": round(threshold_cos, 4),
        "sizes": {
            "test_random": int(len(y_random)),
            "test_perturbed": int(len(y_pert)),
            "wave1_random": int((wave_random == "wave1").sum()),
            "wave1_perturbed": int((wave_pert == "wave1").sum()),
            "wave2_random": int((wave_random == "wave2").sum()),
            "wave2_perturbed": int((wave_pert == "wave2").sum()),
            "anchors": int(len({row["informal_id"] for row, origin in
                                zip(random_csv, wave_random) if origin == "wave1"
                                and row["condition"] == "positive"})
                           + len({row["anchor_id"] for row, origin in
                                  zip(pert_csv, wave_pert) if origin == "wave2"})),
        },
        "mlp": {
            "test_random": condition_block(y_random, random_probs, threshold_mlp,
                                           np.ones(len(y_random), dtype=bool)),
            "test_perturbed": condition_block(y_pert, pert_probs, threshold_mlp,
                                              np.ones(len(y_pert), dtype=bool)),
            "by_type": {},
        },
        "cosine": {
            "test_random": condition_block(y_random, cos_random, threshold_cos,
                                           np.ones(len(y_random), dtype=bool)),
            "test_perturbed": condition_block(y_pert, cos_pert, threshold_cos,
                                              np.ones(len(y_pert), dtype=bool)),
        },
        "gap": {
            "mlp": bootstrap_gap(y_random, random_probs, threshold_mlp,
                                 y_pert, pert_probs, threshold_mlp),
            "cosine": bootstrap_gap(y_random, cos_random, threshold_cos,
                                    y_pert, cos_pert, threshold_cos),
        },
        "paired_tests": {
            "mlp_vs_cosine_random": mcnemar(
                y_random,
                (random_probs >= threshold_mlp).astype(int),
                (cos_random >= threshold_cos).astype(int)),
        },
        "score_means": {
            "random_positive": round(float(random_probs[y_random == 1].mean()), 4),
            "random_negative": round(float(random_probs[y_random == 0].mean()), 4),
            "pert_positive": round(float(pert_probs[y_pert == 1].mean()), 4),
            "pert_negative": round(float(pert_probs[y_pert == 0].mean()), 4),
        },
    }

    for kind in sorted(set(types.tolist())):
        mask = types == kind
        analysis["mlp"]["by_type"][kind] = condition_block(
            y_pert, pert_probs, threshold_mlp, mask)

    # ---- per-wave reproduction -------------------------------------------
    by_wave = {}
    for wave in ("wave1", "wave2"):
        mr = wave_random == wave
        mp = wave_pert == wave
        by_wave[wave] = {
            "mlp": {
                "test_random": condition_block(y_random, random_probs, threshold_mlp, mr),
                "test_perturbed": condition_block(y_pert, pert_probs, threshold_mlp, mp),
                "gap": round(accuracy(y_random[mr], random_probs[mr], threshold_mlp)
                             - accuracy(y_pert[mp], pert_probs[mp], threshold_mlp), 4),
            },
            "cosine": {
                "test_random": condition_block(y_random, cos_random, threshold_cos, mr),
                "test_perturbed": condition_block(y_pert, cos_pert, threshold_cos, mp),
            },
            "sizes": {"random": int(mr.sum()), "perturbed": int(mp.sum())},
        }
    analysis["by_wave"] = by_wave

    # ---- embedding geometry (from the cached pair vectors) ----------------
    formal = unit(pert_vec["formal"].astype(np.float32))
    informal = unit(pert_vec["informal"].astype(np.float32))
    positive_formal = {row["anchor_id"]: formal[i]
                       for i, row in enumerate(pert_csv) if row["label"] == "1"}
    random_formal = unit(random_vec["formal"].astype(np.float32))
    random_positive_formal = {row["anchor_id"]: random_formal[i]
                              for i, row in enumerate(random_csv) if row["label"] == "1"}

    edit_cos, edit_wave, edit_type = [], [], []
    for i, row in enumerate(pert_csv):
        if row["label"] == "1":
            continue
        edit_cos.append(float(np.dot(positive_formal[row["anchor_id"]], formal[i])))
        edit_wave.append(wave_pert[i])
        edit_type.append(types[i])
    edit_cos = np.array(edit_cos)
    edit_wave = np.array(edit_wave)

    mismatch_cos, mismatch_wave = [], []
    for i, row in enumerate(random_csv):
        if row["label"] == "1":
            continue
        mismatch_cos.append(float(np.dot(random_positive_formal[row["informal_id"]],
                                         random_positive_formal[row["formal_id"]])))
        mismatch_wave.append(wave_random[i])
    mismatch_cos = np.array(mismatch_cos)
    mismatch_wave = np.array(mismatch_wave)

    def pick(array, mask):
        return round(float(array[mask].mean()), 4) if mask.any() else None

    analysis["embedding_distances"] = {
        "cos_original_vs_perturbed_formal": {
            "mean": round(float(edit_cos.mean()), 4),
            "p10": round(float(np.quantile(edit_cos, 0.10)), 4),
            "p90": round(float(np.quantile(edit_cos, 0.90)), 4),
            "wave1": pick(edit_cos, edit_wave == "wave1"),
            "wave2": pick(edit_cos, edit_wave == "wave2"),
            "n": int(len(edit_cos)),
        },
        "cos_informal_vs_original_formal": round(float(
            np.sum(informal * formal, axis=1)[y_pert == 1].mean()), 4),
        "cos_informal_vs_perturbed_formal": round(float(
            np.sum(informal * formal, axis=1)[y_pert == 0].mean()), 4),
        "cos_original_formal_vs_mismatched_formal": {
            "mean": round(float(mismatch_cos.mean()), 4),
            "wave1": pick(mismatch_cos, mismatch_wave == "wave1"),
            "wave2": pick(mismatch_cos, mismatch_wave == "wave2"),
            "n": int(len(mismatch_cos)),
        },
        "by_type": {kind: {
            "mean": pick(edit_cos, np.array([tag == kind for tag in edit_type])),
            "wave2": pick(edit_cos, np.array([tag == kind for tag in edit_type])
                          & (edit_wave == "wave2")),
        } for kind in sorted(set(edit_type))},
    }

    # ---- anchor-level sensitivity ----------------------------------------
    positive_scores = {row["anchor_id"]: pert_probs[i]
                       for i, row in enumerate(pert_csv) if row["label"] == "1"}
    negative_scores = {}
    for i, row in enumerate(pert_csv):
        if row["label"] == "0":
            negative_scores.setdefault(row["anchor_id"], []).append(pert_probs[i])
    diffs = []
    for anchor, scores in negative_scores.items():
        for score in scores:
            diffs.append(float(positive_scores[anchor] - score))
    analysis["anchor_sensitivity"] = {
        "mean_score_gap": round(float(np.mean(diffs)), 4),
        "fraction_positive_scored_higher": round(float(np.mean(np.array(diffs) > 0)), 4),
        "n_comparisons": len(diffs),
    }

    # ---- paired analysis -------------------------------------------------
    random_by_anchor = pair_by_anchor(random_csv, random_probs, y_random,
                                      "informal_id", threshold_mlp)
    type_by_anchor = {}
    for kind in sorted(set(types.tolist())):
        mask = types == kind
        sub_rows = [row for row, keep in zip(pert_csv, mask) if keep]
        type_by_anchor[kind] = pair_by_anchor(sub_rows, pert_probs[mask],
                                              y_pert[mask], "anchor_id", threshold_mlp)
    anchors = sorted(set(random_by_anchor) & set.intersection(
        *[set(value) for value in type_by_anchor.values()]))
    pert_overall = {anchor: float(np.mean([type_by_anchor[kind][anchor]
                                           for kind in type_by_anchor]))
                    for anchor in anchors}
    wave1_anchors = {row["informal_id"] for row, origin in zip(random_csv, wave_random)
                     if origin == "wave1" and row["label"] == "1"}
    analysis["paired"] = paired_test(random_by_anchor, pert_overall)
    analysis["paired"]["by_type"] = {
        kind: paired_test(random_by_anchor, type_by_anchor[kind])
        for kind in type_by_anchor
    }
    analysis["paired"]["wave1_only"] = paired_test(
        {k: v for k, v in random_by_anchor.items() if k in wave1_anchors},
        {k: v for k, v in pert_overall.items() if k in wave1_anchors})

    # ---- error lists ------------------------------------------------------
    def error_rows(rows_, scores, y, name):
        output = []
        for i, row in enumerate(rows_):
            if (scores[i] >= threshold_mlp) != bool(y[i]):
                output.append({
                    "pair_id": row["pair_id"],
                    "origin": row["origin"],
                    "condition": row["condition"],
                    "type": row["type"],
                    "label": int(y[i]),
                    "prob": round(float(scores[i]), 4),
                    "informal_id": row["informal_id"],
                    "formal_id": row["formal_id"],
                    "informal": row["informal"],
                    "formal": row["formal"],
                    "edit": row["edit"],
                })
        output.sort(key=lambda item: -item["prob"] if item["label"] == 0 else item["prob"])
        path = OUT / f"errors_{name}.csv"
        with open(path, "w", encoding="utf-8-sig", newline="") as handle:
            writer = csv.DictWriter(handle, fieldnames=list(output[0].keys()) if output else ["pair_id"])
            writer.writeheader()
            writer.writerows(output)
        return len(output)

    n_err_random = error_rows(random_csv, random_probs, y_random, "random")
    n_err_pert = error_rows(pert_csv, pert_probs, y_pert, "perturbed")
    analysis["error_counts"] = {"random": n_err_random, "perturbed": n_err_pert}

    with open(OUT / "d_analysis.json", "w", encoding="utf-8") as handle:
        json.dump(analysis, handle, ensure_ascii=False, indent=1)
    with open(OUT / "by_wave.json", "w", encoding="utf-8") as handle:
        json.dump({"by_wave": by_wave,
                   "sizes": analysis["sizes"],
                   "wave1_paired": analysis["paired"]["wave1_only"]},
                  handle, ensure_ascii=False, indent=1)

    print("== main table ==")
    for name in ("test_random", "test_perturbed"):
        item = analysis["mlp"][name]
        print(f"MLP {name:<14} acc {item['accuracy']:.3f} "
              f"CI {item['accuracy_ci95']} AUROC {item['auroc']:.3f} "
              f"conf {item['confusion']}")
        citem = analysis["cosine"][name]
        print(f"COS {name:<14} acc {citem['accuracy']:.3f} "
              f"CI {citem['accuracy_ci95']} AUROC {citem['auroc']:.3f}")
    print(f"\ngap MLP    {analysis['gap']['mlp']}")
    print(f"gap cosine {analysis['gap']['cosine']}")
    print(f"McNemar MLP vs cosine (random): {analysis['paired_tests']['mlp_vs_cosine_random']}")
    print(f"\nembedding distances: {analysis['embedding_distances']}")
    print(f"anchor sensitivity: {analysis['anchor_sensitivity']}")
    print(f"paired: gap {analysis['paired']['gap']:+.3f} "
          f"CI {analysis['paired']['ci95']} n={analysis['paired']['n_anchors']} "
          f"p_boot {analysis['paired']['p_bootstrap_one_sided']} "
          f"p_perm {analysis['paired']['p_permutation_two_sided']}")
    print(f"paired (wave 1 only): {analysis['paired']['wave1_only']}")
    for kind, item in analysis["mlp"]["by_type"].items():
        print(f"  {kind:<16} acc {item['accuracy']:.3f} AUROC {item['auroc']:.3f}")
    print(f"errors: random {n_err_random}, perturbed {n_err_pert}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

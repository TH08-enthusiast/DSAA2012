"""Stage C: cosine baseline + paired MLP classifier on the frozen embeddings.

Inputs are the Stage-B pair vectors:
    z = [h_I ; h_L ; |h_I - h_L| ; h_I * h_L]   (3072-d)

Models
  * cosine baseline: no training; threshold picked on val accuracy;
  * MLP: 3072 -> hidden -> 1, ReLU + dropout, BCEWithLogits, AdamW,
    early stopping on val AUROC, threshold picked on val accuracy;
  * noisy-positive ablation: size-matched training set whose positives are a
    random sample of the structural pool (Strategy A, ~52% aligned) instead of
    the audited aligned rows.

Evaluation
  * test_random: 405 aligned positives + 405 cross-id mismatches (810 pairs);
  * test_perturbed: 405 aligned positives + 405 perturbed negatives per type
    (1620 pairs; the same anchors as test_random, paired design).
  The test set spans two sampling waves: wave 1 (120 anchors) was also used for
  the earlier train/val split, wave 2 (285 anchors) is test-only.

Run: python scripts/c_train.py [--seeds 5] [--epochs 300]
"""

import argparse
import csv
import json
import sys
from pathlib import Path

import numpy as np
import torch
import torch.nn as nn
from sklearn.metrics import f1_score, roc_auc_score

ROOT = Path(__file__).resolve().parents[1]
VEC = ROOT / "B" / "vectors"
A2_VEC = ROOT / "A" / "vectors"
OUT = ROOT / "C"
RESULTS = OUT / "results"
MODELS = OUT / "models"

FEATURE_DIM = 4 * 768


def load_split(name):
    data = np.load(VEC / f"{name}.npz", allow_pickle=True)
    return {
        "informal": data["informal"].astype(np.float32),
        "formal": data["formal"].astype(np.float32),
        "y": data["y"].astype(np.int64),
        "types": data["types"].astype(str),
        "conditions": data["conditions"].astype(str),
        "pair_ids": data["pair_ids"].astype(str),
    }


def build_features(informal, formal):
    diff = np.abs(informal - formal)
    product = informal * formal
    return np.concatenate([informal, formal, diff, product], axis=1).astype(np.float32)


def standardize(train, others):
    mean = train.mean(axis=0, keepdims=True)
    std = train.std(axis=0, keepdims=True)
    std[std < 1e-6] = 1.0
    return ((train - mean) / std).astype(np.float32), [
        ((array - mean) / std).astype(np.float32) for array in others]


def cosine_threshold(y, cosines):
    """Threshold maximising accuracy on the validation split."""
    candidates = np.unique(np.quantile(cosines, np.linspace(0, 1, 201)))
    best = (0.0, 0.0)
    for threshold in candidates:
        accuracy = float(((cosines >= threshold).astype(int) == y).mean())
        if accuracy > best[1]:
            best = (float(threshold), accuracy)
    return best


def metrics(y, scores, threshold):
    predictions = (scores >= threshold).astype(int)
    return {
        "n": int(len(y)),
        "accuracy": round(float((predictions == y).mean()), 4),
        "precision": round(_precision(y, predictions), 4),
        "recall": round(_recall(y, predictions), 4),
        "macro_f1": round(float(f1_score(y, predictions, average="macro", zero_division=0)), 4),
        "auroc": round(float(roc_auc_score(y, scores)), 4),
    }


def _precision(y, predictions):
    true_positive = int(((predictions == 1) & (y == 1)).sum())
    predicted_positive = int((predictions == 1).sum())
    return true_positive / predicted_positive if predicted_positive else 0.0


def _recall(y, predictions):
    true_positive = int(((predictions == 1) & (y == 1)).sum())
    positives = int((y == 1).sum())
    return true_positive / positives if positives else 0.0


def bootstrap_gap(y_random, scores_random, y_pert, scores_pert,
                  threshold_random, threshold_pert, n_boot=1000, seed=0):
    rng = np.random.default_rng(seed)
    gaps = []
    for _ in range(n_boot):
        idx_r = rng.integers(0, len(y_random), len(y_random))
        idx_p = rng.integers(0, len(y_pert), len(y_pert))
        acc_r = ((scores_random[idx_r] >= threshold_random).astype(int) == y_random[idx_r]).mean()
        acc_p = ((scores_pert[idx_p] >= threshold_pert).astype(int) == y_pert[idx_p]).mean()
        gaps.append(acc_r - acc_p)
    return {
        "gap_mean": round(float(np.mean(gaps)), 4),
        "ci95": [round(float(np.quantile(gaps, 0.025)), 4),
                 round(float(np.quantile(gaps, 0.975)), 4)],
    }


class MLP(nn.Module):
    def __init__(self, input_dim, hidden, dropout):
        super().__init__()
        self.net = nn.Sequential(
            nn.Linear(input_dim, hidden),
            nn.ReLU(),
            nn.Dropout(dropout),
            nn.Linear(hidden, 1),
        )

    def forward(self, x):
        return self.net(x).squeeze(-1)


def train_mlp(x_train, y_train, x_val, y_val, seed, config, device):
    torch.manual_seed(seed)
    np.random.seed(seed)
    model = MLP(x_train.shape[1], config["hidden"], config["dropout"]).to(device)
    optimizer = torch.optim.AdamW(model.parameters(), lr=config["lr"],
                                  weight_decay=config["weight_decay"])
    loss_fn = nn.BCEWithLogitsLoss()
    x_train_t = torch.tensor(x_train, device=device)
    y_train_t = torch.tensor(y_train, dtype=torch.float32, device=device)
    x_val_t = torch.tensor(x_val, device=device)
    y_val_np = y_val

    best_auc = -1.0
    best_state = None
    best_epoch = 0
    patience = 0
    for epoch in range(1, config["epochs"] + 1):
        model.train()
        order = torch.randperm(len(x_train_t), device=device)
        for start in range(0, len(order), config["batch_size"]):
            batch = order[start:start + config["batch_size"]]
            optimizer.zero_grad()
            logits = model(x_train_t[batch])
            loss = loss_fn(logits, y_train_t[batch])
            loss.backward()
            optimizer.step()
        model.eval()
        with torch.inference_mode():
            val_logits = model(x_val_t).cpu().numpy()
        auc = float(roc_auc_score(y_val_np, val_logits))
        if auc > best_auc + 1e-4:
            best_auc = auc
            best_epoch = epoch
            best_state = {key: value.detach().clone()
                          for key, value in model.state_dict().items()}
            patience = 0
        else:
            patience += 1
            if patience >= config["patience"]:
                break
    model.load_state_dict(best_state)
    model.eval()
    return model, {"best_epoch": best_epoch, "best_val_auroc": round(best_auc, 4)}


def predict(model, x, device):
    model.eval()
    with torch.inference_mode():
        return model(torch.tensor(x, device=device)).cpu().numpy()


def main():
    parser = argparse.ArgumentParser(description="Stage C: baseline + MLP")
    parser.add_argument("--seeds", type=int, default=5)
    parser.add_argument("--epochs", type=int, default=300)
    parser.add_argument("--hidden", type=int, default=128)
    parser.add_argument("--dropout", type=float, default=0.5)
    parser.add_argument("--device", default="cpu")
    args = parser.parse_args()

    RESULTS.mkdir(parents=True, exist_ok=True)
    MODELS.mkdir(parents=True, exist_ok=True)
    device = torch.device(args.device)

    splits = {name: load_split(name) for name in
              ("train", "val", "test_random", "test_perturbed")}
    features = {name: build_features(split["informal"], split["formal"])
                for name, split in splits.items()}
    x_train, (x_val, x_test_random, x_test_pert) = standardize(
        features["train"], [features["val"], features["test_random"],
                            features["test_perturbed"]])
    y_train = splits["train"]["y"]
    y_val = splits["val"]["y"]
    y_random = splits["test_random"]["y"]
    y_pert = splits["test_perturbed"]["y"]
    pert_types = splits["test_perturbed"]["types"]

    # ---------------- cosine baseline ----------------
    def cosine(split):
        left = split["informal"] / np.clip(np.linalg.norm(split["informal"], axis=1, keepdims=True), 1e-9, None)
        right = split["formal"] / np.clip(np.linalg.norm(split["formal"], axis=1, keepdims=True), 1e-9, None)
        return np.sum(left * right, axis=1)

    cos_val = cosine(splits["val"])
    threshold_cos, val_acc_cos = cosine_threshold(y_val, cos_val)
    cos_results = {
        "threshold": threshold_cos,
        "val_accuracy": round(val_acc_cos, 4),
        "test_random": metrics(y_random, cosine(splits["test_random"]), threshold_cos),
        "test_perturbed": {},
    }
    cos_pert_scores = cosine(splits["test_perturbed"])
    cos_results["test_perturbed"]["overall"] = metrics(y_pert, cos_pert_scores, threshold_cos)
    for kind in sorted(set(pert_types)):
        mask = pert_types == kind
        cos_results["test_perturbed"][kind] = metrics(
            y_pert[mask], cos_pert_scores[mask], threshold_cos)

    # ---------------- MLP ----------------
    config = {
        "hidden": args.hidden,
        "dropout": args.dropout,
        "lr": 1e-3,
        "weight_decay": 1e-2,
        "batch_size": 32,
        "epochs": args.epochs,
        "patience": 40,
        "seeds": args.seeds,
        "input_dim": int(x_train.shape[1]),
        "device": str(device),
    }
    per_seed = []
    all_random_probs, all_pert_probs, all_val_probs = [], [], []
    for seed in range(args.seeds):
        model, info = train_mlp(x_train, y_train, x_val, y_val, seed, config, device)
        val_probs = predict(model, x_val, device)
        threshold, val_acc = cosine_threshold(y_val, val_probs)  # same threshold rule
        random_probs = predict(model, x_test_random, device)
        pert_probs = predict(model, x_test_pert, device)
        all_val_probs.append(val_probs)
        all_random_probs.append(random_probs)
        all_pert_probs.append(pert_probs)
        record = {
            "seed": seed,
            "info": info,
            "threshold": threshold,
            "val_accuracy": round(val_acc, 4),
            "test_random": metrics(y_random, random_probs, threshold),
            "test_perturbed": metrics(y_pert, pert_probs, threshold),
            "by_type": {},
        }
        for kind in sorted(set(pert_types)):
            mask = pert_types == kind
            record["by_type"][kind] = metrics(y_pert[mask], pert_probs[mask], threshold)
        record["gap"] = bootstrap_gap(y_random, random_probs, y_pert, pert_probs,
                                      threshold, threshold, seed=seed)
        per_seed.append(record)
        torch.save(model.state_dict(), MODELS / f"mlp_seed{seed}.pt")
        print(f"seed {seed}: val auc {info['best_val_auroc']:.3f} | "
              f"random acc {record['test_random']['accuracy']:.3f} | "
              f"pert acc {record['test_perturbed']['accuracy']:.3f} | "
              f"gap {record['gap']['gap_mean']:+.3f}")

    def aggregate(key):
        values = [record["test_random"][key] for record in per_seed]
        return {"mean": round(float(np.mean(values)), 4),
                "std": round(float(np.std(values)), 4)}

    aggregate_summary = {
        key: aggregate(key) for key in ("accuracy", "macro_f1", "precision",
                                        "recall", "auroc")
    }
    gap_values = [record["gap"]["gap_mean"] for record in per_seed]
    mlp_results = {
        "config": config,
        "per_seed": per_seed,
        "test_random": aggregate_summary,
        "test_perturbed": {
            key: {
                "mean": round(float(np.mean([record["test_perturbed"][key]
                                             for record in per_seed])), 4),
                "std": round(float(np.std([record["test_perturbed"][key]
                                           for record in per_seed])), 4),
            } for key in ("accuracy", "macro_f1", "precision", "recall", "auroc")
        },
        "by_type": {
            kind: {
                key: {
                    "mean": round(float(np.mean([record["by_type"][kind][key]
                                                 for record in per_seed])), 4),
                    "std": round(float(np.std([record["by_type"][kind][key]
                                               for record in per_seed])), 4),
                } for key in ("accuracy", "macro_f1", "auroc")
            } for kind in sorted(set(pert_types))
        },
        "gap": {
            "mean": round(float(np.mean(gap_values)), 4),
            "std": round(float(np.std(gap_values)), 4),
            "per_seed": [record["gap"] for record in per_seed],
        },
    }

    # save averaged predictions for Stage D error analysis
    np.save(RESULTS / "random_probs.npy", np.mean(all_random_probs, axis=0))
    np.save(RESULTS / "pert_probs.npy", np.mean(all_pert_probs, axis=0))
    np.save(RESULTS / "val_probs.npy", np.mean(all_val_probs, axis=0))
    with open(RESULTS / "test_rows.json", "w", encoding="utf-8") as handle:
        json.dump({
            "random": {"pair_id": splits["test_random"]["pair_ids"].tolist(),
                       "y": y_random.tolist()},
            "perturbed": {"pair_id": splits["test_perturbed"]["pair_ids"].tolist(),
                          "y": y_pert.tolist(),
                          "type": pert_types.tolist()},
        }, handle, ensure_ascii=False, indent=1)

    # ---------------- noisy-positive ablation ----------------
    noisy = {}
    try:
        with open(A2_VEC / "meta.json", encoding="utf-8") as handle:
            a2_meta = json.load(handle)
        pool_informal = np.load(A2_VEC / "informal.npy")
        pool_formal = np.load(A2_VEC / "formal.npy")
        n_pool = len(a2_meta["problem_ids"])
        rng = np.random.default_rng(0)
        pos_idx = rng.choice(n_pool, size=len(y_train), replace=False)
        neg_left = rng.integers(0, n_pool, size=len(y_train))
        neg_right = rng.integers(0, n_pool - 1, size=len(y_train))
        neg_right = np.where(neg_right >= neg_left, neg_right + 1, neg_right)
        x_noisy = np.concatenate([
            build_features(pool_informal[pos_idx], pool_formal[pos_idx]),
            build_features(pool_informal[neg_left], pool_formal[neg_right]),
        ], axis=0)
        y_noisy = np.concatenate([np.ones(len(pos_idx), dtype=np.int64),
                                  np.zeros(len(neg_left), dtype=np.int64)])
        scaler_mean = x_noisy.mean(axis=0, keepdims=True)
        scaler_std = x_noisy.std(axis=0, keepdims=True)
        scaler_std[scaler_std < 1e-6] = 1.0
        x_noisy = ((x_noisy - scaler_mean) / scaler_std).astype(np.float32)
        x_val_n = ((features["val"] - scaler_mean) / scaler_std).astype(np.float32)
        x_rand_n = ((features["test_random"] - scaler_mean) / scaler_std).astype(np.float32)
        x_pert_n = ((features["test_perturbed"] - scaler_mean) / scaler_std).astype(np.float32)
        noisy_seeds = []
        for seed in range(min(3, args.seeds)):
            model, info = train_mlp(x_noisy, y_noisy, x_val_n, y_val, seed, config, device)
            val_probs = predict(model, x_val_n, device)
            threshold, val_acc = cosine_threshold(y_val, val_probs)
            random_probs = predict(model, x_rand_n, device)
            pert_probs = predict(model, x_pert_n, device)
            noisy_seeds.append({
                "seed": seed,
                "test_random": metrics(y_random, random_probs, threshold),
                "test_perturbed": metrics(y_pert, pert_probs, threshold),
                "gap": bootstrap_gap(y_random, random_probs, y_pert, pert_probs,
                                     threshold, threshold, seed=seed),
            })
        noisy = {
            "n_positives": int(len(pos_idx)),
            "positive_aligned_rate_expected": 0.52,
            "per_seed": noisy_seeds,
            "test_random_accuracy_mean": round(float(np.mean(
                [item["test_random"]["accuracy"] for item in noisy_seeds])), 4),
            "test_perturbed_accuracy_mean": round(float(np.mean(
                [item["test_perturbed"]["accuracy"] for item in noisy_seeds])), 4),
            "gap_mean": round(float(np.mean([item["gap"]["gap_mean"] for item in noisy_seeds])), 4),
        }
        print(f"noisy positives: random {noisy['test_random_accuracy_mean']:.3f} | "
              f"pert {noisy['test_perturbed_accuracy_mean']:.3f} | "
              f"gap {noisy['gap_mean']:+.3f}")
    except Exception as exc:  # ablation should not kill the main result
        noisy = {"error": repr(exc)}
        print(f"WARNING: noisy ablation skipped: {exc}")

    payload = {
        "config": config,
        "data": {
            "train": int(len(y_train)),
            "val": int(len(y_val)),
            "test_random": int(len(y_random)),
            "test_perturbed": int(len(y_pert)),
        },
        "cosine": cos_results,
        "mlp": mlp_results,
        "noisy_positives": noisy,
    }
    with open(RESULTS / "c_results.json", "w", encoding="utf-8") as handle:
        json.dump(payload, handle, ensure_ascii=False, indent=1)

    print("\n== summary ==")
    print(f"cosine: random acc {cos_results['test_random']['accuracy']:.3f}, "
          f"pert acc {cos_results['test_perturbed']['overall']['accuracy']:.3f}")
    print(f"MLP   : random acc {mlp_results['test_random']['accuracy']['mean']:.3f}"
          f" +- {mlp_results['test_random']['accuracy']['std']:.3f}, "
          f"pert acc {mlp_results['test_perturbed']['accuracy']['mean']:.3f}"
          f" +- {mlp_results['test_perturbed']['accuracy']['std']:.3f}")
    print(f"gap   : {mlp_results['gap']['mean']:+.3f} "
          f"(per-seed std {mlp_results['gap']['std']:.3f})")
    for kind, item in mlp_results["by_type"].items():
        print(f"  {kind:<16} acc {item['accuracy']['mean']:.3f} "
              f"auroc {item['auroc']['mean']:.3f}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

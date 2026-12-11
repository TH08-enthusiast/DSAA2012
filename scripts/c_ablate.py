"""Stage-C ablations: learning curve and A1-augmented positives.

Everything runs on cached embeddings on CPU.

1. Learning curve: train on 25/50/75/100% of the 188 A2 aligned positives
   (same number of random negatives), 5 seeds, evaluate on the same test sets.
   If random accuracy rises with data while perturbed stays at chance, the gap
   is a representation issue rather than a data-size issue.

2. A1 augmentation: add the 78 human-audited aligned pairs from stage A1
   (cleaned with a2-clean-v1) to the training positives, and draw size-matched
   random negatives from the combined id pool. Evaluated as an ablation; the
   main numbers stay on the A2-only training set.

Run: python scripts/c_ablate.py
"""

import csv
import json
import sys
from pathlib import Path

import numpy as np
import torch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
sys.path.insert(0, str(ROOT / "src"))

import c_train  # noqa: E402
from c_train import (  # noqa: E402
    build_features, cosine_threshold, metrics, predict, train_mlp,
)

OUT = ROOT / "C" / "results"
VEC = ROOT / "C" / "vectors"
MODEL = "microsoft/unixcoder-base"
MAX_LENGTH = 320


def encode(texts, batch_size=16):
    from unixcoder import UniXcoder

    device = torch.device("cpu")
    model = UniXcoder(MODEL).to(device)
    model.eval()
    token_lists = model.tokenize(texts, mode="<encoder-only>", max_length=MAX_LENGTH)
    order = sorted(range(len(texts)), key=lambda i: len(token_lists[i]))
    out = np.zeros((len(texts), model.config.hidden_size), dtype=np.float32)
    pad = model.config.pad_token_id
    for start in range(0, len(order), batch_size):
        chunk = order[start:start + batch_size]
        width = max(len(token_lists[i]) for i in chunk)
        batch = [token_lists[i] + [pad] * (width - len(token_lists[i])) for i in chunk]
        ids = torch.tensor(batch, dtype=torch.long)
        with torch.inference_mode():
            _, sentence = model(ids)
        out[chunk] = sentence.cpu().numpy().astype(np.float32)
    return out


def a1_vectors():
    meta_path = VEC / "a1_meta.json"
    if meta_path.exists():
        with open(meta_path, encoding="utf-8") as handle:
            meta = json.load(handle)
        return (np.load(VEC / "a1_informal.npy"), np.load(VEC / "a1_formal.npy"),
                meta["problem_ids"])

    from lean_clean import clean_formal_statement

    with open(ROOT / "A" / "data" / "labels_200.csv", encoding="utf-8-sig", newline="") as handle:
        labels = {row["problem_id"]: row for row in csv.DictReader(handle)}
    with open(ROOT / "A" / "data" / "sample_cache.json", encoding="utf-8") as handle:
        raw = {row["problem_id"]: row for row in json.load(handle)["rows"]}
    ids = [pid for pid, row in labels.items() if row["usable_as_positive"] == "1"]
    informal = [raw[pid]["informal_statement"] for pid in ids]
    formal = [clean_formal_statement(raw[pid]["formal_statement"]) for pid in ids]
    VEC.mkdir(parents=True, exist_ok=True)
    np.save(VEC / "a1_informal.npy", encode(informal))
    np.save(VEC / "a1_formal.npy", encode(formal))
    with open(meta_path, "w", encoding="utf-8") as handle:
        json.dump({"problem_ids": ids, "n": len(ids), "model": MODEL,
                   "max_length": MAX_LENGTH}, handle, ensure_ascii=False, indent=1)
    return np.load(VEC / "a1_informal.npy"), np.load(VEC / "a1_formal.npy"), ids


def standardize(train, others):
    mean = train.mean(axis=0, keepdims=True)
    std = train.std(axis=0, keepdims=True)
    std[std < 1e-6] = 1.0
    return ((train - mean) / std).astype(np.float32), [
        ((array - mean) / std).astype(np.float32) for array in others]


def main():
    config = {
        "hidden": 128, "dropout": 0.5, "lr": 1e-3, "weight_decay": 1e-2,
        "batch_size": 32, "epochs": 300, "patience": 40, "seeds": 5,
        "input_dim": 3072,
    }
    device = torch.device("cpu")
    splits = {name: c_train.load_split(name) for name in
              ("train", "val", "test_random", "test_perturbed")}
    features = {name: build_features(split["informal"], split["formal"])
                for name, split in splits.items()}
    y_train = splits["train"]["y"]
    y_val, y_random = splits["val"]["y"], splits["test_random"]["y"]
    y_pert = splits["test_perturbed"]["y"]

    def run(x_train, y_train_, seeds=5):
        x_train_s, (x_val_s, x_rand_s, x_pert_s) = standardize(
            x_train, [features["val"], features["test_random"], features["test_perturbed"]])
        records = []
        for seed in range(seeds):
            model, _ = train_mlp(x_train_s, y_train_, x_val_s, y_val, seed, config, device)
            threshold, _ = cosine_threshold(y_val, predict(model, x_val_s, device))
            records.append({
                "random": metrics(y_random, predict(model, x_rand_s, device), threshold),
                "perturbed": metrics(y_pert, predict(model, x_pert_s, device), threshold),
            })
        random_acc = float(np.mean([r["random"]["accuracy"] for r in records]))
        pert_acc = float(np.mean([r["perturbed"]["accuracy"] for r in records]))
        return {
            "random_accuracy": round(random_acc, 4),
            "random_std": round(float(np.std([r["random"]["accuracy"] for r in records])), 4),
            "perturbed_accuracy": round(pert_acc, 4),
            "perturbed_std": round(float(np.std([r["perturbed"]["accuracy"] for r in records])), 4),
            "gap": round(random_acc - pert_acc, 4),
        }

    # ---------------- learning curve ----------------
    curve = []
    rng = np.random.default_rng(0)
    pos_idx = np.where(y_train == 1)[0]
    neg_idx = np.where(y_train == 0)[0]
    for fraction in (0.25, 0.5, 0.75, 1.0):
        n = int(round(fraction * len(pos_idx)))
        pos = rng.choice(pos_idx, size=n, replace=False)
        neg = rng.choice(neg_idx, size=n, replace=False)
        selected = np.concatenate([pos, neg])
        x_sub = features["train"][selected]
        y_sub = y_train[selected]
        result = run(x_sub, y_sub)
        curve.append({"fraction": fraction, "n_positives": n, **result})
        print(f"curve {fraction:.0%} (n={n}): random {result['random_accuracy']:.3f}, "
              f"pert {result['perturbed_accuracy']:.3f}, gap {result['gap']:+.3f}")

    # ---------------- A1 augmentation ----------------
    a1_informal, a1_formal, a1_ids = a1_vectors()
    a2_ids = set(json.load(open(ROOT / "A" / "vectors" / "meta.json",
                               encoding="utf-8"))["problem_ids"])
    overlap = [pid for pid in a1_ids if pid in a2_ids]
    keep = [i for i, pid in enumerate(a1_ids) if pid not in a2_ids]
    a1_informal = a1_informal[keep]
    a1_formal = a1_formal[keep]
    a1_features = build_features(a1_informal, a1_formal)
    main_pos = features["train"][pos_idx]
    x_pos = np.concatenate([main_pos, a1_features], axis=0)
    y_pos = np.ones(len(x_pos), dtype=np.int64)
    pool_informal = np.concatenate([features["train"][pos_idx, :768],
                                    a1_features[:, :768]], axis=0)
    pool_formal = np.concatenate([features["train"][pos_idx, 768:1536],
                                  a1_features[:, 768:1536]], axis=0)
    rng2 = np.random.default_rng(1)
    n_neg = len(x_pos)
    left = rng2.integers(0, len(pool_informal), size=n_neg)
    right = rng2.integers(0, len(pool_informal) - 1, size=n_neg)
    right = np.where(right >= left, right + 1, right)
    x_neg = build_features(pool_informal[left], pool_formal[right])
    x_aug = np.concatenate([x_pos, x_neg], axis=0)
    y_aug = np.concatenate([y_pos, np.zeros(n_neg, dtype=np.int64)])
    augmented = run(x_aug, y_aug)
    augmented.update({"n_positives": len(x_pos), "n_negative": n_neg,
                      "a1_used": len(keep), "a1_overlap_removed": len(overlap)})
    print(f"A1 augmented ({len(x_pos)} pos): random {augmented['random_accuracy']:.3f}, "
          f"pert {augmented['perturbed_accuracy']:.3f}, gap {augmented['gap']:+.3f}")

    payload = {"config": config, "learning_curve": curve,
               "a1_augmented": augmented}
    with open(OUT / "ablations.json", "w", encoding="utf-8") as handle:
        json.dump(payload, handle, ensure_ascii=False, indent=1)
    print(f"wrote {OUT / 'ablations.json'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

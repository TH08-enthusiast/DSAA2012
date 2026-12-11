"""Assemble per-pair embeddings for the Stage-B splits.

Each pair becomes two 768-d rows (informal vector, formal vector). Positives and
random mismatches reuse the A2 cache; perturbed negatives use the newly encoded
perturbed statements. Saving the raw pair vectors keeps Stage C free of text
handling and makes the data hand-off auditable.

Reads   B/data/train.csv, val.csv, test_random_final.csv, test_perturbed_final.csv
        A/vectors/{informal,formal}.npy + meta.json
        B/vectors/perturbed_formal.npy + perturbed_meta.json
Writes  B/vectors/{train,val,test_random,test_perturbed}.npz
        B/vectors/pairs_meta.json

Run: python scripts/b_vectors.py
"""

import csv
import hashlib
import json
import sys
from collections import Counter
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "B" / "data"
VEC = ROOT / "B" / "vectors"
A2_VEC = ROOT / "A" / "vectors"

SPLITS = {
    "train": DATA / "train.csv",
    "val": DATA / "val.csv",
    "test_random": DATA / "test_random_final.csv",
    "test_perturbed": DATA / "test_perturbed_final.csv",
}


def main():
    with open(A2_VEC / "meta.json", encoding="utf-8") as handle:
        a2_meta = json.load(handle)
    a2_ids = a2_meta["problem_ids"]
    index = {pid: i for i, pid in enumerate(a2_ids)}
    informal = np.load(A2_VEC / "informal.npy")
    formal = np.load(A2_VEC / "formal.npy")
    with open(VEC / "perturbed_meta.json", encoding="utf-8") as handle:
        pert_meta = json.load(handle)
    pert_ids = {pid: i for i, pid in enumerate(pert_meta["pair_ids"])}
    pert_formal = np.load(VEC / "perturbed_formal.npy")

    meta = {"splits": {}, "a2_pool_hash": a2_meta["pool_hash"],
            "perturbed_hash": pert_meta["text_hash"]}
    split_ids = {}
    for name, path in SPLITS.items():
        with open(path, encoding="utf-8-sig", newline="") as handle:
            rows = list(csv.DictReader(handle))
        n = len(rows)
        h_informal = np.zeros((n, informal.shape[1]), dtype=np.float32)
        h_formal = np.zeros((n, formal.shape[1]), dtype=np.float32)
        y = np.zeros((n,), dtype=np.int8)
        types = np.array([row["type"] for row in rows], dtype=object)
        conditions = np.array([row["condition"] for row in rows], dtype=object)
        pair_ids = np.array([row["pair_id"] for row in rows], dtype=object)

        for i, row in enumerate(rows):
            if row["informal_id"] not in index:
                raise KeyError(f"{name}: informal id {row['informal_id']} not in A2 cache")
            h_informal[i] = informal[index[row["informal_id"]]]
            if row["condition"] == "perturbed":
                if row["pair_id"] not in pert_ids:
                    raise KeyError(f"{name}: {row['pair_id']} not in perturbed cache")
                h_formal[i] = pert_formal[pert_ids[row["pair_id"]]]
            else:
                if row["formal_id"] not in index:
                    raise KeyError(f"{name}: formal id {row['formal_id']} not in A2 cache")
                h_formal[i] = formal[index[row["formal_id"]]]
            y[i] = int(row["label"])

        ids = {row["informal_id"] for row in rows}
        split_ids[name] = ids
        np.savez(
            VEC / f"{name}.npz",
            informal=h_informal,
            formal=h_formal,
            y=y,
            types=types,
            conditions=conditions,
            pair_ids=pair_ids,
        )
        meta["splits"][name] = {
            "n": n,
            "positives": int((y == 1).sum()),
            "negatives": int((y == 0).sum()),
            "conditions": dict(Counter(conditions.tolist())),
            "types": dict(Counter(types.tolist())),
            "source": str(path.relative_to(ROOT)),
            "source_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
        }
        print(f"{name}: {n} pairs ({meta['splits'][name]['positives']} pos / "
              f"{meta['splits'][name]['negatives']} neg)")

    overlaps = {}
    names = list(split_ids)
    for i, left in enumerate(names):
        for right in names[i + 1:]:
            overlaps[f"{left}__{right}"] = len(split_ids[left] & split_ids[right])
    meta["id_overlap"] = overlaps
    # test_random and test_perturbed deliberately share the same anchors (paired
    # design); every overlap involving train/val is a leak.
    leaks = {key: value for key, value in overlaps.items()
             if value and not set(key.split("__")) <= {"test_random", "test_perturbed"}}
    meta["leaks"] = leaks
    with open(VEC / "pairs_meta.json", "w", encoding="utf-8") as handle:
        json.dump(meta, handle, ensure_ascii=False, indent=1)

    bad = [key for key, value in meta["leaks"].items()]
    print(f"id overlaps: {overlaps}")
    print(f"leaks: {meta['leaks']}")
    print(f"wrote npz splits and pairs_meta.json under {VEC.relative_to(ROOT)}")
    return 0 if not bad else 1


if __name__ == "__main__":
    sys.exit(main())

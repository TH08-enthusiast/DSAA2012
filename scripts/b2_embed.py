"""Stage B (wave 2): extend the test-pair vectors to the canonical test sets.

The wave-1 half is copied verbatim from the archived wave-1 npz, so the original
120-anchor numbers stay reproducible from the canonical files; only the wave-2
texts go through the frozen encoder (UniXcoder, ``<encoder-only>``, mean
pooling, max_length 320 from ``A/A_config.json``).

Reads   B/data/test_random_final.csv, test_perturbed_final.csv   (canonical, both waves)
        B/vectors/_wave1/test_random.npz, test_perturbed.npz
        A/A_config.json
Writes  B/vectors/test_random.npz, test_perturbed.npz            (origin column)
        B/vectors/wave2_embed_meta.json

Run: python scripts/b2_embed.py [--force]
"""

import csv
import hashlib
import json
import shutil
import sys
import time
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

DATA = ROOT / "B" / "data"
VEC = ROOT / "B" / "vectors"
ARCHIVE = VEC / "_wave1"
CONFIG = ROOT / "A" / "A_config.json"
MODEL = "microsoft/unixcoder-base"
TOKEN_MODE = "<encoder-only>"


def read_csv(path):
    with open(path, encoding="utf-8-sig", newline="") as handle:
        return list(csv.DictReader(handle))


def archive_wave1_vectors():
    ARCHIVE.mkdir(parents=True, exist_ok=True)
    for name, expected in (("test_random.npz", 240), ("test_perturbed.npz", 480)):
        target = ARCHIVE / name
        if target.exists():
            continue
        source = VEC / name
        if not source.exists():
            raise SystemExit(f"neither {source} nor {target} exists")
        shutil.copy2(source, target)
        print(f"archived {name} -> {target.relative_to(ROOT)}")
        data = np.load(target, allow_pickle=True)
        if len(data["y"]) != expected:
            raise SystemExit(f"{name}: expected {expected} wave-1 rows, "
                             f"found {len(data['y'])}")


def encode(texts, max_length):
    from unixcoder import UniXcoder  # noqa: E402

    import torch

    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    model = UniXcoder(MODEL).to(device)
    model.eval()
    token_lists = model.tokenize(texts, mode=TOKEN_MODE, max_length=max_length)
    order = sorted(range(len(texts)), key=lambda i: len(token_lists[i]))
    vectors = np.zeros((len(texts), model.config.hidden_size), dtype=np.float32)
    pad_id = model.config.pad_token_id
    batch_size = 16
    started = time.time()
    for start in range(0, len(order), batch_size):
        chunk = order[start:start + batch_size]
        width = max(len(token_lists[i]) for i in chunk)
        batch = [token_lists[i] + [pad_id] * (width - len(token_lists[i])) for i in chunk]
        input_ids = torch.tensor(batch, dtype=torch.long, device=device)
        with torch.inference_mode():
            _, sentence = model(input_ids)
        vectors[chunk] = sentence.cpu().numpy().astype(np.float32)
        if (start // batch_size) % 20 == 0 or start + batch_size >= len(order):
            print(f"  {min(start + batch_size, len(texts))}/{len(texts)} "
                  f"({time.time() - started:.0f}s)", flush=True)
    return vectors, round(time.time() - started, 1)


def main():
    force = "--force" in sys.argv[1:]
    meta_path = VEC / "wave2_embed_meta.json"
    if meta_path.exists() and not force:
        print(f"ERROR: {meta_path} exists; pass --force", file=sys.stderr)
        return 1
    with open(CONFIG, encoding="utf-8") as handle:
        max_length = json.load(handle)["encoder"]["max_length"]

    rows = {name: read_csv(DATA / f"{name}.csv")
            for name in ("test_random_final", "test_perturbed_final")}
    archive_wave1_vectors()

    for name, items in rows.items():
        n_wave2 = sum(1 for row in items if row["origin"] == "wave2")
        print(f"{name}: {len(items)} canonical rows ({n_wave2} wave 2)")

    unique, index = [], {}

    def slot(text):
        if text not in index:
            index[text] = len(unique)
            unique.append(text)
        return index[text]

    for items in rows.values():
        for row in items:
            if row["origin"] != "wave2":
                continue
            slot(row["informal"])
            slot(row["formal"])
    print(f"unique wave-2 texts to encode: {len(unique)}")
    vectors, seconds = encode(unique, max_length)
    if not np.isfinite(vectors).all():
        print("ERROR: non-finite embeddings", file=sys.stderr)
        return 1

    def assemble(name, npz_name):
        items = rows[name]
        old = np.load(ARCHIVE / f"{npz_name}.npz", allow_pickle=True)
        n_old = len(old["y"])
        wave1_pair_ids = [row["pair_id"] for row in items[:n_old]]
        if wave1_pair_ids != list(old["pair_ids"].astype(str)):
            raise SystemExit(f"{name}: wave-1 row order does not match the archived npz")
        wave2 = items[n_old:]
        informal = np.stack([vectors[index[row["informal"]]] for row in wave2])
        formal = np.stack([vectors[index[row["formal"]]] for row in wave2])
        combined = {
            "informal": np.vstack([old["informal"].astype(np.float32), informal]),
            "formal": np.vstack([old["formal"].astype(np.float32), formal]),
            "y": np.concatenate([old["y"].astype(np.int8),
                                 np.array([int(row["label"]) for row in wave2],
                                          dtype=np.int8)]),
            "types": np.concatenate([old["types"].astype(object),
                                     np.array([row["type"] for row in wave2],
                                              dtype=object)]),
            "conditions": np.concatenate([old["conditions"].astype(object),
                                          np.array([row["condition"] for row in wave2],
                                                   dtype=object)]),
            "pair_ids": np.concatenate([old["pair_ids"].astype(object),
                                        np.array([row["pair_id"] for row in wave2],
                                                 dtype=object)]),
            "origin": np.concatenate([np.zeros(n_old, dtype=np.int8),
                                      np.ones(len(wave2), dtype=np.int8)]),
        }
        np.savez(VEC / f"{npz_name}.npz", **combined)
        print(f"{npz_name}.npz: {len(combined['y'])} pairs "
              f"({n_old} wave 1 + {len(wave2)} wave 2)")
        return n_old, len(wave2)

    old_random, new_random = assemble("test_random_final", "test_random")
    old_pert, new_pert = assemble("test_perturbed_final", "test_perturbed")

    meta = {
        "model": MODEL,
        "token_mode": TOKEN_MODE,
        "max_length": max_length,
        "dim": int(vectors.shape[1]),
        "dtype": "float32",
        "n_unique_wave2_texts": len(unique),
        "encoding_seconds": seconds,
        "text_hash": hashlib.sha256("\x1e".join(unique).encode("utf-8")).hexdigest(),
        "test_random": {"n": old_random + new_random, "wave1": old_random,
                        "wave2": new_random},
        "test_perturbed": {"n": old_pert + new_pert, "wave1": old_pert,
                           "wave2": new_pert},
        "note": "wave-1 rows are copied verbatim from B/vectors/_wave1; "
                "origin=1 marks wave-2 rows",
        "created": time.strftime("%Y-%m-%dT%H:%M:%S"),
    }
    json.dump(meta, open(meta_path, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print(f"wrote canonical npz + wave2_embed_meta.json (encoding {seconds}s)")
    return 0


if __name__ == "__main__":
    sys.exit(main())

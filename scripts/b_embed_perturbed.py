"""Encode the perturbed Lean statements from Stage B (they are new texts).

The anchor informal/formal vectors are reused from the A2 cache; only the
perturbed formal statements need a forward pass.

Reads   B/data/test_perturbed.csv
        A/A_config.json            (frozen max_length)
Writes  B/vectors/perturbed_formal.npy
        B/vectors/perturbed_meta.json  (pair_id order + hash)

Run: python scripts/b_embed_perturbed.py [--force]
"""

import csv
import hashlib
import json
import sys
import time
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

CSV_PATH = ROOT / "B" / "data" / "test_perturbed.csv"
CONFIG = ROOT / "A" / "A_config.json"
OUT = ROOT / "B" / "vectors"
MODEL = "microsoft/unixcoder-base"
TOKEN_MODE = "<encoder-only>"


def main():
    force = "--force" in sys.argv[1:]
    meta_path = OUT / "perturbed_meta.json"
    if meta_path.exists() and not force:
        print(f"ERROR: {meta_path} exists; pass --force", file=sys.stderr)
        return 1
    if not CSV_PATH.exists():
        print(f"ERROR: missing {CSV_PATH}; run scripts/b_build.py", file=sys.stderr)
        return 1

    with open(CONFIG, encoding="utf-8") as handle:
        max_length = json.load(handle)["encoder"]["max_length"]

    with open(CSV_PATH, encoding="utf-8-sig", newline="") as handle:
        rows = [row for row in csv.DictReader(handle) if row["condition"] == "perturbed"]
    if not rows:
        print("ERROR: no perturbed rows in csv", file=sys.stderr)
        return 1

    texts = [row["formal"] for row in rows]
    pair_ids = [row["pair_id"] for row in rows]
    digest = hashlib.sha256("\x1e".join(texts).encode("utf-8")).hexdigest()

    from unixcoder import UniXcoder  # noqa: E402

    import torch

    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    print(f"encoding {len(texts)} perturbed statements | max_length {max_length} | {device}")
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
        if (start // batch_size) % 5 == 0 or start + batch_size >= len(order):
            print(f"  {min(start + batch_size, len(texts))}/{len(texts)} "
                  f"({time.time() - started:.0f}s)", flush=True)

    if not np.isfinite(vectors).all():
        print("ERROR: non-finite embeddings", file=sys.stderr)
        return 1
    OUT.mkdir(parents=True, exist_ok=True)
    np.save(OUT / "perturbed_formal.npy", vectors)
    with open(meta_path, "w", encoding="utf-8") as handle:
        json.dump({
            "model": MODEL,
            "token_mode": TOKEN_MODE,
            "max_length": max_length,
            "n": len(texts),
            "dim": int(vectors.shape[1]),
            "dtype": "float32",
            "text_hash": digest,
            "pair_ids": pair_ids,
            "seconds": round(time.time() - started, 1),
            "created": time.strftime("%Y-%m-%dT%H:%M:%S"),
        }, handle, ensure_ascii=False, indent=1)
    print(f"wrote perturbed_formal.npy {vectors.shape} and perturbed_meta.json")
    return 0


if __name__ == "__main__":
    sys.exit(main())

"""Cache UniXcoder sentence embeddings for the cleaned A2 pool (stage A2 step 5).

Encoding is the dominant CPU cost, so it happens once and is reused by the
baseline and the MLP classifier.

Reads   A/data/pool_clean.json
        A/results/length_stats.json   (frozen max_length)
Writes  A/vectors/informal.npy       float32 [n, 768]
        A/vectors/formal.npy         float32 [n, 768]
        A/vectors/meta.json          config + text hash + ids
        A/results/embedding_sanity.json

The sanity panel is a signal check, not an experiment: cosine similarity of
true pairs vs random pairs, and top-1 retrieval of the correct formal statement
among the whole pool. If true pairs do not separate at all, the frozen encoder
or the cleaning has a problem.

Run: python scripts/a2_embed.py [--limit 8] [--force]
"""

import argparse
import hashlib
import json
import sys
import time
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

POOL = ROOT / "A" / "data" / "pool_clean.json"
LENGTH_STATS = ROOT / "A" / "results" / "length_stats.json"
VECTOR_DIR = ROOT / "A" / "vectors"
META = VECTOR_DIR / "meta.json"
SANITY = ROOT / "A" / "results" / "embedding_sanity.json"

MODEL = "microsoft/unixcoder-base"
TOKEN_MODE = "<encoder-only>"


def pool_hash(rows):
    digest = hashlib.sha256()
    for row in rows:
        digest.update(row["problem_id"].encode("utf-8"))
        digest.update(b"\x1f")
        digest.update(row["informal_statement"].encode("utf-8"))
        digest.update(b"\x1f")
        digest.update(row["formal_statement_clean"].encode("utf-8"))
        digest.update(b"\x1e")
    return digest.hexdigest()


def encode(model, texts, max_length, batch_size, device):
    import torch

    token_lists = model.tokenize(texts, mode=TOKEN_MODE, max_length=max_length)
    order = sorted(range(len(texts)), key=lambda i: len(token_lists[i]))
    out = np.zeros((len(texts), model.config.hidden_size), dtype=np.float32)
    pad_id = model.config.pad_token_id

    started = time.time()
    for start in range(0, len(order), batch_size):
        chunk = order[start:start + batch_size]
        width = max(len(token_lists[i]) for i in chunk)
        batch = [token_lists[i] + [pad_id] * (width - len(token_lists[i])) for i in chunk]
        input_ids = torch.tensor(batch, dtype=torch.long, device=device)
        with torch.inference_mode():
            _, sentence = model(input_ids)
        out[chunk] = sentence.cpu().numpy().astype(np.float32)
        done = min(start + batch_size, len(order))
        if (start // batch_size) % 10 == 0 or done == len(order):
            elapsed = time.time() - started
            print(f"  encoded {done}/{len(texts)}  ({elapsed:.0f}s)", flush=True)
    return out, time.time() - started


def sanity(informal, formal):
    def normalized(array):
        norms = np.linalg.norm(array, axis=1, keepdims=True)
        return array / np.clip(norms, 1e-12, None)

    inf_n, form_n = normalized(informal), normalized(formal)
    pair_cos = np.sum(inf_n * form_n, axis=1)
    similarity = inf_n @ form_n.T
    top1 = float((similarity.argmax(axis=1) == np.arange(len(informal))).mean())

    rng = np.random.default_rng(0)
    n = len(informal)
    left = rng.integers(0, n, size=2000)
    right = rng.integers(0, n - 1, size=2000)
    right = np.where(right >= left, right + 1, right)
    random_cos = np.sum(inf_n[left] * form_n[right], axis=1)

    return {
        "true_pair_cosine": {
            "mean": round(float(pair_cos.mean()), 4),
            "std": round(float(pair_cos.std()), 4),
            "min": round(float(pair_cos.min()), 4),
            "p10": round(float(np.quantile(pair_cos, 0.10)), 4),
            "p90": round(float(np.quantile(pair_cos, 0.90)), 4),
            "max": round(float(pair_cos.max()), 4),
        },
        "random_pair_cosine": {
            "mean": round(float(random_cos.mean()), 4),
            "std": round(float(random_cos.std()), 4),
        },
        "margin_mean": round(float(pair_cos.mean() - random_cos.mean()), 4),
        "top1_retrieval": top1,
        "n": n,
        "note": "signal check only; the baseline experiment is Stage C",
    }


def main():
    parser = argparse.ArgumentParser(description="Cache UniXcoder embeddings for the A2 pool")
    parser.add_argument("--max-length", type=int, default=None,
                        help="Override the frozen max_length (default: from length_stats.json)")
    parser.add_argument("--batch-size", type=int, default=16)
    parser.add_argument("--limit", type=int, default=None, help="Smoke test: first N rows only")
    parser.add_argument("--force", action="store_true", help="Overwrite existing vectors")
    args = parser.parse_args()

    if META.exists() and not args.force:
        print(f"ERROR: {META} exists; pass --force to re-encode", file=sys.stderr)
        return 1

    with open(POOL, encoding="utf-8") as handle:
        rows = json.load(handle)["rows"]
    if args.limit:
        rows = rows[:args.limit]

    with open(LENGTH_STATS, encoding="utf-8") as handle:
        length_stats = json.load(handle)
    max_length = args.max_length or length_stats["chosen_max_length"]
    if max_length >= 1024:
        parser.error("max_length must be < 1024 for UniXcoder")

    print(f"rows: {len(rows)} | max_length: {max_length} | model: {MODEL}")
    from unixcoder import UniXcoder  # noqa: E402  (heavy import after arg parsing)

    import torch

    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    print(f"device: {device}")
    started = time.time()
    model = UniXcoder(MODEL).to(device)
    model.eval()
    print(f"model loaded in {time.time() - started:.1f}s")

    informal, informal_seconds = encode(
        model, [row["informal_statement"] for row in rows], max_length,
        args.batch_size, device)
    formal, formal_seconds = encode(
        model, [row["formal_statement_clean"] for row in rows], max_length,
        args.batch_size, device)

    if not (np.isfinite(informal).all() and np.isfinite(formal).all()):
        print("ERROR: non-finite embeddings", file=sys.stderr)
        return 1
    if not np.all(np.linalg.norm(informal, axis=1) > 1e-6):
        print("ERROR: zero-norm informal embedding", file=sys.stderr)
        return 1

    VECTOR_DIR.mkdir(parents=True, exist_ok=True)
    np.save(VECTOR_DIR / "informal.npy", informal)
    np.save(VECTOR_DIR / "formal.npy", formal)

    metrics = sanity(informal, formal)
    meta = {
        "model": MODEL,
        "token_mode": TOKEN_MODE,
        "max_length": max_length,
        "cleaning_version": json.load(open(POOL, encoding="utf-8"))["meta"]["cleaning_version"],
        "pool": str(POOL.relative_to(ROOT)),
        "n": len(rows),
        "dim": int(informal.shape[1]),
        "dtype": "float32",
        "pool_hash": pool_hash(rows),
        "problem_ids": [row["problem_id"] for row in rows],
        "seconds": round(informal_seconds + formal_seconds, 1),
        "created": time.strftime("%Y-%m-%dT%H:%M:%S"),
        "sanity": metrics,
    }
    with open(META, "w", encoding="utf-8") as handle:
        json.dump(meta, handle, ensure_ascii=False, indent=1)
    with open(SANITY, "w", encoding="utf-8") as handle:
        json.dump(metrics, handle, ensure_ascii=False, indent=1)

    true_cos = metrics["true_pair_cosine"]
    random_cos = metrics["random_pair_cosine"]
    print(f"\ntrue pairs : cos {true_cos['mean']:.3f} +- {true_cos['std']:.3f} "
          f"[{true_cos['min']:.3f}, {true_cos['max']:.3f}]")
    print(f"random pairs: cos {random_cos['mean']:.3f} +- {random_cos['std']:.3f}")
    print(f"margin {metrics['margin_mean']:+.3f} | top-1 retrieval {metrics['top1_retrieval']:.1%}")
    print(f"wrote informal.npy/formal.npy {informal.shape}, meta.json, embedding_sanity.json")
    return 0


if __name__ == "__main__":
    sys.exit(main())

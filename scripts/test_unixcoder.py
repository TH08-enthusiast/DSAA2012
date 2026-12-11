"""Quick smoke test for UniXcoder text encoding.

Run from the project root:
    python scripts/test_unixcoder.py
    python scripts/test_unixcoder.py --model microsoft/unixcoder-base --max-length 256
    python scripts/test_unixcoder.py --model C:/path/to/local/unixcoder-base --local-files-only

The first run may download the pretrained checkpoint from Hugging Face.
Model code lives in src/unixcoder.py and is imported via sys.path.
"""

import argparse
import os
import sys
import time
from pathlib import Path

import torch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))


def main():
    parser = argparse.ArgumentParser(description="Smoke-test UniXcoder embeddings")
    parser.add_argument("--model", default="microsoft/unixcoder-base",
                        help="Hugging Face model ID or local checkpoint directory")
    parser.add_argument("--max-length", type=int, default=256,
                        help="Maximum token sequence length (must be < 1024)")
    parser.add_argument("--local-files-only", action="store_true",
                        help="Do not attempt to download missing model files")
    args = parser.parse_args()

    if not 8 <= args.max_length < 1024:
        parser.error("--max-length must be between 8 and 1023")

    print(f"PyTorch: {torch.__version__}")
    print(f"CUDA available: {torch.cuda.is_available()}")
    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    if device.type == "cuda":
        print(f"GPU: {torch.cuda.get_device_name(0)}")
    print(f"Device: {device}")
    print(f"Loading model: {args.model}")
    print("Note: unixcoder.py is the model code; pretrained weights/tokenizer are also needed.")

    if args.local_files_only:
        os.environ["HF_HUB_OFFLINE"] = "1"
        os.environ["TRANSFORMERS_OFFLINE"] = "1"

    # Import after setting offline mode so Hugging Face honors the option.
    from unixcoder import UniXcoder

    start = time.perf_counter()
    model = UniXcoder(args.model).to(device)
    model.eval()
    load_seconds = time.perf_counter() - start
    print(f"Model loaded in {load_seconds:.1f}s")

    # One natural-language theorem and one Lean-like expression are sufficient
    # to check tokenizer/model execution. This is a smoke test, not an accuracy test.
    texts = [
        "For every natural number n, n + 0 = n.",
        "theorem add_zero_right (n : Nat) : n + 0 = n := by simp",
    ]

    start = time.perf_counter()
    token_ids = model.tokenize(
        texts,
        mode="<encoder-only>",
        max_length=args.max_length,
        padding=True,
    )
    input_ids = torch.tensor(token_ids, dtype=torch.long, device=device)

    with torch.inference_mode():
        token_embeddings, sentence_embeddings = model(input_ids)

    if device.type == "cuda":
        torch.cuda.synchronize()
    encode_seconds = time.perf_counter() - start

    print(f"Input tensor shape: {tuple(input_ids.shape)}")
    print(f"Token embeddings shape: {tuple(token_embeddings.shape)}")
    print(f"Sentence embeddings shape: {tuple(sentence_embeddings.shape)}")
    print(f"Embedding dtype: {sentence_embeddings.dtype}")
    print(f"Encoding time for {len(texts)} texts: {encode_seconds:.3f}s")

    finite = torch.isfinite(sentence_embeddings).all().item()
    norms = sentence_embeddings.norm(dim=1)
    normalized = torch.nn.functional.normalize(sentence_embeddings, dim=1)
    cosine = torch.sum(normalized[0] * normalized[1]).item()
    print(f"All embedding values finite: {finite}")
    print(f"Embedding L2 norms: {[round(x, 4) for x in norms.cpu().tolist()]}")
    print(f"Cosine similarity of this example pair: {cosine:.4f}")

    if not finite or sentence_embeddings.shape[0] != len(texts):
        raise RuntimeError("Encoding smoke test failed: invalid embeddings")

    print("\nPASS: UniXcoder loaded and produced sentence embeddings.")
    print("The cosine similarity above is only a pipeline check, not evidence of semantic alignment.")


if __name__ == "__main__":
    main()

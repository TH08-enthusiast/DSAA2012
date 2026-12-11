"""Token-length statistics for the cleaned A2 pool (UniXcoder tokenizer).

Reads   A/data/pool_clean.json
Writes  A/data/token_lengths.csv
        A/results/length_stats.json

UniXcoder's `<encoder-only>` mode reserves 4 slots (CLS, mode token, SEP, SEP),
so a text with T content tokens is truncated at max_length L iff T > L - 4.

The frozen decision rule picks the smallest candidate length with a pair
truncation rate (either side truncated) of exactly zero. If no candidate
meets that, 512 is chosen and the residual rate is reported -- statements must
not be silently cut, because a truncated Lean statement can lose its
conclusion and look misaligned for the wrong reason.

Run: python scripts/a2_lengths.py
"""

import csv
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
POOL = ROOT / "A" / "data" / "pool_clean.json"
CSV_PATH = ROOT / "A" / "data" / "token_lengths.csv"
STATS_PATH = ROOT / "A" / "results" / "length_stats.json"

MODEL = "microsoft/unixcoder-base"
SPECIAL_TOKENS = 4
CANDIDATES = [128, 192, 256, 320, 384, 512]
# Zero truncation is required: a cut Lean statement may lose its conclusion and
# then looks misaligned for a reason unrelated to the research question.
MAX_TRUNCATION = 0.0


def quantiles(values, points=(0.5, 0.9, 0.95, 0.99, 1.0)):
    ordered = sorted(values)
    out = {}
    for point in points:
        index = min(len(ordered) - 1, max(0, int(round(point * len(ordered))) - 1))
        out[f"p{int(point * 100)}"] = ordered[index]
    out["mean"] = round(sum(ordered) / len(ordered), 1)
    return out


def main():
    if not POOL.exists():
        print(f"ERROR: missing {POOL}; run scripts/a2_clean.py first", file=sys.stderr)
        return 1
    with open(POOL, encoding="utf-8") as handle:
        rows = json.load(handle)["rows"]

    from transformers import RobertaTokenizer

    try:
        tokenizer = RobertaTokenizer.from_pretrained(MODEL, local_files_only=True)
    except OSError:
        print("model files not cached; downloading through the configured proxy")
        tokenizer = RobertaTokenizer.from_pretrained(MODEL)

    lengths = []
    for row in rows:
        informal_tokens = len(tokenizer.tokenize(row["informal_statement"]))
        formal_tokens = len(tokenizer.tokenize(row["formal_statement_clean"]))
        lengths.append({
            "problem_id": row["problem_id"],
            "informal_chars": row["informal_chars"],
            "formal_chars_clean": row["formal_chars_clean"],
            "informal_tokens": informal_tokens,
            "formal_tokens": formal_tokens,
        })

    with open(CSV_PATH, "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(lengths[0].keys()))
        writer.writeheader()
        writer.writerows(lengths)

    informal = [item["informal_tokens"] for item in lengths]
    formal = [item["formal_tokens"] for item in lengths]
    either = [max(a, b) for a, b in zip(informal, formal)]

    truncation = {}
    for max_length in CANDIDATES:
        limit = max_length - SPECIAL_TOKENS
        informal_rate = sum(tokens > limit for tokens in informal) / len(informal)
        formal_rate = sum(tokens > limit for tokens in formal) / len(formal)
        pair_rate = sum(tokens > limit for tokens in either) / len(either)
        truncation[str(max_length)] = {
            "informal": round(informal_rate, 4),
            "formal": round(formal_rate, 4),
            "pair_either_side": round(pair_rate, 4),
        }

    chosen = next((length for length in CANDIDATES
                   if truncation[str(length)]["pair_either_side"] <= MAX_TRUNCATION),
                  CANDIDATES[-1])

    stats = {
        "model": MODEL,
        "pool": str(POOL.relative_to(ROOT)),
        "n_rows": len(lengths),
        "special_tokens": SPECIAL_TOKENS,
        "informal_tokens": quantiles(informal),
        "formal_tokens": quantiles(formal),
        "pair_max_tokens": quantiles(either),
        "truncation_rates": truncation,
        "rule": "smallest candidate with pair_either_side == 0",
        "max_truncation_allowed": MAX_TRUNCATION,
        "chosen_max_length": chosen,
        "chosen_pair_truncation": truncation[str(chosen)]["pair_either_side"],
        "note": "token counts exclude the 4 UniXcoder special tokens",
    }
    with open(STATS_PATH, "w", encoding="utf-8") as handle:
        json.dump(stats, handle, ensure_ascii=False, indent=1)

    print(f"pool: {len(lengths)} rows | tokenizer: {MODEL}")
    print(f"{'side':<10}{'mean':>8}{'p50':>7}{'p90':>7}{'p95':>7}{'p99':>7}{'max':>7}")
    for name, values in (("informal", stats["informal_tokens"]),
                         ("formal", stats["formal_tokens"]),
                         ("pair max", stats["pair_max_tokens"])):
        print(f"{name:<10}{values['mean']:>8.1f}{values['p50']:>7}{values['p90']:>7}"
              f"{values['p95']:>7}{values['p99']:>7}{values['p100']:>7}")

    print("\ntruncation rate (pair = either side truncated):")
    print(f"{'max_len':>8}{'informal':>10}{'formal':>9}{'pair':>9}")
    for max_length in CANDIDATES:
        item = truncation[str(max_length)]
        marker = "  <- chosen" if max_length == chosen else ""
        print(f"{max_length:>8}{item['informal']:>10.2%}{item['formal']:>9.2%}"
              f"{item['pair_either_side']:>9.2%}{marker}")

    print(f"\nchosen max_length = {chosen} "
          f"(pair truncation {truncation[str(chosen)]['pair_either_side']:.2%})")
    print(f"wrote {CSV_PATH.name}, {STATS_PATH.name}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

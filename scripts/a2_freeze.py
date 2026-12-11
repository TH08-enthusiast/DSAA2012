"""Freeze the A2 configuration into one auditable file.

Reads the artifacts produced by a2_fetch / a2_sample / a2_clean / a2_lengths /
a2_purity_build / a2_embed and writes A/A_config.json. Re-running after any
upstream change rebuilds the config, so the frozen values cannot drift from
the data.

Run: python scripts/a2_freeze.py
"""

import json
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
A2 = ROOT / "A"
RAW = A2 / "data" / "raw" / "manifest.json"
CANDIDATES = A2 / "data" / "candidates_raw.json"
CLEAN = A2 / "results" / "clean_stats.json"
LENGTHS = A2 / "results" / "length_stats.json"
PURITY = A2 / "results" / "purity_stats.json"
VECTORS = A2 / "vectors" / "meta.json"
OUT = A2 / "A_config.json"


def load(path):
    with open(path, encoding="utf-8") as handle:
        return json.load(handle)


def main():
    for path in (RAW, CANDIDATES, CLEAN, LENGTHS, PURITY, VECTORS):
        if not path.exists():
            print(f"ERROR: missing {path}", file=sys.stderr)
            return 1

    manifest = load(RAW)
    candidates = load(CANDIDATES)
    clean = load(CLEAN)
    lengths = load(LENGTHS)
    purity = load(PURITY)
    vectors = load(VECTORS)

    sampling = candidates["meta"]
    config = {
        "stage": "A2",
        "status": "complete",
        "frozen_at": time.strftime("%Y-%m-%dT%H:%M:%S"),
        "dataset": {
            "id": sampling["dataset"],
            "split": sampling["split"],
            "revision_sha": "79fc4fbe87b4c694a941bc63ad92dc38d39d41db",
            "rows_total": sampling["counts"]["rows_scanned"],
            "shards": {
                name: {"bytes": info["bytes"], "sha256_etag": info["etag"]}
                for name, info in manifest["shards"].items()
            },
        },
        "sampling": {
            "strategy": sampling["strategy"],
            "method": "uniform reservoir over the full train split (no shuffle window)",
            "seed": sampling["seed"],
            "pool_size": sampling["pool_size"],
            "filters": sampling["filters"],
            "counts": sampling["counts"],
            "estimated_filtered_population": sampling["est_final_population"],
        },
        "cleaning": {
            "version": clean["cleaning_version"],
            "rules": [
                "remove --, /- -/ (nested), /-- -/ comments with a string-aware state machine",
                "drop import/open/open_locale/set_option and namespace/section/end lines",
                "keep def/abbrev/instance/variable/... support declarations",
                "replace theorem/lemma/example proofs with ':=' by sorry",
                "collapse trailing spaces and blank-line runs",
            ],
            "qa": {
                "rows": clean["n_rows"],
                "empty_after_clean": clean["n_empty_after_clean"],
                "no_theorem": clean["n_no_theorem"],
                "echo_ge80_before": clean["n_echo_raw_ge80"],
                "echo_ge80_after": clean["n_echo_clean_ge80"],
                "rows_with_comments_removed": clean["n_rows_with_comments_removed"],
                "comment_chars_removed": clean["comment_chars_removed_total"],
                "mean_chars_raw": clean["mean_chars_raw"],
                "mean_chars_clean": clean["mean_chars_clean"],
                "warnings": clean["n_with_warnings"],
            },
        },
        "encoder": {
            "model": lengths["model"],
            "token_mode": vectors["token_mode"],
            "max_length": lengths["chosen_max_length"],
            "max_length_rule": lengths["rule"],
            "pair_truncation_rate": lengths["chosen_pair_truncation"],
            "pooling": "mean over non-pad tokens",
            "dim": vectors["dim"],
            "dtype": vectors["dtype"],
            "informal_tokens": lengths["informal_tokens"],
            "formal_tokens": lengths["formal_tokens"],
        },
        "purity": {
            "n": purity["n"],
            "seed": load(A2 / "annotations" / "purity_50_verdicts.json")["meta"]["seed"],
            "counts": purity["counts"],
            "aligned_rate": purity["aligned_rate"],
            "aligned_wilson_95": purity["aligned_wilson_95"],
            "strict_error_rate": purity["strict_error_rate"],
            "lenient_error_rate": purity["lenient_error_rate"],
            "expected_a1_subgroup": purity["expected_rate_a1_subgroup"],
            "acceptance": purity["acceptance"],
            "reviewer": purity["reviewer"],
        },
        "vectors": {
            "informal": "A/vectors/informal.npy",
            "formal": "A/vectors/formal.npy",
            "pool_hash": vectors["pool_hash"],
            "n": vectors["n"],
            "seconds": vectors["seconds"],
            "sanity": vectors["sanity"],
        },
        "decisions": [
            "sample the whole train split instead of A1's first-10k-row window",
            "freeze cleaning as a2-clean-v1 (state machine, defs kept, proofs to ':=' by sorry)",
            "max_length 320 (zero truncation; 256 would truncate 1.0% of formal statements)",
            "accept Strategy C: purity 50% (95% CI 36.6-63.4) vs 52% predicted, above the 40% fail line",
            "cache sentence embeddings once (float32, 700x768) for Stage C",
        ],
        "open": [
            "human spot-check of the 25 purity errors before the report",
            "decide whether A1's 78 audited positives join the Stage-B training pool",
            "the option-marker regex misses 'A)' style multiple choice (seen once in the purity sample)",
        ],
    }
    with open(OUT, "w", encoding="utf-8") as handle:
        json.dump(config, handle, ensure_ascii=False, indent=1)
    print(f"wrote {OUT.relative_to(ROOT)}")
    print(f"  pool {config['sampling']['pool_size']}, max_length "
          f"{config['encoder']['max_length']}, purity "
          f"{config['purity']['aligned_rate']:.0%}, truncation "
          f"{config['encoder']['pair_truncation_rate']:.1%}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

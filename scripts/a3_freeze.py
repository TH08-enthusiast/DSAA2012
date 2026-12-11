"""Add the second sampling wave to the frozen Stage-A configuration.

``a2_freeze.py`` froze the wave-1 pool (700 rows, seed 43). The experiments use
a second, disjoint pool of the same size (wave 2) to enlarge the test set, so
the sampling/cleaning record for that wave belongs in the same file.

Merges a ``wave2`` block into ``A/A_config.json`` (idempotent).

Run: python scripts/a3_freeze.py
"""

import json
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
A = ROOT / "A"
CONFIG = A / "A_config.json"


def load(path):
    with open(path, encoding="utf-8") as handle:
        return json.load(handle)


def main():
    config = load(CONFIG)
    sampling = load(A / "data" / "candidates_raw_wave2.json")["meta"]
    clean = load(A / "results" / "clean_stats_wave2.json")
    labels = load(A / "results" / "label_stats_1400.json")

    config["wave2"] = {
        "purpose": "second sampling wave; used only to enlarge the test set",
        "frozen_at": time.strftime("%Y-%m-%dT%H:%M:%S"),
        "sampling": {
            "strategy": sampling["strategy"],
            "method": "uniform reservoir over the full train split, identical to wave 1",
            "seed": sampling["seed"],
            "pool_size": sampling["pool_size"],
            "excluded": sampling["filters"]["excluded_ids"],
            "counts": sampling["counts"],
            "scan_seconds": sampling["scan_seconds"],
        },
        "cleaning": {
            "version": clean["cleaning_version"],
            "rows": clean["n_rows"],
            "empty_after_clean": clean["n_empty_after_clean"],
            "no_theorem": clean["n_no_theorem"],
            "echo_ge80_before": clean["n_echo_raw_ge80"],
            "echo_ge80_after": clean["n_echo_clean_ge80"],
            "warnings": clean["n_warnings_total"],
            "mean_chars_clean": clean["mean_chars_clean"],
        },
        "labels": {
            "file": "A/data/labels_wave2.csv",
            "counts": labels["by_wave"]["wave2"]["counts"],
            "aligned_rate": labels["by_wave"]["wave2"]["aligned_rate"],
            "calibration": labels["calibration"]["wave2"],
            "human_spot_check": labels["human_spot_check_wave2"],
        },
        "combined": {
            "file": "A/data/labels_1400.csv",
            "n": labels["n"],
            "counts": labels["counts"],
            "aligned_rate": labels["aligned_rate"],
        },
    }
    with open(CONFIG, "w", encoding="utf-8") as handle:
        json.dump(config, handle, ensure_ascii=False, indent=1)
    print(f"wrote {CONFIG.relative_to(ROOT)} (wave 2: {sampling['pool_size']} rows, "
          f"aligned {labels['by_wave']['wave2']['aligned_rate']:.1%}; "
          f"combined {labels['n']} rows, aligned {labels['aligned_rate']:.1%})")
    return 0


if __name__ == "__main__":
    sys.exit(main())

"""Freeze the Stage-C configuration and headline results into C/C_config.json.

Run: python scripts/c_freeze.py
"""

import json
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RESULTS = ROOT / "C" / "results" / "c_results.json"
OUT = ROOT / "C" / "C_config.json"


def main():
    with open(RESULTS, encoding="utf-8") as handle:
        results = json.load(handle)

    config = {
        "stage": "C",
        "status": "complete",
        "frozen_at": time.strftime("%Y-%m-%dT%H:%M:%S"),
        "features": {
            "definition": "z = [h_I ; h_L ; |h_I - h_L| ; h_I * h_L]",
            "dim": 4 * 768,
            "standardization": "train mean/std, applied to val/test",
        },
        "baseline": {
            "model": "cosine(h_I, h_L), threshold tuned on val accuracy",
            "threshold": results["cosine"]["threshold"],
            "test_random": results["cosine"]["test_random"],
            "test_perturbed": results["cosine"]["test_perturbed"],
        },
        "mlp": {
            "architecture": "3072 -> hidden -> ReLU -> dropout -> 1",
            "hyperparameters": {key: value for key, value in results["config"].items()},
            "test_random": results["mlp"]["test_random"],
            "test_perturbed": results["mlp"]["test_perturbed"],
            "by_type": results["mlp"]["by_type"],
            "gap": results["mlp"]["gap"],
        },
        "noisy_positives_ablation": results["noisy_positives"],
        "ablations": json.load(open(RESULTS.parent / "ablations.json",
                                    encoding="utf-8")),
        "decisions": [
            "thresholds are chosen on the validation split only",
            "five seeds for the MLP; metrics reported as mean +- std",
            "early stopping on val AUROC, patience 40",
        ],
        "open": [
            "test anchors are AI-labelled (hidden human calibration: 92% exact / 94% binary "
            "on wave 1, 84% / 88% on wave 2; a 40-item author spot-check on wave 2 passed)",
            "the MLP is a small model on purpose (CPU-only, 188 training positives from "
            "wave 1; wave-2 rows are test-only by design)",
        ],
    }
    with open(OUT, "w", encoding="utf-8") as handle:
        json.dump(config, handle, ensure_ascii=False, indent=1)
    print(f"wrote {OUT.relative_to(ROOT)}")
    print(f"  MLP random acc {results['mlp']['test_random']['accuracy']['mean']:.3f}, "
          f"perturbed {results['mlp']['test_perturbed']['accuracy']['mean']:.3f}, "
          f"gap {results['mlp']['gap']['mean']:.3f}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

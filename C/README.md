# C — Baseline + main model

Status: **complete** (first version 2026-12-05, re-evaluated 2026-12-11 on the enlarged 405-anchor test set).
See [C_config.json](C_config.json) for the configuration and [results/c_results.json](results/c_results.json) for the results.

## Setup

- Input: paired sentence embeddings from A/B; features `z = [h_I ; h_L ; |h_I − h_L| ; h_I ⊙ h_L]` (3072-d), standardized by train mean/variance.
- Baseline: `cos(h_I, h_L)` + threshold selected on val (no training).
- Main model: MLP `3072 → 128 → ReLU → Dropout(0.5) → 1`, BCEWithLogits, AdamW (lr 1e-3, weight decay 1e-2), batch 32, at most 300 epochs, early stopping on val AUROC (patience 40), 5 seeds.
- Threshold: maximize accuracy on val; the test set takes part in no selection.
- Train/validation come only from the first wave (188 / 47 positives); the second wave is used only for testing, so the test set is out-of-sample by construction.

## Results (5 seeds, mean ± std; test set 405 anchors / 810 random pairs / 1,620 perturbed pairs)

| Condition | Accuracy | Macro-F1 | Precision | Recall | AUROC |
|---|---|---|---|---|---|
| MLP / random | **0.895 ± 0.009** | 0.895 ± 0.009 | 0.871 ± 0.030 | 0.930 ± 0.021 | 0.967 ± 0.001 |
| MLP / perturbed | **0.500 ± 0.003** | 0.386 ± 0.019 | 0.500 ± 0.002 | 0.930 ± 0.021 | 0.504 ± 0.000 |
| Cosine / random | 0.888 | 0.887 | 0.927 | 0.842 | 0.943 |
| Cosine / perturbed | 0.502 | 0.437 | 0.501 | 0.842 | 0.498 |

(The table above averages the per-seed metrics; the 0.900 / 0.499 reported by D is obtained by averaging the 5 seeds' probabilities first and then setting the threshold.)

- Main gap (random − perturbed): **+0.395 ± 0.006**; D's independent bootstrap CI [0.370, 0.433], paired bootstrap +0.407 [0.385, 0.426]
- By perturbation type: `answer_shift` acc 0.501 / AUROC 0.511; `equality_weaken` acc 0.499 / AUROC 0.497
- Noisy-positive ablation (188 positives from the structural pool, ≈51% aligned, the same size as the clean training set): random 0.907, perturbed 0.501, gap +0.406
- MLP is 1.2 points above cosine on random, McNemar p = 0.332: directionally consistent, not significant (H1 counts only as weak support, see D); the surface LR even reaches 0.920 on random

## Ablations

**Training-set-size learning curve** (5 seeds, the same test set):

| Training positives | random acc | perturbed acc | gap |
|---|---|---|---|
| 47 (25%) | 0.837 | 0.500 | +0.337 |
| 94 (50%) | 0.881 | 0.502 | +0.379 |
| 141 (75%) | 0.890 | 0.502 | +0.389 |
| 188 (100%) | 0.898 | 0.502 | +0.396 |

random rises with more data while perturbed stays at 0.50 throughout—more data improves the random-mismatch condition but cannot repair the perturbed condition.

**A1 positive augmentation**: merge A1's 77 manually audited aligned positives (1 overlapping with A2 already removed) into training, taking positives from 188 to 265, paired with an equal number of random negatives: random 0.904, perturbed 0.501, gap +0.403—essentially the same as A2-only, bringing no improvement (window/distribution difference + label noise).

## Observations

- On the perturbed test set precision ≈ 0.50 and recall ≈ 0.93, with a confusion matrix of 750 TP / 752 FP / 58 TN / 60 FN: the model judges almost every pair as aligned. It has not learned the "single-feature change" at all.
- The MLP's advantage over cosine shrinks from 3.3 points in the first version (120 anchors) to 1.2 points (405 anchors), with p rising from 0.215 to 0.332: after the test set was enlarged this advantage converges further toward "no difference".
- Noisy positives do not hurt performance, indicating that the bottleneck is not training label noise but the representation/task itself.

## Files

```
C/
├── C_config.json
├── results/
│   ├── c_results.json        all metrics, per-seed, thresholds
│   ├── ablations.json        learning curve + A1 augmentation
│   ├── random_probs.npy      5-seed mean probabilities (test_random)
│   ├── pert_probs.npy        5-seed mean probabilities (test_perturbed)
│   ├── val_probs.npy
│   └── test_rows.json        pair_id / label / type
└── models/mlp_seed{0..4}.pt
```

## Reproduce

```powershell
python scripts/c_train.py --seeds 5 --epochs 300   # training + test evaluation
python scripts/c_ablate.py                          # learning curve + A1 augmentation
python scripts/c_freeze.py
```

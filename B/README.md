# B — Data construction (splits, random negatives, controlled perturbations)

Status: **complete** (2026-12-05 first version; 2026-12-11 added the second sampling wave and enlarged the test set to 405 anchors).
Config in [B_config.json](B_config.json); scripts in `scripts/b_*.py` (wave 1) and `scripts/b2_*.py` (wave 2).

## Design: two sampling waves, the second used for testing only

| Wave | Sampling | Purpose |
|---|---|---|
| Wave 1 (seed 43) | uniform sample of 700 rows from all 1,732,594 rows | train 188 / val 47 / test 120 anchors |
| Wave 2 (seed 20261212) | same strategy, excluding wave 1 and A1/blacklist, another 700 rows | **testing only**: 285 new anchors |

Wave 2 was sampled only after the models were frozen, so the enlarged test set is out-of-sample by construction; of the 356 aligned rows in the second round, 285 became anchors,
and the remaining 71 rows were held out unused. The positive pool of the two waves totals 1,400 rows ([A/data/labels_1400.csv](../A/data/labels_1400.csv)).

## 1. Full labeling (1,400 rows)

| Verdict | Total | Wave 1 700 | Wave 2 700 |
|---|---|---|---|
| aligned | 719 (51.4%) | 363 (51.9%) | 356 (50.9%) |
| weak | 169 (12.1%) | 77 (11.0%) | 92 (13.1%) |
| partial | 95 (6.8%) | 39 (5.6%) | 56 (8.0%) |
| misaligned | 378 (27.0%) | 204 (29.1%) | 174 (24.9%) |
| malformed | 39 (2.8%) | 17 (2.4%) | 22 (3.1%) |

- Each wave used 10 batches with 5 hidden, human-verified rows per batch for calibration: **wave 1 exact 92.0% / binary 94.0%, wave 2 84.0% / 88.0%**.
- Wave 2 additionally has a **40-row manual spot check** (24 perturbation negatives + 16 aligned positives, `review/wave2_spotcheck_40.md`), judged row by row by the author, all passed.
- The labels are AI first-pass verdicts + human calibration, not a complete manual audit.

## 2. Splits (by problem_id)

| split | Positives | Source |
|---|---|---|
| train | 188 | Wave 1 |
| val | 47 | Wave 1 |
| test (anchors) | **405** | Wave 1 120 + wave 2 285 |

The id intersection of the three sets is 0; wave 2 appears only in test. `results/canonical_split.json` records the explicit id lists of both waves.
`test_random` and `test_perturbed` share the same 405 anchors (paired design); `test_random` pairs each anchor with one matched random negative
(the same informal, a formal from a different id within the same wave).

## 3. Controlled perturbations

Number of candidates available per type on the aligned rows:

| Type | Wave 1 | Wave 2 | Adopted |
|---|---|---|---|
| `answer_shift` (changes the numeric answer in the conclusion) | 324 | 323 | ✅ |
| `equality_weaken` (equality → one-sided ≤) | 305 | 302 | ✅ |
| `relation_flip` (inequality direction) | 36 | 39 | ❌ |
| `quantifier_swap` (∀↔∃) | 43 | 42 | ❌ |

Each perturbation changes only one feature in the conclusion and records `edit` and `why_not_equivalent`. Both waves use the local **Lean 4.36 + Mathlib**
to verify that the original sentence and the perturbed sentence both elaborate:

- Wave 1: 260 candidate pairs → **244 passed** (93.8%), and the manual re-check removed another 2 vacuous anchors (`1288021`, `877875`)
- Wave 2: 584 candidate pairs → **570 passed** (97.6%), the wave-2 verification was split into 6 concurrent shards and took 51 s
- In the end **120 / 285 anchors per wave**, `test_perturbed` has 1,620 pairs in total (810 positives + 810 negatives per type)

## 4. Vectors

`B/vectors/*.npz`: each pair stores the two 768-d vectors `informal` and `formal` + `y/types/conditions/pair_ids/origin`;
`origin=0` is wave 1 and `origin=1` is wave 2. The wave-1 npz files are archived unchanged in `B/vectors/_wave1/`,
and wave 2 only runs a forward pass on the 1,140 new texts (72 s). `train.npz` / `val.npz` are unchanged.

## Files

```
B/
├── B_config.json                  frozen config
├── data/
│   ├── train.csv / val.csv        188 / 47 positives + an equal number of random negatives (wave 1)
│   ├── test_random_final.csv      810 pairs (405 positives + 405 random mismatches), with an origin column
│   ├── test_perturbed_final.csv   1,620 pairs (810 positives + 810 perturbation negatives per type), with an origin column
│   ├── test_*_wave2_final.csv     wave-2-only version (285 positives / 570 random / 1,140 perturbed)
│   ├── perturbations_raw.csv      generation records for both waves (original text, perturbed text, edit, why)
│   ├── aligned_pool.csv           719 aligned rows + their split (including 71 in reserve)
│   └── _wave1/                    first-version 240/480-pair test set (for reproducing the old numbers)
├── results/
│   ├── build_stats.json / lean_verification.json        wave 1
│   ├── build_stats_wave2.json / lean_verification_wave2.json  wave 2
│   ├── final_stats.json / final_stats_wave2.json        final sets
│   └── canonical_split.json                             both waves' ids and splits
├── vectors/                       train/val/test_*.npz (origin column) + _wave1/ archive
├── review/                        wave2_spotcheck_40.md/.csv (40-row manual spot check, all passed)
└── tmp/                           .lean files used for Lean verification
```

## Re-running

```powershell
# Wave 1 (2026-12-05, the frozen train/val splits and 120 anchors)
python scripts/b_label_prep.py
python scripts/b_label_merge.py
python scripts/b_build.py --per-type 130 --seed 20261206
python scripts/b_verify_lean.py
python scripts/b_finalize.py
python scripts/b_embed_perturbed.py
python scripts/b_vectors.py

# Wave 2 (2026-12-11, test set enlarged to 405 anchors)
python scripts/a3_sample.py --n 700 --seed 20261212
python scripts/a3_clean.py --force
python scripts/b2_label.py --prep
#   10 labelers write A/labels/wave2/draft_01..10.json
python scripts/b2_label.py --merge
python scripts/b2_build.py
python scripts/b2_verify_lean.py --jobs 6
python scripts/b2_finalize.py
python scripts/b2_embed.py --force
python scripts/b2_review_sheet.py              # 40-row spot-check sheet
python scripts/b2_review_verdicts.py           # record the manual verdicts
python scripts/b2_review_score.py
python scripts/b_freeze.py
```

## Notes

- **The labels are AI first-pass verdicts**: the 50 hidden calibration rows per wave give 94% / 88% binary agreement; the 719 aligned rows may still contain ~6–12% noise.
  The training side has a noisy-positive ablation of its own, and the test side has the 40-row manual spot check.
- **Test anchors are a conditional sample**: only aligned rows that support both perturbations can serve as anchors, so the test set is biased towards problems "with a numeric answer / with an equality conclusion".
  The random-mismatch test set uses the same anchors, so the comparison itself is unaffected, but extrapolate with caution.
- **Perturbations only guarantee a semantic change at the syntactic level** (the number/relation in the assertion is changed); no machine-checked "non-equivalence" proof is attempted; Lean verifies well-formedness.
  Every record keeps where it was changed and why it is not equivalent, so it can be spot-checked manually.
- `relation_flip` and `quantifier_swap` were dropped for having <100 anchors; this follows the principle "fewer types rather than more, ≥100 per type".
- `data/_wave1/` and `vectors/_wave1/` keep the first-version test set, and `by_wave.json` from `scripts/d_analyze.py` reproduces the first-version numbers on the wave-1 subset.
- Manual correction record: `annotations/anchor_corrections.json` (2 vacuous anchors removed; `258676` is the one-way implication of "find all roots" and is kept under the frozen A1 criterion, described as a limitation in the report).

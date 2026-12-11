# DSAA 2012 Course Project — Corpus Audit and Semantic Alignment Detection

Research question: can a lightweight encoder-based classifier trained on randomly mismatched negatives generalize to **topically similar** controlled semantic-perturbation negatives? The performance gap between the two is the core result.

Current progress: **A–E complete** (2026-12-06 first version; 2026-12-11 the test set was enlarged to 405 anchors and every deliverable re-synchronised). Results:
- A (formerly A1+A2): 200 audits (61.0% strict errors, within the window) + two independent pools of 700 rows each (1,400 rows total, 51.4% aligned, `max_length=320`, vectors cached)
- B: full labeling of all 1,400 rows (719 aligned); train/val 188/47 from wave 1; test = 405 anchors (120 + 285) with two controlled perturbation types, 810 positives and 810 negatives per type
- C/D: random 0.900 vs perturbed 0.499, gap **+0.401** (independent CI 0.370–0.433; paired 0.407, CI 0.385–0.426); cosine 0.888 vs 0.502
- E: finished deliverables only — report PDFs (English 6 pages, Chinese 7 pages) and slide decks (PDF + PPTX with speaker notes, 14 pages each, both languages) under `E/report/` and `E/slides/`; the generators, figures and video scripts stay in the working copy

See [A/README.md](A/README.md), [B/README.md](B/README.md), [C/README.md](C/README.md), [D/README.md](D/README.md).

## Directory structure

```
project/
├── docs/                      Course requirements and proposals
│   ├── 2026_Fall_...Guideline_and_Rubric.pdf
│   └── proposals/             Three proposal versions 1/2/3
├── src/                       Reusable code
│   ├── unixcoder.py           UniXcoder model definition (switched to encoder mode)
│   ├── lean_clean.py          a2-clean-v1: strip comments/headers/proof bodies
│   └── lean_perturb.py        Controlled perturbation generation and validation
├── scripts/                   a1_* / a2_* / a3_* / b_* / b2_* / c_* / d_* + tests
├── A/                         Stage A (audit + cleaning/candidate pool/vectors, formerly A1+A2)
│   ├── README.md              Merged overview (includes README_audit / README_pool)
│   ├── A1_codebook.md         Audit decision rules
│   ├── A_config.json          Frozen config (includes the wave-2 record)
│   ├── data/                  parquet, labels_200/700/1400, pool_clean (two waves), ...
│   ├── results/               Audit tables, cleaning/length/purity/label statistics
│   ├── annotations/           verdicts_*.json, purity_50_verdicts, label_calibration
│   ├── review/                Blind re-check, purity re-check sheets
│   ├── labels/                Stage B labeling batches and drafts (wave2/ for the second wave)
│   └── vectors/               informal.npy / formal.npy / meta.json (wave-1 pool)
├── B/                         Stage B: splits, random negatives, controlled perturbations
│   ├── README.md / B_config.json / splits.json
│   ├── data/                  train/val/test CSV (with an origin column), perturbations_raw, _wave1/
│   ├── results/               build/final/lean_verification (per wave) + canonical_split.json
│   ├── review/                Anchor and perturbation re-check sheets, wave2_spotcheck_40
│   ├── vectors/               Paired-vector npz (origin column) + _wave1/ archive
│   └── tmp/                   Lean verification files
├── C/                         Stage C: baselines + MLP
│   ├── README.md / C_config.json
│   ├── results/               c_results, ablations, probabilities
│   ├── models/                mlp_seed*.pt
│   └── vectors/               Vectors for A1 augmentation
├── D/                         Stage D: evaluation and error analysis
│   ├── README.md
│   └── results/               d_analysis, by_wave, errors_*.csv
├── E/                         Stage E: report PDFs and slide decks (products only)
├── HANDOFF.md
└── README.md
```

## Common commands

```powershell
# Environment
python scripts/env_check.py
python scripts/test_unixcoder.py                 # downloads UniXcoder weights on first run

# A1: rebuild labels and statistics (reads A/annotations/)
python scripts/a1_build.py

# A1: resample (with overwrite protection, requires --force)
python scripts/a1_sample.py --n 200 --seed 7

# A2: download → sample → clean → lengths → purity → vectors → freeze
python scripts/a2_fetch.py
python scripts/a2_sample.py
python scripts/a2_clean.py --force
python scripts/a2_lengths.py
python scripts/a2_purity.py
python scripts/a2_purity_build.py
python scripts/a2_embed.py --force
python scripts/a2_freeze.py

# B: build data (labeling batches must be done by a subagent; the rest can be re-run)
python scripts/b_label_prep.py
python scripts/b_label_merge.py
python scripts/b_build.py --per-type 130
python scripts/b_verify_lean.py
python scripts/b_finalize.py
python scripts/b_embed_perturbed.py
python scripts/b_vectors.py

# B, second wave (enlarges the test set to 405 anchors)
python scripts/a3_sample.py --n 700 --seed 20261212
python scripts/a3_clean.py --force
python scripts/b2_label.py --prep
python scripts/b2_label.py --merge
python scripts/b2_build.py
python scripts/b2_verify_lean.py --jobs 6
python scripts/b2_finalize.py
python scripts/b2_embed.py --force
python scripts/b2_review_sheet.py
python scripts/b2_review_verdicts.py
python scripts/b2_review_score.py
python scripts/a3_freeze.py
python scripts/b_freeze.py

# C / D
python scripts/c_train.py --seeds 5 --epochs 300
python scripts/c_ablate.py
python scripts/c_freeze.py
python scripts/d_analyze.py
```

All scripts locate the project root via `Path(__file__).resolve().parents[1]`, so they find the data no matter which working directory they are called from.

## Key constraints (to be written into the methods section of the report)

- Sampling: A1 uses `streaming + shuffle(buffer_size=10000)`, covering only about the first 10k records of the dataset; the proportion cannot be extrapolated. A2 downloads all 4 parquet files, scans the entire dataset of 1,732,594 rows, and then samples uniformly, so it has no such limitation.
- Data noise: in 61.0% (122) of the 200 samples the pairs are mismatched, of which 29 are Lean encoding defects (mostly ℕ division).
- Positive pool: only the 78 `aligned` items in A1 (39.0%) are usable as positives, corresponding to `usable_as_positive == 1` in `labels_200.csv`.
- Blacklist: the 122 ids in `A/data/blacklist_ids.txt` must be excluded when scaling up the sample.
- A2/A3 pools: 700 items each (seeds 43 and 20261212), 165 characters on average after cleaning; purity acceptance on 50 items gives 50.0% aligned (95% CI 36.6–63.4); wave 2 is labelled 50.9% aligned.
- A2 freeze: `max_length = 320` (formal max 302 tokens, zero truncation); wave-1 sentence embeddings cached as 700×768 float32.
- B labels: all 1,400 items AI-labeled, 719 aligned (51.4%); hidden human calibration gives 94% binary agreement on wave 1 and 88% on wave 2, plus a 40-item human spot check on wave 2 (all passed). The report must state that this is not a full manual audit.
- B split: train/val = 188/47 positives from wave 1; test = 405 anchors (120 from wave 1, 285 from wave 2, test-only). The test set shares the same anchors across both conditions (paired design).
- B perturbations: `answer_shift` and `equality_weaken` 405 each; `relation_flip`/`quantifier_swap` dropped due to <100 anchors; all 844 candidate pairs verified with Lean 4.36 + Mathlib (93.8% / 97.6% pass), manual spot checking removed 2 vacuous anchors.
- Main result: MLP random 0.900 (per-seed 0.895 ± 0.009) vs perturbed 0.499 (0.500 ± 0.003), gap +0.401 (independent CI 0.370–0.433; paired +0.407, CI 0.385–0.426); cosine 0.888 vs 0.502.
- Mechanism clue: original vs perturbed sentence cosine 0.981, original vs randomly mismatched formal 0.449 — a single-point perturbation is nearly invisible in the mean-pooled sentence embedding.
- H1: the MLP is only 1.2 points above cosine on random pairs (McNemar p = 0.332), so the MLP advantage is directional but not significant.

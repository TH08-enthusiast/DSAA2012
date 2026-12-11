# A2 — Data Cleaning, Candidate Pool, and Configuration Freeze

Status: **complete (2026-11-29)**. Configuration in [A_config.json](A_config.json), scripts in `scripts/a2_*.py`.

## What this step did

Following the five steps of Section 5 in `HANDOFF.md`:

| Step | Content | Artifact |
|---|---|---|
| ① Sampling | Full-corpus scan + strategy C filtering | `data/candidates_raw.json` |
| ② Cleaning | `a2-clean-v1`: strip comments, strip headers, strip proof bodies, keep def | `data/pool_clean.json` |
| ③ Length | UniXcoder token distribution + truncation rate | `data/token_lengths.csv`, `results/length_stats.json` |
| ④ Purity acceptance | 50 rows judged by the A1 codebook | `data/purity_50.csv`, `results/purity_stats.json` |
| ⑤ Vector cache | Frozen-encoder sentence vectors | `vectors/*.npy`, `results/embedding_sanity.json` |

## Key results

### Sampling (full corpus, not A1's first 10,000 rows)

First download the 4 parquet shards to `data/raw/` (827 MB), then scan the whole corpus:

| Statistic | Value |
|---|---|
| Total rows | 1,732,594 |
| `len(informal) < 200` | 774,090 (44.7%) |
| Stage-1 reservoir | 6,000 rows |
| Passing "single question + non-multiple-choice" | 5,192 / 6,000 (86.5%) |
| Estimated total after full filtering | 669,845 rows |
| Final pool | **700 rows** (seed=43, blacklist hits 1, duplicate ids 0) |

This agrees with A1's 40% share, but A2's pool is a **uniform sample of the whole corpus**; A1's "first 10,000 rows only" restriction no longer applies to the pool itself (A1's 61.0% audit rate still carries that restriction).

### Cleaning (a2-clean-v1)

Rules: a state machine deletes `--`, nested `/- -/`, `/-- -/` (comment markers inside strings are preserved); deletes `import/open/open_locale/set_option` and `namespace/section/end`; keeps `def/abbrev/instance/variable`; theorem proofs are replaced with `:= by sorry`.

| Check | Result |
|---|---|
| Empty / no theorem after cleaning | 0 / 0 |
| informal echo ≥80 characters | **192 → 0** (originally 27% of rows copied the problem statement into comments) |
| Rows with comments deleted | 594 / 700, 128,710 characters in total |
| Mean length | 583.6 → 165.2 characters |
| QA warnings | 0 (subsequence check, leftover tactics, comment markers, lost declarations) |

Unit tests: `python scripts/test_lean_clean.py` (22 items, including nested comments, strings, `let` in types, nested `have` inside proofs).

### Length and max_length

| Side | mean | p50 | p90 | p99 | max |
|---|---|---|---|---|---|
| informal | 45.9 | 44 | 72 | 97 | 111 |
| formal | 88.9 | 82 | 142 | 246 | 302 |

Truncation rate (pair = either side truncated): 256 → 1.0%, 320 → **0.0%**. Freeze `max_length = 320`: better to spend 25% more compute than to let the Lean conclusion be truncated.

### Purity acceptance (n=50, seed=20261129)

| Verdict | Count | Share |
|---|---|---|
| aligned | 25 | 50.0% |
| weak | 11 | 22.0% |
| partial | 2 | 4.0% |
| misaligned | 12 | 24.0% |
| malformed | 0 | 0% |

- Strict errors 25/50 = 50.0%, lenient errors 12/50 = 24.0%
- aligned 95% CI [36.6%, 63.4%]; A1 subgroup prediction 52%, acceptance threshold 40% → **PASS**
- Error types (multi-label): `vacuous` 11, `false_claim` 11, `encoding_bug` 7, `condition_loss` 3, `partial_formalization` 1, `weak_claim` 1, `semantic_drift` 1

**New finding**: in the short-problem slice the share of "idle formalization" rises markedly (22%, vs. 7.5% for all of A1). Many short problems are arithmetic word problems, and Lean only asserts constant formulas such as `5*(10-4)+2*(10-6)=38`. This explains why the pool purity stops at 50% rather than above 52%.

### Sentence-vector cache and signal check

`informal.npy` / `formal.npy`: 700×768 float32, `max_length=320`, mean-pooling, about 103 s of CPU encoding.

| Metric | Value |
|---|---|
| True-pair cosine | 0.488 ± 0.133 [0.098, 0.767] |
| Random-pair cosine | 0.268 ± 0.086 |
| Difference | +0.220 |
| top-1 retrieval (700 choose 1) | 44.9% (random 0.14%) |

The signal is clear; we can proceed to B/C.

## Files

```
A/
├── A_config.json                 frozen config (rebuilt from artifacts)
├── data/
│   ├── raw/                       4 parquet files + manifest (827 MB, deletable and re-downloadable)
│   ├── candidates_raw.json        700 raw samples + sampling metadata
│   ├── pool_clean.json            cleaned pool (encoding input)
│   ├── token_lengths.csv          token count per row
│   └── purity_50.csv              50 purity samples + verdicts
├── results/
│   ├── clean_stats.json
│   ├── length_stats.json
│   ├── purity_stats.json
│   └── embedding_sanity.json
├── review/purity_50.md            blank review sheet (for manual filling)
├── review/purity_50_review.md     review sheet with AI initial verdicts filled in
├── annotations/purity_50_verdicts.json   AI initial verdicts + evidence
└── vectors/                       informal.npy / formal.npy / meta.json
```

## Re-running

```powershell
python scripts/a2_fetch.py        # download 827 MB (HTTPS_PROXY goes through the system proxy)
python scripts/a2_sample.py       # full-corpus scan + 700-row pool
python scripts/test_lean_clean.py
python scripts/a2_clean.py --force
python scripts/a2_lengths.py
python scripts/a2_purity.py       # generate the 50-row review sheet
python scripts/a2_purity_build.py
python scripts/a2_embed.py --force
python scripts/a2_freeze.py
```

## Notes

- `data/raw/` takes 827 MB. It can be re-downloaded after deletion; `manifest.json` records the sha256 ETag of each shard.
- Purity verdicts are **AI initial judgments, pending manual spot-checking**; at least 25 errors should be re-checked before reporting.
- The option-filtering regex misses the `A)` style (1 multiple-choice row appears in the purity sample); this does not affect strategy C's overall conclusion, but the report must state that the heuristic is only used to filter structure, not to assign labels.
- Verdicts follow Lean's real semantics (`a/0=0`): entries whose premises are unsatisfiable due to division by zero are recorded as `weak/vacuous`, consistent with A1's treatment of encoding bugs.
- Cleaning keeps theorem names (some names carry semantics, e.g. `parabola_midpoint_trajectory`). If name leakage becomes a concern later, they can be uniformly anonymized and re-encoded in stage B.

## Next step (B) → complete

Stage B (full annotation, splitting, random negatives, controlled perturbations, vectors) is complete; see `B/README.md`. A1's 78 positive examples were ultimately not merged into the training pool, and theorem names were left un-anonymized.


## Second sampling wave (A3, 2026-12-11)

To expand the test set from 120 anchors to 405, another 700 rows were sampled with **exactly the same strategy C and cleaning rules**, for testing only.

| Statistic | Value |
|---|---|
| Sampling seed | 20261212 |
| Excluded | First-wave 700 rows + A1 audit 199 rows + blacklist 122 rows (899 ids after de-duplication) |
| Full-corpus scan | 1,732,594 rows, 16 s; 773,304 eligible rows |
| Stage-1 reservoir | 8,000 rows → 6,917 passed text filtering (86.5%) |
| Final pool | **700 rows** |
| Cleaning | a2-clean-v1; empty/no theorem 0/0; informal echo ≥80 characters **167 → 0**; comments deleted in 588 rows (123,889 characters) |
| Mean length | 166.4 characters (first wave 165.2) |
| Annotation | 10 batches × (70 new + 5 hidden calibration); hidden calibration exact 84.0% / binary 88.0% |
| Verdicts | aligned 356 (50.9%), weak 92 (13.1%), partial 56 (8.0%), misaligned 174 (24.9%), malformed 22 (3.1%) |

After merging the two waves, the canonical label file is [data/labels_1400.csv](data/labels_1400.csv) (1,400 rows, 719 aligned, 51.4%),
with statistics in [results/label_stats_1400.json](results/label_stats_1400.json); the `wave2` field of `A_config.json` records the sampling and cleaning parameters.

Re-running:

```powershell
python scripts/a3_sample.py --n 700 --seed 20261212
python scripts/a3_clean.py --force
python scripts/b2_label.py --prep      # 10 batches
python scripts/b2_label.py --merge     # also writes labels_1400.csv
python scripts/a3_freeze.py            # merge the wave2 record into A_config.json
```

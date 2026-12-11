# A — Data Audit and Candidate Pool (formerly A1 + A2)

Status: **Complete**. The original A1 (audit) and A2 (cleaning/pool/vectors) are merged into one stage here; B/C/D are each a peer stage.

| Part | Content | Detailed documentation |
|---|---|---|
| Audit (formerly A1) | 200 manual audits, 9 error classes, blind re-review calibration, 122-entry blacklist | [README_audit.md](README_audit.md) · [A1_codebook.md](A1_codebook.md) |
| Cleaning / pool / vectors (formerly A2) | Sampling of 1,732,594 rows from the full corpus, 700-item pool, a2-clean-v1, truncation at 320, 50-item purity, sentence vectors | [README_pool.md](README_pool.md) · [A_config.json](A_config.json) |
| Second-wave sampling (A3) | Same strategy, 700 more rows sampled (excluding the first wave/A1/blacklist), cleaned and merged into the annotation pool | [README_pool.md](README_pool.md) · `scripts/a3_*.py` |

Key numbers:

- Audit: strict errors 61.0% (122/200, within the window); the largest single error type is encoding defects such as ℕ division (29 items)
- Pool: 700 items in each of the two waves (1,400 total); after cleaning 50.0% / 50.9% aligned; `max_length=320`, zero truncation; on the merged 1,400-item annotation, 51.4% aligned
- Vectors: first wave 700×768 float32; cosine 0.488 for true pairs vs 0.268 for random, top-1 retrieval 44.9%

```
A/
├── README.md              this file
├── README_audit.md        original A1 documentation
├── README_pool.md         original A2 documentation
├── A1_codebook.md         audit decision rules (frozen)
├── A_config.json          frozen stage A config (formerly A2_config)
├── data/                  parquet, labels_200/700, blacklist, pool_clean, purity_50, ...
├── results/               ai_review/errors, clean/length/purity/label statistics
├── annotations/           verdicts_*.json, purity_50_verdicts, label_calibration
├── review/                blind re-review sheets, purity re-review sheets
├── labels/                stage B annotation batches and draft
└── vectors/               informal.npy / formal.npy / meta.json (first-wave pool)
```

Reproduction commands are in the project-root `README.md`; the A1 and A2 scripts are still called `a1_*.py` and `a2_*.py` respectively, only their paths now point under `A/`.

# A1 — Goedel-Pset Semantic Alignment Audit

Stage goal: confirm the pairing quality of "informal theorem ↔ Lean statement" on real data, and produce a clean positive pool usable for later training/evaluation together with a citable quality conclusion.

**Status: audit complete (2026-11-29), rules frozen after one round of blind re-review calibration.**

## Frozen decision rules (two rounds)

**First round**

1. `weak` (answer correct but the formalization is vacuous) counts as an error
2. `partial` (only some sub-questions addressed) counts as an error
3. `unsure` is not allowed; every item must be given a verdict

**Second round (tightened after the blind re-review of 20 items)**

4. The answer to a computational problem must be mathematically correct
5. Weakened assertions (an inequality instead of an equality, bounds only, approximate constants) do not count as aligned
6. Steps that cannot be omitted must be written out (rounding, unit conversion)
7. Extremum problems must state both optimality and existence
8. The concept the problem asks about must be asserted (e.g. "greatest common divisor")

**The only usable positive is `aligned`.**

## Summary of conclusions

| Verdict | Count | Share |
|---|---|---|
| aligned | 78 | 39.0% |
| weak | 15 | 7.5% |
| partial | 27 | 13.5% |
| misaligned | 73 | 36.5% |
| malformed | 7 | 3.5% |

- **Strict error rate** (weak+partial+misaligned+malformed): 122/200 = **61.0%**, 95% CI [54.1%, 67.5%]
- **Lenient error rate** (misaligned+malformed, judging only whether the proposition is right or wrong): 80/200 = **40.0%**, 95% CI [33.5%, 46.9%]
- The largest single error type is `encoding_bug` (29 items), mainly because ℕ division/rounding in Lean corrupts the proposition
- Blind re-review: 15 of 20 items agreed (75%), Cohen's kappa ≈ 0.50, all 5 disagreements adjudicated

**Important caveat:** this ratio is an estimate "within the sampling window". The streaming shuffle's buffer=10000 covers only about the first 10,000 of the 1.73M items, so it cannot be extrapolated into an overall error rate for the dataset. The variation across positional blocks (46%–76%) reflects annotation drift and the tightening of the rules, and is unrelated to the order in the dataset (the output order has already been scrambled).

## Files

```
A/
├── A1_codebook.md         verdict labels, error types, boundary rules, re-judgment log (directly usable for the report's methods section)
├── README.md              this file
├── data/
│   ├── sample_cache.json  original sample (seed=42, n=200); reproduction reads the same batch
│   ├── review_log.csv     human-readable source table (original text + heuristic flags + filled-in verdicts)
│   ├── labels_200.csv     single labeling source (joinable by problem_id, contains usable_as_positive)
│   └── blacklist_ids.txt  122 problem_ids that must be excluded
├── results/
│   ├── ai_review_200.csv  200 rows: verdict + rationale + original text
│   └── ai_errors_200.csv  122 rows: only the erroneous subset
├── review/
│   ├── blind_20.csv       blind re-review sample (machine version)
│   ├── blind_20_worksheet.md        blank worksheet
│   └── blind_20_worksheet copy.md   manually filled results (15/20 agree)
└── annotations/
    └── verdicts_*.json    raw verdict records for 11 blocks (immutable, kept as evidence)
```

## Reproduction

From the project root:

```powershell
python scripts/a1_build.py                      # rebuild labels, result tables, blacklist + statistics
python scripts/a1_dump.py --start 0 --end 50    # print original text by block for manual re-review
python scripts/a1_blind.py                      # regenerate the blind re-review sample
python scripts/a1_blind_sheet.py                # generate the blank worksheet
python scripts/a1_blind_score.py --sheet "A/review/blind_20_worksheet copy.md"   # compute the agreement rate
```

`a1_build.py` first checks whether the output files are locked by another program (Obsidian locks CSVs while they are open); if they are locked, it errors out immediately without writing any file, avoiding a half-updated state.

## Not done (optional, decided to defer)

1. **Coverage check** (about 20–40 minutes): use the HF datasets-server `rows` API to fetch 2–3 remote windows × 30 items by offset, judge only the binary "aligned / not aligned", and confirm that 61.0% is not specific to the first window.
   *Impact*: affects only the report's wording (whether "these 200 items" can be upgraded to "this dataset"); it produces no artifact that needs rework.

Annotation consistency has already been completed through the blind re-review (75% / kappa 0.50) and is no longer a pending item.

## Impact on later stages

Positive-pool contamination is the core problem: randomly mismatched negatives are almost certainly mismatched, while "aligned positives" account for only 39.0%. When building the training set in stage B there are only three options: accept the noise and quantify it, train a small filter from this audit, or build the pool only on high-purity subsets (single question, no multiple choice, non-ℕ-division problem types).

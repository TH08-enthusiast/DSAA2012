# D — Formal evaluation and error analysis

Status: **complete** (first version 2026-12-05, recomputed 2026-12-11 on the enlarged 405-anchor test set).
Artifacts are in [results/](results/), entry point `scripts/d_analyze.py`.

## Main table (405 anchors; random and perturbed share the same positives)

| Model / condition | Accuracy (95% CI) | AUROC | Confusion matrix |
|---|---|---|---|
| MLP / random | **0.900** [0.879, 0.920] | 0.968 | TP 375 / FP 51 / TN 354 / FN 30 |
| MLP / perturbed | **0.499** [0.475, 0.524] | 0.504 | TP 750 / FP 752 / TN 58 / FN 60 |
| Cosine / random | 0.888 [0.865, 0.909] | 0.943 | TP 341 / FP 27 / TN 378 / FN 64 |
| Cosine / perturbed | 0.502 [0.478, 0.525] | 0.498 | TP 682 / FP 679 / TN 131 / FN 128 |

- Gap (MLP): **+0.401**, independent bootstrap 95% **CI [0.370, 0.433]**
- Gap (cosine): +0.386, CI [0.354, 0.417]
- MLP vs cosine (random, paired): McNemar p = **0.332** (48 cases where only the MLP is correct, 38 where only cosine is correct) → directionally consistent, not significant
- **Paired analysis** (one matched random negative per anchor, identical positives, 405 anchors): gap **+0.407**, paired bootstrap 95% **CI [0.385, 0.426]**, bootstrap and permutation test p < 0.001

By perturbation type:

| Type | Accuracy | AUROC |
|---|---|---|
| `answer_shift` | 0.500 | 0.511 |
| `equality_weaken` | 0.497 | 0.497 |

Both are at chance level, and **H3 (different difficulty between the types) has no evidence on these two perturbations**; it is not "one hard, one easy" but that both are inseparable.

## Consistency between the two waves ([results/by_wave.json](results/by_wave.json))

| Subset | Anchors | random | perturbed | gap |
|---|---|---|---|---|
| First wave (first-version test set) | 120 | 0.900 | 0.502 | +0.398 [0.363, 0.431] |
| Second wave (newly added) | 285 | 0.900 | 0.497 | +0.403 |

The first wave reproduces the first-version report's numbers digit for digit; the second wave is a genuine out-of-sample test of the same model, and the two are almost identical.

## Explaining the gap: the perturbation is nearly invisible in the sentence embeddings

| Quantity | Cosine |
|---|---|
| Original formal vs perturbed formal (same anchor) | **0.981** (p10 0.962, p90 0.995) |
| informal vs original formal | 0.524 |
| informal vs perturbed formal | 0.524 |
| Original formal vs randomly mismatched formal | 0.449 |

A single-token/single-symbol edit moves the sentence embedding by only ~0.02 cosine, far less than the ~0.07 gap between true pairs and random pairs. The model's scores on the perturbed set are almost unchanged as well: the score difference between the positive and the perturbed negative of each anchor averages **+0.043**, and the positive is higher in only **52.1%** of comparisons (810 comparisons)—indistinguishable from a coin flip.

**Discipline when writing the report**: this set of results shows that "a model trained on random mismatches cannot recognize single-feature semantic perturbations", and it provides a mechanistic clue (mean-pooled frozen sentence embeddings are insensitive to single-point edits). It **cannot on its own prove** that the model learned only topical cues—that has to be stated together with the negative-quality check, the error analysis, and the embedding-distance evidence.

## Error analysis

- `errors_random.csv`: 81 entries (51 FP + 30 FN)
- `errors_perturbed.csv`: 812 entries (752 FP + 60 FN)
  - FP = a perturbed sentence judged aligned, exactly the most dangerous category; the columns include `edit`, so you can see directly what was changed
- Typical FP: `answer_shift` changes answer 1/4 to 2/4 (logit +19.96), `equality_weaken` changes `=`→`≤` (logit +16.75), and the model score hardly changes

## Correspondence with the hypotheses

- **H1**: the MLP is 1.2 points above cosine on random (0.900 vs 0.888), McNemar p=0.332 → **directionally consistent, not significant** (weak support). The advantage shrinks further after the test set was enlarged.
- **H2**: the MLP's gap between random and perturbed is +0.401 (CI 0.370–0.433), the paired gap +0.407 (CI 0.385–0.426, p<0.001) → supported
- **H3**: both perturbation types sit at about 0.50, with no reportable difference → not supported (reported honestly); but the surface rule reaches 0.98 on `equality_weaken`, showing that the two types are not equally difficult, only that the frozen representation can use neither

## Limitations (to write into Discussion)

- Test anchors are AI-annotated (50 hidden manual calibrations per wave, binary agreement 94% / 88%; the second wave additionally had 40 manual spot checks, all passing), and were sampled under the condition that "both perturbations can be generated".
- Perturbations guarantee only a syntactic-level semantic change; Lean checks well-formedness, not a machine-proved non-equivalence.
- Frozen mean-pooling is a design choice; switching to token-level or fine-tuning the encoder could change the conclusions (left to future work).
- The training set has only 188 clean positives; anchors come from two waves of sampling over the same corpus.

## Reproduce

```powershell
python scripts/d_analyze.py
```

# A1 Annotation Codebook (Goedel-Pset-v1 semantic-alignment audit)

Sampling: `Goedel-Pset-v1`, seed=42, n=200, streaming shuffle buffer=10000, 2026-11-29.
Annotation: AI initial verdicts (deepseek) + human confirmation (all errors re-checked) + one round of blind-review calibration.
Rules frozen: 2026-11-29 (two rounds, see the next section).

## Frozen decision rules

The first round (2026-11-29):

1. **`weak` counts as an error.** A correct answer with idle formalization (conclusion already in the premises, tautological proposition, only constant arithmetic checked) does not constitute a usable positive.
2. **`unsure` is not allowed.** Every item must be given a verdict.
3. **`partial` counts as an error.** Formalizing only some sub-questions is not equivalent to the original problem.

The second round (2026-11-29, calibrated after a blind review of 20 items):

4. **Computation problems: the completed answer must be mathematically correct.** A wrong value or a wrong sign means misaligned.
5. **Weakened assertions do not count as aligned.** Using an inequality instead of an equality, giving only a lower/upper bound, or using an approximate constant instead of an exact value all provide only necessary conditions.
6. **Steps that cannot be omitted must be written out.** For example "selling by whole feet requires rounding up", unit conversions — even if the numerical value happens to be unchanged in this problem.
7. **Extremum problems must assert both optimality and existence.** Proving only "all solutions ≤ M" without asserting "M is attainable" does not count as aligned.
8. **The concept asked about in the problem must be asserted.** For example, for "greatest common divisor", proving only "13 has a Bézout representation" is not enough; one must assert that 13 is the gcd.

Conclusion: **the only usable positive is `aligned`**; everything else is treated as misaligned.

## Verdict labels

| Label | Meaning | Counts as error |
|---|---|---|
| `aligned` | The Lean proposition agrees with the informal problem | No ← **the only positive** |
| `weak` | Answer correct, but formalization is idle: conclusion already in the premises, tautological proposition, only constant arithmetic checked | **Yes** |
| `partial` | Covers only some sub-questions, or gives only necessary conditions (weakened assertions, missing steps, missing existence) | **Yes** |
| `misaligned` | Proposition wrong, unrelated to the problem, or contradicting informal | **Yes** |
| `malformed` | Fails elaboration: free variables, undeclared bindings | **Yes** |
| `unsure` | Deprecated, must not be used any more | — |

Two statistical conventions:

- **Strict** = weak + partial + misaligned + malformed → **122/200 = 61.0%**, 95% CI [54.1%, 67.5%]
- **Lenient** = misaligned + malformed (looking only at whether the proposition itself is right or wrong, regardless of coverage) → **80/200 = 40.0%**, 95% CI [33.5%, 46.9%]

## Distribution

| Verdict | Count | Share |
|---|---|---|
| aligned | 78 | 39.0% |
| weak | 15 | 7.5% |
| partial | 27 | 13.5% |
| misaligned | 73 | 36.5% |
| malformed | 7 | 3.5% |

## Error types (multiple labels allowed, separated by `;`; statistics based on the 122 strict errors)

| Type | Count | Basis for the verdict |
|---|---|---|
| `encoding_bug` | 29 | The formalization itself is defective: ℕ division/rounding, degrees treated as radians, free variables, index misalignment |
| `false_claim` | 26 | The proposition is false; a counterexample can be given, or substitution checks do not match |
| `conclusion_mismatch` | 20 | The Lean conclusion is not the proposition asked about in informal |
| `partial_formalization` | 18 | Only part of a multi-part problem is done, or a property required by the problem (e.g. gcd-ness) is not asserted |
| `vacuous` | 17 | Conclusion already in the premises, premises tautological, or only constant arithmetic |
| `condition_loss` | 8 | A premise is missing, or a condition absent from the original problem is inserted |
| `semantic_drift` | 8 | Broadly related but not equivalent; information lost or replaced |
| `weak_claim` | 4 | Conclusion weakened: inequality instead of equality, only a bound, approximate value instead of exact value |
| `missing_step` | 1 | A step that cannot be omitted is missing: rounding, unit conversion, attainability |

## Decision rules for edge cases

1. **ℕ division**: `a / b = 8 / 9` (a b : ℕ) has 0 on the right-hand side, which is `encoding_bug`; when it makes the proposition false, judge `misaligned`.
2. **Multiple choice**: Lean asserting the content of the correct option counts as `aligned`; asserting a wrong option counts as `misaligned`.
3. **Answer as conclusion**: `theorem t : answer = value` is an accepted convention; if the answer also appears in the premises (circular), judge `weak`.
4. **Multi-part problems**: doing only one sub-question → `partial`; if that sub-question itself is also wrong → `misaligned`.
5. **Incomplete problem statement**: if formal therefore introduces a condition that informal does not have, judge `condition_loss`.
6. **Asserting a different quantity that happens to be numerically equal**: not aligned (see 1302485: it computes the perimeter, while the question asks for the minimum purchase quantity).
7. **Extremum**: when the conclusion is `x ≤ M` / `M ≤ x` and the premises already contain existence of a solution, it may be regarded as equivalent to "the extremum is M" (see 1301108); otherwise existence is missing, and the verdict is `weak_claim`.
8. **Errors in comments do not count toward labels** (A2 deletes comments); but comment errors must be recorded in the evidence.

## The 6 items decided from `unsure`

| problem_id | Verdict | Basis |
|---|---|---|
| 1301715 | misaligned / false_claim | The equilateral triangle's area should be 25√3/12≈3.61, formal gives 6.25; the problem conditions are incompatible with this triangle |
| 1303320 | misaligned / semantic_drift | The so-called "concyclic condition" is actually AD∥BC (a trapezoid), not four concyclic points |
| 1307414 | misaligned / condition_loss | informal does not give t; formal additionally adds t=7 to obtain -4 |
| 1304502 | misaligned / false_claim | μ, d, M are hard-coded; from the problem's frequencies the median should be 16, whereas formal's d=15 does not match |
| 1300351 | misaligned / encoding_bug | a=b=c=d=1 satisfies all premises but k=1≠1.5 |
| 1309042 | partial / partial_formalization | Covers only the inequality of part (2); part (1), finding φ(a), is not expressed |

## The 8 items re-judged in the second calibration round

| problem_id | Original verdict | New verdict | Triggering rule |
|---|---|---|---|
| 1305090 | misaligned | misaligned (evidence strengthened) | Rule 4: √1960≈44.27≠28 |
| 1304402 | misaligned | misaligned (evidence strengthened) | Rule 4: p(4)=53/300≠-1/30 |
| 1300305 | aligned | partial / partial_formalization | Rule 8: does not assert that 13 is the gcd |
| 1302485 | aligned | partial / missing_step | Rule 6: missing the round-up |
| 1302871 | aligned | partial / weak_claim | Rule 5: the cost equality is weakened to a lower bound |
| 1307185 | aligned | partial / weak_claim | Rule 7: gives only an upper bound, does not assert that 15 is attainable |
| 1308452 | aligned | partial / weak_claim | Rule 7: gives only a lower bound, does not assert that 4 is attainable |
| 1301900 | aligned | partial / weak_claim | Rule 7: gives only a lower bound, does not assert that 12 has 6 divisors |

## Usage conventions

- `blacklist_ids.txt`: the 122 problem_ids with strict errors; they must be excluded when expanding the sample.
- `usable_as_positive == 1`: equivalent to `aligned`; stage B uses it directly to select positives.
- 61.0% can only be read as "the error rate within this sampling window", not as the dataset's overall error rate: `streaming + shuffle(buffer_size=10000)` draws at random within a sliding window of 10,000 rows, and all 200 items come from roughly the first 10,000 of the 1.73M rows.
- The block error rates (62% / 46% / 60% / 76%) **cannot** be used to test for data-order effects — the output order has been scrambled by the shuffler. This fluctuation more likely reflects annotation drift (standards tightened later) and the tightening of rules after the first blind review.
- Blind-review results: 15 of 20 items agreed (75%), Cohen's kappa ≈ 0.50; all 5 disagreements have been adjudicated, of which 2 were factual errors (numerical values) and 3 were tightening of conventions, all merged into the table above.

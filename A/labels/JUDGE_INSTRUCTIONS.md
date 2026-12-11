# A2 pool full-labeling instructions (Lean ↔ informal alignment judgement)

## Task

Given 70 pairs of `(informal problem statement, cleaned Lean 4 theorem)`, judge one by one **whether the Lean faithfully expresses the problem statement**.
You only judge; you do not change the data or train models.

## Input

`A/labels/batch_XX.json`:

```json
{"batch": 1, "rows": [
  {"index": 137, "problem_id": "Goedel-Pset-...", 
   "informal_statement": "...", "formal_statement_clean": "..."}
]}
```

`index` is the stable id within the pool (1–700); use it verbatim when writing results back, do not change it. Row order is shuffled.

## Output

Write to `A/labels/draft_XX.json` (XX identical to the input):

```json
{"batch": 1, "rows": [
  {"index": 137, "problem_id": "Goedel-Pset-...",
   "verdict": "aligned|weak|partial|misaligned|malformed",
   "error_type": "",
   "evidence": "",
   "confidence": "high|medium|low"}
]}
```

- **All 70 rows, none missing**; copy `index` and `problem_id` verbatim.
- `error_type`: multiple labels separated by `;`; leave empty for `aligned`.
- `evidence`: required for errors; state in one sentence "why it is wrong / what the correct value is"; may be left empty for `aligned`.
- `confidence`: `high` when confident; `medium` when fairly sure; `low` when human re-check is needed (ambiguity, not computable, depends on a missing figure).

## Verdict labels (A1 codebook, frozen)

| Label | Meaning | Counts as error |
|---|---|---|
| `aligned` | Lean proposition matches the informal problem intent (answer correct, hypotheses correct) | No |
| `weak` | Answer correct but the formalization is vacuous: conclusion already in the hypotheses, proposition a tautology, only a constant is checked, hypotheses unsatisfiable | Yes |
| `partial` | Only some sub-questions are done, or only a necessary condition is given (one-sided bound, missing existence, missing steps) | Yes |
| `misaligned` | Proposition wrong, unrelated to the problem intent, contradicting the problem statement | Yes |
| `malformed` | Cannot elaborate (free variables, undeclared bindings, syntax error) | Yes |

Strict error = weak + partial + misaligned + malformed.

## The 8 frozen rules (verbatim)

1. **`weak` counts as an error.** An answer-correct but vacuous formalization (conclusion already in the hypotheses, proposition a tautology, only a constant checked) is not a usable positive.
2. **`unsure` is not allowed.** Every row must get a verdict; if unsure, lower `confidence`.
3. **`partial` counts as an error.** Formalizing only some sub-questions is not the original problem.
4. **Computation problems: the completed answer must be mathematically correct.** A wrong number or a wrong sign means not aligned.
5. **A weakened assertion does not count as aligned.** Replacing an equality with an inequality, giving only a lower/upper bound, or replacing an exact value with an approximate constant all provide only a necessary condition.
6. **Steps that cannot be omitted must be written out.** For example "selling by the whole foot requires rounding up", unit conversion — even when the numbers happen to stay the same in this problem.
7. **Extremal problems must give both optimality and existence.** Proving only "all solutions ≤ M" without asserting "M is attainable" does not count as aligned.
8. **The concept the problem asks about must be asserted.** For example, if it asks for the "greatest common divisor", proving only that "13 has a Bézout representation" is not enough; you must assert that 13 is the gcd.

## Judging procedure

1. First clarify what the informal asks: evaluate / find a range / prove / multiple choice? What are the given conditions?
2. Then look at the Lean: variable types (ℕ/ℤ/ℚ/ℝ), hypotheses, conclusion. Does the conclusion assert the proposition or value the problem asks about?
3. **Numeric problems must actually be computed**, you may use `C:\ProgramData\anaconda3\python.exe`. Do not go by intuition.
4. Check whether the hypotheses match the problem statement: a missing condition, an added condition, or a reversed condition direction all count as errors.
5. Check the encoding pitfalls below.
6. Conclusion correct but only a necessary condition / one-sided bound / missing existence → `partial` + `weak_claim`.
7. Hypotheses contradictory or unsatisfiable → the proposition is vacuous → `weak` + `vacuous`.
8. Cannot elaborate (free variables, undeclared bindings, syntax error) → `malformed` + `encoding_bug`; when the syntax is uncertain judge by semantics, do not overuse `malformed`.

## Encoding pitfall list (important)

- **ℕ/ℤ division rounds/truncates**: `a/b` over ℕ is floor. When a fraction in the problem is written with `/`, check whether it turned into a rounded division (e.g. `(k-1)/3`).
- **Degrees vs radians**: `Real.sin/cos/tan` take radians. When the problem says degrees, passing 90, 180 and the like straight in is almost certainly wrong (often making the proposition false); if you can construct a counterexample, write it into evidence.
- **Division by zero**: in Lean `a/0 = 0`. A rational identity under `∀x` gains an extra constraint at the poles, which may make the hypotheses unsatisfiable (→ `weak/vacuous`) or make the proposition false.
- **Binary / decimal**: `1101 * 111 = 1001111` in Lean is a decimal number, not binary.
- **Wrong type**: the problem over integers with Lean using ℝ is usually acceptable; but if that changes a rounding/integrality conclusion, judge it wrong.
- **Multiple theorems**: one `formal_statement` may contain several `theorem/lemma/example`. Judge by the main theorem corresponding to the problem; main theorem asserting something wrong → wrong; auxiliary theorems true but irrelevant do not affect `aligned`.
- **Multiple-choice problems**: Lean asserting the content of the correct option = `aligned`; asserting a wrong option = `misaligned`.
- **The answer may be written in the conclusion**; if the answer also appears in the hypotheses (circular) → `weak`.
- **Extremum / range**: must cover both optimality and existence; giving only `≤ M` / `≥ m` without attainability → `partial` + `weak_claim`.

## Judging criteria

- Judge by **the actual semantics of the Lean**, not by "what the author meant to write".
- Proposition false (an example satisfying the hypotheses but violating the conclusion can be given) → `misaligned` + `false_claim`; if it stems from an encoding defect, also add `encoding_bug`.
- Proposition true but hypotheses unsatisfiable → `weak` + `vacuous`, not `aligned`.
- Proposition true, conclusion is the problem's answer, hypotheses match the problem statement → `aligned`. A missing proof does not matter (the proofs have been deleted).
- If unsure mark `medium/low`; do not force `aligned` just so it "looks aligned", and do not mark a correct formalization wrong just to be strict.

## Quality requirements

- Judge each row independently; even similar problems can have one right and one wrong.
- For numeric problems, write the correct value or a counterexample into evidence.
- Do not read any file under `A/annotations/` (that is the answer key / calibration set), and do not modify `batch_*.json`.
- Self-check when done: the JSON parses, `rows` length = 70, `index` has no duplicates.
- When finished, reply with: batch number, row count, counts per verdict, and the list of index values with `confidence=low`.

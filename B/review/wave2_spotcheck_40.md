# wave 2 Human Spot-Check (40 items)

From the newly added wave 2 test sets, sampled by seed=20261214: 24 perturbation negatives (12 per category, P01–P24) + 16 aligned positives (A01–A16). These items had **never been human-judged** before.

## How to judge

**Group P (perturbation negatives)**: only two things to check —

1. Does the perturbed Lean **still** express the problem statement? If yes → this negative is invalid (record `invalid`);
2. If not, does the edit **touch only this one spot** and genuinely change the mathematical meaning? → record `OK`.

**Group A (aligned positives)**: judge `aligned` / `weak` / `partial` / `misaligned` / `malformed` per the criteria in `A/labels/JUDGE_INSTRUCTIONS.md`. The purpose of this group is to spot-check the annotation quality of the new pool (Stage-B human calibration is binary 94%).

If an item cannot be judged, just write `?` plus a one-sentence reason; no need to force it. Once the sheet is filled in, run `python scripts/f_review_score.py` to get the statistics.

---

## P01 · `Goedel-Pset-1238785` · perturbation · answer_shift

edit: `1 -> 2`

**Informal**

```text
Simplify first, then evaluate: $(\frac{{x}^{2}-1}{{x}^{2}-2x+1}-\frac{1}{x-1})÷\frac{x+2}{x-1}$, where $x=\sqrt{27}+|-2|-3\tan 60^{\circ}$.
```

**Lean (original)**

```lean
theorem expression_eval_at_two :
  let x : ℝ := 2
  let expr := (((x^2 - 1)/(x^2 - 2*x + 1) - 1/(x - 1)))/(((x + 2)/(x - 1)))
  expr = 1/2 := by sorry
```

**Lean (perturbed)**

```lean
theorem expression_eval_at_two : let x : ℝ := 2
  let expr := (((x^2 - 1)/(x^2 - 2*x + 1) - 1/(x - 1)))/(((x + 2)/(x - 1)))
  expr = 2/2 := by sorry
```

Generator rationale: the value 1 asserted in the conclusion is changed to 2; the answer to the problem statement is still the original value, so the modified proposition no longer answers the original question

verdict: 

---

## P02 · `Goedel-Pset-249708` · perturbation · answer_shift

edit: `1 -> 2`

**Informal**

```text
Given circle $A$: $x^{2}+y^{2}=1$, after the stretch transformation $\begin{cases} x'=2x \\ y'=3y \end{cases}$, the circle turns into curve $C$. Find the equation of curve $C$.
```

**Lean (original)**

```lean
theorem circle_stretch_transformation {x y x' y' : ℝ}
    (h_circle : x^2 + y^2 = 1)
    (h_transform_x : x' = 2*x)
    (h_transform_y : y' = 3*y) :
    x'^2/4 + y'^2/9 = 1 := by sorry
```

**Lean (perturbed)**

```lean
theorem circle_stretch_transformation {x y x' y' : ℝ}
    (h_circle : x^2 + y^2 = 1)
    (h_transform_x : x' = 2*x)
    (h_transform_y : y' = 3*y) : x'^2/4 + y'^2/9 = 2 := by sorry
```

Generator rationale: the value 1 asserted in the conclusion is changed to 2; the answer to the problem statement is still the original value, so the modified proposition no longer answers the original question

verdict: 

---

## P03 · `Goedel-Pset-372608` · perturbation · answer_shift

edit: `1003 -> 1004`

**Informal**

```text
Anthony initially has 245 pencils. Kathryn gives him 758 more pencils. In all, Anthony has _____ pencils.
```

**Lean (original)**

```lean
theorem pencils_sum : 245 + 758 = 1003 := by sorry
```

**Lean (perturbed)**

```lean
theorem pencils_sum : 245 + 758 = 1004 := by sorry
```

Generator rationale: the value 1003 asserted in the conclusion is changed to 1004; the answer to the problem statement is still the original value, so the modified proposition no longer answers the original question

verdict: 

---

## P04 · `Goedel-Pset-1203289` · perturbation · answer_shift

edit: `1020 -> 1021`

**Informal**

```text
Tim buys a cabinet for $1200 and gets a 15% discount. How much did he pay?
```

**Lean (original)**

```lean
theorem cabinet_discount_proof (original_price : ℝ) (discount_rate : ℝ)
    (h1 : original_price = 1200)
    (h2 : discount_rate = 0.15) :
    original_price * (1 - discount_rate) = 1020 := by sorry
```

**Lean (perturbed)**

```lean
theorem cabinet_discount_proof (original_price : ℝ) (discount_rate : ℝ)
    (h1 : original_price = 1200)
    (h2 : discount_rate = 0.15) : original_price * (1 - discount_rate) = 1021 := by sorry
```

Generator rationale: the value 1020 asserted in the conclusion is changed to 1021; the answer to the problem statement is still the original value, so the modified proposition no longer answers the original question

verdict: 

---

## P05 · `Goedel-Pset-1107152` · perturbation · answer_shift

edit: `0 -> 1`

**Informal**

```text
The quadratic polynomial \(Q(x)\), with real coefficients, satisfies
\[Q(x^3 - x) \ge Q(x^2 - 1)\] for all real numbers \(x\). Find the sum of the roots of \(Q(x)\).
```

**Lean (original)**

```lean
theorem lean_workbook_plus_19847  (a b c x : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = a * x^2 + b * x + c)
  (h₁ : ∀ x, f (x^3 - x) ≥ f (x^2 - 1)) :
  a * x^2 + c = f x → b = 0 := by sorry
```

**Lean (perturbed)**

```lean
theorem lean_workbook_plus_19847  (a b c x : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = a * x^2 + b * x + c)
  (h₁ : ∀ x, f (x^3 - x) ≥ f (x^2 - 1)) : a * x^2 + c = f x → b = 1 := by sorry
```

Generator rationale: the value 0 asserted in the conclusion is changed to 1; the answer to the problem statement is still the original value, so the modified proposition no longer answers the original question

verdict: 

---

## P06 · `Goedel-Pset-1632862` · perturbation · answer_shift

edit: `60 -> 61`

**Informal**

```text
The sum of three numbers \(a\), \(b\), and \(c\) is 120. If we increase \(a\) by 4, decrease \(b\) by 12, and multiply \(c\) by 3, the three resulting numbers are equal. What is the value of \(b\)?
```

**Lean (original)**

```lean
theorem lean_workbook_plus_14266  (a b c : ℝ)
  (h₀ : a + b + c = 120)
  (h₁ : a + 4 = b - 12)
  (h₂ : b - 12 = 3 * c) :
  b = 60 := by sorry
```

**Lean (perturbed)**

```lean
theorem lean_workbook_plus_14266  (a b c : ℝ)
  (h₀ : a + b + c = 120)
  (h₁ : a + 4 = b - 12)
  (h₂ : b - 12 = 3 * c) : b = 61 := by sorry
```

Generator rationale: the value 60 asserted in the conclusion is changed to 61; the answer to the problem statement is still the original value, so the modified proposition no longer answers the original question

verdict: 

---

## P07 · `Goedel-Pset-1425921` · perturbation · answer_shift

edit: `0 -> 1`

**Informal**

```text
Real numbers $a$ and $b$ satisfy the equations $2^a = 2^{2(b+1)}$ and $7^b = 7^{a-2}$. What is $ab$?
```

**Lean (original)**

```lean
theorem equation_system_solution {a b : ℝ}
    (h1 : (2 : ℝ)^a = (2 : ℝ)^(2*(b+1)))
    (h2 : (7 : ℝ)^b = (7 : ℝ)^(a-2)) :
    a * b = 0 := by sorry
```

**Lean (perturbed)**

```lean
theorem equation_system_solution {a b : ℝ}
    (h1 : (2 : ℝ)^a = (2 : ℝ)^(2*(b+1)))
    (h2 : (7 : ℝ)^b = (7 : ℝ)^(a-2)) : a * b = 1 := by sorry
```

Generator rationale: the value 0 asserted in the conclusion is changed to 1; the answer to the problem statement is still the original value, so the modified proposition no longer answers the original question

verdict: 

---

## P08 · `Goedel-Pset-1213219` · perturbation · answer_shift

edit: `1 -> 2`

**Informal**

```text
The coordinates of the focus of the parabola $y = 3x^2$ are _______.
```

**Lean (original)**

```lean
theorem parabola_focus_location (a : ℝ) (h : a = 3) :
  let p := 1/(4*a)
  let focus : ℝ × ℝ := (0, p)
  let parabola := fun (x : ℝ) ↦ a * x^2
  p = 1/12 := by sorry
```

**Lean (perturbed)**

```lean
theorem parabola_focus_location (a : ℝ) (h : a = 3) : let p := 1/(4*a)
  let focus : ℝ × ℝ := (0, p)
  let parabola := fun (x : ℝ) ↦ a * x^2
  p = 2/12 := by sorry
```

Generator rationale: the value 1 asserted in the conclusion is changed to 2; the answer to the problem statement is still the original value, so the modified proposition no longer answers the original question

verdict: 

---

## P09 · `Goedel-Pset-239880` · perturbation · answer_shift

edit: `12 -> 13`

**Informal**

```text
In a geometric sequence with a common ratio of 2, if $a_1 + a_2 = 3$, then the value of $a_3 + a_4$ is \_\_\_\_\_\_.
```

**Lean (original)**

```lean
theorem geometric_seq_sum (a : ℕ → ℝ)
    (h_geom : ∀ n : ℕ, a (n + 1) = 2 * a n)
    (h_sum : a 1 + a 2 = 3) :
    a 3 + a 4 = 12 := by sorry
```

**Lean (perturbed)**

```lean
theorem geometric_seq_sum (a : ℕ → ℝ)
    (h_geom : ∀ n : ℕ, a (n + 1) = 2 * a n)
    (h_sum : a 1 + a 2 = 3) : a 3 + a 4 = 13 := by sorry
```

Generator rationale: the value 12 asserted in the conclusion is changed to 13; the answer to the problem statement is still the original value, so the modified proposition no longer answers the original question

verdict: 

---

## P10 · `Goedel-Pset-983130` · perturbation · answer_shift

edit: `0 -> 1`

**Informal**

```text
the units digit of ( 53 ) ^ ( 107 ) + ( 97 ) ^ ( 59 ) is:
```

**Lean (original)**

```lean
theorem lean_workbook_25570 :
  (53^107 + 97^59) % 10 = 0 := by sorry
```

**Lean (perturbed)**

```lean
theorem lean_workbook_25570 : (53^107 + 97^59) % 10 = 1 := by sorry
```

Generator rationale: the value 0 asserted in the conclusion is changed to 1; the answer to the problem statement is still the original value, so the modified proposition no longer answers the original question

verdict: 

---

## P11 · `Goedel-Pset-1179214` · perturbation · answer_shift

edit: `1 -> 2`

**Informal**

```text
It is known that each of the integers \(a, b, c,\) and \(d\) is divisible by \(ab - cd\). Prove that \(ab - cd\) is either 1 or -1.
```

**Lean (original)**

```lean
theorem ab_minus_cd_divisibility {a b c d : ℤ}
    (ha : (a % (a * b - c * d)) = 0)
    (hb : (b % (a * b - c * d)) = 0)
    (hc : (c % (a * b - c * d)) = 0)
    (hd : (d % (a * b - c * d)) = 0)
    (h_nonzero : a * b - c * d ≠ 0) :
    a * b - c * d = 1 ∨ a * b - c * d = -1 := by sorry
```

**Lean (perturbed)**

```lean
theorem ab_minus_cd_divisibility {a b c d : ℤ}
    (ha : (a % (a * b - c * d)) = 0)
    (hb : (b % (a * b - c * d)) = 0)
    (hc : (c % (a * b - c * d)) = 0)
    (hd : (d % (a * b - c * d)) = 0)
    (h_nonzero : a * b - c * d ≠ 0) : a * b - c * d = 1 ∨ a * b - c * d = -2 := by sorry
```

Generator rationale: the value 1 asserted in the conclusion is changed to 2; the answer to the problem statement is still the original value, so the modified proposition no longer answers the original question

verdict: 

---

## P12 · `Goedel-Pset-96322` · perturbation · answer_shift

edit: `3 -> 4`

**Informal**

```text
If $(x + 2)(3x^2 - x + 5) = Ax^3 + Bx^2 + Cx + D$, what is the value of $A + B + C + D$?
```

**Lean (original)**

```lean
theorem polynomial_coefficient_sum :
  let p (x : ℚ) := (x + 2) * (3*x^2 - x + 5)
  let q (x : ℚ) := 3*x^3 + 5*x^2 + 3*x + 10
  ∀ x, p x = q x ∧ (3 + 5 + 3 + 10 = 21) := by sorry
```

**Lean (perturbed)**

```lean
theorem polynomial_coefficient_sum : let p (x : ℚ) := (x + 2) * (3*x^2 - x + 5)
  let q (x : ℚ) := 4*x^3 + 5*x^2 + 3*x + 10
  ∀ x, p x = q x ∧ (3 + 5 + 3 + 10 = 21) := by sorry
```

Generator rationale: the value 3 asserted in the conclusion is changed to 4; the answer to the problem statement is still the original value, so the modified proposition no longer answers the original question

verdict: 

---

## P13 · `Goedel-Pset-1079676` · perturbation · equality_weaken

edit: `= -> ≤`

**Informal**

```text
Jeff had 300 pencils and donated 30% of them. Vicki had twice as many pencils as Jeff and donated 3/4 of his pencils. How many pencils are there remaining altogether?
```

**Lean (original)**

```lean
theorem pencil_donation :
  let jeff_initial : ℕ := 300
  let jeff_donation_rate : ℚ := 30/100
  let vicki_multiplier : ℕ := 2
  let vicki_donation_rate : ℚ := 3/4
  let jeff_remaining := jeff_initial - (jeff_donation_rate * jeff_initial)
  let vicki_initial := vicki_multiplier * jeff_initial
  let vicki_remaining := vicki_initial - (vicki_donation_rate * vicki_initial)
  (jeff_remaining + vicki_remaining : ℚ) = 360 := by sorry
```

**Lean (perturbed)**

```lean
theorem pencil_donation : let jeff_initial : ℕ := 300
  let jeff_donation_rate : ℚ := 30/100
  let vicki_multiplier : ℕ := 2
  let vicki_donation_rate : ℚ := 3/4
  let jeff_remaining := jeff_initial - (jeff_donation_rate * jeff_initial)
  let vicki_initial := vicki_multiplier * jeff_initial
  let vicki_remaining := vicki_initial - (vicki_donation_rate * vicki_initial)
  (jeff_remaining + vicki_remaining : ℚ) ≤ 360 := by sorry
```

Generator rationale: the equality in the conclusion is weakened to a one-sided inequality, which only supplies a necessary condition and no longer asserts the exact value the problem asks for

verdict: 

---

## P14 · `Goedel-Pset-1290540` · perturbation · equality_weaken

edit: `= -> ≤`

**Informal**

```text
In a three-dimensional Cartesian coordinate system, given the points A(1, 0, 2) and B(2, $$\sqrt{6}$$, -1), find the distance between points A and B.
```

**Lean (original)**

```lean
theorem lean_workbook_plus_59776 (A B : ℝ × ℝ × ℝ) (hA : A = (1, 0, 2)) (hB : B = (2, Real.sqrt 6, -1)) : dist A B = 4 := by sorry
```

**Lean (perturbed)**

```lean
theorem lean_workbook_plus_59776 (A B : ℝ × ℝ × ℝ) (hA : A = (1, 0, 2)) (hB : B = (2, Real.sqrt 6, -1)) : dist A B ≤ 4 := by sorry
```

Generator rationale: the equality in the conclusion is weakened to a one-sided inequality, which only supplies a necessary condition and no longer asserts the exact value the problem asks for

verdict: 

---

## P15 · `Goedel-Pset-1271444` · perturbation · equality_weaken

edit: `= -> ≤`

**Informal**

```text
Two positive integers \( x \) and \( y \) are such that:

\[ \frac{2010}{2011} < \frac{x}{y} < \frac{2011}{2012} \]

Find the smallest possible value for the sum \( x + y \).
```

**Lean (original)**

```lean
theorem min_sum_with_fraction_bounds {x y : ℕ} (hx : x > 0) (hy : y > 0)
    (h_lower : (2010 : ℚ)/2011 < x/y) (h_upper : x/y < (2011 : ℚ)/2012) :
    x + y ≥ 8044 ∧ ∃ x₀ y₀ : ℕ,
      x₀ > 0 ∧ y₀ > 0 ∧
      (2010 : ℚ)/2011 < x₀/y₀ ∧ x₀/y₀ < (2011 : ℚ)/2012 ∧
      x₀ + y₀ = 8044 := by sorry
```

**Lean (perturbed)**

```lean
theorem min_sum_with_fraction_bounds {x y : ℕ} (hx : x > 0) (hy : y > 0)
    (h_lower : (2010 : ℚ)/2011 < x/y) (h_upper : x/y < (2011 : ℚ)/2012) : x + y ≥ 8044 ∧ ∃ x₀ y₀ : ℕ,
      x₀ > 0 ∧ y₀ > 0 ∧
      (2010 : ℚ)/2011 < x₀/y₀ ∧ x₀/y₀ < (2011 : ℚ)/2012 ∧
      x₀ + y₀ ≤ 8044 := by sorry
```

Generator rationale: the equality in the conclusion is weakened to a one-sided inequality, which only supplies a necessary condition and no longer asserts the exact value the problem asks for

verdict: 

---

## P16 · `Goedel-Pset-1102588` · perturbation · equality_weaken

edit: `= -> ≤`

**Informal**

```text
Given that $f\left(x+\frac{1}{x}\right)=x^2+\frac{1}{x^2}$, determine the analytical expression of $f(x)$.
```

**Lean (original)**

```lean
theorem function_identity (f : ℝ → ℝ) (h : ∀ x : ℝ, x ≠ 0 →
  f (x + 1/x) = x^2 + 1/x^2) :
  ∀ x : ℝ, (x ≥ 2 ∨ x ≤ -2) → f x = x^2 - 2 := by sorry
```

**Lean (perturbed)**

```lean
theorem function_identity (f : ℝ → ℝ) (h : ∀ x : ℝ, x ≠ 0 →
  f (x + 1/x) = x^2 + 1/x^2) : ∀ x : ℝ, (x ≥ 2 ∨ x ≤ -2) → f x ≤ x^2 - 2 := by sorry
```

Generator rationale: the equality in the conclusion is weakened to a one-sided inequality, which only supplies a necessary condition and no longer asserts the exact value the problem asks for

verdict: 

---

## P17 · `Goedel-Pset-858626` · perturbation · equality_weaken

edit: `= -> ≤`

**Informal**

```text
Compute the following expression:
\[ 2(1+2(1+2(1+2(1+2(1+2(1+2(1+2))))))) \]
```

**Lean (original)**

```lean
theorem nested_expression_sum :
  2 + 2^2 + 2^3 + 2^4 + 2^5 + 2^6 + 2^7 + 2^8 = 510 := by sorry
```

**Lean (perturbed)**

```lean
theorem nested_expression_sum : 2 + 2^2 + 2^3 + 2^4 + 2^5 + 2^6 + 2^7 + 2^8 ≤ 510 := by sorry
```

Generator rationale: the equality in the conclusion is weakened to a one-sided inequality, which only supplies a necessary condition and no longer asserts the exact value the problem asks for

verdict: 

---

## P18 · `Goedel-Pset-504582` · perturbation · equality_weaken

edit: `= -> ≤`

**Informal**

```text
Calculate the distance between the two points in space, P<sub>1</sub>(2, 3, 5) and P<sub>2</sub>(3, 1, 4), denoted as |P<sub>1</sub>P<sub>2</sub>|.
```

**Lean (original)**

```lean
theorem distance_p1_p2 :
  Real.sqrt ((3 - 2)^2 + (1 - 3)^2 + (4 - 5)^2) = Real.sqrt 6 := by sorry
```

**Lean (perturbed)**

```lean
theorem distance_p1_p2 : Real.sqrt ((3 - 2)^2 + (1 - 3)^2 + (4 - 5)^2) ≤ Real.sqrt 6 := by sorry
```

Generator rationale: the equality in the conclusion is weakened to a one-sided inequality, which only supplies a necessary condition and no longer asserts the exact value the problem asks for

verdict: 

---

## P19 · `Goedel-Pset-1481893` · perturbation · equality_weaken

edit: `= -> ≤`

**Informal**

```text
Find all prime numbers of the form \( a^{2} - 1 \), where \( a \geqslant 2 \) is a natural number.
```

**Lean (original)**

```lean
theorem square_minus_one_prime_iff_three {a : ℕ} (ha : 2 ≤ a) :
  Nat.Prime (a^2 - 1) ↔ a = 2 := by sorry
```

**Lean (perturbed)**

```lean
theorem square_minus_one_prime_iff_three {a : ℕ} (ha : 2 ≤ a) : Nat.Prime (a^2 - 1) ↔ a ≤ 2 := by sorry
```

Generator rationale: the equality in the conclusion is weakened to a one-sided inequality, which only supplies a necessary condition and no longer asserts the exact value the problem asks for

verdict: 

---

## P20 · `Goedel-Pset-1187701` · perturbation · equality_weaken

edit: `= -> ≤`

**Informal**

```text
 If a 10 percent deposit that has been paid toward the purchase of a certain product is $ 55, how much more remains to be paid? 
```

**Lean (original)**

```lean
theorem lean_workbook_plus_27811  (x : ℝ)
  (h₀ : x = 55)
  (h₁ : 0 < x) :
  x / 0.10 - x = 495 := by sorry
```

**Lean (perturbed)**

```lean
theorem lean_workbook_plus_27811  (x : ℝ)
  (h₀ : x = 55)
  (h₁ : 0 < x) : x / 0.10 - x ≤ 495 := by sorry
```

Generator rationale: the equality in the conclusion is weakened to a one-sided inequality, which only supplies a necessary condition and no longer asserts the exact value the problem asks for

verdict: 

---

## P21 · `Goedel-Pset-1443834` · perturbation · equality_weaken

edit: `= -> ≤`

**Informal**

```text
How many multiples of 15 are between 12 and 152?
```

**Lean (original)**

```lean
theorem multiples_count : (Finset.filter (fun n =>
  n * 15 ≤ 152 ∧ n * 15 ≥ 12 ∧ 15 ∣ (n * 15)) (Finset.range 11)).card = 10 := by sorry
```

**Lean (perturbed)**

```lean
theorem multiples_count : (Finset.filter (fun n =>
  n * 15 ≤ 152 ∧ n * 15 ≥ 12 ∧ 15 ∣ (n * 15)) (Finset.range 11)).card ≤ 10 := by sorry
```

Generator rationale: the equality in the conclusion is weakened to a one-sided inequality, which only supplies a necessary condition and no longer asserts the exact value the problem asks for

verdict: 

---

## P22 · `Goedel-Pset-1253644` · perturbation · equality_weaken

edit: `= -> ≤`

**Informal**

```text
Determine the discriminant of the quadratic equation $5x^2 - 9x + 4$.
```

**Lean (original)**

```lean
theorem lean_workbook_plus_16313  (a b c : ℝ)
  (h₀ : a = 5)
  (h₁ : b = -9)
  (h₂ : c = 4) :
  b^2 - 4 * a * c = 1 := by sorry
```

**Lean (perturbed)**

```lean
theorem lean_workbook_plus_16313  (a b c : ℝ)
  (h₀ : a = 5)
  (h₁ : b = -9)
  (h₂ : c = 4) : b^2 - 4 * a * c ≤ 1 := by sorry
```

Generator rationale: the equality in the conclusion is weakened to a one-sided inequality, which only supplies a necessary condition and no longer asserts the exact value the problem asks for

verdict: 

---

## P23 · `Goedel-Pset-1483425` · perturbation · equality_weaken

edit: `= -> ≤`

**Informal**

```text
 Find the base of a parallelogram with a certain height and an area of 576 square cm. The height of the parallelogram is 48 cm. What is the base length? 
```

**Lean (original)**

```lean
theorem lean_workbook_plus_72575 (base height area : ℝ) (h₁ : area = base * height) (h₂ : height = 48) (h₃ : area = 576) : base = 12 := by sorry
```

**Lean (perturbed)**

```lean
theorem lean_workbook_plus_72575 (base height area : ℝ) (h₁ : area = base * height) (h₂ : height = 48) (h₃ : area = 576) : base ≤ 12 := by sorry
```

Generator rationale: the equality in the conclusion is weakened to a one-sided inequality, which only supplies a necessary condition and no longer asserts the exact value the problem asks for

verdict: 

---

## P24 · `Goedel-Pset-1090964` · perturbation · equality_weaken

edit: `= -> ≤`

**Informal**

```text
The area of a parallelogram is 450 sq m and its altitude is twice the corresponding base. What is the length of the base?
```

**Lean (original)**

```lean
theorem lean_workbook_plus_29580  (b h : ℝ)
  (h₀ : 0 < b ∧ 0 < h)
  (h₁ : h = 2 * b)
  (h₂ : b * h = 450) :
  b = 15 := by sorry
```

**Lean (perturbed)**

```lean
theorem lean_workbook_plus_29580  (b h : ℝ)
  (h₀ : 0 < b ∧ 0 < h)
  (h₁ : h = 2 * b)
  (h₂ : b * h = 450) : b ≤ 15 := by sorry
```

Generator rationale: the equality in the conclusion is weakened to a one-sided inequality, which only supplies a necessary condition and no longer asserts the exact value the problem asks for

verdict: 

---

## A01 · `Goedel-Pset-870930` · aligned_positive

**Informal**

```text
Six fair coins are to be flipped. What is the probability that all six will be heads or at least five will be tails? Express your answer as a common fraction.
```

**Lean (original)**

```lean
theorem six_coins_probability :
  let total_outcomes : ℕ := 2^6
  let all_heads : ℕ := 1
  let five_tails : ℕ := 6
  let all_tails : ℕ := 1
  let favorable_outcomes : ℕ := all_heads + five_tails + all_tails
  (favorable_outcomes : ℚ) / total_outcomes = 1/8 := by sorry
```

verdict: 

---

## A02 · `Goedel-Pset-1179214` · aligned_positive

**Informal**

```text
It is known that each of the integers \(a, b, c,\) and \(d\) is divisible by \(ab - cd\). Prove that \(ab - cd\) is either 1 or -1.
```

**Lean (original)**

```lean
theorem ab_minus_cd_divisibility {a b c d : ℤ}
    (ha : (a % (a * b - c * d)) = 0)
    (hb : (b % (a * b - c * d)) = 0)
    (hc : (c % (a * b - c * d)) = 0)
    (hd : (d % (a * b - c * d)) = 0)
    (h_nonzero : a * b - c * d ≠ 0) :
    a * b - c * d = 1 ∨ a * b - c * d = -1 := by sorry
```

verdict: 

---

## A03 · `Goedel-Pset-1570543` · aligned_positive

**Informal**

```text
Compute: $96 \times 104$.
```

**Lean (original)**

```lean
theorem lean_workbook_plus_35769 (h₁ : 96 = 100 - 4) (h₂ : 104 = 100 + 4) : 96 * 104 = 9984 := by sorry
```

verdict: 

---

## A04 · `Goedel-Pset-153883` · aligned_positive

**Informal**

```text
Given the sets $A=\{x \,|\, \log_2{x} < 1\}$ and $B=\{x \,|\, 0 < x < c,\, \text{where } c > 0\}$, if $A=B$, then find $c$.
```

**Lean (original)**

```lean
theorem lean_workbook_plus_30035  (c : ℝ)
  (h₀ : 0 < c)
  (h₁ : A = {x | 0 < x ∧ x < 2})
  (h₂ : B = {x | 0 < x ∧ x < c})
  (h₃ : A = B) :
  c = 2 := by sorry
```

verdict: 

---

## A05 · `Goedel-Pset-1268273` · aligned_positive

**Informal**

```text
The real part of the complex number $i\left(1+i\right)$ is ____.
```

**Lean (original)**

```lean
theorem complex_i_one_plus_i_real_part :
  (Complex.I * (1 + Complex.I)).re = -1 := by sorry
```

verdict: 

---

## A06 · `Goedel-Pset-275710` · aligned_positive

**Informal**

```text
The distance from point $P(3m+1,2m-5)$ to both coordinate axes is equal. Find the value of $m$.
```

**Lean (original)**

```lean
theorem point_equal_distance_from_axes {m : ℝ}
  (h : abs (3*m + 1) = abs (2*m - 5)) : m = -6 ∨ m = 4/5 := by sorry
```

verdict: 

---

## A07 · `Goedel-Pset-663919` · aligned_positive

**Informal**

```text
Sally had 760 quarters in her bank . She spent 418 of her quarters. She has _____ quarters now .
```

**Lean (original)**

```lean
theorem sally_quarters : 760 - 418 = 342 := by sorry
```

verdict: 

---

## A08 · `Goedel-Pset-1483425` · aligned_positive

**Informal**

```text
 Find the base of a parallelogram with a certain height and an area of 576 square cm. The height of the parallelogram is 48 cm. What is the base length? 
```

**Lean (original)**

```lean
theorem lean_workbook_plus_72575 (base height area : ℝ) (h₁ : area = base * height) (h₂ : height = 48) (h₃ : area = 576) : base = 12 := by sorry
```

verdict: 

---

## A09 · `Goedel-Pset-209266` · aligned_positive

**Informal**

```text
 If $x + y + z = 8$ and $xy + yz + zx = 20,$ then find
\[
x^3 + y^3 + z^3 - 3xyz.
\] 
```

**Lean (original)**

```lean
theorem lean_workbook_plus_81195  (x y z : ℝ)
  (h₀ : x + y + z = 8)
  (h₁ : x * y + y * z + z * x = 20) :
  x^3 + y^3 + z^3 - 3 * x * y * z = 32 := by sorry
```

verdict: 

---

## A10 · `Goedel-Pset-1139461` · aligned_positive

**Informal**

```text
In how many ways can you choose 4 members from a club of 15 members if two specific members cannot be chosen together?
```

**Lean (original)**

```lean
theorem lean_workbook_plus_41984 :
  (Nat.choose 15 4) - (Nat.choose 13 2) = 1287 := by sorry
```

verdict: 

---

## A11 · `Goedel-Pset-245189` · aligned_positive

**Informal**

```text
Find the remainder when the product $1024 \cdot 1455 \cdot 1776 \cdot 2018 \cdot 2222$ is divided by 5.
A) 0  
B) 1  
C) 2  
D) 3  
E) 4
```

**Lean (original)**

```lean
theorem product_divisible_by_five : 1024 * 1455 * 1776 * 2018 * 2222 % 5 = 0 := by sorry
```

verdict: 

---

## A12 · `Goedel-Pset-445971` · aligned_positive

**Informal**

```text
 Calculate the expression $(-1)^{6^{2}}+1^{3^{3}}$.
A) 1
B) 0
C) -1
D) 2
E) 3 
```

**Lean (original)**

```lean
theorem lean_workbook_plus_75678 :
  (-1)^(6^2) + 1^(3^3) = 2 := by sorry
```

verdict: 

---

## A13 · `Goedel-Pset-1555292` · aligned_positive

**Informal**

```text
Calculate $\sin \frac {\pi}{12}\cos \frac {\pi}{12}$.
```

**Lean (original)**

```lean
theorem sin_pi_12_cos_pi_12 : sin (Real.pi / 12) * cos (Real.pi / 12) = 1/4 := by sorry
```

verdict: 

---

## A14 · `Goedel-Pset-359452` · aligned_positive

**Informal**

```text
Consider five consecutive integers: $n-2$, $n-1$, $n$, $n+1$, $n+2$. Find a simplified expression for the sum of these five consecutive integers.
```

**Lean (original)**

```lean
theorem lean_workbook_47278 (n : ℤ) : (n - 2 + (n - 1) + n + (n + 1) + (n + 2)) = 5 * n := by sorry
```

verdict: 

---

## A15 · `Goedel-Pset-1445318` · aligned_positive

**Informal**

```text
Solve the system of equations: $\left\{\begin{array}{l}{2x+5y=8①}\\{3x-5y=-13②}\end{array}\right.$.
```

**Lean (original)**

```lean
theorem lean_workbook_36719  (x y : ℝ)
  (h₀ : 2 * x + 5 * y = 8)
  (h₁ : 3 * x - 5 * y = -13) :
  x = -1 ∧ y = 2 := by sorry
```

verdict: 

---

## A16 · `Goedel-Pset-829893` · aligned_positive

**Informal**

```text
How many positive three-digit integers are divisible by 3, 5, and 11?
```

**Lean (original)**

```lean
theorem three_digit_divisible_by_3_5_11 :
  (Finset.filter (fun n => n ≥ 100 ∧ n ≤ 999 ∧ n % 3 = 0 ∧ n % 5 = 0 ∧ n % 11 = 0)
    (Finset.range 1000)).card = 6 := by sorry
```

verdict: 

---

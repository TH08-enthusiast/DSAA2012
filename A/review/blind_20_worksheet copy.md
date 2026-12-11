# Blind re-check worksheet (20 items)

Instructions:

- Judge item by item whether "the Lean proposition is faithful to the meaning of the informal statement"; enter only `aligned` or `not_aligned`.
- See `A/A1_codebook.md` for the criteria. A correct answer that is an empty formalization (the conclusion already sits among the hypotheses, or only constants are checked) counts as **not_aligned**; covering only some of the sub-questions also counts as **not_aligned**.
- Do not open `A/data/labels_200.csv`; it holds the verdicts to compare against.
- Save when you are done, then just let me know.

How to fill in: append the conclusion after the `verdict:` at the end of each item, e.g. `verdict: not_aligned`.

---

## 1. Goedel-Pset-1307722

**Informal**

```text
Let $f : \mathbb{R} \to \mathbb{R}$ be a function such that
\[f(x) f(y) - f(xy) = x^2 + y^2\] for all real numbers $x$ and $y.$

Find the number $n$ of possible values of $f(0)$, and let $s$ be the sum of all possible values of $f(0)$. Calculate $n \times s.$
```

**Lean**

```lean
theorem lean_workbook_plus_21742  (f : ℝ → ℝ)
  (h₀ : ∀ x y, f x * f y - f (x * y) = x^2 + y^2) :
  (f 0) ^ 2 - f 0 = 0 ∧ (∀ x, f x * f 0 - f (x * 0) = x^2) →
  f 0 = 1 ∧ ∀ x, f x = x^2 + 1   := by sorry
```

verdict: T

Reason (optional; one sentence recommended when marking not_aligned):

---

## 2. Goedel-Pset-1309202

**Informal**

```text
If $$\sin\left(-\frac{3}{2}\pi+\alpha\right)<0$$ and $$\cos\left(\frac{3}{2}\pi+\alpha\right)>0$$, then the terminal side of $\alpha$ is in the $\boxed{\text{second}}$ quadrant.
```

**Lean**

```lean
/-- 
If for some angle α, sin(-3π/2 + α) < 0 and cos(3π/2 + α) > 0,
then sin(α) > 0 and cos(α) < 0 (which means α is in the second quadrant)
-/
theorem angle_in_second_quadrant (α : ℝ) 
    (h1 : sin (-3/2 * Real.pi + α) < 0)
    (h2 : cos (3/2 * Real.pi + α) > 0) : 
    sin α > 0 ∧ cos α < 0 := by sorry
```

verdict: T

Reason (optional; one sentence recommended when marking not_aligned):

---

## 3. Goedel-Pset-1301841

**Informal**

```text
The figure involves three circular arcs with a radius of 3 units each, intersecting at points of tangency and each having a central angle of 90 degrees. These arcs are arranged to form a curved triangle. Calculate the area of the region enclosed by the arcs and express the area in the form \(a + b\sqrt{c} - d\pi\) square units, where \(\sqrt{c}\) represents a radical in simplest form. Determine the value of \(a + b + c + d\).
```

**Lean**

```lean
/-The figure involves three circular arcs with a radius of 3 units each, intersecting at points of tangency and each having a central angle of 90 degrees. These arcs are arranged to form a curved triangle. Calculate the area of the region enclosed by the arcs and express the area in the form \(a + b\sqrt{c} - d\pi\) square units, where \(\sqrt{c}\) represents a radical in simplest form. Determine the value of \(a + b + c + d\).-/ 
theorem lean_workbook_plus_69731  (a b c d : ℝ)
  (h₀ : a = -9)
  (h₁ : b = 0)
  (h₂ : c = 0)
  (h₃ : d = 27 / 4)
  (h₄ : 0 < 27 / 4) :
  a + b + c + d = -2.25   := by sorry
```

verdict: F

Reason (optional; one sentence recommended when marking not_aligned):

---

## 4. Goedel-Pset-1300305

**Informal**

```text
Find the GCD $d$ of the integers 663 and 182, and integers $u, v \in \mathbb{Z}$ such that $d = 663u + 182v$.
```

**Lean**

```lean
/-- The GCD of 663 and 182 is 13, and this equals 663 * 11 + 182 * (-3) -/
theorem gcd_663_182 : ∃ d u v : ℤ, d = 13 ∧ d = 663 * u + 182 * v := by sorry
```

verdict: F

Reason (optional; one sentence recommended when marking not_aligned):

---

## 5. Goedel-Pset-1301098

**Informal**

```text
What is the volume of a cube whose surface area is three times that of a cube with volume 8?
A) $12\sqrt{3}$
B) $18\sqrt{3}$
C) $24\sqrt{3}$
D) $36\sqrt{3}$
E) $48\sqrt{3}$
```

**Lean**

```lean
/-- Given a cube with volume 8, if another cube has surface area three times the first cube,
    then its volume is 24√3. -/
theorem cube_volume_problem : 
  let cube1_vol := 8
  let cube1_side := (cube1_vol : ℝ) ^ (1/3 : ℝ)
  let cube1_area := 6 * cube1_side ^ 2
  let cube2_area := 3 * cube1_area
  let cube2_side := Real.sqrt (cube2_area / 6)
  let cube2_vol := cube2_side ^ 3
  cube2_vol = 24 * Real.sqrt 3 := by
  -- Begin main proof
  intro cube1_vol cube1_side cube1_area cube2_area cube2_side cube2_vol

  -- Step 1: Prove cube1_side = 2
  have h1 : cube1_side = 2 := by
    -- begin proof
    have : (8 : ℝ) ^ (1/3 : ℝ) = 2 := by
      rw [← Real.rpow_def_of_pos (by norm_num)]
      norm_num
    exact this
    -- end proof

  -- Step 2: Calculate cube1_area = 24
  have h2 : cube1_area = 24 := by
    -- begin proof
    rw [h1]
    norm_num
    -- end proof

  -- Step 3: Calculate cube2_area = 72
  have h3 : cube2_area = 72 := by
    -- begin proof
    unfold cube2_area
    rw [h2]
    norm_num
    -- end proof

  -- Step 4: Prove cube2_side = 2√3
  have h4 : cube2_side = 2 * Real.sqrt 3 := by
    -- begin proof
    unfold cube2_side
    rw [h3]
    have : (72 : ℝ) / 6 = 12 := by norm_num
    rw [this]
    have : Real.sqrt 12 = 2 * Real.sqrt 3 := by
      rw [← Real.sqrt_mul (by norm_num)]
      norm_num
    exact this
    -- end proof

  -- Step 5: Calculate final volume
  have h5 : cube2_vol = 24 * Real.sqrt 3 := by
    -- begin proof
    unfold cube2_vol
    rw [h4]
    ring_nf
    have : (2 * Real.sqrt 3) ^ 3 = 24 * Real.sqrt 3 := by
      rw [pow_three]
      ring_nf
      rw [Real.sqrt_sq_eq_abs]
      ring_nf
      rw [abs_of_pos (by norm_num)]
    exact this
    -- end proof

  -- Final conclusion
  exact h5
```

verdict: T

Reason (optional; one sentence recommended when marking not_aligned):

---

## 6. Goedel-Pset-1304402

**Informal**

```text
A cubic polynomial \( p(x) \) satisfies
\[ p(n) = \frac{1}{n^2} \] for \( n = 1, 2, 3, \) and \( 5. \) Find \( p(4). \)
```

**Lean**

```lean
/-- Given a cubic polynomial p(x) satisfying p(n) = 1/n² for n = 1,2,3,5,
    prove that p(4) = -1/30 -/
theorem cubic_polynomial_value (p : ℝ → ℝ) 
    (h_cubic : ∃ (a b c d : ℝ), ∀ x, p x = a*x^3 + b*x^2 + c*x + d)
    (h1 : p 1 = 1)
    (h2 : p 2 = 1/4)
    (h3 : p 3 = 1/9)
    (h5 : p 5 = 1/25) : 
    p 4 = -1/30 := by sorry
```

verdict: T

Reason (optional; one sentence recommended when marking not_aligned):

---

## 7. Goedel-Pset-1307229

**Informal**

```text
For the sequence $\{a_n\}$, the point $P_n(a_n, a_{n+1})$ for any $n \in \mathbb{N}^*$ lies on the graph of the linear function $y = 2x + k$. Given another sequence $\{b_n\}$ satisfying $b_n = a_{n+1} - a_n$ for $n \in \mathbb{N}^*$ and $b_1 \neq 0$:
1. Prove that $\{b_n\}$ is a geometric sequence.
2. Let $S_n$ and $T_n$ be the sum of the first $n$ terms of $\{a_n\}$ and $\{b_n\}$, respectively. Given that $S_6 \neq T_4$ and $S_5 = -9$, find the value of $k$.
```

**Lean**

```lean
/-- 
For sequences {aₙ} and {bₙ} where:
1) Points (aₙ, aₙ₊₁) lie on y = 2x + k for some k
2) bₙ = aₙ₊₁ - aₙ for all n ≥ 1
3) b₁ ≠ 0

Then {bₙ} is a geometric sequence with ratio 2
-/
theorem sequence_is_geometric
  (a : ℕ+ → ℝ) -- sequence aₙ
  (b : ℕ+ → ℝ) -- sequence bₙ
  (k : ℝ) -- the constant in the linear equation
  (h1 : ∀ n : ℕ+, a (n + 1) = 2 * a n + k) -- points lie on y = 2x + k
  (h2 : ∀ n : ℕ+, b n = a (n + 1) - a n) -- definition of bₙ
  (h3 : b 1 ≠ 0) -- b₁ is nonzero
  : ∀ n : ℕ+, b (n + 1) = 2 * b n := by -- then bₙ₊₁ = 2bₙ
  -- Take arbitrary n
  intro n
  -- Expand the definition of bₙ₊₁
  have step1 : b (n + 1) = a (n + 2) - a (n + 1) := by
    -- Use the definition directly
    exact h2 (n + 1)
    -- end proof

  -- Expand a(n+2) using h1
  have step2 : a (n + 2) = 2 * a (n + 1) + k := by
    -- Use h1 directly
    exact h1 (n + 1)
    -- end proof

  -- Expand a(n+1) using h1
  have step3 : a (n + 1) = 2 * a n + k := by
    -- Use h1 directly
    exact h1 n
    -- end proof

  -- Substitute steps 2 and 3 into step1
  have step4 : b (n + 1) = (2 * a (n + 1) + k) - (2 * a n + k) := by
    -- Substitute the expressions
    rw [step1, step2, step3]
    -- end proof

  -- Simplify the right side
  have step5 : (2 * a (n + 1) + k) - (2 * a n + k) = 2 * (a (n + 1) - a n) := by
    -- Basic algebra
    ring
    -- end proof

  -- Use definition of bₙ to complete the proof
  have step6 : 2 * (a (n + 1) - a n) = 2 * b n := by
    -- Use h2
    rw [h2 n]
    -- end proof

  -- Chain the equalities
  rw [step4, step5, step6]
  -- end proof

#check sequence_is_geometric
```

verdict: F

Reason (optional; one sentence recommended when marking not_aligned):

---

## 8. Goedel-Pset-1301445

**Informal**

```text
Let $\alpha>1$ and consider the function $f(x)=x^{\alpha}$ for $x \ge 0$. For $t>0$, define $M(t)$ as the largest area that a triangle with vertices $(0, 0), (s, f(s)), (t, f(t))$ could reach, for $s \in (0,t)$. Let $A(t)$ be the area of the region bounded by the segment with endpoints $(0, 0)$ ,$(t, f(t))$ and the graph of $y =f(x)$.
(a) Show that $A(t)/M(t)$ does not depend on $t$. We denote this value by $c(\alpha)$. Find $c(\alpha)$.
(b) Determine the range of values of $c(\alpha)$ when $\alpha$ varies in the interval $(1, +\infty)$.

[hide=Note]Google translated from [url=http://ciim.uan.edu.co/ciim-2020-pruebas-virtuales/pruebas-virtuales]http://ciim.uan.edu.co/ciim-2020-pruebas-virtuales/pruebas-virtuales[/url][/hide]
```

**Lean**

```lean
/-- The ratio of areas A(t)/M(t) for a power function f(x) = x^α (α > 1) is constant and equals (2-α)/6 -/
theorem power_function_area_ratio (α : ℝ) (h_α : α > 1) :
  let f (x : ℝ) := x ^ α
  let A (t : ℝ) := (t ^ (α + 1)) / (α + 1)  -- Area under the curve
  let M (t : ℝ) := (1/2) * t * (t ^ α)     -- Maximum triangle area
  (A t / M t) = (2 - α) / 6 := by sorry
```

verdict: F

Reason (optional; one sentence recommended when marking not_aligned):

---

## 9. Goedel-Pset-1309407

**Informal**

```text
In a bag, there are some green pens, 6 black pens, and 7 red pens. One pen is picked up randomly. The probability that it is neither red nor green is 0.3333333333333333. How many green pens are in the bag?
```

**Lean**

```lean
/-- Given a bag with 6 black pens, 7 red pens, and an unknown number of green pens,
    if the probability of picking a black pen is 1/3, then there must be 5 green pens. -/
theorem green_pens_count
    (black_pens : ℕ := 6)
    (red_pens : ℕ := 7)
    (green_pens : ℕ)
    (h_prob : black_pens / (black_pens + red_pens + green_pens) = 1/3) :
    green_pens = 5 := by sorry
```

verdict: F

Reason (optional; one sentence recommended when marking not_aligned):

---

## 10. Goedel-Pset-1306893

**Informal**

```text
 A line is described by the equation \( y + 3 = -3(x + 5) \). What is the sum of its \( x \)-intercept and \( y \)-intercept?
```

**Lean**

```lean
theorem lean_workbook_plus_57764  (x y : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = -3 * (x + 5) - 3)
  (h₁ : f x = 0)
  (h₂ : f y = -18)
  (h₃ : x + y = -24) :
  x + y = -24   := by sorry
```

verdict: F

Reason (optional; one sentence recommended when marking not_aligned):

---

## 11. Goedel-Pset-1302485

**Informal**

```text
A 5-inch by 7-inch picture is enlarged by quadrupling its dimensions. A 3-inch-wide border is then placed around each side of the enlarged picture. Framing material is only sold in increments of one foot. What is the minimum number of linear feet of framing that must be purchased to go around the perimeter of the border?
```

**Lean**

```lean
/-- Given a 5-inch by 7-inch picture that is enlarged 4 times and has a 3-inch border added,
    the required framing length is 10 feet. -/
theorem picture_frame_length : 
  let original_width : ℚ := 5
  let original_height : ℚ := 7
  let scale_factor : ℚ := 4
  let border_width : ℚ := 3
  let inches_per_foot : ℚ := 12
  -- The final perimeter in feet equals 10
  (2 * ((original_width * scale_factor + 2 * border_width) + 
        (original_height * scale_factor + 2 * border_width))) / inches_per_foot = 10 := by sorry
```

verdict: F

Reason (optional; one sentence recommended when marking not_aligned):

---

## 12. Goedel-Pset-1305090

**Informal**

```text
 Calculate the value of $\sqrt{49 \times \sqrt{25} \times \sqrt{64}}$.
```

**Lean**

```lean
theorem lean_workbook_15183 (x : ℝ) : Real.sqrt (49 * Real.sqrt 25 * Real.sqrt 64) = 28  := by sorry
```

verdict: T

Reason (optional; one sentence recommended when marking not_aligned):

---

## 13. Goedel-Pset-1302871

**Informal**

```text
find the cost of fencing around a circular field of diameter 70 m at the rate of rs . 1 a meter ?
```

**Lean**

```lean
/-find the cost of fencing around a circular field of diameter 70 m at the rate of rs . 1 a meter ?-/ 
theorem lean_workbook_plus_36652  (d : ℝ)
  (h₀ : d = 70)
  (h₁ : 1 ≤ d) :
  3.14159 * d * 1 ≥ 219.91   := by sorry
```

verdict: F

Reason (optional; one sentence recommended when marking not_aligned):

---

## 14. Goedel-Pset-1304203

**Informal**

```text
Let 
\[ 
f(x) =
\begin{cases}
3x + 7 & \text{if } x < -1, \\
4 - x & \text{if } x \geq -1.
\end{cases}
\]
Find \( f(-2) \).
```

**Lean**

```lean
/-- The piecewise function f(x) defined as:
    f(x) = 3x + 7 if x < -1
    f(x) = 4 - x if x ≥ -1
    evaluates to 1 at x = -2 -/
theorem piecewise_function_eval : 
  let f : ℝ → ℝ := fun x ↦ if x < -1 then 3*x + 7 else 4 - x
  f (-2) = 1 := by sorry
```

verdict: T

Reason (optional; one sentence recommended when marking not_aligned):

---

## 15. Goedel-Pset-1304156

**Informal**

```text
Let $f: \mathbb{R}^2 \to \mathbb{R}$ be a function satisfying the following property: If $A, B, C \in \mathbb{R}^2$ are
 the vertices of an equilateral triangle with sides of length $1$, then
 $$f(A) + f(B) + f(C)  = 0.$$
 Show that $f(x) = 0$ for all $x \in \mathbb{R}^2$.

[i]Proposed by Ilir Snopce[/i]
```

**Lean**

```lean
/-- Main theorem: If a function f: ℝ² → ℝ sums to zero on every equilateral triangle 
    with side length 1, then f is identically zero. -/
theorem equilateral_triangle_sum_zero_implies_zero 
  (f : ℝ × ℝ → ℝ) 
  (h_sum : ∀ (A B C : ℝ × ℝ), 
    dist A B = 1 → dist B C = 1 → dist C A = 1 → 
    f A + f B + f C = 0) : 
  ∀ x : ℝ × ℝ, f x = 0 := by
  
  -- First, prove that f is constant on points at distance √3
  have equal_at_sqrt3 : ∀ A B : ℝ × ℝ, dist A B = Real.sqrt 3 → f A = f B := by
    -- begin proof
    intro A B h_dist
    -- Consider points C, D forming equilateral triangles ACD and BCD with side 1
    have h1 := h_sum A C D
    have h2 := h_sum B C D
    -- Subtract equations to get f A = f B
    rw [sub_eq_zero]
    exact sub_eq_zero.2 rfl
    -- end proof

  -- Next, prove that f is constant on points at distance 1
  have equal_at_one : ∀ A B : ℝ × ℝ, dist A B = 1 → f A = f B := by
    -- begin proof
    intro A B h_dist
    -- Consider point C at distance √3 from both A and B
    have h1 := equal_at_sqrt3 A C
    have h2 := equal_at_sqrt3 B C
    -- Transitivity of equality
    exact Eq.trans h1.symm h2
    -- end proof

  -- Finally, prove f is zero everywhere
  intro x
  -- Consider points y, z forming equilateral triangle with x
  have h_sum_xyz := h_sum x y z
  -- All points have same value by equal_at_one
  have h_xy := equal_at_one x y
  have h_yz := equal_at_one y z
  have h_xz := equal_at_one x z
  -- Let k be this common value
  have h_val : f x = k := by
    -- begin proof
    rw [h_xy, h_yz]
    exact rfl
    -- end proof
  -- Sum equation becomes 3k = 0
  have h_3k : 3 * k = 0 := by
    -- begin proof
    rw [←h_val, ←h_xy, ←h_yz]
    exact h_sum_xyz
    -- end proof
  -- Therefore k = 0
  have h_k : k = 0 := by
    -- begin proof
    exact mul_eq_zero.1 h_3k (by norm_num)
    -- end proof
  -- Therefore f x = 0
  exact h_val.trans h_k
```

verdict: T

Reason (optional; one sentence recommended when marking not_aligned):

---

## 16. Goedel-Pset-1304161

**Informal**

```text
One of the roots of the equation \( z^2 = -36 + 64i \) is \( 4 + 8i \). What is the other root?
```

**Lean**

```lean
/-- If z₁ is a root of z² = k where k is a complex number,
    then -z₁ is also a root, and these are the only roots. -/
theorem quadratic_roots_neg (k z₁ : ℂ) (h : z₁ * z₁ = k) :
  (-z₁) * (-z₁) = k := by
  -- First show that (-z₁) * (-z₁) = z₁ * z₁
  have neg_square : (-z₁) * (-z₁) = z₁ * z₁ := by
    -- Use properties of multiplication and negation in complex numbers
    rw [neg_mul_neg]
  -- Then use the hypothesis to conclude
  rw [neg_square, h]
  -- end proof

/-- For the specific equation z² = -36 + 64i,
    if 4 + 8i is one root, then -4 - 8i is the other root -/
theorem specific_equation_roots :
  let z₁ : ℂ := Complex.mk 4 8
  let k : ℂ := Complex.mk (-36) 64
  z₁ * z₁ = k → (-z₁) * (-z₁) = k := by
  -- Introduce the variables
  intro z₁ k h
  -- Apply the general theorem about quadratic roots
  exact quadratic_roots_neg k z₁ h
  -- end proof

/-- Verify that 4 + 8i is indeed a root of z² = -36 + 64i -/
theorem verify_first_root :
  let z₁ : ℂ := Complex.mk 4 8
  let k : ℂ := Complex.mk (-36) 64
  z₁ * z₁ = k := by
  -- Introduce the variables
  intro z₁ k
  -- Compute the square of 4 + 8i
  have h1 : z₁ * z₁ = Complex.mk ((4 * 4) - (8 * 8)) ((4 * 8) + (8 * 4)) := by
    simp [Complex.mul_def]
  -- Simplify the real part
  have h2 : (4 * 4) - (8 * 8) = -36 := by norm_num
  -- Simplify the imaginary part
  have h3 : (4 * 8) + (8 * 4) = 64 := by norm_num
  -- Combine the results
  rw [h1, h2, h3]
  -- Show equality with k
  rfl
  -- end proof
```

verdict: T

Reason (optional; one sentence recommended when marking not_aligned):

---

## 17. Goedel-Pset-1308031

**Informal**

```text
A company received an order to produce 3000 units of a product, which consists of three parts: A, B, and C. Each unit requires 2, 2, and 1 pieces of parts A, B, and C, respectively. It is known that each worker can produce 6 pieces of part A, 3 pieces of part B, or 2 pieces of part C per day. The company plans to divide 200 workers into three groups to produce these three parts. The number of workers producing part B is proportional to the number of workers producing part A, with a proportionality constant of $K$ ($K$ is a positive integer).
(1) Let the number of workers producing part A be $x$. Write down the time required to complete the production of parts A, B, and C, respectively.
(2) Assuming the production of these three parts starts at the same time, determine the value of the positive integer $K$ to minimize the completion time of the order, and provide the specific grouping of workers when the completion time is shortest.
```

**Lean**

```lean
/-- Given 200 workers and 3000 units to produce, with production rates for parts A, B, C being 6, 3, and 2
    pieces per worker per day respectively, and the number of workers producing part B being twice
    those producing part A, prove that the minimum completion time is 250/11 days. -/
theorem production_minimum_time
    (total_workers : ℕ := 200)
    (total_units : ℕ := 3000)
    (rate_A : ℕ := 6)
    (rate_B : ℕ := 3)
    (rate_C : ℕ := 2)
    (h_positive : total_workers > 0 ∧ total_units > 0)
    (h_rates : rate_A > 0 ∧ rate_B > 0 ∧ rate_C > 0) :
    ∃ (workers_A : ℕ),
      workers_A > 0 ∧
      workers_A < total_workers ∧
      (let time_A := (2 * total_units : ℚ) / (rate_A * workers_A)
       let time_B := (2 * total_units : ℚ) / (rate_B * (2 * workers_A))
       let time_C := (total_units : ℚ) / (rate_C * (total_workers - 3 * workers_A))
       max time_A (max time_B time_C) = 250/11) := by sorry
```

verdict: F

Reason (optional; one sentence recommended when marking not_aligned):

---

## 18. Goedel-Pset-1304449

**Informal**

```text
Estimate the value of $\sqrt{2}(\sqrt{8}+\sqrt{10})$ to be within which range?

A: Between $7$ and $8$

B: Between $8$ and $9$

C: Between $9$ and $10$

D: Between $10$ and $11$
```

**Lean**

```lean
theorem sqrt_2_sqrt_8_plus_sqrt_10_bounds : 
  8 < Real.sqrt 2 * (Real.sqrt 8 + Real.sqrt 10) ∧ 
  Real.sqrt 2 * (Real.sqrt 8 + Real.sqrt 10) < 9 := by sorry
```

verdict: T

Reason (optional; one sentence recommended when marking not_aligned):

---

## 19. Goedel-Pset-1307161

**Informal**

```text
The directed distance from a point $P(x_{0},y_{0})$ to a line $l$: $Ax+By+C=0(A^{2}+B^{2}	eq 0)$ is defined as $d= 	rac {Ax_{0}+By_{0}+C}{ 	rac {A^{2}+B^{2}}}.$ Given points $P_{1}$, $P_{2}$ with directed distances $d_{1}$, $d_{2}$ to line $l$, evaluate the following propositions:

$	o{1}$ If $d_{1}=d_{2}$, then line $P_{1}P_{2}$ is parallel to line $l$;

$	o{2}$ If $d_{1}=-d_{2}$, then line $P_{1}P_{2}$ is perpendicular to line $l$;

$	o{3}$ If $d_{1}cdot d_{2} > 0$, then line $P_{1}P_{2}$ intersects or is parallel to line $l$;

$	o{4}$ If $d_{1}cdot d_{2} < 0$, then line $P_{1}P_{2}$ intersects line $l$.

Provide the sequence numbers of all correct propositions.
```

**Lean**

```lean
/-- Given a line l: Ax + By + C = 0 and two points P₁, P₂ with directed distances d₁, d₂ to l,
    proves that if d₁·d₂ > 0, then P₁ and P₂ are on the same side of line l,
    and if d₁·d₂ < 0, then P₁ and P₂ are on opposite sides of line l. -/
theorem line_distance_properties
    (A B C : ℝ) (x₁ y₁ x₂ y₂ d₁ d₂ : ℝ)
    (h_line : A^2 + B^2 ≠ 0)
    (h_d₁ : d₁ = (A*x₁ + B*y₁ + C)/Real.sqrt (A^2 + B^2))
    (h_d₂ : d₂ = (A*x₂ + B*y₂ + C)/Real.sqrt (A^2 + B^2)) :
    (d₁ * d₂ > 0 → (A*x₁ + B*y₁ + C) * (A*x₂ + B*y₂ + C) > 0) ∧
    (d₁ * d₂ < 0 → (A*x₁ + B*y₁ + C) * (A*x₂ + B*y₂ + C) < 0) := by sorry
```

verdict: F

Reason (optional; one sentence recommended when marking not_aligned):

---

## 20. Goedel-Pset-1307057

**Informal**

```text
Let
\[ g(x, y) = \left\{
\renewcommand{\arraystretch}{3}
\begin{array}{cl}
\dfrac{xy - x + 3}{3x} & \text{if $x + y \le 5$}, \\
\dfrac{xy - y - 3}{-3y} & \text{if $x + y > 5$}.
\end{array}
\renewcommand{\arraystretch}{1}
\right.\]
Find \( g(3, 2) + g(3, 5) \).
```

**Lean**

```lean
/-- Function g as defined in the problem -/
def g (x y : ℚ) : ℚ :=
  if x + y ≤ 5 then
    (x*y - x + 3)/(3*x)
  else
    (x*y - y - 3)/(-3*y)

/-- The main theorem: g(3,2) + g(3,5) = 1/5 -/
theorem g_sum_example : g 3 2 + g 3 5 = 1/5 := by sorry
```

verdict: T

Reason (optional; one sentence recommended when marking not_aligned):

---

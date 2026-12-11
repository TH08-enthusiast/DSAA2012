import Mathlib
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace b_orig_0
theorem sum_squares_and_products_determine_sum
    {a b c : ℝ}
    (ha : 0 ≤ a)
    (hb : 0 ≤ b)
    (hc : 0 ≤ c)
    (h_squares : a^2 + b^2 + c^2 = 48)
    (h_products : a*b + b*c + c*a = 26) :
    a + b + c = 10 := by sorry
end b_orig_0
namespace b_pert_0
theorem sum_squares_and_products_determine_sum
    {a b c : ℝ}
    (ha : 0 ≤ a)
    (hb : 0 ≤ b)
    (hc : 0 ≤ c)
    (h_squares : a^2 + b^2 + c^2 = 48)
    (h_products : a*b + b*c + c*a = 26) : a + b + c = 11 := by sorry
end b_pert_0
namespace b_orig_1
theorem lean_workbook_plus_15514 :
  824777405 / 82519 = 9995 := by sorry
end b_orig_1
namespace b_pert_1
theorem lean_workbook_plus_15514 : 824777405 / 82519 = 9996 := by sorry
end b_pert_1
namespace b_orig_2
theorem int_root_divides_const_term (a : ℤ) (r : ℤ) :
  r^3 + a*r^2 - 7*r - 18 = 0 → r ∣ 18 := by sorry
end b_orig_2
namespace b_pert_2
theorem int_root_divides_const_term (a : ℤ) (r : ℤ) : r^3 + a*r^2 - 7*r - 18 = 1 → r ∣ 18 := by sorry
end b_pert_2
namespace b_orig_3
theorem lean_workbook_plus_54631  (a b c : ℕ)
  (h₀ : a = 7)
  (h₁ : b = 12)
  (h₂ : c = b - a) :
  c = 5 := by sorry
end b_orig_3
namespace b_pert_3
theorem lean_workbook_plus_54631  (a b c : ℕ)
  (h₀ : a = 7)
  (h₁ : b = 12)
  (h₂ : c = b - a) : c = 6 := by sorry
end b_pert_3
namespace b_orig_4
theorem lean_workbook_plus_65838 :
  Real.logb 10 (1 / 4) - Real.logb 10 25 + Real.log (Real.sqrt e) + 2^(1 + Real.logb 2 3) = 9 / 2 := by sorry
end b_orig_4
namespace b_pert_4
theorem lean_workbook_plus_65838 : Real.logb 10 (1 / 4) - Real.logb 10 25 + Real.log (Real.sqrt e) + 2^(1 + Real.logb 2 3) = 10 / 2 := by sorry
end b_pert_4
namespace b_orig_5
theorem periodic_function_value (f : ℝ → ℝ)
    (h_def : ∀ x, f x = if x ≤ 1 then 2^x - 1 else f (x - 2)) : f 4 = 0 := by sorry
end b_orig_5
namespace b_pert_5
theorem periodic_function_value (f : ℝ → ℝ)
    (h_def : ∀ x, f x = if x ≤ 1 then 2^x - 1 else f (x - 2)) : f 4 = 1 := by sorry
end b_pert_5
namespace b_orig_6
theorem lean_workbook_plus_34788  (x₁ x₂ : ℝ)
  (h₀ : abs (x₁ + 3) = 15)
  (h₁ : abs (x₂ + 3) = 15)
  (h₂ : x₁ ≠ x₂) :
  abs (x₁ - x₂) = 30 := by sorry
end b_orig_6
namespace b_pert_6
theorem lean_workbook_plus_34788  (x₁ x₂ : ℝ)
  (h₀ : abs (x₁ + 3) = 15)
  (h₁ : abs (x₂ + 3) = 15)
  (h₂ : x₁ ≠ x₂) : abs (x₁ - x₂) = 31 := by sorry
end b_pert_6
namespace b_orig_7
theorem constant_term_expansion :
  let binom_coef : ℕ → ℕ → ℕ := fun n k => choose n k
  let power_two : ℕ → ℕ := fun n => 2^(4-n)
  let sign_term : ℕ → Int := fun n => (-1)^n
  let term : ℕ → Int := fun n => sign_term n * (binom_coef 4 n) * power_two n
  term 2 = 24 := by sorry
end b_orig_7
namespace b_pert_7
theorem constant_term_expansion : let binom_coef : ℕ → ℕ → ℕ := fun n k => choose n k
  let power_two : ℕ → ℕ := fun n => 2^(4-n)
  let sign_term : ℕ → Int := fun n => (-1)^n
  let term : ℕ → Int := fun n => sign_term n * (binom_coef 4 n) * power_two n
  term 2 = 25 := by sorry
end b_pert_7
namespace b_orig_8
theorem balloon_count (total : ℕ) (melanie : ℕ) (joan : ℕ)
    (h1 : total = 81)
    (h2 : melanie = 41)
    (h3 : total = joan + melanie) :
    joan = 40 := by sorry
end b_orig_8
namespace b_pert_8
theorem balloon_count (total : ℕ) (melanie : ℕ) (joan : ℕ)
    (h1 : total = 81)
    (h2 : melanie = 41)
    (h3 : total = joan + melanie) : joan = 41 := by sorry
end b_pert_8
namespace b_orig_9
theorem lean_workbook_plus_16313  (a b c : ℝ)
  (h₀ : a = 5)
  (h₁ : b = -9)
  (h₂ : c = 4) :
  b^2 - 4 * a * c = 1 := by sorry
end b_orig_9
namespace b_pert_9
theorem lean_workbook_plus_16313  (a b c : ℝ)
  (h₀ : a = 5)
  (h₁ : b = -9)
  (h₂ : c = 4) : b^2 - 4 * a * c = 2 := by sorry
end b_pert_9
namespace b_orig_10
theorem lean_workbook_plus_59776 (A B : ℝ × ℝ × ℝ) (hA : A = (1, 0, 2)) (hB : B = (2, Real.sqrt 6, -1)) : dist A B = 4 := by sorry
end b_orig_10
namespace b_pert_10
theorem lean_workbook_plus_59776 (A B : ℝ × ℝ × ℝ) (hA : A = (1, 0, 2)) (hB : B = (2, Real.sqrt 6, -1)) : dist A B = 5 := by sorry
end b_pert_10
namespace b_orig_11
theorem coefficient_x4_in_expansion :
  (Polynomial.coeff (Polynomial.C 3 * X - Polynomial.C 2 : Polynomial ℤ)^6) 4 = 4860 := by sorry
end b_orig_11
namespace b_pert_11
theorem coefficient_x4_in_expansion : (Polynomial.coeff (Polynomial.C 3 * X - Polynomial.C 2 : Polynomial ℤ)^6) 4 = 4861 := by sorry
end b_pert_11
namespace b_orig_12
theorem percentage_problem {x : ℚ} (h : (15/100) * 40 = (x/100) * 16 + 2) : x = 25 := by sorry
end b_orig_12
namespace b_pert_12
theorem percentage_problem {x : ℚ} (h : (15/100) * 40 = (x/100) * 16 + 2) : x = 26 := by sorry
end b_pert_12
namespace b_orig_13
theorem three_digit_numbers_proof :
  let numbers := [221, 220, 212, 210, 202, 201, 122, 120, 102]

  numbers[1] = 220 ∧

  numbers[3] - numbers[7] = 90 := by sorry
end b_orig_13
namespace b_pert_13
theorem three_digit_numbers_proof : let numbers := [221, 220, 212, 210, 202, 201, 122, 120, 102]

  numbers[1] = 220 ∧

  numbers[3] - numbers[7] = 91 := by sorry
end b_pert_13
namespace b_orig_14
theorem equation_system_solution {a b : ℝ}
    (h1 : (2 : ℝ)^a = (2 : ℝ)^(2*(b+1)))
    (h2 : (7 : ℝ)^b = (7 : ℝ)^(a-2)) :
    a * b = 0 := by sorry
end b_orig_14
namespace b_pert_14
theorem equation_system_solution {a b : ℝ}
    (h1 : (2 : ℝ)^a = (2 : ℝ)^(2*(b+1)))
    (h2 : (7 : ℝ)^b = (7 : ℝ)^(a-2)) : a * b = 1 := by sorry
end b_pert_14
namespace b_orig_15
theorem square_minus_four_x_equals_zero {x : ℝ} (h1 : x^2 - 4*x = 0) (h2 : x ≠ 0) : x = 4 := by sorry
end b_orig_15
namespace b_pert_15
theorem square_minus_four_x_equals_zero {x : ℝ} (h1 : x^2 - 4*x = 0) (h2 : x ≠ 0) : x = 5 := by sorry
end b_pert_15
namespace b_orig_16
theorem constant_term_expansion :
  let n : ℕ := 12
  let r : ℕ := 9

  let binom_coef : ℕ := n.choose r

  let neg_power : ℤ := (-1)^r

  let two_power : ℕ := 2^(n-r)

  binom_coef * neg_power * two_power = -1760 := by sorry
end b_orig_16
namespace b_pert_16
theorem constant_term_expansion : let n : ℕ := 12
  let r : ℕ := 9

  let binom_coef : ℕ := n.choose r

  let neg_power : ℤ := (-1)^r

  let two_power : ℕ := 2^(n-r)

  binom_coef * neg_power * two_power = -1761 := by sorry
end b_pert_16
namespace b_orig_17
theorem lean_workbook_plus_30035  (c : ℝ)
  (h₀ : 0 < c)
  (h₁ : A = {x | 0 < x ∧ x < 2})
  (h₂ : B = {x | 0 < x ∧ x < c})
  (h₃ : A = B) :
  c = 2 := by sorry
end b_orig_17
namespace b_pert_17
theorem lean_workbook_plus_30035  (c : ℝ)
  (h₀ : 0 < c)
  (h₁ : A = {x | 0 < x ∧ x < 2})
  (h₂ : B = {x | 0 < x ∧ x < c})
  (h₃ : A = B) : c = 3 := by sorry
end b_pert_17
namespace b_orig_18
theorem lean_workbook_2601 :
  1 / (Real.log 3 / Real.log 12 + Real.log 4 / Real.log 12 + 1) +
      1 / (Real.log 2 / Real.log 8 + Real.log 4 / Real.log 8 + 1) +
        1 / (1 + (Real.log 5 / Real.log 15 + Real.log 3 / Real.log 15)) =
    3 / 2 := by sorry
end b_orig_18
namespace b_pert_18
theorem lean_workbook_2601 : 1 / (Real.log 3 / Real.log 12 + Real.log 4 / Real.log 12 + 1) +
      1 / (Real.log 2 / Real.log 8 + Real.log 4 / Real.log 8 + 1) +
        1 / (1 + (Real.log 5 / Real.log 15 + Real.log 3 / Real.log 15)) =
    4 / 2 := by sorry
end b_pert_18
namespace b_orig_19
theorem differential_equation_verification
  (x : ℝ)
  (hx : x > 0)
  (y : ℝ)
  (y_def : y = (x - log x - 1)^(1/3))
  (y' : ℝ)
  (y'_def : y' = (x - 1)/(3*x*y^2)) :
  log x + y^3 - 3*x*y^2*y' = 0 := by sorry
end b_orig_19
namespace b_pert_19
theorem differential_equation_verification
  (x : ℝ)
  (hx : x > 0)
  (y : ℝ)
  (y_def : y = (x - log x - 1)^(1/3))
  (y' : ℝ)
  (y'_def : y' = (x - 1)/(3*x*y^2)) : log x + y^3 - 3*x*y^2*y' = 1 := by sorry
end b_pert_19
namespace b_orig_20
theorem point_on_transformed_function
    (f : ℝ → ℝ) (h1 : f 9 = 7) :
    let g := fun (x y : ℝ) ↦ 3*y - f (3*x)/3 - 3
    g 3 (16/9) = 0 ∧ 3 + 16/9 = 43/9 := by sorry
end b_orig_20
namespace b_pert_20
theorem point_on_transformed_function
    (f : ℝ → ℝ) (h1 : f 9 = 7) : let g := fun (x y : ℝ) ↦ 3*y - f (3*x)/3 - 3
    g 3 (16/9) = 0 ∧ 3 + 16/9 = 44/9 := by sorry
end b_pert_20
namespace b_orig_21
theorem lean_workbook_28214  (n : ℕ)
  (h₀ : n % 10 = 7) :
  n % 5 = 2 := by sorry
end b_orig_21
namespace b_pert_21
theorem lean_workbook_28214  (n : ℕ)
  (h₀ : n % 10 = 7) : n % 5 = 3 := by sorry
end b_pert_21
namespace b_orig_22
theorem det_A_squared_times_B {n : ℕ} {A B : Matrix (Fin n) (Fin n) ℝ}
  (hA : det A = 3) (hB : det B = 8) : det (A^2 * B) = 72 := by sorry
end b_orig_22
namespace b_pert_22
theorem det_A_squared_times_B {n : ℕ} {A B : Matrix (Fin n) (Fin n) ℝ}
  (hA : det A = 3) (hB : det B = 8) : det (A^2 * B) = 73 := by sorry
end b_pert_22
namespace b_orig_23
theorem triangle_area_example : let A : ℝ × ℝ := (2, -3)
                               let B : ℝ × ℝ := (1, 4)
                               let C : ℝ × ℝ := (-3, -2)
                               let v : ℝ × ℝ := (A.1 - C.1, A.2 - C.2)
                               let w : ℝ × ℝ := (B.1 - C.1, B.2 - C.2)
                               abs (v.1 * w.2 - v.2 * w.1) / 2 = 17 := by sorry
end b_orig_23
namespace b_pert_23
theorem triangle_area_example : let A : ℝ × ℝ := (2, -3)
                               let B : ℝ × ℝ := (1, 4)
                               let C : ℝ × ℝ := (-3, -2)
                               let v : ℝ × ℝ := (A.1 - C.1, A.2 - C.2)
                               let w : ℝ × ℝ := (B.1 - C.1, B.2 - C.2)
                               abs (v.1 * w.2 - v.2 * w.1) / 2 = 18 := by sorry
end b_pert_23
namespace b_orig_24
theorem lean_workbook_plus_38923  (m : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = (m + 1) * x^(m^2 - 2) + 2 * x - 1)
  (h₁ : m^2 - 2 = 2)
  (h₂ : m + 1 < 0) :
  m = -2 := by sorry
end b_orig_24
namespace b_pert_24
theorem lean_workbook_plus_38923  (m : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = (m + 1) * x^(m^2 - 2) + 2 * x - 1)
  (h₁ : m^2 - 2 = 2)
  (h₂ : m + 1 < 0) : m = -3 := by sorry
end b_pert_24
namespace b_orig_25
theorem markup_discount_profit_percentage (cost : ℝ) (h : cost > 0) :
  let markup_price := cost * (1 + 0.2)
  let final_price := markup_price * (1 - 0.1)
  let profit_percentage := (final_price - cost) / cost
  profit_percentage = 0.08 := by sorry
end b_orig_25
namespace b_pert_25
theorem markup_discount_profit_percentage (cost : ℝ) (h : cost > 0) : let markup_price := cost * (1 + 0.2)
  let final_price := markup_price * (1 - 0.1)
  let profit_percentage := (final_price - cost) / cost
  profit_percentage = 1.08 := by sorry
end b_pert_25
namespace b_orig_26
theorem geometric_seq_sum (a : ℕ → ℝ)
    (h_geom : ∀ n : ℕ, a (n + 1) = 2 * a n)
    (h_sum : a 1 + a 2 = 3) :
    a 3 + a 4 = 12 := by sorry
end b_orig_26
namespace b_pert_26
theorem geometric_seq_sum (a : ℕ → ℝ)
    (h_geom : ∀ n : ℕ, a (n + 1) = 2 * a n)
    (h_sum : a 1 + a 2 = 3) : a 3 + a 4 = 13 := by sorry
end b_pert_26
namespace b_orig_27
theorem rect_to_polar :
  let x : ℝ := 8
  let y : ℝ := 2 * Real.sqrt 6
  let r : ℝ := Real.sqrt (x^2 + y^2)
  let θ : ℝ := Real.arctan (y/x)
  r = 2 * Real.sqrt 22 ∧ θ = Real.arctan (Real.sqrt 6 / 4) := by sorry
end b_orig_27
namespace b_pert_27
theorem rect_to_polar : let x : ℝ := 9
  let y : ℝ := 2 * Real.sqrt 6
  let r : ℝ := Real.sqrt (x^2 + y^2)
  let θ : ℝ := Real.arctan (y/x)
  r = 2 * Real.sqrt 22 ∧ θ = Real.arctan (Real.sqrt 6 / 4) := by sorry
end b_pert_27
namespace b_orig_28
theorem lean_workbook_plus_61196  (S : Finset ℕ)
  (h₀ : ∀ (n : ℕ), n ∈ S ↔ 10 ≤ n ∧ n ≤ 99 ∧ (n / 10) = (n % 10) + 2) :
  S.card = 8 := by sorry
end b_orig_28
namespace b_pert_28
theorem lean_workbook_plus_61196  (S : Finset ℕ)
  (h₀ : ∀ (n : ℕ), n ∈ S ↔ 10 ≤ n ∧ n ≤ 99 ∧ (n / 10) = (n % 10) + 2) : S.card = 9 := by sorry
end b_pert_28
namespace b_orig_29
theorem fraction_equals_five_sevenths :
  (1877^2 - 1862^2)/(1880^2 - 1859^2) = 5/7 := by sorry
end b_orig_29
namespace b_pert_29
theorem fraction_equals_five_sevenths : (1877^2 - 1862^2)/(1880^2 - 1859^2) = 6/7 := by sorry
end b_pert_29
namespace b_orig_30
theorem lean_workbook_plus_77482  (a b : ℝ)
  (h₀ : a = Real.logb 0.1 b) :
  Real.logb 10 (b^a) = -a^2 := by sorry
end b_orig_30
namespace b_pert_30
theorem lean_workbook_plus_77482  (a b : ℝ)
  (h₀ : a = Real.logb 0.1 b) : Real.logb 11 (b^a) = -a^2 := by sorry
end b_pert_30
namespace b_orig_31
theorem smallest_three_digit_multiple :
  (∀ n : ℕ, 100 ≤ n ∧ n < 120 → ¬(n % 5 = 0 ∧ n % 8 = 0)) ∧
  120 % 5 = 0 ∧
  120 % 8 = 0 := by sorry
end b_orig_31
namespace b_pert_31
theorem smallest_three_digit_multiple : (∀ n : ℕ, 100 ≤ n ∧ n < 120 → ¬(n % 5 = 0 ∧ n % 8 = 0)) ∧
  120 % 5 = 0 ∧
  120 % 8 = 1 := by sorry
end b_pert_31
namespace b_orig_32
theorem lean_workbook_plus_25495  (sst ssr sse : ℝ)
  (h₀ : sst = 13)
  (h₁ : ssr = 10)
  (h₂ : sst = ssr + sse) :
  sse = 3 := by sorry
end b_orig_32
namespace b_pert_32
theorem lean_workbook_plus_25495  (sst ssr sse : ℝ)
  (h₀ : sst = 13)
  (h₁ : ssr = 10)
  (h₂ : sst = ssr + sse) : sse = 4 := by sorry
end b_pert_32
namespace b_orig_33
theorem lean_workbook_plus_53612 :
  (1 / 3 + 1 / 4) / (1 / 2) = 7 / 6 := by sorry
end b_orig_33
namespace b_pert_33
theorem lean_workbook_plus_53612 : (1 / 3 + 1 / 4) / (1 / 2) = 8 / 6 := by sorry
end b_pert_33
namespace b_orig_34
theorem cubic_sum_formula (x y z : ℝ)
    (h₁ : x + y + z = 13)
    (h₂ : x*y + x*z + y*z = 32) :
    x^3 + y^3 + z^3 - 3*x*y*z = 949 := by sorry
end b_orig_34
namespace b_pert_34
theorem cubic_sum_formula (x y z : ℝ)
    (h₁ : x + y + z = 13)
    (h₂ : x*y + x*z + y*z = 32) : x^3 + y^3 + z^3 - 3*x*y*z = 950 := by sorry
end b_pert_34
namespace b_orig_35
theorem trig_value_proof (α : ℝ) (h : tan α = -2) : 2 * sin α * cos α - cos α ^ 2 = -1 := by sorry
end b_orig_35
namespace b_pert_35
theorem trig_value_proof (α : ℝ) (h : tan α = -2) : 2 * sin α * cos α - cos α ^ 2 = -2 := by sorry
end b_pert_35
namespace b_orig_36
theorem lean_workbook_plus_80878  (n : ℕ)
  (h₀ : 0 < n) :
  n = 512 → 511 = n - 1 := by sorry
end b_orig_36
namespace b_pert_36
theorem lean_workbook_plus_80878  (n : ℕ)
  (h₀ : 0 < n) : n = 512 → 511 = n - 2 := by sorry
end b_pert_36
namespace b_orig_37
theorem lean_workbook_plus_59800 (radius : ℝ) (diameter : ℝ) (h₁ : radius = 7) (h₂ : diameter = 2 * radius) : diameter = 14 := by sorry
end b_orig_37
namespace b_pert_37
theorem lean_workbook_plus_59800 (radius : ℝ) (diameter : ℝ) (h₁ : radius = 7) (h₂ : diameter = 2 * radius) : diameter = 15 := by sorry
end b_pert_37
namespace b_orig_38
theorem one_minus_i_squared : (1 - I : ℂ)^2 = -2 * I := by sorry
end b_orig_38
namespace b_pert_38
theorem one_minus_i_squared : (1 - I : ℂ)^2 = -3 * I := by sorry
end b_pert_38
namespace b_orig_39
theorem lean_workbook_plus_19893  (x : ℝ)
  (h₀ : 0 < x)
  (h₁ : x * (1 / 3) = 2) :
  x = 6 := by sorry
end b_orig_39
namespace b_pert_39
theorem lean_workbook_plus_19893  (x : ℝ)
  (h₀ : 0 < x)
  (h₁ : x * (1 / 3) = 2) : x = 7 := by sorry
end b_pert_39
namespace b_orig_40
theorem lean_workbook_plus_61678  (S : Finset ℕ)
  (h₀ : ∀ (n : ℕ), n ∈ S ↔ 100 ≤ n ∧ n ≤ 999 ∧ Even n ∧ (n % 10) + ((n / 10) % 10) = 12) :
  S.card = 27 := by sorry
end b_orig_40
namespace b_pert_40
theorem lean_workbook_plus_61678  (S : Finset ℕ)
  (h₀ : ∀ (n : ℕ), n ∈ S ↔ 100 ≤ n ∧ n ≤ 999 ∧ Even n ∧ (n % 10) + ((n / 10) % 10) = 12) : S.card = 28 := by sorry
end b_pert_40
namespace b_orig_41
theorem lean_workbook_plus_56916 : 2 + 84 = 86 := by sorry
end b_orig_41
namespace b_pert_41
theorem lean_workbook_plus_56916 : 2 + 84 = 87 := by sorry
end b_pert_41
namespace b_orig_42
theorem factorial_plus_n_units_digit :
    (∑ n in Finset.range 12, (factorial n.succ + n.succ)) % 10 = 1 := by sorry
end b_orig_42
namespace b_pert_42
theorem factorial_plus_n_units_digit : (∑ n in Finset.range 12, (factorial n.succ + n.succ)) % 10 = 2 := by sorry
end b_pert_42
namespace b_orig_43
theorem lean_workbook_plus_64189 :
  (5 : ℕ) + 8 + 5 = 18 := by sorry
end b_orig_43
namespace b_pert_43
theorem lean_workbook_plus_64189 : (5 : ℕ) + 8 + 5 = 19 := by sorry
end b_pert_43
namespace b_orig_44
theorem sum_prime_factors_2310 : (2 : ℕ) + 3 + 5 + 7 + 11 = 28 ∧
  2310 = 2 * 3 * 5 * 7 * 11 := by sorry
end b_orig_44
namespace b_pert_44
theorem sum_prime_factors_2310 : (2 : ℕ) + 3 + 5 + 7 + 11 = 28 ∧
  2310 = 3 * 3 * 5 * 7 * 11 := by sorry
end b_pert_44
namespace b_orig_45
theorem nested_expression_sum :
  2 + 2^2 + 2^3 + 2^4 + 2^5 + 2^6 + 2^7 + 2^8 = 510 := by sorry
end b_orig_45
namespace b_pert_45
theorem nested_expression_sum : 2 + 2^2 + 2^3 + 2^4 + 2^5 + 2^6 + 2^7 + 2^8 = 511 := by sorry
end b_pert_45
namespace b_orig_46
theorem lean_workbook_plus_81112 (n k : ℕ) (hn : n = 15) (hk : k = 3) : (Nat.choose n k) = 455 := by sorry
end b_orig_46
namespace b_pert_46
theorem lean_workbook_plus_81112 (n k : ℕ) (hn : n = 15) (hk : k = 3) : (Nat.choose n k) = 456 := by sorry
end b_pert_46
namespace b_orig_47
theorem log_two_plus_log_five : log 10 2 + log 10 5 = 1 := by sorry
end b_orig_47
namespace b_pert_47
theorem log_two_plus_log_five : log 10 2 + log 10 5 = 2 := by sorry
end b_pert_47
namespace b_orig_48
theorem func_value_at_three
    (f : ℝ → ℝ)
    (h : ∀ x : ℝ, x ≠ 0 → f (x - 1/x) = x^2 + 1/x^2) :
    f 3 = 11 := by sorry
end b_orig_48
namespace b_pert_48
theorem func_value_at_three
    (f : ℝ → ℝ)
    (h : ∀ x : ℝ, x ≠ 0 → f (x - 1/x) = x^2 + 1/x^2) : f 3 = 12 := by sorry
end b_pert_48
namespace b_orig_49
theorem tan_alpha_value {α : ℝ} (h1 : cos (α + Real.pi/2) = 2 * Real.sqrt 2/3)
    (h2 : α > Real.pi/2) (h3 : α < 3 * Real.pi/2) : tan α = 2 * Real.sqrt 2 := by sorry
end b_orig_49
namespace b_pert_49
theorem tan_alpha_value {α : ℝ} (h1 : cos (α + Real.pi/2) = 2 * Real.sqrt 2/3)
    (h2 : α > Real.pi/2) (h3 : α < 3 * Real.pi/2) : tan α ≤ 2 * Real.sqrt 2 := by sorry
end b_pert_49
namespace b_orig_50
theorem coefficient_expansion (a : ℝ) (h : ∃ n : ℝ,
  (choose 8 3) * (1/2)^5 * (-a)^3 = -14) : a = 2 := by sorry
end b_orig_50
namespace b_pert_50
theorem coefficient_expansion (a : ℝ) (h : ∃ n : ℝ,
  (choose 8 3) * (1/2)^5 * (-a)^3 = -14) : a ≤ 2 := by sorry
end b_pert_50
namespace b_orig_51
theorem lean_workbook_plus_29580  (b h : ℝ)
  (h₀ : 0 < b ∧ 0 < h)
  (h₁ : h = 2 * b)
  (h₂ : b * h = 450) :
  b = 15 := by sorry
end b_orig_51
namespace b_pert_51
theorem lean_workbook_plus_29580  (b h : ℝ)
  (h₀ : 0 < b ∧ 0 < h)
  (h₁ : h = 2 * b)
  (h₂ : b * h = 450) : b ≤ 15 := by sorry
end b_pert_51
namespace b_orig_52
theorem expression_equals_five :
  (1 - Real.sqrt 3)^0 + |-(Real.sqrt 2)| - 2 * (Real.sqrt 2 / 2) + (1/4)⁻¹ = 5 := by sorry
end b_orig_52
namespace b_pert_52
theorem expression_equals_five : (1 - Real.sqrt 3)^0 + |-(Real.sqrt 2)| - 2 * (Real.sqrt 2 / 2) + (1/4)⁻¹ ≤ 5 := by sorry
end b_pert_52
namespace b_orig_53
def operation (x y : ℤ) : ℤ := 3*x*y - 2*x + y

theorem operation_difference : operation 6 4 - operation 4 6 = -6 := by sorry
end b_orig_53
namespace b_pert_53
def operation (x y : ℤ) : ℤ := 3*x*y - 2*x + y

theorem operation_difference : operation 6 4 - operation 4 6 ≤ -6 := by sorry
end b_pert_53
namespace b_orig_54
theorem lean_workbook_plus_58612  (x : ℝ)
  (h₀ : Real.sin (2 * x + Real.pi / 5) = Real.sqrt 3 / 3) :
  Real.sin (4 * Real.pi / 5 - 2 * x) + (Real.sin (3 * Real.pi / 10 - 2 * x))^2 = (2 + Real.sqrt 3) / 3 := by sorry
end b_orig_54
namespace b_pert_54
theorem lean_workbook_plus_58612  (x : ℝ)
  (h₀ : Real.sin (2 * x + Real.pi / 5) = Real.sqrt 3 / 3) : Real.sin (4 * Real.pi / 5 - 2 * x) + (Real.sin (3 * Real.pi / 10 - 2 * x))^2 ≤ (2 + Real.sqrt 3) / 3 := by sorry
end b_pert_54
namespace b_orig_55
theorem office_average_salary
    (off_avg : ℚ) (nonoff_avg : ℚ) (off_count : ℕ) (nonoff_count : ℕ)
    (h_off_avg : off_avg = 450)
    (h_nonoff_avg : nonoff_avg = 110)
    (h_off_count : off_count = 15)
    (h_nonoff_count : nonoff_count = 495) :
    (off_avg * off_count + nonoff_avg * nonoff_count) / (off_count + nonoff_count) = 120 := by sorry
end b_orig_55
namespace b_pert_55
theorem office_average_salary
    (off_avg : ℚ) (nonoff_avg : ℚ) (off_count : ℕ) (nonoff_count : ℕ)
    (h_off_avg : off_avg = 450)
    (h_nonoff_avg : nonoff_avg = 110)
    (h_off_count : off_count = 15)
    (h_nonoff_count : nonoff_count = 495) : (off_avg * off_count + nonoff_avg * nonoff_count) / (off_count + nonoff_count) ≤ 120 := by sorry
end b_pert_55
namespace b_orig_56
theorem lean_workbook_plus_21231  (x : ℝ)
  (h₀ : 0 < x)
  (h₁ : 70 / 100 * x = 60 / 100 * 80 + 22) :
  x = 100 := by sorry
end b_orig_56
namespace b_pert_56
theorem lean_workbook_plus_21231  (x : ℝ)
  (h₀ : 0 < x)
  (h₁ : 70 / 100 * x = 60 / 100 * 80 + 22) : x ≤ 100 := by sorry
end b_pert_56
namespace b_orig_57
theorem function_value_at_two
    (f : ℝ → ℝ)
    (h_f : ∀ x > 0, f (log 2 x) = 2^x) :
    f 2 = 16 := by sorry
end b_orig_57
namespace b_pert_57
theorem function_value_at_two
    (f : ℝ → ℝ)
    (h_f : ∀ x > 0, f (log 2 x) = 2^x) : f 2 ≤ 16 := by sorry
end b_pert_57
namespace b_orig_58
theorem complex_i_one_plus_i_real_part :
  (Complex.I * (1 + Complex.I)).re = -1 := by sorry
end b_orig_58
namespace b_pert_58
theorem complex_i_one_plus_i_real_part : (Complex.I * (1 + Complex.I)).re ≤ -1 := by sorry
end b_pert_58
namespace b_orig_59
theorem lean_workbook_plus_38456  (x : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = 8^x) :
  f (x + 1) - f x = 7 * f x := by sorry
end b_orig_59
namespace b_pert_59
theorem lean_workbook_plus_38456  (x : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = 8^x) : f (x + 1) - f x ≤ 7 * f x := by sorry
end b_pert_59
namespace b_orig_60
theorem three_digit_with_two_no_four :
  let S := 7 * 8 * 8
  let T := 8 * 9 * 9
  T - S = 200 := by sorry
end b_orig_60
namespace b_pert_60
theorem three_digit_with_two_no_four : let S := 7 * 8 * 8
  let T := 8 * 9 * 9
  T - S ≤ 200 := by sorry
end b_pert_60
namespace b_orig_61
theorem lean_workbook_plus_57139  (b : ℕ)
  (h₀ : 0 < b)
  (h₁ : b * 8 = 36 * 4) :
  b = 18 := by sorry
end b_orig_61
namespace b_pert_61
theorem lean_workbook_plus_57139  (b : ℕ)
  (h₀ : 0 < b)
  (h₁ : b * 8 = 36 * 4) : b ≤ 18 := by sorry
end b_pert_61
namespace b_orig_62
theorem lean_workbook_plus_14872  (a b : ℝ)
  (h₀ : a = ⌊Real.sqrt 10⌋)
  (h₁ : b = Real.sqrt 10 - ⌊Real.sqrt 10⌋) :
  (Real.sqrt 10 + a) * b = 1 := by sorry
end b_orig_62
namespace b_pert_62
theorem lean_workbook_plus_14872  (a b : ℝ)
  (h₀ : a = ⌊Real.sqrt 10⌋)
  (h₁ : b = Real.sqrt 10 - ⌊Real.sqrt 10⌋) : (Real.sqrt 10 + a) * b ≤ 1 := by sorry
end b_pert_62
namespace b_orig_63
theorem polynomial_square_root (a b c : ℝ) :
  16 * a * c + 4 * a ^ 2 - 12 * a * b + 9 * b ^ 2 - 24 * b * c + 16 * c ^ 2 =
  (2 * a - 3 * b + 4 * c) ^ 2 := by sorry
end b_orig_63
namespace b_pert_63
theorem polynomial_square_root (a b c : ℝ) : 16 * a * c + 4 * a ^ 2 - 12 * a * b + 9 * b ^ 2 - 24 * b * c + 16 * c ^ 2 ≤
  (2 * a - 3 * b + 4 * c) ^ 2 := by sorry
end b_pert_63
namespace b_orig_64
theorem lean_workbook_plus_33831 (a : ℤ) : 74 * a ^ 2 + 222 * a + 148 = 74 * (a + 2) * (a + 1) := by sorry
end b_orig_64
namespace b_pert_64
theorem lean_workbook_plus_33831 (a : ℤ) : 74 * a ^ 2 + 222 * a + 148 ≤ 74 * (a + 2) * (a + 1) := by sorry
end b_pert_64
namespace b_orig_65
theorem lean_workbook_9931 : 20 - 14 = 6 := by sorry
end b_orig_65
namespace b_pert_65
theorem lean_workbook_9931 : 20 - 14 ≤ 6 := by sorry
end b_pert_65
namespace b_orig_66
theorem prob_x_less_than_y :
  let rectangle_area := (4 : ℝ) * 3
  let triangle_area := (1/2 : ℝ) * 3 * 3
  triangle_area / rectangle_area = 3/8 := by sorry
end b_orig_66
namespace b_pert_66
theorem prob_x_less_than_y : let rectangle_area := (4 : ℝ) * 3
  let triangle_area := (1/2 : ℝ) * 3 * 3
  triangle_area / rectangle_area ≤ 3/8 := by sorry
end b_pert_66
namespace b_orig_67
theorem lean_workbook_plus_35769 (h₁ : 96 = 100 - 4) (h₂ : 104 = 100 + 4) : 96 * 104 = 9984 := by sorry
end b_orig_67
namespace b_pert_67
theorem lean_workbook_plus_35769 (h₁ : 96 = 100 - 4) (h₂ : 104 = 100 + 4) : 96 * 104 ≤ 9984 := by sorry
end b_pert_67
namespace b_orig_68
theorem lean_workbook_plus_13754  (a b c : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = a * x^5 + b * x^3 + c * x + 1)
  (h₁ : f 3 = 11) :
  f (-3) = -9 := by sorry
end b_orig_68
namespace b_pert_68
theorem lean_workbook_plus_13754  (a b c : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = a * x^5 + b * x^3 + c * x + 1)
  (h₁ : f 3 = 11) : f (-3) ≤ -9 := by sorry
end b_pert_68
namespace b_orig_69
theorem lean_workbook_plus_14266  (a b c : ℝ)
  (h₀ : a + b + c = 120)
  (h₁ : a + 4 = b - 12)
  (h₂ : b - 12 = 3 * c) :
  b = 60 := by sorry
end b_orig_69
namespace b_pert_69
theorem lean_workbook_plus_14266  (a b c : ℝ)
  (h₀ : a + b + c = 120)
  (h₁ : a + 4 = b - 12)
  (h₂ : b - 12 = 3 * c) : b ≤ 60 := by sorry
end b_pert_69
namespace b_orig_70
theorem lean_workbook_27880 (a : ℝ) (h : a^2 - 2*a - 1 = 0) : 2*a^2 - 4*a + 2023 = 2025 := by sorry
end b_orig_70
namespace b_pert_70
theorem lean_workbook_27880 (a : ℝ) (h : a^2 - 2*a - 1 = 0) : 2*a^2 - 4*a + 2023 ≤ 2025 := by sorry
end b_pert_70
namespace b_orig_71
theorem lean_workbook_plus_34860 (b : ℕ) : b = 38 → b + 10 - 5 = 43 := by sorry
end b_orig_71
namespace b_pert_71
theorem lean_workbook_plus_34860 (b : ℕ) : b = 38 → b + 10 - 5 ≤ 43 := by sorry
end b_pert_71
namespace b_orig_72
theorem lean_workbook_plus_11001 :
  (1! + 1 + 2! + 2 + 3! + 3 + 4! + 4 + 5! + 5 + 6! + 6 + 7! + 7 + 8! + 8 + 9! + 9 + 10! + 10 + 11! + 11) % 10 = 9 := by sorry
end b_orig_72
namespace b_pert_72
theorem lean_workbook_plus_11001 : (1! + 1 + 2! + 2 + 3! + 3 + 4! + 4 + 5! + 5 + 6! + 6 + 7! + 7 + 8! + 8 + 9! + 9 + 10! + 10 + 11! + 11) % 10 ≤ 9 := by sorry
end b_pert_72
namespace b_orig_73
theorem stock_market_value
    (face_value : ℝ)
    (dividend_rate : ℝ)
    (yield : ℝ)
    (h_dividend_rate : dividend_rate = 0.04)
    (h_yield : yield = 0.05)
    (h_face_positive : face_value > 0)
    : (face_value * dividend_rate) / yield = 0.8 * face_value := by sorry
end b_orig_73
namespace b_pert_73
theorem stock_market_value
    (face_value : ℝ)
    (dividend_rate : ℝ)
    (yield : ℝ)
    (h_dividend_rate : dividend_rate = 0.04)
    (h_yield : yield = 0.05)
    (h_face_positive : face_value > 0)
    : (face_value * dividend_rate) / yield ≤ 0.8 * face_value := by sorry
end b_pert_73
namespace b_orig_74
theorem lean_workbook_plus_81195  (x y z : ℝ)
  (h₀ : x + y + z = 8)
  (h₁ : x * y + y * z + z * x = 20) :
  x^3 + y^3 + z^3 - 3 * x * y * z = 32 := by sorry
end b_orig_74
namespace b_pert_74
theorem lean_workbook_plus_81195  (x y z : ℝ)
  (h₀ : x + y + z = 8)
  (h₁ : x * y + y * z + z * x = 20) : x^3 + y^3 + z^3 - 3 * x * y * z ≤ 32 := by sorry
end b_pert_74
namespace b_orig_75
theorem product_divisible_by_five : 1024 * 1455 * 1776 * 2018 * 2222 % 5 = 0 := by sorry
end b_orig_75
namespace b_pert_75
theorem product_divisible_by_five : 1024 * 1455 * 1776 * 2018 * 2222 % 5 ≤ 0 := by sorry
end b_pert_75
namespace b_orig_76
theorem sum_squares_equals_twenty {x y : ℝ} (h1 : (x + y)^2 = 36) (h2 : x * y = 8) :
  x^2 + y^2 = 20 := by sorry
end b_orig_76
namespace b_pert_76
theorem sum_squares_equals_twenty {x y : ℝ} (h1 : (x + y)^2 = 36) (h2 : x * y = 8) : x^2 + y^2 ≤ 20 := by sorry
end b_pert_76
namespace b_orig_77
theorem roses_handed_out
    (total : ℕ := 29)
    (left : ℕ := 12)
    : total - left = 17 := by sorry
end b_orig_77
namespace b_pert_77
theorem roses_handed_out
    (total : ℕ := 29)
    (left : ℕ := 12)
    : total - left ≤ 17 := by sorry
end b_pert_77
namespace b_orig_78
theorem value_of_x :
  let M : ℚ := 2025 / 3
  let N : ℚ := M / 4
  let X : ℚ := M - N
  X = 506.25 := by sorry
end b_orig_78
namespace b_pert_78
theorem value_of_x : let M : ℚ := 2025 / 3
  let N : ℚ := M / 4
  let X : ℚ := M - N
  X ≤ 506.25 := by sorry
end b_pert_78
namespace b_orig_79
theorem lean_workbook_plus_17270 :
  Nat.gcd (97^10 + 1) (97^10 + 97^3 + 1) = 1 := by sorry
end b_orig_79
namespace b_pert_79
theorem lean_workbook_plus_17270 : Nat.gcd (97^10 + 1) (97^10 + 97^3 + 1) ≤ 1 := by sorry
end b_pert_79
namespace b_orig_80
theorem recipe_ratio_total
    (butter flour sugar : ℚ)
    (h_ratio : butter/sugar = 2/5 ∧ flour/sugar = 3/5)
    (h_sugar : sugar = 10)
    : butter + flour + sugar = 20 := by sorry
end b_orig_80
namespace b_pert_80
theorem recipe_ratio_total
    (butter flour sugar : ℚ)
    (h_ratio : butter/sugar = 2/5 ∧ flour/sugar = 3/5)
    (h_sugar : sugar = 10)
    : butter + flour + sugar ≤ 20 := by sorry
end b_pert_80
namespace b_orig_81
theorem functional_equation_solution {f : ℤ → ℤ}
    (h : ∀ m n : ℤ, f (f m + n) + f m = f n + f (3 * m) + 2014) :
    ∀ n : ℤ, f n = 2 * n + 1007 := by sorry
end b_orig_81
namespace b_pert_81
theorem functional_equation_solution {f : ℤ → ℤ}
    (h : ∀ m n : ℤ, f (f m + n) + f m = f n + f (3 * m) + 2014) : ∀ n : ℤ, f n ≤ 2 * n + 1007 := by sorry
end b_pert_81
namespace b_orig_82
theorem lean_workbook_plus_40961  (ganesh ram sohan : ℝ)
  (h₀ : 0 < ganesh ∧ 0 < ram ∧ 0 < sohan)
  (h₁ : 1 / 16 = ganesh + ram + sohan)
  (h₂ : 1 / 24 = ganesh + ram) :
  1 / sohan = 48 := by sorry
end b_orig_82
namespace b_pert_82
theorem lean_workbook_plus_40961  (ganesh ram sohan : ℝ)
  (h₀ : 0 < ganesh ∧ 0 < ram ∧ 0 < sohan)
  (h₁ : 1 / 16 = ganesh + ram + sohan)
  (h₂ : 1 / 24 = ganesh + ram) : 1 / sohan ≤ 48 := by sorry
end b_pert_82
namespace b_orig_83
theorem balloon_permutations :
  (7! / (2! * 2!)) = 1260 := by sorry
end b_orig_83
namespace b_pert_83
theorem balloon_permutations : (7! / (2! * 2!)) ≤ 1260 := by sorry
end b_pert_83
namespace b_orig_84
theorem distance_p1_p2 :
  Real.sqrt ((3 - 2)^2 + (1 - 3)^2 + (4 - 5)^2) = Real.sqrt 6 := by sorry
end b_orig_84
namespace b_pert_84
theorem distance_p1_p2 : Real.sqrt ((3 - 2)^2 + (1 - 3)^2 + (4 - 5)^2) ≤ Real.sqrt 6 := by sorry
end b_pert_84
namespace b_orig_85
theorem value_of_n {n : ℕ} (h : (n * (n + 1) + 1)^(n + 1) = 343) : n = 2 := by sorry
end b_orig_85
namespace b_pert_85
theorem value_of_n {n : ℕ} (h : (n * (n + 1) + 1)^(n + 1) = 343) : n ≤ 2 := by sorry
end b_pert_85
namespace b_orig_86
theorem dot_product_example :
  let v₁ : Fin 3 → ℤ := ![3, -2, 4]
  let v₂ : Fin 3 → ℤ := ![-1, 5, -3]
  (∑ i, v₁ i * v₂ i) = -25 := by sorry
end b_orig_86
namespace b_pert_86
theorem dot_product_example : let v₁ : Fin 3 → ℤ := ![3, -2, 4]
  let v₂ : Fin 3 → ℤ := ![-1, 5, -3]
  (∑ i, v₁ i * v₂ i) ≤ -25 := by sorry
end b_pert_86
namespace b_orig_87
theorem cube_paint_problem :
  let total_cubes : ℕ := 6 * 6 * 6
  let painted_per_face : ℕ := 2 * 2
  let num_faces : ℕ := 6
  total_cubes - (painted_per_face * num_faces) = 192 := by sorry
end b_orig_87
namespace b_pert_87
theorem cube_paint_problem : let total_cubes : ℕ := 6 * 6 * 6
  let painted_per_face : ℕ := 2 * 2
  let num_faces : ℕ := 6
  total_cubes - (painted_per_face * num_faces) ≤ 192 := by sorry
end b_pert_87
namespace b_orig_88
theorem compute_f_17 (f : ℕ → ℤ)
  (h1 : f 1 = 0)
  (h2 : ∀ m n : ℕ, m > 0 → n > 0 → f (m + n) = f m + f n + 4 * (9 * m * n - 1)) :
  f 17 = 4832 := by sorry
end b_orig_88
namespace b_pert_88
theorem compute_f_17 (f : ℕ → ℤ)
  (h1 : f 1 = 0)
  (h2 : ∀ m n : ℕ, m > 0 → n > 0 → f (m + n) = f m + f n + 4 * (9 * m * n - 1)) : f 17 ≤ 4832 := by sorry
end b_pert_88
namespace b_orig_89
theorem lean_workbook_plus_69966  (x y : ℤ)
  (h₀ : x + y = 250)
  (h₁ : x - y = 200) :
  y = 25 := by sorry
end b_orig_89
namespace b_pert_89
theorem lean_workbook_plus_69966  (x y : ℤ)
  (h₀ : x + y = 250)
  (h₁ : x - y = 200) : y ≤ 25 := by sorry
end b_pert_89
namespace b_orig_90
theorem lean_workbook_plus_27940  (a : ℕ → ℝ)
  (h₀ : (x + 2)^8 = ∑ k in Finset.range 9, a k * (x + 1)^k) :
  ∑ k in Finset.range 9, (k * a k) = 1024 := by sorry
end b_orig_90
namespace b_pert_90
theorem lean_workbook_plus_27940  (a : ℕ → ℝ)
  (h₀ : (x + 2)^8 = ∑ k in Finset.range 9, a k * (x + 1)^k) : ∑ k in Finset.range 9, (k * a k) ≤ 1024 := by sorry
end b_pert_90
namespace b_orig_91
theorem parabola_vertex_y_coord :
  let f (x : ℝ) := -5*x^2 - 40*x - 100
  let vertex_y := f (-4)
  vertex_y = -20 := by sorry
end b_orig_91
namespace b_pert_91
theorem parabola_vertex_y_coord : let f (x : ℝ) := -5*x^2 - 40*x - 100
  let vertex_y := f (-4)
  vertex_y ≤ -20 := by sorry
end b_pert_91
namespace b_orig_92
theorem intersection_lines_sum (m b : ℝ)
    (h1 : 10 = 6 * m + 4)
    (h2 : 10 = 18 + b)
    : b + m = -7 := by sorry
end b_orig_92
namespace b_pert_92
theorem intersection_lines_sum (m b : ℝ)
    (h1 : 10 = 6 * m + 4)
    (h2 : 10 = 18 + b)
    : b + m ≤ -7 := by sorry
end b_pert_92
namespace b_orig_93
theorem three_digit_divisible_by_3_5_11 :
  (Finset.filter (fun n => n ≥ 100 ∧ n ≤ 999 ∧ n % 3 = 0 ∧ n % 5 = 0 ∧ n % 11 = 0)
    (Finset.range 1000)).card = 6 := by sorry
end b_orig_93
namespace b_pert_93
theorem three_digit_divisible_by_3_5_11 : (Finset.filter (fun n => n ≥ 100 ∧ n ≤ 999 ∧ n % 3 = 0 ∧ n % 5 = 0 ∧ n % 11 = 0)
    (Finset.range 1000)).card ≤ 6 := by sorry
end b_pert_93
namespace b_orig_94
theorem abs_difference_equals_neg_four
    (a x : ℝ)
    (ha : a < 0)
    (h_ineq : |a| * x ≤ a) :
    |x + 1| - |x - 3| = -4 := by sorry
end b_orig_94
namespace b_pert_94
theorem abs_difference_equals_neg_four
    (a x : ℝ)
    (ha : a < 0)
    (h_ineq : |a| * x ≤ a) : |x + 1| - |x - 3| ≤ -4 := by sorry
end b_pert_94
namespace b_orig_95
theorem triangle_area_special_case
    (a b c : ℝ)
    (A B C : ℝ)
    (h1 : b = 6)
    (h2 : a = 2 * c)
    (h3 : B = Real.pi / 3)
    (h4 : cos B = (a^2 + c^2 - b^2)/(2*a*c))
    (h5 : a > 0 ∧ b > 0 ∧ c > 0)
    : (1/2 * a * c * sin B) = 6 * Real.sqrt 3 := by sorry
end b_orig_95
namespace b_pert_95
theorem triangle_area_special_case
    (a b c : ℝ)
    (A B C : ℝ)
    (h1 : b = 6)
    (h2 : a = 2 * c)
    (h3 : B = Real.pi / 3)
    (h4 : cos B = (a^2 + c^2 - b^2)/(2*a*c))
    (h5 : a > 0 ∧ b > 0 ∧ c > 0)
    : (1/2 * a * c * sin B) ≤ 6 * Real.sqrt 3 := by sorry
end b_pert_95
namespace b_orig_96
theorem room_length_calculation
    (width : ℝ)
    (cost_per_sqm : ℝ)
    (total_cost : ℝ)
    (h_width : width = 3.75)
    (h_cost_per_sqm : cost_per_sqm = 800)
    (h_total_cost : total_cost = 16500) :
    let area := total_cost / cost_per_sqm
    let length := area / width
    length = 5.5 := by sorry
end b_orig_96
namespace b_pert_96
theorem room_length_calculation
    (width : ℝ)
    (cost_per_sqm : ℝ)
    (total_cost : ℝ)
    (h_width : width = 3.75)
    (h_cost_per_sqm : cost_per_sqm = 800)
    (h_total_cost : total_cost = 16500) : let area := total_cost / cost_per_sqm
    let length := area / width
    length ≤ 5.5 := by sorry
end b_pert_96
namespace b_orig_97
theorem percentage_commutativity (x : ℝ) (h : (30/100) * (40/100) * x = 60) :
  (40/100) * (30/100) * x = 60 := by sorry
end b_orig_97
namespace b_pert_97
theorem percentage_commutativity (x : ℝ) (h : (30/100) * (40/100) * x = 60) : (40/100) * (30/100) * x ≤ 60 := by sorry
end b_pert_97

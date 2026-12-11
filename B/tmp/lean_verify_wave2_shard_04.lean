import Mathlib
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace b_orig_0
theorem cubic_roots_ratio_sum :
  let a := 3 + Real.sqrt 8
  let b := 3 - Real.sqrt 8
  a/b + b/a = 34 := by sorry
end b_orig_0
namespace b_pert_0
theorem cubic_roots_ratio_sum : let a := 3 + Real.sqrt 8
  let b := 3 - Real.sqrt 8
  a/b + b/a = 35 := by sorry
end b_pert_0
namespace b_orig_1
theorem lean_workbook_plus_13452  (w : ℝ)
  (h₀ : 6.5 * (2 * (w + 10 + w)) = 1170) :
  2 * (w + 10 + w) = 180 := by sorry
end b_orig_1
namespace b_pert_1
theorem lean_workbook_plus_13452  (w : ℝ)
  (h₀ : 6.5 * (2 * (w + 10 + w)) = 1170) : 2 * (w + 10 + w) = 181 := by sorry
end b_pert_1
namespace b_orig_2
theorem ellipse_unique_solution :
  let p : ℝ × ℝ := (-Real.sqrt 15, 5/2)
  let c : ℝ := Real.sqrt 5
  let a : ℝ := 5
  let b : ℝ := 2 * Real.sqrt 5

  (p.1)^2/20 + (p.2)^2/25 = 1 ∧

  a^2 = b^2 + c^2 ∧

  b^2 < a^2 := by sorry
end b_orig_2
namespace b_pert_2
theorem ellipse_unique_solution : let p : ℝ × ℝ := (-Real.sqrt 15, 5/2)
  let c : ℝ := Real.sqrt 6
  let a : ℝ := 5
  let b : ℝ := 2 * Real.sqrt 5

  (p.1)^2/20 + (p.2)^2/25 = 1 ∧

  a^2 = b^2 + c^2 ∧

  b^2 < a^2 := by sorry
end b_pert_2
namespace b_orig_3
theorem abs_equation_solutions_sum :
  ∃ (x y : ℝ), |x - 1| = 3 * |x + 3| ∧ |y - 1| = 3 * |y + 3| ∧
  x ≠ y ∧ x + y = -7 := by sorry
end b_orig_3
namespace b_pert_3
theorem abs_equation_solutions_sum : ∃ (x y : ℝ), |x - 1| = 3 * |x + 3| ∧ |y - 1| = 3 * |y + 3| ∧
  x ≠ y ∧ x + y = -8 := by sorry
end b_pert_3
namespace b_orig_4
theorem lean_workbook_plus_41984 :
  (Nat.choose 15 4) - (Nat.choose 13 2) = 1287 := by sorry
end b_orig_4
namespace b_pert_4
theorem lean_workbook_plus_41984 : (Nat.choose 15 4) - (Nat.choose 13 2) = 1288 := by sorry
end b_pert_4
namespace b_orig_5
theorem lean_workbook_plus_27811  (x : ℝ)
  (h₀ : x = 55)
  (h₁ : 0 < x) :
  x / 0.10 - x = 495 := by sorry
end b_orig_5
namespace b_pert_5
theorem lean_workbook_plus_27811  (x : ℝ)
  (h₀ : x = 55)
  (h₁ : 0 < x) : x / 0.10 - x = 496 := by sorry
end b_pert_5
namespace b_orig_6
theorem sequence_seventh_term :
  let seq : ℕ → ℤ := fun n =>
    match n with
    | 0 => -1
    | 1 => 4
    | 2 => -2
    | 3 => 3
    | 4 => -3
    | 5 => 2
    | _ => -4
  seq 6 = -4 := by sorry
end b_orig_6
namespace b_pert_6
theorem sequence_seventh_term : let seq : ℕ → ℤ := fun n =>
    match n with
    | 0 => -1
    | 1 => 4
    | 2 => -2
    | 3 => 3
    | 4 => -3
    | 5 => 2
    | _ => -4
  seq 6 = -5 := by sorry
end b_pert_6
namespace b_orig_7
theorem smallest_positive_angle_1000 :
  let θ := 1000
  let remainder := θ % 360
  remainder = 280 ∧
  ∀ x : ℕ, 0 < x ∧ x < 280 → x ≠ 1000 % 360 := by sorry
end b_orig_7
namespace b_pert_7
theorem smallest_positive_angle_1000 : let θ := 1000
  let remainder := θ % 360
  remainder = 281 ∧
  ∀ x : ℕ, 0 < x ∧ x < 280 → x ≠ 1000 % 360 := by sorry
end b_pert_7
namespace b_orig_8
theorem lean_workbook_plus_29801 (sally_eggs : ℕ) : sally_eggs = 48 → sally_eggs / 12 = 4 := by sorry
end b_orig_8
namespace b_pert_8
theorem lean_workbook_plus_29801 (sally_eggs : ℕ) : sally_eggs = 48 → sally_eggs / 12 = 5 := by sorry
end b_pert_8
namespace b_orig_9
theorem seashell_count
    (total : ℕ)
    (broken : ℕ)
    (h1 : total = 6)
    (h2 : broken = 4)
    : total - broken = 2 := by sorry
end b_orig_9
namespace b_pert_9
theorem seashell_count
    (total : ℕ)
    (broken : ℕ)
    (h1 : total = 6)
    (h2 : broken = 4)
    : total - broken = 3 := by sorry
end b_pert_9
namespace b_orig_10
theorem tennis_balls_problem :
  ∀ (a r m : ℚ),
  (a = 2 * r) →
  (a = m + 5) →
  (a + r + m = 35) →
  a = 16 := by sorry
end b_orig_10
namespace b_pert_10
theorem tennis_balls_problem : ∀ (a r m : ℚ),
  (a = 2 * r) →
  (a = m + 5) →
  (a + r + m = 35) →
  a = 17 := by sorry
end b_pert_10
namespace b_orig_11
theorem lean_workbook_14531  (r : ℝ)
  (h₀ : 0 < r)
  (h₁ : Real.pi * r^2 = 2.5 * (2 * Real.pi * r)) :
  r = 5 := by sorry
end b_orig_11
namespace b_pert_11
theorem lean_workbook_14531  (r : ℝ)
  (h₀ : 0 < r)
  (h₁ : Real.pi * r^2 = 2.5 * (2 * Real.pi * r)) : r = 6 := by sorry
end b_pert_11
namespace b_orig_12
theorem sin_cos_derivative_squared (x : ℝ) :
  deriv (fun x => sin x ^ 2 - cos x ^ 2) x = 2 * sin (2 * x) := by sorry
end b_orig_12
namespace b_pert_12
theorem sin_cos_derivative_squared (x : ℝ) : deriv (fun x => sin x ^ 2 - cos x ^ 2) x = 3 * sin (2 * x) := by sorry
end b_pert_12
namespace b_orig_13
theorem tv_cost
  (savings : ℚ)
  (h_savings : savings = 600)
  (furniture_ratio : ℚ)
  (h_furniture_ratio : furniture_ratio = 3/4)
  : savings - (furniture_ratio * savings) = 150 := by sorry
end b_orig_13
namespace b_pert_13
theorem tv_cost
  (savings : ℚ)
  (h_savings : savings = 600)
  (furniture_ratio : ℚ)
  (h_furniture_ratio : furniture_ratio = 3/4)
  : savings - (furniture_ratio * savings) = 151 := by sorry
end b_pert_13
namespace b_orig_14
theorem multiples_count : (Finset.filter (fun n =>
  n * 15 ≤ 152 ∧ n * 15 ≥ 12 ∧ 15 ∣ (n * 15)) (Finset.range 11)).card = 10 := by sorry
end b_orig_14
namespace b_pert_14
theorem multiples_count : (Finset.filter (fun n =>
  n * 15 ≤ 152 ∧ n * 15 ≥ 12 ∧ 15 ∣ (n * 15)) (Finset.range 11)).card = 11 := by sorry
end b_pert_14
namespace b_orig_15
theorem lean_workbook_plus_62168  (S : Finset ℂ)
  (h₀ : ∀ z : ℂ, z ∈ S ↔ z^30 = 1) :
  Finset.card (Finset.filter (fun z : ℂ => (z^5).im = 0) S) = 10 := by sorry
end b_orig_15
namespace b_pert_15
theorem lean_workbook_plus_62168  (S : Finset ℂ)
  (h₀ : ∀ z : ℂ, z ∈ S ↔ z^30 = 1) : Finset.card (Finset.filter (fun z : ℂ => (z^5).im = 0) S) = 11 := by sorry
end b_pert_15
namespace b_orig_16
theorem equilateral_triangle_circumscribed_circle_area :
  let s : ℝ := 4
  let r : ℝ := s / Real.sqrt 3
  let A : ℝ := Real.pi * r^2
  A = (16 * Real.pi) / 3 := by sorry
end b_orig_16
namespace b_pert_16
theorem equilateral_triangle_circumscribed_circle_area : let s : ℝ := 4
  let r : ℝ := s / Real.sqrt 3
  let A : ℝ := Real.pi * r^2
  A = (16 * Real.pi) / 4 := by sorry
end b_pert_16
namespace b_orig_17
theorem vector_diff_magnitude (e₁ e₂ : ℝ × ℝ)
  (h_unit₁ : ‖e₁‖ = 1)
  (h_unit₂ : ‖e₂‖ = 1)
  (h_angle : e₁ • e₂ = 1/2) : ‖e₁ - 2 • e₂‖ = Real.sqrt 3 := by sorry
end b_orig_17
namespace b_pert_17
theorem vector_diff_magnitude (e₁ e₂ : ℝ × ℝ)
  (h_unit₁ : ‖e₁‖ = 1)
  (h_unit₂ : ‖e₂‖ = 1)
  (h_angle : e₁ • e₂ = 1/2) : ‖e₁ - 2 • e₂‖ = Real.sqrt 4 := by sorry
end b_pert_17
namespace b_orig_18
theorem lean_workbook_plus_60929  (x y : ℤ)
  (h₀ : 0 < x ∧ 0 < y)
  (h₁ : x^2 = y^2 + 7 * y + 6) :
  x = 6 ∧ y = 3 := by sorry
end b_orig_18
namespace b_pert_18
theorem lean_workbook_plus_60929  (x y : ℤ)
  (h₀ : 0 < x ∧ 0 < y)
  (h₁ : x^2 = y^2 + 7 * y + 6) : x = 6 ∧ y = 4 := by sorry
end b_pert_18
namespace b_orig_19
theorem lean_workbook_plus_8324  (x : ℝ)
  (h₀ : x ≠ -2)
  (h₁ : (x^2 + 2 * x + 3) / (x + 2) = x + 3) :
  x = -1 := by sorry
end b_orig_19
namespace b_pert_19
theorem lean_workbook_plus_8324  (x : ℝ)
  (h₀ : x ≠ -2)
  (h₁ : (x^2 + 2 * x + 3) / (x + 2) = x + 3) : x = -2 := by sorry
end b_pert_19
namespace b_orig_20
theorem lean_workbook_25537  (alberto_samara : ℝ)
  (h₀ : alberto_samara = 2457 - (25 + 467 + 79)) :
  alberto_samara = 1886 := by sorry
end b_orig_20
namespace b_pert_20
theorem lean_workbook_25537  (alberto_samara : ℝ)
  (h₀ : alberto_samara = 2457 - (25 + 467 + 79)) : alberto_samara = 1887 := by sorry
end b_pert_20
namespace b_orig_21
theorem lean_workbook_plus_67984  (s : ℝ)
  (h₀ : 0 < s) :
  6 * (1.3 * s)^2 = 10.14 * s^2 := by sorry
end b_orig_21
namespace b_pert_21
theorem lean_workbook_plus_67984  (s : ℝ)
  (h₀ : 0 < s) : 6 * (1.3 * s)^2 = 11.14 * s^2 := by sorry
end b_pert_21
namespace b_orig_22
theorem lean_workbook_plus_20831  (x y t : ℕ)
  (h₀ : 0 < x ∧ 0 < y)
  (h₁ : x + y + x * y = 54)
  (h₂ : t = x + y) :
  t = 14 := by sorry
end b_orig_22
namespace b_pert_22
theorem lean_workbook_plus_20831  (x y t : ℕ)
  (h₀ : 0 < x ∧ 0 < y)
  (h₁ : x + y + x * y = 54)
  (h₂ : t = x + y) : t = 15 := by sorry
end b_pert_22
namespace b_orig_23
theorem exp_equation_unique_solution :
  ∀ x : ℝ, (3 : ℝ)^(3*x^2 - 8*x + 3) = (3 : ℝ)^(3*x^2 + 4*x - 5) → x = 2/3 := by sorry
end b_orig_23
namespace b_pert_23
theorem exp_equation_unique_solution : ∀ x : ℝ, (3 : ℝ)^(3*x^2 - 8*x + 3) = (3 : ℝ)^(3*x^2 + 4*x - 5) → x = 3/3 := by sorry
end b_pert_23
namespace b_orig_24
theorem lean_workbook_plus_3231  (f : ℕ → ℝ)
  (h₀ : ∀ n, f (n + 1) = (2 * f n + 1) / 2)
  (h₁ : f 1 = 2) :
  f 101 = 52 := by sorry
end b_orig_24
namespace b_pert_24
theorem lean_workbook_plus_3231  (f : ℕ → ℝ)
  (h₀ : ∀ n, f (n + 1) = (2 * f n + 1) / 2)
  (h₁ : f 1 = 2) : f 101 = 53 := by sorry
end b_pert_24
namespace b_orig_25
theorem complex_product_abs :
  let f : ℕ → ℂ := fun k => 1 + Complex.exp (2 * Real.pi * Complex.I * (k * k : ℝ) / 31)
  let prod := ∏ k in Finset.range 16, f k
  Complex.abs prod = 2 := by sorry
end b_orig_25
namespace b_pert_25
theorem complex_product_abs : let f : ℕ → ℂ := fun k => 1 + Complex.exp (2 * Real.pi * Complex.I * (k * k : ℝ) / 31)
  let prod := ∏ k in Finset.range 16, f k
  Complex.abs prod = 3 := by sorry
end b_pert_25
namespace b_orig_26
theorem circle_stretch_transformation {x y x' y' : ℝ}
    (h_circle : x^2 + y^2 = 1)
    (h_transform_x : x' = 2*x)
    (h_transform_y : y' = 3*y) :
    x'^2/4 + y'^2/9 = 1 := by sorry
end b_orig_26
namespace b_pert_26
theorem circle_stretch_transformation {x y x' y' : ℝ}
    (h_circle : x^2 + y^2 = 1)
    (h_transform_x : x' = 2*x)
    (h_transform_y : y' = 3*y) : x'^2/4 + y'^2/9 = 2 := by sorry
end b_pert_26
namespace b_orig_27
theorem find_f_value (f : ℝ → ℝ) (h : ∀ x, f (x + 1) = x^2 + 1) : f 2 = 2 := by sorry
end b_orig_27
namespace b_pert_27
theorem find_f_value (f : ℝ → ℝ) (h : ∀ x, f (x + 1) = x^2 + 1) : f 2 = 3 := by sorry
end b_pert_27
namespace b_orig_28
theorem lean_workbook_plus_25556  (x y : ℝ)
  (h₀ : 3 * x + y = 6)
  (h₁ : x + 3 * y = 6) :
  3 * x^2 + 5 * (x * y) + 3 * y^2 = 24.75 := by sorry
end b_orig_28
namespace b_pert_28
theorem lean_workbook_plus_25556  (x y : ℝ)
  (h₀ : 3 * x + y = 6)
  (h₁ : x + 3 * y = 6) : 3 * x^2 + 5 * (x * y) + 3 * y^2 = 25.75 := by sorry
end b_pert_28
namespace b_orig_29
theorem quad_equation_sum_k :
  (∑ k in ({17, 7, 3} : Finset ℕ), k) = 27 ∧
  ∀ k : ℕ, k > 0 → (∃ x : ℤ, x * x - k * x - 18 = 0) → k ∈ ({17, 7, 3} : Finset ℕ) := by sorry
end b_orig_29
namespace b_pert_29
theorem quad_equation_sum_k : (∑ k in ({17, 7, 3} : Finset ℕ), k) = 28 ∧
  ∀ k : ℕ, k > 0 → (∃ x : ℤ, x * x - k * x - 18 = 0) → k ∈ ({17, 7, 3} : Finset ℕ) := by sorry
end b_pert_29
namespace b_orig_30
def h (x : ℝ) : ℝ := 3 * x^2 + x - 4

theorem h_composition_at_three : h (h 3) = 2050 := by sorry
end b_orig_30
namespace b_pert_30
def h (x : ℝ) : ℝ := 3 * x^2 + x - 4

theorem h_composition_at_three : h (h 3) = 2051 := by sorry
end b_pert_30
namespace b_orig_31
theorem lean_workbook_plus_78451  (x : ℝ)
  (h₀ : x = 14.00) :
  2 * x = 28.00 := by sorry
end b_orig_31
namespace b_pert_31
theorem lean_workbook_plus_78451  (x : ℝ)
  (h₀ : x = 14.00) : 2 * x = 29.00 := by sorry
end b_pert_31
namespace b_orig_32
theorem dolls_count :
  let dolls_per_big_box : ℕ := 7
  let dolls_per_small_box : ℕ := 4
  let num_big_boxes : ℕ := 5
  let num_small_boxes : ℕ := 9
  let dolls_in_big_boxes := num_big_boxes * dolls_per_big_box
  let dolls_in_small_boxes := num_small_boxes * dolls_per_small_box
  let total_dolls := dolls_in_big_boxes + dolls_in_small_boxes
  total_dolls = 71 := by sorry
end b_orig_32
namespace b_pert_32
theorem dolls_count : let dolls_per_big_box : ℕ := 7
  let dolls_per_small_box : ℕ := 4
  let num_big_boxes : ℕ := 5
  let num_small_boxes : ℕ := 9
  let dolls_in_big_boxes := num_big_boxes * dolls_per_big_box
  let dolls_in_small_boxes := num_small_boxes * dolls_per_small_box
  let total_dolls := dolls_in_big_boxes + dolls_in_small_boxes
  total_dolls = 72 := by sorry
end b_pert_32
namespace b_orig_33
theorem sum_of_roots_equals_two : ∀ (r s t u : ℂ),

    3 * (r^4) - 6 * (r^3) - 17 * (r^2) + 6 * r - 2 = 0 →
    3 * (s^4) - 6 * (s^3) - 17 * (s^2) + 6 * s - 2 = 0 →
    3 * (t^4) - 6 * (t^3) - 17 * (t^2) + 6 * t - 2 = 0 →
    3 * (u^4) - 6 * (u^3) - 17 * (u^2) + 6 * u - 2 = 0 →

    r ≠ s ∧ r ≠ t ∧ r ≠ u ∧ s ≠ t ∧ s ≠ u ∧ t ≠ u →

    r + s + t + u = 2 := by sorry
end b_orig_33
namespace b_pert_33
theorem sum_of_roots_equals_two : ∀ (r s t u : ℂ),

    3 * (r^4) - 6 * (r^3) - 17 * (r^2) + 6 * r - 2 = 0 →
    3 * (s^4) - 6 * (s^3) - 17 * (s^2) + 6 * s - 2 = 0 →
    3 * (t^4) - 6 * (t^3) - 17 * (t^2) + 6 * t - 2 = 0 →
    3 * (u^4) - 6 * (u^3) - 17 * (u^2) + 6 * u - 2 = 0 →

    r ≠ s ∧ r ≠ t ∧ r ≠ u ∧ s ≠ t ∧ s ≠ u ∧ t ≠ u →

    r + s + t + u = 3 := by sorry
end b_pert_33
namespace b_orig_34
theorem number_2013_repeated_div_9 : ∃ n : ℕ, n = 201320132013 ∧ 9 ∣ n := by sorry
end b_orig_34
namespace b_pert_34
theorem number_2013_repeated_div_9 : ∃ n : ℕ, n = 201320132014 ∧ 9 ∣ n := by sorry
end b_pert_34
namespace b_orig_35
theorem sum_ratio_equality : ∀ N : ℕ,
  (1 + 2 + 3 : ℚ)/6 = (1988 + 1989 + 1990 : ℚ)/N → N = 5967 := by sorry
end b_orig_35
namespace b_pert_35
theorem sum_ratio_equality : ∀ N : ℕ,
  (1 + 2 + 3 : ℚ)/6 = (1988 + 1989 + 1990 : ℚ)/N → N = 5968 := by sorry
end b_pert_35
namespace b_orig_36
theorem unique_zero_of_f :
  ∃! x : ℝ, x > 0 ∧ Real.log x + 3 * x - 6 = 0 := by sorry
end b_orig_36
namespace b_pert_36
theorem unique_zero_of_f : ∃! x : ℝ, x > 0 ∧ Real.log x + 3 * x - 6 = 1 := by sorry
end b_pert_36
namespace b_orig_37
theorem y_intercept_proof :
  let line_eq (x y : ℝ) := 2 * x + 7 * y = 35
  let y_intercept_point : ℝ × ℝ := (0, 5)

  line_eq y_intercept_point.1 y_intercept_point.2 := by sorry
end b_orig_37
namespace b_pert_37
theorem y_intercept_proof : let line_eq (x y : ℝ) := 3 * x + 7 * y = 35
  let y_intercept_point : ℝ × ℝ := (0, 5)

  line_eq y_intercept_point.1 y_intercept_point.2 := by sorry
end b_pert_37
namespace b_orig_38
theorem parabola_axis_symmetry (f : ℝ → ℝ) (p : ℝ)
    (h_def : ∀ x, f x = -x^2 - p*x + 2)
    (h_axis : -(-p)/(2*(-1)) = 3) : p = -6 := by sorry
end b_orig_38
namespace b_pert_38
theorem parabola_axis_symmetry (f : ℝ → ℝ) (p : ℝ)
    (h_def : ∀ x, f x = -x^2 - p*x + 2)
    (h_axis : -(-p)/(2*(-1)) = 3) : p = -7 := by sorry
end b_pert_38
namespace b_orig_39
theorem factorization_proof (x : ℝ) : 3*x^2 - 12 = 3*(x+2)*(x-2) := by sorry
end b_orig_39
namespace b_pert_39
theorem factorization_proof (x : ℝ) : 3*x^2 - 12 = 4*(x+2)*(x-2) := by sorry
end b_pert_39
namespace b_orig_40
theorem derivative_ln_ratio_minus_inverse_cos {x : ℝ} (h : cos x ≠ 0) (h1 : cos x ≠ 1) :
  deriv (fun x ↦ (1/2) * log ((1 + cos x)/(1 - cos x)) - 1/(cos x) - 1/(3 * (cos x)^3)) x
    = -1/(sin x * (cos x)^4) := by sorry
end b_orig_40
namespace b_pert_40
theorem derivative_ln_ratio_minus_inverse_cos {x : ℝ} (h : cos x ≠ 0) (h1 : cos x ≠ 1) : deriv (fun x ↦ (1/2) * log ((1 + cos x)/(1 - cos x)) - 1/(cos x) - 1/(3 * (cos x)^3)) x
    = -2/(sin x * (cos x)^4) := by sorry
end b_pert_40
namespace b_orig_41
theorem lean_workbook_27064  (a b : ℝ)
  (h₀ : 8 * a + 3 * b = 0)
  (h₁ : a = b - 3) :
  7 * b = 168 / 11 := by sorry
end b_orig_41
namespace b_pert_41
theorem lean_workbook_27064  (a b : ℝ)
  (h₀ : 8 * a + 3 * b = 0)
  (h₁ : a = b - 3) : 7 * b = 169 / 11 := by sorry
end b_pert_41
namespace b_orig_42
theorem lean_workbook_plus_22414 :
  2 - (-3) - 4 - (-5) - 6 - (-7) - 8 = -1 := by sorry
end b_orig_42
namespace b_pert_42
theorem lean_workbook_plus_22414 : 2 - (-3) - 4 - (-5) - 6 - (-7) - 8 = -2 := by sorry
end b_pert_42
namespace b_orig_43
theorem lean_workbook_plus_45735  (x : ℝ)
  (h₀ : 3 * x - 5 = 40) :
  x = 15 := by sorry
end b_orig_43
namespace b_pert_43
theorem lean_workbook_plus_45735  (x : ℝ)
  (h₀ : 3 * x - 5 = 40) : x = 16 := by sorry
end b_pert_43
namespace b_orig_44
theorem pencils_remaining : 94 - 3 = 91 := by sorry
end b_orig_44
namespace b_pert_44
theorem pencils_remaining : 94 - 3 = 92 := by sorry
end b_pert_44
namespace b_orig_45
theorem six_coins_probability :
  let total_outcomes : ℕ := 2^6
  let all_heads : ℕ := 1
  let five_tails : ℕ := 6
  let all_tails : ℕ := 1
  let favorable_outcomes : ℕ := all_heads + five_tails + all_tails
  (favorable_outcomes : ℚ) / total_outcomes = 1/8 := by sorry
end b_orig_45
namespace b_pert_45
theorem six_coins_probability : let total_outcomes : ℕ := 2^6
  let all_heads : ℕ := 1
  let five_tails : ℕ := 6
  let all_tails : ℕ := 1
  let favorable_outcomes : ℕ := all_heads + five_tails + all_tails
  (favorable_outcomes : ℚ) / total_outcomes = 2/8 := by sorry
end b_pert_45
namespace b_orig_46
theorem lean_workbook_plus_22616  (a b : ℝ)
  (h₀ : a = 2 * b)
  (h₁ : b = 1 / 21) :
  a + b = 1 / 7 := by sorry
end b_orig_46
namespace b_pert_46
theorem lean_workbook_plus_22616  (a b : ℝ)
  (h₀ : a = 2 * b)
  (h₁ : b = 1 / 21) : a + b = 2 / 7 := by sorry
end b_pert_46
namespace b_orig_47
theorem rod_cutting :
  let rod_meters : ℚ := 42.5
  let piece_cm : ℚ := 85
  let meters_to_cm : ℚ := 100
  rod_meters * meters_to_cm / piece_cm = 50 := by sorry
end b_orig_47
namespace b_pert_47
theorem rod_cutting : let rod_meters : ℚ := 42.5
  let piece_cm : ℚ := 85
  let meters_to_cm : ℚ := 100
  rod_meters * meters_to_cm / piece_cm = 51 := by sorry
end b_pert_47
namespace b_orig_48
theorem square_plus_prod_eq_6sqrt2
    {x y : ℝ} (h1 : x + y = 2 * Real.sqrt 3) (h2 : x * y = Real.sqrt 6) :
    x^2 * y + x * y^2 = 6 * Real.sqrt 2 := by sorry
end b_orig_48
namespace b_pert_48
theorem square_plus_prod_eq_6sqrt2
    {x y : ℝ} (h1 : x + y = 2 * Real.sqrt 3) (h2 : x * y = Real.sqrt 6) : x^2 * y + x * y^2 ≤ 6 * Real.sqrt 2 := by sorry
end b_pert_48
namespace b_orig_49
theorem abc_sum_is_sixteen
    {a b c : ℤ}
    (ha : a ≥ 4)
    (hb : b ≥ 4)
    (hc : c ≥ 4)
    (hdiff : a ≠ b ∨ b ≠ c ∨ a ≠ c)
    (heq : 4 * a * b * c = (a + 3) * (b + 3) * (c + 3)) :
    a + b + c = 16 := by sorry
end b_orig_49
namespace b_pert_49
theorem abc_sum_is_sixteen
    {a b c : ℤ}
    (ha : a ≥ 4)
    (hb : b ≥ 4)
    (hc : c ≥ 4)
    (hdiff : a ≠ b ∨ b ≠ c ∨ a ≠ c)
    (heq : 4 * a * b * c = (a + 3) * (b + 3) * (c + 3)) : a + b + c ≤ 16 := by sorry
end b_pert_49
namespace b_orig_50
theorem pencil_donation :
  let jeff_initial : ℕ := 300
  let jeff_donation_rate : ℚ := 30/100
  let vicki_multiplier : ℕ := 2
  let vicki_donation_rate : ℚ := 3/4
  let jeff_remaining := jeff_initial - (jeff_donation_rate * jeff_initial)
  let vicki_initial := vicki_multiplier * jeff_initial
  let vicki_remaining := vicki_initial - (vicki_donation_rate * vicki_initial)
  (jeff_remaining + vicki_remaining : ℚ) = 360 := by sorry
end b_orig_50
namespace b_pert_50
theorem pencil_donation : let jeff_initial : ℕ := 300
  let jeff_donation_rate : ℚ := 30/100
  let vicki_multiplier : ℕ := 2
  let vicki_donation_rate : ℚ := 3/4
  let jeff_remaining := jeff_initial - (jeff_donation_rate * jeff_initial)
  let vicki_initial := vicki_multiplier * jeff_initial
  let vicki_remaining := vicki_initial - (vicki_donation_rate * vicki_initial)
  (jeff_remaining + vicki_remaining : ℚ) ≤ 360 := by sorry
end b_pert_50
namespace b_orig_51
theorem lean_workbook_plus_28798  (n : ℕ)
  (h₀ : n = 40)
  (a : ℕ)
  (h₁ : a = 107)
  (d : ℕ)
  (h₂ : d = 10)
  (S : ℕ)
  (h₃ : S = ∑ k in Finset.Icc 1 n, (a + (k - 1) * d)) :
  S = 12080 := by sorry
end b_orig_51
namespace b_pert_51
theorem lean_workbook_plus_28798  (n : ℕ)
  (h₀ : n = 40)
  (a : ℕ)
  (h₁ : a = 107)
  (d : ℕ)
  (h₂ : d = 10)
  (S : ℕ)
  (h₃ : S = ∑ k in Finset.Icc 1 n, (a + (k - 1) * d)) : S ≤ 12080 := by sorry
end b_pert_51
namespace b_orig_52
theorem builder_cost_calculation
  (builders_per_floor : ℕ := 3)
  (days_per_floor : ℕ := 30)
  (cost_per_builder_per_day : ℕ := 100)
  (builders_per_house : ℕ := 6)
  (num_houses : ℕ := 5)
  (floors_per_house : ℕ := 6) :
  let builders_ratio := builders_per_house / builders_per_floor
  let days_per_floor := days_per_floor / builders_ratio
  let total_floors := num_houses * floors_per_house
  let total_days := days_per_floor * total_floors
  let total_cost := total_days * cost_per_builder_per_day * builders_per_house
  total_cost = 270000 := by sorry
end b_orig_52
namespace b_pert_52
theorem builder_cost_calculation
  (builders_per_floor : ℕ := 3)
  (days_per_floor : ℕ := 30)
  (cost_per_builder_per_day : ℕ := 100)
  (builders_per_house : ℕ := 6)
  (num_houses : ℕ := 5)
  (floors_per_house : ℕ := 6) : let builders_ratio := builders_per_house / builders_per_floor
  let days_per_floor := days_per_floor / builders_ratio
  let total_floors := num_houses * floors_per_house
  let total_days := days_per_floor * total_floors
  let total_cost := total_days * cost_per_builder_per_day * builders_per_house
  total_cost ≤ 270000 := by sorry
end b_pert_52
namespace b_orig_53
theorem circle_sector_area
    (total_area : ℝ)
    (angle1 angle2 : ℝ)
    (h1 : total_area = 20)
    (h2 : angle1 = 60)
    (h3 : angle2 = 30)
    : (angle1 + angle2) / 360 * total_area = 5 := by sorry
end b_orig_53
namespace b_pert_53
theorem circle_sector_area
    (total_area : ℝ)
    (angle1 angle2 : ℝ)
    (h1 : total_area = 20)
    (h2 : angle1 = 60)
    (h3 : angle2 = 30)
    : (angle1 + angle2) / 360 * total_area ≤ 5 := by sorry
end b_pert_53
namespace b_orig_54
theorem lean_workbook_plus_44451  (z : ℝ)
  (h₀ : 0 < z)
  (h₁ : (10 - 2) * (z - 5) = 64) :
  z = 13 := by sorry
end b_orig_54
namespace b_pert_54
theorem lean_workbook_plus_44451  (z : ℝ)
  (h₀ : 0 < z)
  (h₁ : (10 - 2) * (z - 5) = 64) : z ≤ 13 := by sorry
end b_pert_54
namespace b_orig_55
theorem parabola_focus_location (a : ℝ) (h : a = 3) :
  let p := 1/(4*a)
  let focus : ℝ × ℝ := (0, p)
  let parabola := fun (x : ℝ) ↦ a * x^2
  p = 1/12 := by sorry
end b_orig_55
namespace b_pert_55
theorem parabola_focus_location (a : ℝ) (h : a = 3) : let p := 1/(4*a)
  let focus : ℝ × ℝ := (0, p)
  let parabola := fun (x : ℝ) ↦ a * x^2
  p ≤ 1/12 := by sorry
end b_pert_55
namespace b_orig_56
theorem expression_eval_at_two :
  let x : ℝ := 2
  let expr := (((x^2 - 1)/(x^2 - 2*x + 1) - 1/(x - 1)))/(((x + 2)/(x - 1)))
  expr = 1/2 := by sorry
end b_orig_56
namespace b_pert_56
theorem expression_eval_at_two : let x : ℝ := 2
  let expr := (((x^2 - 1)/(x^2 - 2*x + 1) - 1/(x - 1)))/(((x + 2)/(x - 1)))
  expr ≤ 1/2 := by sorry
end b_pert_56
namespace b_orig_57
theorem closest_sum_to_zero : let S : Set ℤ := {5, 19, -6, 0, -4}
  ∀ a b c : ℤ, a ∈ S → b ∈ S → c ∈ S →
  a ≠ b → b ≠ c → a ≠ c →
  |a + b + c| ≥ 1 ∧ |(-6 + 0 + 5)| = 1 := by sorry
end b_orig_57
namespace b_pert_57
theorem closest_sum_to_zero : let S : Set ℤ := {5, 19, -6, 0, -4}
  ∀ a b c : ℤ, a ∈ S → b ∈ S → c ∈ S →
  a ≠ b → b ≠ c → a ≠ c →
  |a + b + c| ≥ 1 ∧ |(-6 + 0 + 5)| ≤ 1 := by sorry
end b_pert_57
namespace b_orig_58
theorem painted_cube_faces :
  let n : ℕ := 4
  let total_cubes := n * n * n
  let cubes_per_edge := n - 2
  let num_edges := 12
  let two_face_cubes := num_edges * cubes_per_edge
  two_face_cubes = 24 := by sorry
end b_orig_58
namespace b_pert_58
theorem painted_cube_faces : let n : ℕ := 4
  let total_cubes := n * n * n
  let cubes_per_edge := n - 2
  let num_edges := 12
  let two_face_cubes := num_edges * cubes_per_edge
  two_face_cubes ≤ 24 := by sorry
end b_pert_58
namespace b_orig_59
theorem nonzero_fraction_power_zero :
  (4310000 / (-21550000) : ℚ) ^ 0 = 1 := by sorry
end b_orig_59
namespace b_pert_59
theorem nonzero_fraction_power_zero : (4310000 / (-21550000) : ℚ) ^ 0 ≤ 1 := by sorry
end b_pert_59
namespace b_orig_60
theorem three_heads_prob (p : ℝ) (h_p : p = 1/3) :
  p^3 = 1/27 := by sorry
end b_orig_60
namespace b_pert_60
theorem three_heads_prob (p : ℝ) (h_p : p = 1/3) : p^3 ≤ 1/27 := by sorry
end b_pert_60
namespace b_orig_61
theorem solution_is_64 : 9^(log 8 64) = 81 := by sorry
end b_orig_61
namespace b_pert_61
theorem solution_is_64 : 9^(log 8 64) ≤ 81 := by sorry
end b_pert_61
namespace b_orig_62
theorem yanna_baking_difference :
  let morning_butter_cookies : ℕ := 20
  let morning_biscuits : ℕ := 40
  let afternoon_butter_cookies : ℕ := 10
  let afternoon_biscuits : ℕ := 20
  let total_butter_cookies := morning_butter_cookies + afternoon_butter_cookies
  let total_biscuits := morning_biscuits + afternoon_biscuits
  total_biscuits - total_butter_cookies = 30 := by sorry
end b_orig_62
namespace b_pert_62
theorem yanna_baking_difference : let morning_butter_cookies : ℕ := 20
  let morning_biscuits : ℕ := 40
  let afternoon_butter_cookies : ℕ := 10
  let afternoon_biscuits : ℕ := 20
  let total_butter_cookies := morning_butter_cookies + afternoon_butter_cookies
  let total_biscuits := morning_biscuits + afternoon_biscuits
  total_biscuits - total_butter_cookies ≤ 30 := by sorry
end b_pert_62
namespace b_orig_63
theorem three_digit_powers_of_two :
  ∃! (s : Finset ℕ), (∀ n : ℕ, n ∈ s ↔ 100 ≤ 2^n ∧ 2^n < 1000) ∧ s.card = 3 := by sorry
end b_orig_63
namespace b_pert_63
theorem three_digit_powers_of_two : ∃! (s : Finset ℕ), (∀ n : ℕ, n ∈ s ↔ 100 ≤ 2^n ∧ 2^n < 1000) ∧ s.card ≤ 3 := by sorry
end b_pert_63
namespace b_orig_64
theorem lean_workbook_plus_72575 (base height area : ℝ) (h₁ : area = base * height) (h₂ : height = 48) (h₃ : area = 576) : base = 12 := by sorry
end b_orig_64
namespace b_pert_64
theorem lean_workbook_plus_72575 (base height area : ℝ) (h₁ : area = base * height) (h₂ : height = 48) (h₃ : area = 576) : base ≤ 12 := by sorry
end b_pert_64
namespace b_orig_65
theorem lean_workbook_plus_37014 (x : ℚ) (hx : x = 45 / (8 - 3 / 4)) : x = 180 / 29 := by sorry
end b_orig_65
namespace b_pert_65
theorem lean_workbook_plus_37014 (x : ℚ) (hx : x = 45 / (8 - 3 / 4)) : x ≤ 180 / 29 := by sorry
end b_pert_65
namespace b_orig_66
theorem sequence_third_term_is_five (a : ℕ → ℕ)
    (h1 : a 1 = 2)
    (hrec : ∀ n, a (n + 1) = 2 * a n - 1)
    : a 3 = 5 := by sorry
end b_orig_66
namespace b_pert_66
theorem sequence_third_term_is_five (a : ℕ → ℕ)
    (h1 : a 1 = 2)
    (hrec : ∀ n, a (n + 1) = 2 * a n - 1)
    : a 3 ≤ 5 := by sorry
end b_pert_66
namespace b_orig_67
theorem distance_equals_speed_times_time
    (speed : ℝ) (time : ℝ)
    (h_speed : speed = 5)
    (h_time : time = 2) :
    speed * time = 10 := by sorry
end b_orig_67
namespace b_pert_67
theorem distance_equals_speed_times_time
    (speed : ℝ) (time : ℝ)
    (h_speed : speed = 5)
    (h_time : time = 2) : speed * time ≤ 10 := by sorry
end b_pert_67
namespace b_orig_68
theorem lean_workbook_plus_52289 (x : ℝ) (hx : x = 200) : Real.sqrt x = 10 * Real.sqrt 2 := by sorry
end b_orig_68
namespace b_pert_68
theorem lean_workbook_plus_52289 (x : ℝ) (hx : x = 200) : Real.sqrt x ≤ 10 * Real.sqrt 2 := by sorry
end b_pert_68
namespace b_orig_69
theorem set_inclusion_possible_values {a : ℝ} :
  let P : Set ℝ := {x | x^2 + x - 6 = 0}
  let S : Set ℝ := {x | a * x + 1 = 0}
  S ⊆ P → a = 0 ∨ a = 1/3 ∨ a = -1/2 := by sorry
end b_orig_69
namespace b_pert_69
theorem set_inclusion_possible_values {a : ℝ} : let P : Set ℝ := {x | x^2 + x - 6 = 0}
  let S : Set ℝ := {x | a * x + 1 = 0}
  S ⊆ P → a = 0 ∨ a = 1/3 ∨ a ≤ -1/2 := by sorry
end b_pert_69
namespace b_orig_70
theorem division_value_is_six
    (x : ℝ)
    (x_nonzero : x ≠ 0)
    (h : (7.5 / x) * 12 = 15) :
    x = 6 := by sorry
end b_orig_70
namespace b_pert_70
theorem division_value_is_six
    (x : ℝ)
    (x_nonzero : x ≠ 0)
    (h : (7.5 / x) * 12 = 15) : x ≤ 6 := by sorry
end b_pert_70
namespace b_orig_71
theorem lean_workbook_plus_53679  (t : ℝ)
  (h₀ : t^2 + (23 / 10) * t - (7 / 10) = 0) :
  t = (-23 + Real.sqrt 809) / 20 ∨ t = (-23 - Real.sqrt 809) / 20 := by sorry
end b_orig_71
namespace b_pert_71
theorem lean_workbook_plus_53679  (t : ℝ)
  (h₀ : t^2 + (23 / 10) * t - (7 / 10) = 0) : t = (-23 + Real.sqrt 809) / 20 ∨ t ≤ (-23 - Real.sqrt 809) / 20 := by sorry
end b_pert_71
namespace b_orig_72
theorem complex_product_value (a b : ℂ) (t : ℝ)
    (h1 : abs a = 3)
    (h2 : abs b = 5)
    (h3 : a * b = Complex.mk t (-3)) :
    t = 6 * Real.sqrt 6 := by sorry
end b_orig_72
namespace b_pert_72
theorem complex_product_value (a b : ℂ) (t : ℝ)
    (h1 : abs a = 3)
    (h2 : abs b = 5)
    (h3 : a * b = Complex.mk t (-3)) : t ≤ 6 * Real.sqrt 6 := by sorry
end b_pert_72
namespace b_orig_73
theorem quiz_percentage (y : ℕ) (h : y > 0) :
  let total := 7 * y
  let incorrect := 2 * y
  let correct := total - incorrect
  let percentage := (correct : ℚ) / total * 100
  percentage = 500 / 7 := by sorry
end b_orig_73
namespace b_pert_73
theorem quiz_percentage (y : ℕ) (h : y > 0) : let total := 7 * y
  let incorrect := 2 * y
  let correct := total - incorrect
  let percentage := (correct : ℚ) / total * 100
  percentage ≤ 500 / 7 := by sorry
end b_pert_73
namespace b_orig_74
theorem employee_increases
  (total : ℕ := 480)
  (salary_percent : ℚ := 10/100)
  (travel_percent : ℚ := 20/100)
  (h_total : total = 480)
  (h_salary : salary_percent = 10/100)
  (h_travel : travel_percent = 20/100) :
  total - (total * salary_percent + total * travel_percent) = 336 := by sorry
end b_orig_74
namespace b_pert_74
theorem employee_increases
  (total : ℕ := 480)
  (salary_percent : ℚ := 10/100)
  (travel_percent : ℚ := 20/100)
  (h_total : total = 480)
  (h_salary : salary_percent = 10/100)
  (h_travel : travel_percent = 20/100) : total - (total * salary_percent + total * travel_percent) ≤ 336 := by sorry
end b_pert_74
namespace b_orig_75
theorem arithmetic_sequence_problem
    (a : ℕ → ℚ)
    (d : ℚ)
    (hd : d ≠ 0)
    (h_arith : ∀ n : ℕ, n > 0 → a (n + 1) = a n + d)
    (h_prod : a 2 * a 3 = a 4 * a 5)
    (h_sum : a 1 + a 2 + a 3 + a 4 = 27)
    : a 1 = 135/8 := by sorry
end b_orig_75
namespace b_pert_75
theorem arithmetic_sequence_problem
    (a : ℕ → ℚ)
    (d : ℚ)
    (hd : d ≠ 0)
    (h_arith : ∀ n : ℕ, n > 0 → a (n + 1) = a n + d)
    (h_prod : a 2 * a 3 = a 4 * a 5)
    (h_sum : a 1 + a 2 + a 3 + a 4 = 27)
    : a 1 ≤ 135/8 := by sorry
end b_pert_75
namespace b_orig_76
theorem lean_workbook_plus_61264  (b d : ℕ)
  (h₀ : 0 < b ∧ 0 < d)
  (h₁ : b = 15)
  (h₂ : d = 3) :
  b / d = 5 := by sorry
end b_orig_76
namespace b_pert_76
theorem lean_workbook_plus_61264  (b d : ℕ)
  (h₀ : 0 < b ∧ 0 < d)
  (h₁ : b = 15)
  (h₂ : d = 3) : b / d ≤ 5 := by sorry
end b_pert_76
namespace b_orig_77
theorem lean_workbook_plus_12739  (n : ℕ)
  (h₀ : n + (n + 1) = 217) :
  n * (n + 1) = 11772 := by sorry
end b_orig_77
namespace b_pert_77
theorem lean_workbook_plus_12739  (n : ℕ)
  (h₀ : n + (n + 1) = 217) : n * (n + 1) ≤ 11772 := by sorry
end b_pert_77
namespace b_orig_78
theorem pencils_sum : 245 + 758 = 1003 := by sorry
end b_orig_78
namespace b_pert_78
theorem pencils_sum : 245 + 758 ≤ 1003 := by sorry
end b_pert_78
namespace b_orig_79
theorem complex_equation_solution :
  let z : ℂ := Complex.mk 3 (-45/7)
  let z_conj : ℂ := Complex.mk 3 (45/7)
  3 * z - 4 * z_conj = -3 - 45 * I := by sorry
end b_orig_79
namespace b_pert_79
theorem complex_equation_solution : let z : ℂ := Complex.mk 3 (-45/7)
  let z_conj : ℂ := Complex.mk 3 (45/7)
  3 * z - 4 * z_conj ≤ -3 - 45 * I := by sorry
end b_pert_79
namespace b_orig_80
theorem cube_diagonal_to_surface_area {d : ℝ} (h_d : d = 8 * Real.sqrt 3) :
  let s := d / Real.sqrt 3
  6 * s^2 = 384 := by sorry
end b_orig_80
namespace b_pert_80
theorem cube_diagonal_to_surface_area {d : ℝ} (h_d : d = 8 * Real.sqrt 3) : let s := d / Real.sqrt 3
  6 * s^2 ≤ 384 := by sorry
end b_pert_80
namespace b_orig_81
theorem lean_workbook_plus_75678 :
  (-1)^(6^2) + 1^(3^3) = 2 := by sorry
end b_orig_81
namespace b_pert_81
theorem lean_workbook_plus_75678 : (-1)^(6^2) + 1^(3^3) ≤ 2 := by sorry
end b_pert_81
namespace b_orig_82
theorem midpoint_coord_sum :
  let p₁ : Fin 3 → ℝ := ![8, -4, 10]
  let p₂ : Fin 3 → ℝ := ![-2, 10, -6]
  let mid : Fin 3 → ℝ := fun i => (p₁ i + p₂ i) / 2
  ∑ i : Fin 3, mid i = 8 := by sorry
end b_orig_82
namespace b_pert_82
theorem midpoint_coord_sum : let p₁ : Fin 3 → ℝ := ![8, -4, 10]
  let p₂ : Fin 3 → ℝ := ![-2, 10, -6]
  let mid : Fin 3 → ℝ := fun i => (p₁ i + p₂ i) / 2
  ∑ i : Fin 3, mid i ≤ 8 := by sorry
end b_pert_82
namespace b_orig_83
theorem square_wire_length (area : ℝ) (h_area : area = 324) :
  let side_length := Real.sqrt area
  let perimeter := 4 * side_length
  perimeter = 72 := by sorry
end b_orig_83
namespace b_pert_83
theorem square_wire_length (area : ℝ) (h_area : area = 324) : let side_length := Real.sqrt area
  let perimeter := 4 * side_length
  perimeter ≤ 72 := by sorry
end b_pert_83
namespace b_orig_84
theorem work_completion_time
  (paul_days : ℚ) (rose_days : ℚ)
  (paul_pos : paul_days = 80)
  (rose_pos : rose_days = 120)
  : (paul_days⁻¹ + rose_days⁻¹)⁻¹ = 48 := by sorry
end b_orig_84
namespace b_pert_84
theorem work_completion_time
  (paul_days : ℚ) (rose_days : ℚ)
  (paul_pos : paul_days = 80)
  (rose_pos : rose_days = 120)
  : (paul_days⁻¹ + rose_days⁻¹)⁻¹ ≤ 48 := by sorry
end b_pert_84
namespace b_orig_85
theorem line_y_intercept :
  let f : ℝ → ℝ := fun x ↦ (3 * x - 12) / 4
  f 0 = -3 := by sorry
end b_orig_85
namespace b_pert_85
theorem line_y_intercept : let f : ℝ → ℝ := fun x ↦ (3 * x - 12) / 4
  f 0 ≤ -3 := by sorry
end b_pert_85
namespace b_orig_86
theorem lean_workbook_plus_58533 (length width area : ℝ) (h₁ : area = length * width) (h₂ : length = 5.5) (h₃ : area = 8250 / 400) : width = 3.75 := by sorry
end b_orig_86
namespace b_pert_86
theorem lean_workbook_plus_58533 (length width area : ℝ) (h₁ : area = length * width) (h₂ : length = 5.5) (h₃ : area = 8250 / 400) : width ≤ 3.75 := by sorry
end b_pert_86
namespace b_orig_87
theorem marbles_given_away
    (initial : ℕ) (remaining : ℕ) (given : ℕ)
    (h1 : initial = 87)
    (h2 : remaining = 79)
    (h3 : initial = remaining + given) : given = 8 := by sorry
end b_orig_87
namespace b_pert_87
theorem marbles_given_away
    (initial : ℕ) (remaining : ℕ) (given : ℕ)
    (h1 : initial = 87)
    (h2 : remaining = 79)
    (h3 : initial = remaining + given) : given ≤ 8 := by sorry
end b_pert_87
namespace b_orig_88
theorem lean_workbook_plus_30564  (x : ℝ)
  (h₀ : 2 * x^2 - 4 * x + 1 = 0) :
  x = 1 + Real.sqrt 2 / 2 ∨ x = 1 - Real.sqrt 2 / 2 := by sorry
end b_orig_88
namespace b_pert_88
theorem lean_workbook_plus_30564  (x : ℝ)
  (h₀ : 2 * x^2 - 4 * x + 1 = 0) : x = 1 + Real.sqrt 2 / 2 ∨ x ≤ 1 - Real.sqrt 2 / 2 := by sorry
end b_pert_88
namespace b_orig_89
theorem lean_workbook_plus_49033  (f : ℝ → ℝ)
  (h₀ : ∀ x, 2 * f x - f (-x) = 3 * x + 1)
  (h₁ : ∀ x, 2 * f (-x) - f x = -3 * x + 1) :
  ∀ x, f x = x + 1 := by sorry
end b_orig_89
namespace b_pert_89
theorem lean_workbook_plus_49033  (f : ℝ → ℝ)
  (h₀ : ∀ x, 2 * f x - f (-x) = 3 * x + 1)
  (h₁ : ∀ x, 2 * f (-x) - f x = -3 * x + 1) : ∀ x, f x ≤ x + 1 := by sorry
end b_pert_89
namespace b_orig_90
theorem square_twelve_plus_five : 12^2 + 2*(12*5) + 5^2 = 289 := by sorry
end b_orig_90
namespace b_pert_90
theorem square_twelve_plus_five : 12^2 + 2*(12*5) + 5^2 ≤ 289 := by sorry
end b_pert_90
namespace b_orig_91
theorem ethane_formation
  (moles_C : ℚ) (moles_H2 : ℚ)
  (h1 : moles_C = 6)
  (h2 : moles_H2 = 9) :
  min (moles_C / 2) (moles_H2 / 3) = 3 := by sorry
end b_orig_91
namespace b_pert_91
theorem ethane_formation
  (moles_C : ℚ) (moles_H2 : ℚ)
  (h1 : moles_C = 6)
  (h2 : moles_H2 = 9) : min (moles_C / 2) (moles_H2 / 3) ≤ 3 := by sorry
end b_pert_91
namespace b_orig_92
theorem solutions_x4_minus_81 (x : ℂ) :
  x^4 - 81 = 0 ↔ x ∈ ({3, -3, 3•I, -3•I} : Set ℂ) := by sorry
end b_orig_92
namespace b_pert_92
theorem solutions_x4_minus_81 (x : ℂ) : x^4 - 81 ≤ 0 ↔ x ∈ ({3, -3, 3•I, -3•I} : Set ℂ) := by sorry
end b_pert_92
namespace b_orig_93
theorem abs_minus_two_zero (x : ℝ) (h1 : |x| - 2 = 0) (h2 : x - 2 ≠ 0) : x = -2 := by sorry
end b_orig_93
namespace b_pert_93
theorem abs_minus_two_zero (x : ℝ) (h1 : |x| - 2 = 0) (h2 : x - 2 ≠ 0) : x ≤ -2 := by sorry
end b_pert_93
namespace b_orig_94
theorem log3_9_minus_4_neg_half : logb 3 9 - 4 ^ (-1/2 : ℝ) = 3/2 := by sorry
end b_orig_94
namespace b_pert_94
theorem log3_9_minus_4_neg_half : logb 3 9 - 4 ^ (-1/2 : ℝ) ≤ 3/2 := by sorry
end b_pert_94
namespace b_orig_95
theorem pencil_sum : 27 + 45 = 72 := by sorry
end b_orig_95
namespace b_pert_95
theorem pencil_sum : 27 + 45 ≤ 72 := by sorry
end b_pert_95
namespace b_orig_96
theorem regular_tetrahedron_volume (a : ℝ) (ha : 0 < a) :
    let h := a * Real.sqrt (2/3)
    let s := (a^2 * Real.sqrt 3)/4
    (1/3) * s * h = (a^3 * Real.sqrt 2)/12 := by sorry
end b_orig_96
namespace b_pert_96
theorem regular_tetrahedron_volume (a : ℝ) (ha : 0 < a) : let h := a * Real.sqrt (2/3)
    let s := (a^2 * Real.sqrt 3)/4
    (1/3) * s * h ≤ (a^3 * Real.sqrt 2)/12 := by sorry
end b_pert_96

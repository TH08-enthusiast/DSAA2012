import Mathlib
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace b_orig_0
theorem circle_equation_radius_seven :
    let k : ℝ := 29
    let eq := fun (x y : ℝ) ↦ x^2 + 8*x + y^2 + 4*y - k
    let circle := fun (x y : ℝ) ↦ (x + 4)^2 + (y + 2)^2
    ∀ x y : ℝ, eq x y = 0 ↔ circle x y = 49 := by sorry
end b_orig_0
namespace b_pert_0
theorem circle_equation_radius_seven : let k : ℝ := 29
    let eq := fun (x y : ℝ) ↦ x^2 + 8*x + y^2 + 4*y - k
    let circle := fun (x y : ℝ) ↦ (x + 4)^2 + (y + 2)^2
    ∀ x y : ℝ, eq x y = 0 ↔ circle x y = 50 := by sorry
end b_pert_0
namespace b_orig_1
theorem tangent_perpendicular_line (b : ℝ)
    (f : ℝ → ℝ)
    (h_f : ∀ x, f x = x^2 + b*x)
    (h_perp : let m₁ := (2 + b)
              let m₂ := (-1/3)
              m₁ * m₂ = -1) :
    b = 1 := by sorry
end b_orig_1
namespace b_pert_1
theorem tangent_perpendicular_line (b : ℝ)
    (f : ℝ → ℝ)
    (h_f : ∀ x, f x = x^2 + b*x)
    (h_perp : let m₁ := (2 + b)
              let m₂ := (-1/3)
              m₁ * m₂ = -1) : b = 2 := by sorry
end b_pert_1
namespace b_orig_2
theorem function_identity (f : ℝ → ℝ) (h : ∀ x : ℝ, x ≠ 0 →
  f (x + 1/x) = x^2 + 1/x^2) :
  ∀ x : ℝ, (x ≥ 2 ∨ x ≤ -2) → f x = x^2 - 2 := by sorry
end b_orig_2
namespace b_pert_2
theorem function_identity (f : ℝ → ℝ) (h : ∀ x : ℝ, x ≠ 0 →
  f (x + 1/x) = x^2 + 1/x^2) : ∀ x : ℝ, (x ≥ 2 ∨ x ≤ -2) → f x = x^2 - 3 := by sorry
end b_pert_2
namespace b_orig_3
theorem lean_workbook_plus_49649  (x : ℕ)
  (h₀ : x * 18 = 108 * 6) :
  x = 36 := by sorry
end b_orig_3
namespace b_pert_3
theorem lean_workbook_plus_49649  (x : ℕ)
  (h₀ : x * 18 = 108 * 6) : x = 37 := by sorry
end b_pert_3
namespace b_orig_4
theorem poly_eval_at_four : (4 : ℝ)^3 - (4 : ℝ)^2 + 4 - 1 = 51 := by sorry
end b_orig_4
namespace b_pert_4
theorem poly_eval_at_four : (4 : ℝ)^3 - (4 : ℝ)^2 + 4 - 1 = 52 := by sorry
end b_pert_4
namespace b_orig_5
theorem line_up_probability :
  let n_girls : ℕ := 11
  let n_boys : ℕ := 9
  let total : ℕ := n_girls + n_boys
  let total_arrangements := choose total n_boys
  let valid_arrangements := choose 14 n_boys + 6 * choose 13 (n_boys - 1)
  (valid_arrangements : ℚ) / total_arrangements = 9724 / 167960 := by sorry
end b_orig_5
namespace b_pert_5
theorem line_up_probability : let n_girls : ℕ := 11
  let n_boys : ℕ := 9
  let total : ℕ := n_girls + n_boys
  let total_arrangements := choose total n_boys
  let valid_arrangements := choose 14 n_boys + 6 * choose 13 (n_boys - 1)
  (valid_arrangements : ℚ) / total_arrangements = 9725 / 167960 := by sorry
end b_pert_5
namespace b_orig_6
theorem inverse_function_proof (x : ℝ) :
  let f : ℝ → ℝ := fun x ↦ 7 - 3 * x
  let f_inv : ℝ → ℝ := fun x ↦ (7 - x) / 3
  f (f_inv x) = x ∧ f_inv (f x) = x := by sorry
end b_orig_6
namespace b_pert_6
theorem inverse_function_proof (x : ℝ) : let f : ℝ → ℝ := fun x ↦ 8 - 3 * x
  let f_inv : ℝ → ℝ := fun x ↦ (7 - x) / 3
  f (f_inv x) = x ∧ f_inv (f x) = x := by sorry
end b_pert_6
namespace b_orig_7
theorem periodic_function_value
    (f : ℝ → ℝ)
    (h1 : ∀ x, f x * f (x + 2) = 1)
    (h2 : f 1 = 2)
    : f 99 = 1/2 := by sorry
end b_orig_7
namespace b_pert_7
theorem periodic_function_value
    (f : ℝ → ℝ)
    (h1 : ∀ x, f x * f (x + 2) = 1)
    (h2 : f 1 = 2)
    : f 99 = 2/2 := by sorry
end b_pert_7
namespace b_orig_8
theorem g_five_times_three :
  let g (x : ℝ) : ℝ := -1/(x^2)
  g (g (g (g (g 3)))) = -1/1853020188851841 := by sorry
end b_orig_8
namespace b_pert_8
theorem g_five_times_three : let g (x : ℝ) : ℝ := -1/(x^2)
  g (g (g (g (g 3)))) = -2/1853020188851841 := by sorry
end b_pert_8
namespace b_orig_9
theorem min_sum_with_fraction_bounds {x y : ℕ} (hx : x > 0) (hy : y > 0)
    (h_lower : (2010 : ℚ)/2011 < x/y) (h_upper : x/y < (2011 : ℚ)/2012) :
    x + y ≥ 8044 ∧ ∃ x₀ y₀ : ℕ,
      x₀ > 0 ∧ y₀ > 0 ∧
      (2010 : ℚ)/2011 < x₀/y₀ ∧ x₀/y₀ < (2011 : ℚ)/2012 ∧
      x₀ + y₀ = 8044 := by sorry
end b_orig_9
namespace b_pert_9
theorem min_sum_with_fraction_bounds {x y : ℕ} (hx : x > 0) (hy : y > 0)
    (h_lower : (2010 : ℚ)/2011 < x/y) (h_upper : x/y < (2011 : ℚ)/2012) : x + y ≥ 8044 ∧ ∃ x₀ y₀ : ℕ,
      x₀ > 0 ∧ y₀ > 0 ∧
      (2010 : ℚ)/2011 < x₀/y₀ ∧ x₀/y₀ < (2011 : ℚ)/2012 ∧
      x₀ + y₀ = 8045 := by sorry
end b_pert_9
namespace b_orig_10
theorem lean_workbook_2910  (a : ℕ → ℝ)
  (h₀ : ∃ q, ∀ n, a (n + 1) = a n * q)
  (h₁ : a 5 * a 8 = 6)
  (h₂ : a 3 + a 10 = 5) :
  a 20 / a 13 = 3 / 2 ∨ a 20 / a 13 = 2 / 3 := by sorry
end b_orig_10
namespace b_pert_10
theorem lean_workbook_2910  (a : ℕ → ℝ)
  (h₀ : ∃ q, ∀ n, a (n + 1) = a n * q)
  (h₁ : a 5 * a 8 = 6)
  (h₂ : a 3 + a 10 = 5) : a 20 / a 13 = 3 / 2 ∨ a 20 / a 13 = 3 / 3 := by sorry
end b_pert_10
namespace b_orig_11
theorem lean_workbook_plus_76955  (l : ℕ)
  (h₀ : 3 * l = 21) :
  l + 2 = 9 := by sorry
end b_orig_11
namespace b_pert_11
theorem lean_workbook_plus_76955  (l : ℕ)
  (h₀ : 3 * l = 21) : l + 2 = 10 := by sorry
end b_pert_11
namespace b_orig_12
theorem lean_workbook_plus_42094  (d : ℕ)
  (h₀ : d < 10)
  (h₁ : 9 * d + 6 = 10 * d + 3) :
  d = 3 := by sorry
end b_orig_12
namespace b_pert_12
theorem lean_workbook_plus_42094  (d : ℕ)
  (h₀ : d < 10)
  (h₁ : 9 * d + 6 = 10 * d + 3) : d = 4 := by sorry
end b_pert_12
namespace b_orig_13
theorem lean_workbook_plus_64178  (b x y : ℕ)
  (h₀ : b^x * 4^y = 531441)
  (h₁ : x - y = 12)
  (h₂ : x = 12) :
  b = 3 := by sorry
end b_orig_13
namespace b_pert_13
theorem lean_workbook_plus_64178  (b x y : ℕ)
  (h₀ : b^x * 4^y = 531441)
  (h₁ : x - y = 12)
  (h₂ : x = 12) : b = 4 := by sorry
end b_pert_13
namespace b_orig_14
theorem lean_workbook_36719  (x y : ℝ)
  (h₀ : 2 * x + 5 * y = 8)
  (h₁ : 3 * x - 5 * y = -13) :
  x = -1 ∧ y = 2 := by sorry
end b_orig_14
namespace b_pert_14
theorem lean_workbook_36719  (x y : ℝ)
  (h₀ : 2 * x + 5 * y = 8)
  (h₁ : 3 * x - 5 * y = -13) : x = -1 ∧ y = 3 := by sorry
end b_pert_14
namespace b_orig_15
theorem square_minus_one_prime_iff_three {a : ℕ} (ha : 2 ≤ a) :
  Nat.Prime (a^2 - 1) ↔ a = 2 := by sorry
end b_orig_15
namespace b_pert_15
theorem square_minus_one_prime_iff_three {a : ℕ} (ha : 2 ≤ a) : Nat.Prime (a^2 - 1) ↔ a = 3 := by sorry
end b_pert_15
namespace b_orig_16
theorem lean_workbook_plus_47370  (a b : ℤ)
  (h₀ : 0 < a ∧ 0 < b)
  (h₁ : a + b = 3132)
  (h₂ : a + 10 * b = 7182) :
  a = 2682 ∧ b = 450 := by sorry
end b_orig_16
namespace b_pert_16
theorem lean_workbook_plus_47370  (a b : ℤ)
  (h₀ : 0 < a ∧ 0 < b)
  (h₁ : a + b = 3132)
  (h₂ : a + 10 * b = 7182) : a = 2682 ∧ b = 451 := by sorry
end b_pert_16
namespace b_orig_17
theorem sin_pi_12_cos_pi_12 : sin (Real.pi / 12) * cos (Real.pi / 12) = 1/4 := by sorry
end b_orig_17
namespace b_pert_17
theorem sin_pi_12_cos_pi_12 : sin (Real.pi / 12) * cos (Real.pi / 12) = 2/4 := by sorry
end b_pert_17
namespace b_orig_18
theorem number_times_ten_diff_720 (x : ℝ) (h : 10 * x = x + 720) : x = 80 := by sorry
end b_orig_18
namespace b_pert_18
theorem number_times_ten_diff_720 (x : ℝ) (h : 10 * x = x + 720) : x = 81 := by sorry
end b_pert_18
namespace b_orig_19
theorem gcd_187_119_base5 : Nat.gcd 187 119 = 17 ∧
  (3 * 5 + 2 = 17) := by sorry
end b_orig_19
namespace b_pert_19
theorem gcd_187_119_base5 : Nat.gcd 187 119 = 18 ∧
  (3 * 5 + 2 = 17) := by sorry
end b_pert_19
namespace b_orig_20
theorem probability_at_least_one_heart_or_king :
  let total_cards : ℕ := 52
  let hearts_or_kings : ℕ := 16
  let non_hearts_or_kings : ℕ := total_cards - hearts_or_kings
  let p_non_hearts_or_kings : ℚ := non_hearts_or_kings / total_cards

  1 - (p_non_hearts_or_kings ^ 2) = 88/169 := by sorry
end b_orig_20
namespace b_pert_20
theorem probability_at_least_one_heart_or_king : let total_cards : ℕ := 52
  let hearts_or_kings : ℕ := 16
  let non_hearts_or_kings : ℕ := total_cards - hearts_or_kings
  let p_non_hearts_or_kings : ℚ := non_hearts_or_kings / total_cards

  1 - (p_non_hearts_or_kings ^ 2) = 89/169 := by sorry
end b_pert_20
namespace b_orig_21
theorem sin_300_degrees : sin (300 * Real.pi / 180) = -(Real.sqrt 3) / 2 := by sorry
end b_orig_21
namespace b_pert_21
theorem sin_300_degrees : sin (300 * Real.pi / 180) = -(Real.sqrt 3) / 3 := by sorry
end b_pert_21
namespace b_orig_22
theorem lean_workbook_plus_73465 (a b c d : ℂ) (h₁ : a = 7 + 18 * Complex.I) (h₂ : b = 3 - 4 * Complex.I) : a / b = -51 / 25 + 82 / 25 * Complex.I := by sorry
end b_orig_22
namespace b_pert_22
theorem lean_workbook_plus_73465 (a b c d : ℂ) (h₁ : a = 7 + 18 * Complex.I) (h₂ : b = 3 - 4 * Complex.I) : a / b = -52 / 25 + 82 / 25 * Complex.I := by sorry
end b_pert_22
namespace b_orig_23
theorem lean_workbook_plus_32238  (d c : ℕ)
  (h₀ : c = 8)
  (h₁ : 3 * d + 33 = 54)
  : d = 7 := by sorry
end b_orig_23
namespace b_pert_23
theorem lean_workbook_plus_32238  (d c : ℕ)
  (h₀ : c = 8)
  (h₁ : 3 * d + 33 = 54)
  : d = 8 := by sorry
end b_pert_23
namespace b_orig_24
theorem linear_equation_solution {x y : ℝ} (h : 3*x - 2*y = 6) : y = (3/2)*x - 3 := by sorry
end b_orig_24
namespace b_pert_24
theorem linear_equation_solution {x y : ℝ} (h : 3*x - 2*y = 6) : y = (3/2)*x - 4 := by sorry
end b_pert_24
namespace b_orig_25
theorem binary_1100111_equals_103 :
  1 * 2^6 + 1 * 2^5 + 0 * 2^4 + 0 * 2^3 + 1 * 2^2 + 1 * 2^1 + 1 * 2^0 = 103 := by sorry
end b_orig_25
namespace b_pert_25
theorem binary_1100111_equals_103 : 1 * 2^6 + 1 * 2^5 + 0 * 2^4 + 0 * 2^3 + 1 * 2^2 + 1 * 2^1 + 1 * 2^0 = 104 := by sorry
end b_pert_25
namespace b_orig_26
theorem wood_cutting_problem :
  let initial_sections : ℕ := 9
  let meters_per_section : ℕ := 4
  let target_section_length : ℕ := 3
  let total_length : ℕ := initial_sections * meters_per_section
  let required_sections : ℕ := total_length / target_section_length
  required_sections - 1 = 11 := by sorry
end b_orig_26
namespace b_pert_26
theorem wood_cutting_problem : let initial_sections : ℕ := 9
  let meters_per_section : ℕ := 4
  let target_section_length : ℕ := 3
  let total_length : ℕ := initial_sections * meters_per_section
  let required_sections : ℕ := total_length / target_section_length
  required_sections - 1 = 12 := by sorry
end b_pert_26
namespace b_orig_27
theorem expression_simplification (y : ℝ) :
  4*y - 2*y^2 + 3 - (8 - 4*y + y^2) = 8*y - 3*y^2 - 5 := by sorry
end b_orig_27
namespace b_pert_27
theorem expression_simplification (y : ℝ) : 4*y - 2*y^2 + 3 - (8 - 4*y + y^2) = 9*y - 3*y^2 - 5 := by sorry
end b_pert_27
namespace b_orig_28
theorem square_plus_six_x_plus_nine_count :
  (Finset.filter (fun x => 30 < x^2 + 6*x + 9 ∧ x^2 + 6*x + 9 < 60)
    (Finset.range 10)).card = 2 := by sorry
end b_orig_28
namespace b_pert_28
theorem square_plus_six_x_plus_nine_count : (Finset.filter (fun x => 30 < x^2 + 6*x + 9 ∧ x^2 + 6*x + 9 < 60)
    (Finset.range 10)).card = 3 := by sorry
end b_pert_28
namespace b_orig_29
theorem pet_store_parakeets
    (num_cages : ℕ)
    (parrots_per_cage : ℕ)
    (total_birds : ℕ)
    (h_cages : num_cages = 8)
    (h_parrots : parrots_per_cage = 2)
    (h_total : total_birds = 72) :
    (total_birds - num_cages * parrots_per_cage) / num_cages = 7 := by sorry
end b_orig_29
namespace b_pert_29
theorem pet_store_parakeets
    (num_cages : ℕ)
    (parrots_per_cage : ℕ)
    (total_birds : ℕ)
    (h_cages : num_cages = 8)
    (h_parrots : parrots_per_cage = 2)
    (h_total : total_birds = 72) : (total_birds - num_cages * parrots_per_cage) / num_cages = 8 := by sorry
end b_pert_29
namespace b_orig_30
theorem lean_workbook_plus_69570  (a : ℝ)
  (h₀ : 11 * (a + 5) = 10 * a + 90) :
  a + 5 = 40 := by sorry
end b_orig_30
namespace b_pert_30
theorem lean_workbook_plus_69570  (a : ℝ)
  (h₀ : 11 * (a + 5) = 10 * a + 90) : a + 5 = 41 := by sorry
end b_pert_30
namespace b_orig_31
theorem banana_bunch_cost
    (tony_total : ℚ) (tony_apples : ℚ) (tony_bananas : ℚ)
    (arnold_total : ℚ) (arnold_apples : ℚ) (arnold_bananas : ℚ)
    (h1 : tony_total = 7)
    (h2 : tony_apples = 2)
    (h3 : tony_bananas = 1)
    (h4 : arnold_total = 5)
    (h5 : arnold_apples = 1)
    (h6 : arnold_bananas = 1) :
    let apple_dozen_cost := (tony_total - arnold_total) / (tony_apples - arnold_apples)
    let banana_bunch_cost := arnold_total - apple_dozen_cost * arnold_apples
    banana_bunch_cost = 3 := by sorry
end b_orig_31
namespace b_pert_31
theorem banana_bunch_cost
    (tony_total : ℚ) (tony_apples : ℚ) (tony_bananas : ℚ)
    (arnold_total : ℚ) (arnold_apples : ℚ) (arnold_bananas : ℚ)
    (h1 : tony_total = 7)
    (h2 : tony_apples = 2)
    (h3 : tony_bananas = 1)
    (h4 : arnold_total = 5)
    (h5 : arnold_apples = 1)
    (h6 : arnold_bananas = 1) : let apple_dozen_cost := (tony_total - arnold_total) / (tony_apples - arnold_apples)
    let banana_bunch_cost := arnold_total - apple_dozen_cost * arnold_apples
    banana_bunch_cost = 4 := by sorry
end b_pert_31
namespace b_orig_32
theorem abs_diff_values {x y : ℝ} (hx : |x| = 5) (hy : |y| = 9) (hlt : x < y) :
  y - x = 4 ∨ y - x = 14 := by sorry
end b_orig_32
namespace b_pert_32
theorem abs_diff_values {x y : ℝ} (hx : |x| = 5) (hy : |y| = 9) (hlt : x < y) : y - x = 4 ∨ y - x = 15 := by sorry
end b_pert_32
namespace b_orig_33
theorem lean_workbook_plus_78200 (legos : ℕ) : 2097 - 2080 = 17 := by sorry
end b_orig_33
namespace b_pert_33
theorem lean_workbook_plus_78200 (legos : ℕ) : 2097 - 2080 = 18 := by sorry
end b_pert_33
namespace b_orig_34
theorem polar_curves_intersection {ρ θ : ℝ} (h_pos : ρ > 0)
    (h_eq1 : ρ = 2 * θ + 1) (h_eq2 : ρ * θ = 1) : ρ = 2 := by sorry
end b_orig_34
namespace b_pert_34
theorem polar_curves_intersection {ρ θ : ℝ} (h_pos : ρ > 0)
    (h_eq1 : ρ = 2 * θ + 1) (h_eq2 : ρ * θ = 1) : ρ = 3 := by sorry
end b_pert_34
namespace b_orig_35
theorem selection_from_five_to_three :
  (5 : ℕ) * 4 * 3 = 60 := by sorry
end b_orig_35
namespace b_pert_35
theorem selection_from_five_to_three : (5 : ℕ) * 4 * 3 = 61 := by sorry
end b_pert_35
namespace b_orig_36
theorem lean_workbook_27957 :
  42 * 25 + 58 * 42 = 3486 := by sorry
end b_orig_36
namespace b_pert_36
theorem lean_workbook_27957 : 42 * 25 + 58 * 42 = 3487 := by sorry
end b_pert_36
namespace b_orig_37
theorem truck_driver_pay
    (pay_rate : ℚ)
    (one_way_distance : ℚ)
    (h1 : pay_rate = 40/100)
    (h2 : one_way_distance = 400)
    : pay_rate * (2 * one_way_distance) = 320 := by sorry
end b_orig_37
namespace b_pert_37
theorem truck_driver_pay
    (pay_rate : ℚ)
    (one_way_distance : ℚ)
    (h1 : pay_rate = 40/100)
    (h2 : one_way_distance = 400)
    : pay_rate * (2 * one_way_distance) = 321 := by sorry
end b_pert_37
namespace b_orig_38
theorem three_digit_twelve_times_sum :
  ∀ x y z : ℕ,
  0 ≤ x ∧ x ≤ 9 ∧
  0 ≤ y ∧ y ≤ 9 ∧
  0 ≤ z ∧ z ≤ 9 ∧
  x ≠ 0 ∧
  (100*x + 10*y + z = 12*(x + y + z)) →
  x = 1 ∧ y = 0 ∧ z = 8 := by sorry
end b_orig_38
namespace b_pert_38
theorem three_digit_twelve_times_sum : ∀ x y z : ℕ,
  0 ≤ x ∧ x ≤ 9 ∧
  0 ≤ y ∧ y ≤ 9 ∧
  0 ≤ z ∧ z ≤ 9 ∧
  x ≠ 0 ∧
  (100*x + 10*y + z = 12*(x + y + z)) →
  x = 1 ∧ y = 0 ∧ z = 9 := by sorry
end b_pert_38
namespace b_orig_39
theorem tangent_line_derivative
    (f : ℝ → ℝ)
    (hf : Differentiable ℝ f)
    (h_tangent : ∀ x, (deriv f 1) * (x - 1) + f 1 = (1/2) * x + 3)
    : deriv f 1 = 1/2 := by sorry
end b_orig_39
namespace b_pert_39
theorem tangent_line_derivative
    (f : ℝ → ℝ)
    (hf : Differentiable ℝ f)
    (h_tangent : ∀ x, (deriv f 1) * (x - 1) + f 1 = (1/2) * x + 3)
    : deriv f 1 = 2/2 := by sorry
end b_pert_39
namespace b_orig_40
theorem boxes_packed_to_case
  (total_boxes : ℕ)
  (unpacked_boxes : ℕ)
  (h1 : total_boxes = 31)
  (h2 : unpacked_boxes = 7)
  : total_boxes - unpacked_boxes = 24 := by sorry
end b_orig_40
namespace b_pert_40
theorem boxes_packed_to_case
  (total_boxes : ℕ)
  (unpacked_boxes : ℕ)
  (h1 : total_boxes = 31)
  (h2 : unpacked_boxes = 7)
  : total_boxes - unpacked_boxes = 25 := by sorry
end b_pert_40
namespace b_orig_41
theorem lean_workbook_25373 :
  Real.sqrt (25 / 36 + 16 / 9) = Real.sqrt 89 / 6 := by sorry
end b_orig_41
namespace b_pert_41
theorem lean_workbook_25373 : Real.sqrt (25 / 36 + 16 / 9) = Real.sqrt 90 / 6 := by sorry
end b_pert_41
namespace b_orig_42
def bracketPrime (a : ℕ) : ℕ := a^2 + 3

def bracketMult5 (b : ℕ) : ℕ := 2*b - 4

theorem bracket_product_7_10 :
    bracketPrime 7 * bracketMult5 10 = 832 := by sorry
end b_orig_42
namespace b_pert_42
def bracketPrime (a : ℕ) : ℕ := a^2 + 3

def bracketMult5 (b : ℕ) : ℕ := 2*b - 4

theorem bracket_product_7_10 : bracketPrime 7 * bracketMult5 10 = 833 := by sorry
end b_pert_42
namespace b_orig_43
theorem lean_workbook_53243  (p q r : ℝ)
  (h₀ : 9 * (p + q + r) = 1620)
  (h₁ : 5 * (p + r) = 600)
  (h₂ : 7 * (q + r) = 910) :
  r = 70 := by sorry
end b_orig_43
namespace b_pert_43
theorem lean_workbook_53243  (p q r : ℝ)
  (h₀ : 9 * (p + q + r) = 1620)
  (h₁ : 5 * (p + r) = 600)
  (h₂ : 7 * (q + r) = 910) : r = 71 := by sorry
end b_pert_43
namespace b_orig_44
theorem rhombus_perimeter_from_diagonals (d₁ d₂ : ℝ) (hd₁ : 0 < d₁) (hd₂ : 0 < d₂) :
  let side := Real.sqrt ((d₁ ^ 2 + d₂ ^ 2) / 4)
  let perimeter := 4 * side
  perimeter = 2 * Real.sqrt (d₁ ^ 2 + d₂ ^ 2) := by sorry
end b_orig_44
namespace b_pert_44
theorem rhombus_perimeter_from_diagonals (d₁ d₂ : ℝ) (hd₁ : 0 < d₁) (hd₂ : 0 < d₂) : let side := Real.sqrt ((d₁ ^ 2 + d₂ ^ 2) / 4)
  let perimeter := 4 * side
  perimeter = 3 * Real.sqrt (d₁ ^ 2 + d₂ ^ 2) := by sorry
end b_pert_44
namespace b_orig_45
theorem vegetables_cost
  (initial_amount : ℚ)
  (roast_cost : ℚ)
  (remaining_money : ℚ)
  (h1 : initial_amount = 100)
  (h2 : roast_cost = 17)
  (h3 : remaining_money = 72) :
  initial_amount - roast_cost - remaining_money = 11 := by sorry
end b_orig_45
namespace b_pert_45
theorem vegetables_cost
  (initial_amount : ℚ)
  (roast_cost : ℚ)
  (remaining_money : ℚ)
  (h1 : initial_amount = 100)
  (h2 : roast_cost = 17)
  (h3 : remaining_money = 72) : initial_amount - roast_cost - remaining_money = 12 := by sorry
end b_pert_45
namespace b_orig_46
theorem sqrt_sixteen_minus_sqrt_sixtwentyfive : √16 - √625 = -21 := by sorry
end b_orig_46
namespace b_pert_46
theorem sqrt_sixteen_minus_sqrt_sixtwentyfive : √16 - √625 = -22 := by sorry
end b_pert_46
namespace b_orig_47
theorem polynomial_coefficient_sum :
  let p (x : ℚ) := (x + 2) * (3*x^2 - x + 5)
  let q (x : ℚ) := 3*x^3 + 5*x^2 + 3*x + 10
  ∀ x, p x = q x ∧ (3 + 5 + 3 + 10 = 21) := by sorry
end b_orig_47
namespace b_pert_47
theorem polynomial_coefficient_sum : let p (x : ℚ) := (x + 2) * (3*x^2 - x + 5)
  let q (x : ℚ) := 4*x^3 + 5*x^2 + 3*x + 10
  ∀ x, p x = q x ∧ (3 + 5 + 3 + 10 = 21) := by sorry
end b_pert_47
namespace b_orig_48
theorem sum_squares_and_products_determine_sum
    {a b c : ℝ}
    (ha : 0 ≤ a)
    (hb : 0 ≤ b)
    (hc : 0 ≤ c)
    (h_squares : a^2 + b^2 + c^2 = 48)
    (h_products : a*b + b*c + c*a = 26) :
    a + b + c = 10 := by sorry
end b_orig_48
namespace b_pert_48
theorem sum_squares_and_products_determine_sum
    {a b c : ℝ}
    (ha : 0 ≤ a)
    (hb : 0 ≤ b)
    (hc : 0 ≤ c)
    (h_squares : a^2 + b^2 + c^2 = 48)
    (h_products : a*b + b*c + c*a = 26) : a + b + c ≤ 10 := by sorry
end b_pert_48
namespace b_orig_49
theorem lean_workbook_plus_15514 :
  824777405 / 82519 = 9995 := by sorry
end b_orig_49
namespace b_pert_49
theorem lean_workbook_plus_15514 : 824777405 / 82519 ≤ 9995 := by sorry
end b_pert_49
namespace b_orig_50
theorem int_root_divides_const_term (a : ℤ) (r : ℤ) :
  r^3 + a*r^2 - 7*r - 18 = 0 → r ∣ 18 := by sorry
end b_orig_50
namespace b_pert_50
theorem int_root_divides_const_term (a : ℤ) (r : ℤ) : r^3 + a*r^2 - 7*r - 18 ≤ 0 → r ∣ 18 := by sorry
end b_pert_50
namespace b_orig_51
theorem lean_workbook_plus_54631  (a b c : ℕ)
  (h₀ : a = 7)
  (h₁ : b = 12)
  (h₂ : c = b - a) :
  c = 5 := by sorry
end b_orig_51
namespace b_pert_51
theorem lean_workbook_plus_54631  (a b c : ℕ)
  (h₀ : a = 7)
  (h₁ : b = 12)
  (h₂ : c = b - a) : c ≤ 5 := by sorry
end b_pert_51
namespace b_orig_52
theorem lean_workbook_plus_65838 :
  Real.logb 10 (1 / 4) - Real.logb 10 25 + Real.log (Real.sqrt e) + 2^(1 + Real.logb 2 3) = 9 / 2 := by sorry
end b_orig_52
namespace b_pert_52
theorem lean_workbook_plus_65838 : Real.logb 10 (1 / 4) - Real.logb 10 25 + Real.log (Real.sqrt e) + 2^(1 + Real.logb 2 3) ≤ 9 / 2 := by sorry
end b_pert_52
namespace b_orig_53
theorem periodic_function_value (f : ℝ → ℝ)
    (h_def : ∀ x, f x = if x ≤ 1 then 2^x - 1 else f (x - 2)) : f 4 = 0 := by sorry
end b_orig_53
namespace b_pert_53
theorem periodic_function_value (f : ℝ → ℝ)
    (h_def : ∀ x, f x = if x ≤ 1 then 2^x - 1 else f (x - 2)) : f 4 ≤ 0 := by sorry
end b_pert_53
namespace b_orig_54
theorem lean_workbook_plus_34788  (x₁ x₂ : ℝ)
  (h₀ : abs (x₁ + 3) = 15)
  (h₁ : abs (x₂ + 3) = 15)
  (h₂ : x₁ ≠ x₂) :
  abs (x₁ - x₂) = 30 := by sorry
end b_orig_54
namespace b_pert_54
theorem lean_workbook_plus_34788  (x₁ x₂ : ℝ)
  (h₀ : abs (x₁ + 3) = 15)
  (h₁ : abs (x₂ + 3) = 15)
  (h₂ : x₁ ≠ x₂) : abs (x₁ - x₂) ≤ 30 := by sorry
end b_pert_54
namespace b_orig_55
theorem constant_term_expansion :
  let binom_coef : ℕ → ℕ → ℕ := fun n k => choose n k
  let power_two : ℕ → ℕ := fun n => 2^(4-n)
  let sign_term : ℕ → Int := fun n => (-1)^n
  let term : ℕ → Int := fun n => sign_term n * (binom_coef 4 n) * power_two n
  term 2 = 24 := by sorry
end b_orig_55
namespace b_pert_55
theorem constant_term_expansion : let binom_coef : ℕ → ℕ → ℕ := fun n k => choose n k
  let power_two : ℕ → ℕ := fun n => 2^(4-n)
  let sign_term : ℕ → Int := fun n => (-1)^n
  let term : ℕ → Int := fun n => sign_term n * (binom_coef 4 n) * power_two n
  term 2 ≤ 24 := by sorry
end b_pert_55
namespace b_orig_56
theorem balloon_count (total : ℕ) (melanie : ℕ) (joan : ℕ)
    (h1 : total = 81)
    (h2 : melanie = 41)
    (h3 : total = joan + melanie) :
    joan = 40 := by sorry
end b_orig_56
namespace b_pert_56
theorem balloon_count (total : ℕ) (melanie : ℕ) (joan : ℕ)
    (h1 : total = 81)
    (h2 : melanie = 41)
    (h3 : total = joan + melanie) : joan ≤ 40 := by sorry
end b_pert_56
namespace b_orig_57
theorem lean_workbook_plus_16313  (a b c : ℝ)
  (h₀ : a = 5)
  (h₁ : b = -9)
  (h₂ : c = 4) :
  b^2 - 4 * a * c = 1 := by sorry
end b_orig_57
namespace b_pert_57
theorem lean_workbook_plus_16313  (a b c : ℝ)
  (h₀ : a = 5)
  (h₁ : b = -9)
  (h₂ : c = 4) : b^2 - 4 * a * c ≤ 1 := by sorry
end b_pert_57
namespace b_orig_58
theorem lean_workbook_plus_59776 (A B : ℝ × ℝ × ℝ) (hA : A = (1, 0, 2)) (hB : B = (2, Real.sqrt 6, -1)) : dist A B = 4 := by sorry
end b_orig_58
namespace b_pert_58
theorem lean_workbook_plus_59776 (A B : ℝ × ℝ × ℝ) (hA : A = (1, 0, 2)) (hB : B = (2, Real.sqrt 6, -1)) : dist A B ≤ 4 := by sorry
end b_pert_58
namespace b_orig_59
theorem coefficient_x4_in_expansion :
  (Polynomial.coeff (Polynomial.C 3 * X - Polynomial.C 2 : Polynomial ℤ)^6) 4 = 4860 := by sorry
end b_orig_59
namespace b_pert_59
theorem coefficient_x4_in_expansion : (Polynomial.coeff (Polynomial.C 3 * X - Polynomial.C 2 : Polynomial ℤ)^6) 4 ≤ 4860 := by sorry
end b_pert_59
namespace b_orig_60
theorem percentage_problem {x : ℚ} (h : (15/100) * 40 = (x/100) * 16 + 2) : x = 25 := by sorry
end b_orig_60
namespace b_pert_60
theorem percentage_problem {x : ℚ} (h : (15/100) * 40 = (x/100) * 16 + 2) : x ≤ 25 := by sorry
end b_pert_60
namespace b_orig_61
theorem three_digit_numbers_proof :
  let numbers := [221, 220, 212, 210, 202, 201, 122, 120, 102]

  numbers[1] = 220 ∧

  numbers[3] - numbers[7] = 90 := by sorry
end b_orig_61
namespace b_pert_61
theorem three_digit_numbers_proof : let numbers := [221, 220, 212, 210, 202, 201, 122, 120, 102]

  numbers[1] = 220 ∧

  numbers[3] - numbers[7] ≤ 90 := by sorry
end b_pert_61
namespace b_orig_62
theorem equation_system_solution {a b : ℝ}
    (h1 : (2 : ℝ)^a = (2 : ℝ)^(2*(b+1)))
    (h2 : (7 : ℝ)^b = (7 : ℝ)^(a-2)) :
    a * b = 0 := by sorry
end b_orig_62
namespace b_pert_62
theorem equation_system_solution {a b : ℝ}
    (h1 : (2 : ℝ)^a = (2 : ℝ)^(2*(b+1)))
    (h2 : (7 : ℝ)^b = (7 : ℝ)^(a-2)) : a * b ≤ 0 := by sorry
end b_pert_62
namespace b_orig_63
theorem square_minus_four_x_equals_zero {x : ℝ} (h1 : x^2 - 4*x = 0) (h2 : x ≠ 0) : x = 4 := by sorry
end b_orig_63
namespace b_pert_63
theorem square_minus_four_x_equals_zero {x : ℝ} (h1 : x^2 - 4*x = 0) (h2 : x ≠ 0) : x ≤ 4 := by sorry
end b_pert_63
namespace b_orig_64
theorem constant_term_expansion :
  let n : ℕ := 12
  let r : ℕ := 9

  let binom_coef : ℕ := n.choose r

  let neg_power : ℤ := (-1)^r

  let two_power : ℕ := 2^(n-r)

  binom_coef * neg_power * two_power = -1760 := by sorry
end b_orig_64
namespace b_pert_64
theorem constant_term_expansion : let n : ℕ := 12
  let r : ℕ := 9

  let binom_coef : ℕ := n.choose r

  let neg_power : ℤ := (-1)^r

  let two_power : ℕ := 2^(n-r)

  binom_coef * neg_power * two_power ≤ -1760 := by sorry
end b_pert_64
namespace b_orig_65
theorem lean_workbook_plus_30035  (c : ℝ)
  (h₀ : 0 < c)
  (h₁ : A = {x | 0 < x ∧ x < 2})
  (h₂ : B = {x | 0 < x ∧ x < c})
  (h₃ : A = B) :
  c = 2 := by sorry
end b_orig_65
namespace b_pert_65
theorem lean_workbook_plus_30035  (c : ℝ)
  (h₀ : 0 < c)
  (h₁ : A = {x | 0 < x ∧ x < 2})
  (h₂ : B = {x | 0 < x ∧ x < c})
  (h₃ : A = B) : c ≤ 2 := by sorry
end b_pert_65
namespace b_orig_66
theorem lean_workbook_2601 :
  1 / (Real.log 3 / Real.log 12 + Real.log 4 / Real.log 12 + 1) +
      1 / (Real.log 2 / Real.log 8 + Real.log 4 / Real.log 8 + 1) +
        1 / (1 + (Real.log 5 / Real.log 15 + Real.log 3 / Real.log 15)) =
    3 / 2 := by sorry
end b_orig_66
namespace b_pert_66
theorem lean_workbook_2601 : 1 / (Real.log 3 / Real.log 12 + Real.log 4 / Real.log 12 + 1) +
      1 / (Real.log 2 / Real.log 8 + Real.log 4 / Real.log 8 + 1) +
        1 / (1 + (Real.log 5 / Real.log 15 + Real.log 3 / Real.log 15)) ≤
    3 / 2 := by sorry
end b_pert_66
namespace b_orig_67
theorem differential_equation_verification
  (x : ℝ)
  (hx : x > 0)
  (y : ℝ)
  (y_def : y = (x - log x - 1)^(1/3))
  (y' : ℝ)
  (y'_def : y' = (x - 1)/(3*x*y^2)) :
  log x + y^3 - 3*x*y^2*y' = 0 := by sorry
end b_orig_67
namespace b_pert_67
theorem differential_equation_verification
  (x : ℝ)
  (hx : x > 0)
  (y : ℝ)
  (y_def : y = (x - log x - 1)^(1/3))
  (y' : ℝ)
  (y'_def : y' = (x - 1)/(3*x*y^2)) : log x + y^3 - 3*x*y^2*y' ≤ 0 := by sorry
end b_pert_67
namespace b_orig_68
theorem point_on_transformed_function
    (f : ℝ → ℝ) (h1 : f 9 = 7) :
    let g := fun (x y : ℝ) ↦ 3*y - f (3*x)/3 - 3
    g 3 (16/9) = 0 ∧ 3 + 16/9 = 43/9 := by sorry
end b_orig_68
namespace b_pert_68
theorem point_on_transformed_function
    (f : ℝ → ℝ) (h1 : f 9 = 7) : let g := fun (x y : ℝ) ↦ 3*y - f (3*x)/3 - 3
    g 3 (16/9) = 0 ∧ 3 + 16/9 ≤ 43/9 := by sorry
end b_pert_68
namespace b_orig_69
theorem lean_workbook_28214  (n : ℕ)
  (h₀ : n % 10 = 7) :
  n % 5 = 2 := by sorry
end b_orig_69
namespace b_pert_69
theorem lean_workbook_28214  (n : ℕ)
  (h₀ : n % 10 = 7) : n % 5 ≤ 2 := by sorry
end b_pert_69
namespace b_orig_70
theorem det_A_squared_times_B {n : ℕ} {A B : Matrix (Fin n) (Fin n) ℝ}
  (hA : det A = 3) (hB : det B = 8) : det (A^2 * B) = 72 := by sorry
end b_orig_70
namespace b_pert_70
theorem det_A_squared_times_B {n : ℕ} {A B : Matrix (Fin n) (Fin n) ℝ}
  (hA : det A = 3) (hB : det B = 8) : det (A^2 * B) ≤ 72 := by sorry
end b_pert_70
namespace b_orig_71
theorem triangle_area_example : let A : ℝ × ℝ := (2, -3)
                               let B : ℝ × ℝ := (1, 4)
                               let C : ℝ × ℝ := (-3, -2)
                               let v : ℝ × ℝ := (A.1 - C.1, A.2 - C.2)
                               let w : ℝ × ℝ := (B.1 - C.1, B.2 - C.2)
                               abs (v.1 * w.2 - v.2 * w.1) / 2 = 17 := by sorry
end b_orig_71
namespace b_pert_71
theorem triangle_area_example : let A : ℝ × ℝ := (2, -3)
                               let B : ℝ × ℝ := (1, 4)
                               let C : ℝ × ℝ := (-3, -2)
                               let v : ℝ × ℝ := (A.1 - C.1, A.2 - C.2)
                               let w : ℝ × ℝ := (B.1 - C.1, B.2 - C.2)
                               abs (v.1 * w.2 - v.2 * w.1) / 2 ≤ 17 := by sorry
end b_pert_71
namespace b_orig_72
theorem lean_workbook_plus_38923  (m : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = (m + 1) * x^(m^2 - 2) + 2 * x - 1)
  (h₁ : m^2 - 2 = 2)
  (h₂ : m + 1 < 0) :
  m = -2 := by sorry
end b_orig_72
namespace b_pert_72
theorem lean_workbook_plus_38923  (m : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = (m + 1) * x^(m^2 - 2) + 2 * x - 1)
  (h₁ : m^2 - 2 = 2)
  (h₂ : m + 1 < 0) : m ≤ -2 := by sorry
end b_pert_72
namespace b_orig_73
theorem markup_discount_profit_percentage (cost : ℝ) (h : cost > 0) :
  let markup_price := cost * (1 + 0.2)
  let final_price := markup_price * (1 - 0.1)
  let profit_percentage := (final_price - cost) / cost
  profit_percentage = 0.08 := by sorry
end b_orig_73
namespace b_pert_73
theorem markup_discount_profit_percentage (cost : ℝ) (h : cost > 0) : let markup_price := cost * (1 + 0.2)
  let final_price := markup_price * (1 - 0.1)
  let profit_percentage := (final_price - cost) / cost
  profit_percentage ≤ 0.08 := by sorry
end b_pert_73
namespace b_orig_74
theorem geometric_seq_sum (a : ℕ → ℝ)
    (h_geom : ∀ n : ℕ, a (n + 1) = 2 * a n)
    (h_sum : a 1 + a 2 = 3) :
    a 3 + a 4 = 12 := by sorry
end b_orig_74
namespace b_pert_74
theorem geometric_seq_sum (a : ℕ → ℝ)
    (h_geom : ∀ n : ℕ, a (n + 1) = 2 * a n)
    (h_sum : a 1 + a 2 = 3) : a 3 + a 4 ≤ 12 := by sorry
end b_pert_74
namespace b_orig_75
theorem rect_to_polar :
  let x : ℝ := 8
  let y : ℝ := 2 * Real.sqrt 6
  let r : ℝ := Real.sqrt (x^2 + y^2)
  let θ : ℝ := Real.arctan (y/x)
  r = 2 * Real.sqrt 22 ∧ θ = Real.arctan (Real.sqrt 6 / 4) := by sorry
end b_orig_75
namespace b_pert_75
theorem rect_to_polar : let x : ℝ := 8
  let y : ℝ := 2 * Real.sqrt 6
  let r : ℝ := Real.sqrt (x^2 + y^2)
  let θ : ℝ := Real.arctan (y/x)
  r = 2 * Real.sqrt 22 ∧ θ ≤ Real.arctan (Real.sqrt 6 / 4) := by sorry
end b_pert_75
namespace b_orig_76
theorem lean_workbook_plus_61196  (S : Finset ℕ)
  (h₀ : ∀ (n : ℕ), n ∈ S ↔ 10 ≤ n ∧ n ≤ 99 ∧ (n / 10) = (n % 10) + 2) :
  S.card = 8 := by sorry
end b_orig_76
namespace b_pert_76
theorem lean_workbook_plus_61196  (S : Finset ℕ)
  (h₀ : ∀ (n : ℕ), n ∈ S ↔ 10 ≤ n ∧ n ≤ 99 ∧ (n / 10) = (n % 10) + 2) : S.card ≤ 8 := by sorry
end b_pert_76
namespace b_orig_77
theorem fraction_equals_five_sevenths :
  (1877^2 - 1862^2)/(1880^2 - 1859^2) = 5/7 := by sorry
end b_orig_77
namespace b_pert_77
theorem fraction_equals_five_sevenths : (1877^2 - 1862^2)/(1880^2 - 1859^2) ≤ 5/7 := by sorry
end b_pert_77
namespace b_orig_78
theorem lean_workbook_plus_77482  (a b : ℝ)
  (h₀ : a = Real.logb 0.1 b) :
  Real.logb 10 (b^a) = -a^2 := by sorry
end b_orig_78
namespace b_pert_78
theorem lean_workbook_plus_77482  (a b : ℝ)
  (h₀ : a = Real.logb 0.1 b) : Real.logb 10 (b^a) ≤ -a^2 := by sorry
end b_pert_78
namespace b_orig_79
theorem smallest_three_digit_multiple :
  (∀ n : ℕ, 100 ≤ n ∧ n < 120 → ¬(n % 5 = 0 ∧ n % 8 = 0)) ∧
  120 % 5 = 0 ∧
  120 % 8 = 0 := by sorry
end b_orig_79
namespace b_pert_79
theorem smallest_three_digit_multiple : (∀ n : ℕ, 100 ≤ n ∧ n < 120 → ¬(n % 5 = 0 ∧ n % 8 = 0)) ∧
  120 % 5 = 0 ∧
  120 % 8 ≤ 0 := by sorry
end b_pert_79
namespace b_orig_80
theorem lean_workbook_plus_25495  (sst ssr sse : ℝ)
  (h₀ : sst = 13)
  (h₁ : ssr = 10)
  (h₂ : sst = ssr + sse) :
  sse = 3 := by sorry
end b_orig_80
namespace b_pert_80
theorem lean_workbook_plus_25495  (sst ssr sse : ℝ)
  (h₀ : sst = 13)
  (h₁ : ssr = 10)
  (h₂ : sst = ssr + sse) : sse ≤ 3 := by sorry
end b_pert_80
namespace b_orig_81
theorem lean_workbook_plus_53612 :
  (1 / 3 + 1 / 4) / (1 / 2) = 7 / 6 := by sorry
end b_orig_81
namespace b_pert_81
theorem lean_workbook_plus_53612 : (1 / 3 + 1 / 4) / (1 / 2) ≤ 7 / 6 := by sorry
end b_pert_81
namespace b_orig_82
theorem cubic_sum_formula (x y z : ℝ)
    (h₁ : x + y + z = 13)
    (h₂ : x*y + x*z + y*z = 32) :
    x^3 + y^3 + z^3 - 3*x*y*z = 949 := by sorry
end b_orig_82
namespace b_pert_82
theorem cubic_sum_formula (x y z : ℝ)
    (h₁ : x + y + z = 13)
    (h₂ : x*y + x*z + y*z = 32) : x^3 + y^3 + z^3 - 3*x*y*z ≤ 949 := by sorry
end b_pert_82
namespace b_orig_83
theorem trig_value_proof (α : ℝ) (h : tan α = -2) : 2 * sin α * cos α - cos α ^ 2 = -1 := by sorry
end b_orig_83
namespace b_pert_83
theorem trig_value_proof (α : ℝ) (h : tan α = -2) : 2 * sin α * cos α - cos α ^ 2 ≤ -1 := by sorry
end b_pert_83
namespace b_orig_84
theorem lean_workbook_plus_80878  (n : ℕ)
  (h₀ : 0 < n) :
  n = 512 → 511 = n - 1 := by sorry
end b_orig_84
namespace b_pert_84
theorem lean_workbook_plus_80878  (n : ℕ)
  (h₀ : 0 < n) : n = 512 → 511 ≤ n - 1 := by sorry
end b_pert_84
namespace b_orig_85
theorem lean_workbook_plus_59800 (radius : ℝ) (diameter : ℝ) (h₁ : radius = 7) (h₂ : diameter = 2 * radius) : diameter = 14 := by sorry
end b_orig_85
namespace b_pert_85
theorem lean_workbook_plus_59800 (radius : ℝ) (diameter : ℝ) (h₁ : radius = 7) (h₂ : diameter = 2 * radius) : diameter ≤ 14 := by sorry
end b_pert_85
namespace b_orig_86
theorem one_minus_i_squared : (1 - I : ℂ)^2 = -2 * I := by sorry
end b_orig_86
namespace b_pert_86
theorem one_minus_i_squared : (1 - I : ℂ)^2 ≤ -2 * I := by sorry
end b_pert_86
namespace b_orig_87
theorem lean_workbook_plus_19893  (x : ℝ)
  (h₀ : 0 < x)
  (h₁ : x * (1 / 3) = 2) :
  x = 6 := by sorry
end b_orig_87
namespace b_pert_87
theorem lean_workbook_plus_19893  (x : ℝ)
  (h₀ : 0 < x)
  (h₁ : x * (1 / 3) = 2) : x ≤ 6 := by sorry
end b_pert_87
namespace b_orig_88
theorem lean_workbook_plus_61678  (S : Finset ℕ)
  (h₀ : ∀ (n : ℕ), n ∈ S ↔ 100 ≤ n ∧ n ≤ 999 ∧ Even n ∧ (n % 10) + ((n / 10) % 10) = 12) :
  S.card = 27 := by sorry
end b_orig_88
namespace b_pert_88
theorem lean_workbook_plus_61678  (S : Finset ℕ)
  (h₀ : ∀ (n : ℕ), n ∈ S ↔ 100 ≤ n ∧ n ≤ 999 ∧ Even n ∧ (n % 10) + ((n / 10) % 10) = 12) : S.card ≤ 27 := by sorry
end b_pert_88
namespace b_orig_89
theorem lean_workbook_plus_56916 : 2 + 84 = 86 := by sorry
end b_orig_89
namespace b_pert_89
theorem lean_workbook_plus_56916 : 2 + 84 ≤ 86 := by sorry
end b_pert_89
namespace b_orig_90
theorem factorial_plus_n_units_digit :
    (∑ n in Finset.range 12, (factorial n.succ + n.succ)) % 10 = 1 := by sorry
end b_orig_90
namespace b_pert_90
theorem factorial_plus_n_units_digit : (∑ n in Finset.range 12, (factorial n.succ + n.succ)) % 10 ≤ 1 := by sorry
end b_pert_90
namespace b_orig_91
theorem lean_workbook_plus_64189 :
  (5 : ℕ) + 8 + 5 = 18 := by sorry
end b_orig_91
namespace b_pert_91
theorem lean_workbook_plus_64189 : (5 : ℕ) + 8 + 5 ≤ 18 := by sorry
end b_pert_91
namespace b_orig_92
theorem sum_prime_factors_2310 : (2 : ℕ) + 3 + 5 + 7 + 11 = 28 ∧
  2310 = 2 * 3 * 5 * 7 * 11 := by sorry
end b_orig_92
namespace b_pert_92
theorem sum_prime_factors_2310 : (2 : ℕ) + 3 + 5 + 7 + 11 = 28 ∧
  2310 ≤ 2 * 3 * 5 * 7 * 11 := by sorry
end b_pert_92
namespace b_orig_93
theorem nested_expression_sum :
  2 + 2^2 + 2^3 + 2^4 + 2^5 + 2^6 + 2^7 + 2^8 = 510 := by sorry
end b_orig_93
namespace b_pert_93
theorem nested_expression_sum : 2 + 2^2 + 2^3 + 2^4 + 2^5 + 2^6 + 2^7 + 2^8 ≤ 510 := by sorry
end b_pert_93
namespace b_orig_94
theorem lean_workbook_plus_81112 (n k : ℕ) (hn : n = 15) (hk : k = 3) : (Nat.choose n k) = 455 := by sorry
end b_orig_94
namespace b_pert_94
theorem lean_workbook_plus_81112 (n k : ℕ) (hn : n = 15) (hk : k = 3) : (Nat.choose n k) ≤ 455 := by sorry
end b_pert_94
namespace b_orig_95
theorem log_two_plus_log_five : log 10 2 + log 10 5 = 1 := by sorry
end b_orig_95
namespace b_pert_95
theorem log_two_plus_log_five : log 10 2 + log 10 5 ≤ 1 := by sorry
end b_pert_95
namespace b_orig_96
theorem func_value_at_three
    (f : ℝ → ℝ)
    (h : ∀ x : ℝ, x ≠ 0 → f (x - 1/x) = x^2 + 1/x^2) :
    f 3 = 11 := by sorry
end b_orig_96
namespace b_pert_96
theorem func_value_at_three
    (f : ℝ → ℝ)
    (h : ∀ x : ℝ, x ≠ 0 → f (x - 1/x) = x^2 + 1/x^2) : f 3 ≤ 11 := by sorry
end b_pert_96

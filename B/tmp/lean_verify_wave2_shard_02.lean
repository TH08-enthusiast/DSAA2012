import Mathlib
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace b_orig_0
theorem lean_workbook_plus_34556  (x : ℝ)
  (Q : ℝ)
  (h₀ : 5 * (3 * x - 4 * Real.pi) = Q) :
  10 * (6 * x - 8 * Real.pi) = 4 * Q := by sorry
end b_orig_0
namespace b_pert_0
theorem lean_workbook_plus_34556  (x : ℝ)
  (Q : ℝ)
  (h₀ : 5 * (3 * x - 4 * Real.pi) = Q) : 10 * (6 * x - 8 * Real.pi) = 5 * Q := by sorry
end b_pert_0
namespace b_orig_1
theorem lean_workbook_plus_33579  (x y : ℝ)
  (h₀ : (x^2 + 1) * (y^2 + 1) + 9 = 6 * (x + y)) :
  x^2 + y^2 = 7 := by sorry
end b_orig_1
namespace b_pert_1
theorem lean_workbook_plus_33579  (x y : ℝ)
  (h₀ : (x^2 + 1) * (y^2 + 1) + 9 = 6 * (x + y)) : x^2 + y^2 = 8 := by sorry
end b_pert_1
namespace b_orig_2
theorem sandy_half_dollars
    (saturday_coins : ℕ)
    (total_amount : ℚ)
    (h1 : saturday_coins = 17)
    (h2 : total_amount = 23/2)
    : (total_amount / (1/2) - saturday_coins) = 6 := by sorry
end b_orig_2
namespace b_pert_2
theorem sandy_half_dollars
    (saturday_coins : ℕ)
    (total_amount : ℚ)
    (h1 : saturday_coins = 17)
    (h2 : total_amount = 23/2)
    : (total_amount / (1/2) - saturday_coins) = 7 := by sorry
end b_pert_2
namespace b_orig_3
theorem lean_workbook_plus_19847  (a b c x : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = a * x^2 + b * x + c)
  (h₁ : ∀ x, f (x^3 - x) ≥ f (x^2 - 1)) :
  a * x^2 + c = f x → b = 0 := by sorry
end b_orig_3
namespace b_pert_3
theorem lean_workbook_plus_19847  (a b c x : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = a * x^2 + b * x + c)
  (h₁ : ∀ x, f (x^3 - x) ≥ f (x^2 - 1)) : a * x^2 + c = f x → b = 1 := by sorry
end b_pert_3
namespace b_orig_4
theorem apple_picking_problem

  (total : ℕ)
  (kylie : ℕ)
  (kayla : ℕ)
  (h1 : total = 200)
  (h2 : total = kylie + kayla)
  (h3 : kayla * 4 = kylie)
  : kayla = 40 := by sorry
end b_orig_4
namespace b_pert_4
theorem apple_picking_problem

  (total : ℕ)
  (kylie : ℕ)
  (kayla : ℕ)
  (h1 : total = 200)
  (h2 : total = kylie + kayla)
  (h3 : kayla * 4 = kylie)
  : kayla = 41 := by sorry
end b_pert_4
namespace b_orig_5
theorem ab_minus_cd_divisibility {a b c d : ℤ}
    (ha : (a % (a * b - c * d)) = 0)
    (hb : (b % (a * b - c * d)) = 0)
    (hc : (c % (a * b - c * d)) = 0)
    (hd : (d % (a * b - c * d)) = 0)
    (h_nonzero : a * b - c * d ≠ 0) :
    a * b - c * d = 1 ∨ a * b - c * d = -1 := by sorry
end b_orig_5
namespace b_pert_5
theorem ab_minus_cd_divisibility {a b c d : ℤ}
    (ha : (a % (a * b - c * d)) = 0)
    (hb : (b % (a * b - c * d)) = 0)
    (hc : (c % (a * b - c * d)) = 0)
    (hd : (d % (a * b - c * d)) = 0)
    (h_nonzero : a * b - c * d ≠ 0) : a * b - c * d = 1 ∨ a * b - c * d = -2 := by sorry
end b_pert_5
namespace b_orig_6
theorem cabinet_discount_proof (original_price : ℝ) (discount_rate : ℝ)
    (h1 : original_price = 1200)
    (h2 : discount_rate = 0.15) :
    original_price * (1 - discount_rate) = 1020 := by sorry
end b_orig_6
namespace b_pert_6
theorem cabinet_discount_proof (original_price : ℝ) (discount_rate : ℝ)
    (h1 : original_price = 1200)
    (h2 : discount_rate = 0.15) : original_price * (1 - discount_rate) = 1021 := by sorry
end b_pert_6
namespace b_orig_7
theorem lean_workbook_plus_4618 (h₁ : 97 * 97 = (100 - 3) ^ 2) : 97 * 97 = 9409 := by sorry
end b_orig_7
namespace b_pert_7
theorem lean_workbook_plus_4618 (h₁ : 97 * 97 = (100 - 3) ^ 2) : 97 * 97 = 9410 := by sorry
end b_pert_7
namespace b_orig_8
theorem bus_wheel_rpm
    (radius : ℝ) (speed_kmh : ℝ)
    (h_radius : radius = 175)
    (h_speed : speed_kmh = 66) :
    let speed_cm_min := speed_kmh * 100000 / 60
    let circumference := 2 * Real.pi * radius
    let rpm := speed_cm_min / circumference
    ⌊rpm⌋ = 100 := by sorry
end b_orig_8
namespace b_pert_8
theorem bus_wheel_rpm
    (radius : ℝ) (speed_kmh : ℝ)
    (h_radius : radius = 175)
    (h_speed : speed_kmh = 66) : let speed_cm_min := speed_kmh * 100000 / 60
    let circumference := 2 * Real.pi * radius
    let rpm := speed_cm_min / circumference
    ⌊rpm⌋ = 101 := by sorry
end b_pert_8
namespace b_orig_9
theorem lean_workbook_plus_21490 :
  (4!)! / 4! = 23! := by sorry
end b_orig_9
namespace b_pert_9
theorem lean_workbook_plus_21490 : (4!)! / 4! = 24! := by sorry
end b_pert_9
namespace b_orig_10
theorem five_dice_same_probability :
  let n_dice : ℕ := 5
  let n_sides : ℕ := 8
  let all_different : ℕ := n_sides * (n_sides - 1) * (n_sides - 2) * (n_sides - 3) * (n_sides - 4)
  let total_outcomes : ℕ := n_sides ^ n_dice
  (1 : ℚ) - (all_different : ℚ) / total_outcomes = 3256 / 4096 := by sorry
end b_orig_10
namespace b_pert_10
theorem five_dice_same_probability : let n_dice : ℕ := 5
  let n_sides : ℕ := 8
  let all_different : ℕ := n_sides * (n_sides - 1) * (n_sides - 2) * (n_sides - 3) * (n_sides - 4)
  let total_outcomes : ℕ := n_sides ^ n_dice
  (1 : ℚ) - (all_different : ℚ) / total_outcomes = 3257 / 4096 := by sorry
end b_pert_10
namespace b_orig_11
theorem circle_intersection_slope :
  let circle1 := fun (x y : ℝ) ↦ x^2 + y^2 - 6*x + 4*y - 20
  let circle2 := fun (x y : ℝ) ↦ x^2 + y^2 - 8*x + 18*y + 40
  let line := fun (x y : ℝ) ↦ -2*x + 14*y + 60
  ∀ x₁ y₁ x₂ y₂ : ℝ,
    circle1 x₁ y₁ = 0 →
    circle1 x₂ y₂ = 0 →
    circle2 x₁ y₁ = 0 →
    circle2 x₂ y₂ = 0 →
    x₁ ≠ x₂ →
    (y₂ - y₁)/(x₂ - x₁) = 1/7 := by sorry
end b_orig_11
namespace b_pert_11
theorem circle_intersection_slope : let circle1 := fun (x y : ℝ) ↦ x^2 + y^2 - 6*x + 4*y - 20
  let circle2 := fun (x y : ℝ) ↦ x^2 + y^2 - 8*x + 18*y + 40
  let line := fun (x y : ℝ) ↦ -2*x + 14*y + 60
  ∀ x₁ y₁ x₂ y₂ : ℝ,
    circle1 x₁ y₁ = 0 →
    circle1 x₂ y₂ = 0 →
    circle2 x₁ y₁ = 0 →
    circle2 x₂ y₂ = 0 →
    x₁ ≠ x₂ →
    (y₂ - y₁)/(x₂ - x₁) = 2/7 := by sorry
end b_pert_11
namespace b_orig_12
theorem isosceles_triangle_inscribed_radius
    (a : ℝ) (ha : a > 0) :
    let r := (a * Real.sqrt 3 * (2 - Real.sqrt 3)) / 2
    let S := a^2 * Real.sqrt 3 / 4
    let p := a + a * Real.sqrt 3 / 2
    S = r * p := by sorry
end b_orig_12
namespace b_pert_12
theorem isosceles_triangle_inscribed_radius
    (a : ℝ) (ha : a > 0) : let r := (a * Real.sqrt 3 * (2 - Real.sqrt 3)) / 3
    let S := a^2 * Real.sqrt 3 / 4
    let p := a + a * Real.sqrt 3 / 2
    S = r * p := by sorry
end b_pert_12
namespace b_orig_13
theorem lean_workbook_plus_58627  (n : ℝ)
  (h₀ : 10^n = 10^(-3:ℤ) * Real.sqrt (10^85 / 0.0001) / 10^2) :
  n = 39.5 := by sorry
end b_orig_13
namespace b_pert_13
theorem lean_workbook_plus_58627  (n : ℝ)
  (h₀ : 10^n = 10^(-3:ℤ) * Real.sqrt (10^85 / 0.0001) / 10^2) : n = 40.5 := by sorry
end b_pert_13
namespace b_orig_14
theorem sphere_hemisphere_volume_ratio (p : ℝ) (hp : p > 0) :
  (4/3 * Real.pi * p^3) / (1/2 * 4/3 * Real.pi * (3*p)^3) = 2/27 := by sorry
end b_orig_14
namespace b_pert_14
theorem sphere_hemisphere_volume_ratio (p : ℝ) (hp : p > 0) : (4/3 * Real.pi * p^3) / (1/2 * 4/3 * Real.pi * (3*p)^3) = 3/27 := by sorry
end b_pert_14
namespace b_orig_15
theorem circle_area_ratio_with_diameter_ratio (D₁ D₂ : ℝ) (h_pos : D₁ > 0)
    (h_ratio : D₂ = 0.8 * D₁) :
    (0.5 * D₂)^2 / (0.5 * D₁)^2 = 0.64 := by sorry
end b_orig_15
namespace b_pert_15
theorem circle_area_ratio_with_diameter_ratio (D₁ D₂ : ℝ) (h_pos : D₁ > 0)
    (h_ratio : D₂ = 0.8 * D₁) : (0.5 * D₂)^2 / (0.5 * D₁)^2 = 1.64 := by sorry
end b_pert_15
namespace b_orig_16
theorem school_time_problem {T : ℝ} (hT_pos : T > 0)
    (h_early : T * 1 = (T - 4) * (4/3)) : T = 16 := by sorry
end b_orig_16
namespace b_pert_16
theorem school_time_problem {T : ℝ} (hT_pos : T > 0)
    (h_early : T * 1 = (T - 4) * (4/3)) : T = 17 := by sorry
end b_pert_16
namespace b_orig_17
theorem lean_workbook_plus_67651  (α β : ℝ)
  (h₀ : 0 < α ∧ 0 < β)
  (h₁ : α + β < Real.pi)
  (h₂ : (1 - Real.tan α) * (1 - Real.tan β) = 2) :
  α + β = 3 * Real.pi / 4 := by sorry
end b_orig_17
namespace b_pert_17
theorem lean_workbook_plus_67651  (α β : ℝ)
  (h₀ : 0 < α ∧ 0 < β)
  (h₁ : α + β < Real.pi)
  (h₂ : (1 - Real.tan α) * (1 - Real.tan β) = 2) : α + β = 4 * Real.pi / 4 := by sorry
end b_pert_17
namespace b_orig_18
theorem mother_child_age_sum (my_age : ℕ) (mother_age : ℕ)
    (h1 : my_age = 10)
    (h2 : mother_age = 3 * my_age) :
    my_age + mother_age = 40 := by sorry
end b_orig_18
namespace b_pert_18
theorem mother_child_age_sum (my_age : ℕ) (mother_age : ℕ)
    (h1 : my_age = 10)
    (h2 : mother_age = 3 * my_age) : my_age + mother_age = 41 := by sorry
end b_pert_18
namespace b_orig_19
theorem lean_workbook_29239 :
  (-1)^5 - (-1)^4 = -2 := by sorry
end b_orig_19
namespace b_pert_19
theorem lean_workbook_29239 : (-1)^5 - (-1)^4 = -3 := by sorry
end b_pert_19
namespace b_orig_20
theorem fraction_simplification (x : ℝ) :
  (x + 2) / 4 + (3 - 4*x) / 5 + (7*x - 1) / 10 = (3*x + 20) / 20 := by sorry
end b_orig_20
namespace b_pert_20
theorem fraction_simplification (x : ℝ) : (x + 2) / 4 + (3 - 4*x) / 5 + (7*x - 1) / 10 = (3*x + 20) / 21 := by sorry
end b_pert_20
namespace b_orig_21
theorem lean_workbook_plus_75721  (f : ℝ → ℝ)
  (h₀ : ∀ x y, f (x + y) = f x + f y)
  (h₁ : f 2 = 1) :
  f (-2) = -1 := by sorry
end b_orig_21
namespace b_pert_21
theorem lean_workbook_plus_75721  (f : ℝ → ℝ)
  (h₀ : ∀ x y, f (x + y) = f x + f y)
  (h₁ : f 2 = 1) : f (-2) = -2 := by sorry
end b_pert_21
namespace b_orig_22
theorem lean_workbook_36243  (q r s t : ℝ)
  (h₀ : q / r = 8)
  (h₁ : s / r = 12)
  (h₂ : s / t = 4) :
  t / q = 3 / 8 := by sorry
end b_orig_22
namespace b_pert_22
theorem lean_workbook_36243  (q r s t : ℝ)
  (h₀ : q / r = 8)
  (h₁ : s / r = 12)
  (h₂ : s / t = 4) : t / q = 4 / 8 := by sorry
end b_pert_22
namespace b_orig_23
theorem four_digit_count : (3 : ℕ)^4 = 81 := by sorry
end b_orig_23
namespace b_pert_23
theorem four_digit_count : (3 : ℕ)^4 = 82 := by sorry
end b_pert_23
namespace b_orig_24
theorem circle_garden_radius (r : ℝ) (h_pos : r > 0)
    (h : 2 * Real.pi * r = (1/3) * Real.pi * r^2) : r = 6 := by sorry
end b_orig_24
namespace b_pert_24
theorem circle_garden_radius (r : ℝ) (h_pos : r > 0)
    (h : 2 * Real.pi * r = (1/3) * Real.pi * r^2) : r = 7 := by sorry
end b_pert_24
namespace b_orig_25
theorem lean_workbook_25162  (S : Finset ℝ)
  (h₀ : ∀ (y : ℝ), y ∈ S ↔ abs y = 2 * (abs y - 1)) :
  ∏ k in S, k = -4 := by sorry
end b_orig_25
namespace b_pert_25
theorem lean_workbook_25162  (S : Finset ℝ)
  (h₀ : ∀ (y : ℝ), y ∈ S ↔ abs y = 2 * (abs y - 1)) : ∏ k in S, k = -5 := by sorry
end b_pert_25
namespace b_orig_26
theorem permutation_with_fixed_subsequence :
  (5 * 4 * 3 * 2 * 1) / 6 = 20 := by sorry
end b_orig_26
namespace b_pert_26
theorem permutation_with_fixed_subsequence : (5 * 4 * 3 * 2 * 1) / 6 = 21 := by sorry
end b_pert_26
namespace b_orig_27
theorem point_equal_distance_from_axes {m : ℝ}
  (h : abs (3*m + 1) = abs (2*m - 5)) : m = -6 ∨ m = 4/5 := by sorry
end b_orig_27
namespace b_pert_27
theorem point_equal_distance_from_axes {m : ℝ}
  (h : abs (3*m + 1) = abs (2*m - 5)) : m = -6 ∨ m = 5/5 := by sorry
end b_pert_27
namespace b_orig_28
theorem intersection_of_line_sets (x y : ℝ)
    (h1 : y = 2*x + 1)
    (h2 : y = x + 3)
    : x = 2 ∧ y = 5 := by sorry
end b_orig_28
namespace b_pert_28
theorem intersection_of_line_sets (x y : ℝ)
    (h1 : y = 2*x + 1)
    (h2 : y = x + 3)
    : x = 2 ∧ y = 6 := by sorry
end b_pert_28
namespace b_orig_29
theorem lean_workbook_47278 (n : ℤ) : (n - 2 + (n - 1) + n + (n + 1) + (n + 2)) = 5 * n := by sorry
end b_orig_29
namespace b_pert_29
theorem lean_workbook_47278 (n : ℤ) : (n - 2 + (n - 1) + n + (n + 1) + (n + 2)) = 6 * n := by sorry
end b_pert_29
namespace b_orig_30
theorem lean_workbook_plus_78100 :
  3 * (1^6 - 1^3 + 4 * 1^2 - 7) - 5 * (1^4 + 3 * 1) + 2 * (1^7 - 6) = -39 := by sorry
end b_orig_30
namespace b_pert_30
theorem lean_workbook_plus_78100 : 3 * (1^6 - 1^3 + 4 * 1^2 - 7) - 5 * (1^4 + 3 * 1) + 2 * (1^7 - 6) = -40 := by sorry
end b_pert_30
namespace b_orig_31
theorem mean_of_two_numbers
    (a : Fin 7 → ℝ)
    (h1 : (∑ i, a i) / 7 = 72)
    (x y : ℝ)
    (h2 : (∑ i, a i + x + y) / 9 = 80)
    : (x + y) / 2 = 108 := by sorry
end b_orig_31
namespace b_pert_31
theorem mean_of_two_numbers
    (a : Fin 7 → ℝ)
    (h1 : (∑ i, a i) / 7 = 72)
    (x y : ℝ)
    (h2 : (∑ i, a i + x + y) / 9 = 80)
    : (x + y) / 2 = 109 := by sorry
end b_pert_31
namespace b_orig_32
theorem bridge_length_calculation
  (train_length : ℝ)
  (train_speed_kmh : ℝ)
  (crossing_time_s : ℝ)
  (h_length : train_length = 130)
  (h_speed : train_speed_kmh = 54)
  (h_time : crossing_time_s = 30) :
  let train_speed_ms := train_speed_kmh * 1000 / 3600
  let total_distance := train_speed_ms * crossing_time_s
  let bridge_length := total_distance - train_length
  bridge_length = 320 := by sorry
end b_orig_32
namespace b_pert_32
theorem bridge_length_calculation
  (train_length : ℝ)
  (train_speed_kmh : ℝ)
  (crossing_time_s : ℝ)
  (h_length : train_length = 130)
  (h_speed : train_speed_kmh = 54)
  (h_time : crossing_time_s = 30) : let train_speed_ms := train_speed_kmh * 1000 / 3600
  let total_distance := train_speed_ms * crossing_time_s
  let bridge_length := total_distance - train_length
  bridge_length = 321 := by sorry
end b_pert_32
namespace b_orig_33
theorem age_difference

  (rahims_current_age : ℕ)
  (h_rahim_age : rahims_current_age = 6)
  (andys_current_age : ℕ)
  (h_andy_future : andys_current_age + 5 = 2 * rahims_current_age) :

  andys_current_age - rahims_current_age = 1 := by sorry
end b_orig_33
namespace b_pert_33
theorem age_difference

  (rahims_current_age : ℕ)
  (h_rahim_age : rahims_current_age = 6)
  (andys_current_age : ℕ)
  (h_andy_future : andys_current_age + 5 = 2 * rahims_current_age) : andys_current_age - rahims_current_age = 2 := by sorry
end b_pert_33
namespace b_orig_34
theorem product_eval_at_three :
  (3 - 1) * 3 * (3 + 1) * (3 + 2) * (3 + 3) * (3^2 + 1) = 7200 := by sorry
end b_orig_34
namespace b_pert_34
theorem product_eval_at_three : (3 - 1) * 3 * (3 + 1) * (3 + 2) * (3 + 3) * (3^2 + 1) = 7201 := by sorry
end b_pert_34
namespace b_orig_35
theorem complex_modulus_example : abs ((3 + I) / (1 - I)) = Real.sqrt 5 := by sorry
end b_orig_35
namespace b_pert_35
theorem complex_modulus_example : abs ((3 + I) / (1 - I)) = Real.sqrt 6 := by sorry
end b_pert_35
namespace b_orig_36
theorem scientific_notation_21600 : 21600 = 2.16 * 10^4 := by sorry
end b_orig_36
namespace b_pert_36
theorem scientific_notation_21600 : 21600 = 3.16 * 10^4 := by sorry
end b_pert_36
namespace b_orig_37
theorem lean_workbook_29537 (length width area : ℝ) (h₁ : length = 1.2) (h₂ : width = 0.5) : area = length * width → area = 0.6 := by sorry
end b_orig_37
namespace b_pert_37
theorem lean_workbook_29537 (length width area : ℝ) (h₁ : length = 1.2) (h₂ : width = 0.5) : area = length * width → area = 1.6 := by sorry
end b_pert_37
namespace b_orig_38
theorem triangle_tan_b_is_two
    (a b c : ℝ)
    (h_sum : a + b + c = Real.pi)
    (h_pos : 0 < a ∧ 0 < b ∧ 0 < c)
    (h_order : a > b ∧ b > c)
    (h_tan_int : ∃ n : ℤ, tan a = n)
    (h_tan_int_b : ∃ n : ℤ, tan b = n)
    (h_tan_int_c : ∃ n : ℤ, tan c = n)
    : tan b = 2 := by sorry
end b_orig_38
namespace b_pert_38
theorem triangle_tan_b_is_two
    (a b c : ℝ)
    (h_sum : a + b + c = Real.pi)
    (h_pos : 0 < a ∧ 0 < b ∧ 0 < c)
    (h_order : a > b ∧ b > c)
    (h_tan_int : ∃ n : ℤ, tan a = n)
    (h_tan_int_b : ∃ n : ℤ, tan b = n)
    (h_tan_int_c : ∃ n : ℤ, tan c = n)
    : tan b = 3 := by sorry
end b_pert_38
namespace b_orig_39
theorem sally_quarters : 760 - 418 = 342 := by sorry
end b_orig_39
namespace b_pert_39
theorem sally_quarters : 760 - 418 = 343 := by sorry
end b_pert_39
namespace b_orig_40
theorem lean_workbook_2276 : 10 * 7 = 70 := by sorry
end b_orig_40
namespace b_pert_40
theorem lean_workbook_2276 : 10 * 7 = 71 := by sorry
end b_pert_40
namespace b_orig_41
theorem student_number_subtraction (x y : ℤ)
    (h1 : x = 124)
    (h2 : 2 * x - y = 110) :
    y = 138 := by sorry
end b_orig_41
namespace b_pert_41
theorem student_number_subtraction (x y : ℤ)
    (h1 : x = 124)
    (h2 : 2 * x - y = 110) : y = 139 := by sorry
end b_pert_41
namespace b_orig_42
theorem pentagon_vertices_edges_sum :
  let vertices_pentagon : ℕ := 5
  let edges_pentagon : ℕ := 5
  vertices_pentagon + edges_pentagon = 10 := by sorry
end b_orig_42
namespace b_pert_42
theorem pentagon_vertices_edges_sum : let vertices_pentagon : ℕ := 5
  let edges_pentagon : ℕ := 5
  vertices_pentagon + edges_pentagon = 11 := by sorry
end b_pert_42
namespace b_orig_43
theorem inequality_sum_equals_102 :
  (Finset.filter (fun x => 1 + 8*x ≤ 358 - 2*x ∧ 358 - 2*x ≤ 6*x + 94)
    (Finset.range 36)).sum id = 102 := by sorry
end b_orig_43
namespace b_pert_43
theorem inequality_sum_equals_102 : (Finset.filter (fun x => 1 + 8*x ≤ 358 - 2*x ∧ 358 - 2*x ≤ 6*x + 94)
    (Finset.range 36)).sum id = 103 := by sorry
end b_pert_43
namespace b_orig_44
theorem lean_workbook_plus_76506 (m n : ℕ) : Nat.gcd (2^m - 1) (2^n - 1) = 2^(Nat.gcd m n) - 1 := by sorry
end b_orig_44
namespace b_pert_44
theorem lean_workbook_plus_76506 (m n : ℕ) : Nat.gcd (2^m - 1) (2^n - 1) = 3^(Nat.gcd m n) - 1 := by sorry
end b_pert_44
namespace b_orig_45
theorem lean_workbook_plus_74295 :
  (1 / Real.tan (-45)) * Real.tan 45 = -1 := by sorry
end b_orig_45
namespace b_pert_45
theorem lean_workbook_plus_74295 : (1 / Real.tan (-45)) * Real.tan 45 = -2 := by sorry
end b_pert_45
namespace b_orig_46
theorem equation_solution (x : ℝ) (h : x + 3 ≠ 0) :
    (1 / (x + 3) + 3 * x / (x + 3) - 5 / (x + 3) = 2) ↔ x = 10 := by sorry
end b_orig_46
namespace b_pert_46
theorem equation_solution (x : ℝ) (h : x + 3 ≠ 0) : (1 / (x + 3) + 3 * x / (x + 3) - 5 / (x + 3) = 2) ↔ x = 11 := by sorry
end b_pert_46
namespace b_orig_47
theorem quadratic_inequality_solution (a : ℝ) (ha : 0 < a) :
  let f := fun x => a * x^2 - (a + 1) * x + 1
  if a < 1 then
    ∀ x, f x < 0 ↔ 1 < x ∧ x < 1/a
  else if a = 1 then
    ∀ x, f x ≥ 0
  else
    ∀ x, f x < 0 ↔ 1/a < x ∧ x < 1 := by sorry
end b_orig_47
namespace b_pert_47
theorem quadratic_inequality_solution (a : ℝ) (ha : 0 < a) : let f := fun x => a * x^2 - (a + 1) * x + 1
  if a < 1 then
    ∀ x, f x < 0 ↔ 1 < x ∧ x < 1/a
  else if a = 2 then
    ∀ x, f x ≥ 0
  else
    ∀ x, f x < 0 ↔ 1/a < x ∧ x < 1 := by sorry
end b_pert_47
namespace b_orig_48
theorem lean_workbook_25570 :
  (53^107 + 97^59) % 10 = 0 := by sorry
end b_orig_48
namespace b_pert_48
theorem lean_workbook_25570 : (53^107 + 97^59) % 10 = 1 := by sorry
end b_pert_48
namespace b_orig_49
theorem cubic_roots_ratio_sum :
  let a := 3 + Real.sqrt 8
  let b := 3 - Real.sqrt 8
  a/b + b/a = 34 := by sorry
end b_orig_49
namespace b_pert_49
theorem cubic_roots_ratio_sum : let a := 3 + Real.sqrt 8
  let b := 3 - Real.sqrt 8
  a/b + b/a ≤ 34 := by sorry
end b_pert_49
namespace b_orig_50
theorem lean_workbook_plus_13452  (w : ℝ)
  (h₀ : 6.5 * (2 * (w + 10 + w)) = 1170) :
  2 * (w + 10 + w) = 180 := by sorry
end b_orig_50
namespace b_pert_50
theorem lean_workbook_plus_13452  (w : ℝ)
  (h₀ : 6.5 * (2 * (w + 10 + w)) = 1170) : 2 * (w + 10 + w) ≤ 180 := by sorry
end b_pert_50
namespace b_orig_51
theorem ellipse_unique_solution :
  let p : ℝ × ℝ := (-Real.sqrt 15, 5/2)
  let c : ℝ := Real.sqrt 5
  let a : ℝ := 5
  let b : ℝ := 2 * Real.sqrt 5

  (p.1)^2/20 + (p.2)^2/25 = 1 ∧

  a^2 = b^2 + c^2 ∧

  b^2 < a^2 := by sorry
end b_orig_51
namespace b_pert_51
theorem ellipse_unique_solution : let p : ℝ × ℝ := (-Real.sqrt 15, 5/2)
  let c : ℝ := Real.sqrt 5
  let a : ℝ := 5
  let b : ℝ := 2 * Real.sqrt 5

  (p.1)^2/20 + (p.2)^2/25 = 1 ∧

  a^2 ≤ b^2 + c^2 ∧

  b^2 < a^2 := by sorry
end b_pert_51
namespace b_orig_52
theorem abs_equation_solutions_sum :
  ∃ (x y : ℝ), |x - 1| = 3 * |x + 3| ∧ |y - 1| = 3 * |y + 3| ∧
  x ≠ y ∧ x + y = -7 := by sorry
end b_orig_52
namespace b_pert_52
theorem abs_equation_solutions_sum : ∃ (x y : ℝ), |x - 1| = 3 * |x + 3| ∧ |y - 1| = 3 * |y + 3| ∧
  x ≠ y ∧ x + y ≤ -7 := by sorry
end b_pert_52
namespace b_orig_53
theorem lean_workbook_plus_41984 :
  (Nat.choose 15 4) - (Nat.choose 13 2) = 1287 := by sorry
end b_orig_53
namespace b_pert_53
theorem lean_workbook_plus_41984 : (Nat.choose 15 4) - (Nat.choose 13 2) ≤ 1287 := by sorry
end b_pert_53
namespace b_orig_54
theorem lean_workbook_plus_27811  (x : ℝ)
  (h₀ : x = 55)
  (h₁ : 0 < x) :
  x / 0.10 - x = 495 := by sorry
end b_orig_54
namespace b_pert_54
theorem lean_workbook_plus_27811  (x : ℝ)
  (h₀ : x = 55)
  (h₁ : 0 < x) : x / 0.10 - x ≤ 495 := by sorry
end b_pert_54
namespace b_orig_55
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
end b_orig_55
namespace b_pert_55
theorem sequence_seventh_term : let seq : ℕ → ℤ := fun n =>
    match n with
    | 0 => -1
    | 1 => 4
    | 2 => -2
    | 3 => 3
    | 4 => -3
    | 5 => 2
    | _ => -4
  seq 6 ≤ -4 := by sorry
end b_pert_55
namespace b_orig_56
theorem smallest_positive_angle_1000 :
  let θ := 1000
  let remainder := θ % 360
  remainder = 280 ∧
  ∀ x : ℕ, 0 < x ∧ x < 280 → x ≠ 1000 % 360 := by sorry
end b_orig_56
namespace b_pert_56
theorem smallest_positive_angle_1000 : let θ := 1000
  let remainder := θ % 360
  remainder ≤ 280 ∧
  ∀ x : ℕ, 0 < x ∧ x < 280 → x ≠ 1000 % 360 := by sorry
end b_pert_56
namespace b_orig_57
theorem lean_workbook_plus_29801 (sally_eggs : ℕ) : sally_eggs = 48 → sally_eggs / 12 = 4 := by sorry
end b_orig_57
namespace b_pert_57
theorem lean_workbook_plus_29801 (sally_eggs : ℕ) : sally_eggs = 48 → sally_eggs / 12 ≤ 4 := by sorry
end b_pert_57
namespace b_orig_58
theorem seashell_count
    (total : ℕ)
    (broken : ℕ)
    (h1 : total = 6)
    (h2 : broken = 4)
    : total - broken = 2 := by sorry
end b_orig_58
namespace b_pert_58
theorem seashell_count
    (total : ℕ)
    (broken : ℕ)
    (h1 : total = 6)
    (h2 : broken = 4)
    : total - broken ≤ 2 := by sorry
end b_pert_58
namespace b_orig_59
theorem tennis_balls_problem :
  ∀ (a r m : ℚ),
  (a = 2 * r) →
  (a = m + 5) →
  (a + r + m = 35) →
  a = 16 := by sorry
end b_orig_59
namespace b_pert_59
theorem tennis_balls_problem : ∀ (a r m : ℚ),
  (a = 2 * r) →
  (a = m + 5) →
  (a + r + m = 35) →
  a ≤ 16 := by sorry
end b_pert_59
namespace b_orig_60
theorem lean_workbook_14531  (r : ℝ)
  (h₀ : 0 < r)
  (h₁ : Real.pi * r^2 = 2.5 * (2 * Real.pi * r)) :
  r = 5 := by sorry
end b_orig_60
namespace b_pert_60
theorem lean_workbook_14531  (r : ℝ)
  (h₀ : 0 < r)
  (h₁ : Real.pi * r^2 = 2.5 * (2 * Real.pi * r)) : r ≤ 5 := by sorry
end b_pert_60
namespace b_orig_61
theorem sin_cos_derivative_squared (x : ℝ) :
  deriv (fun x => sin x ^ 2 - cos x ^ 2) x = 2 * sin (2 * x) := by sorry
end b_orig_61
namespace b_pert_61
theorem sin_cos_derivative_squared (x : ℝ) : deriv (fun x => sin x ^ 2 - cos x ^ 2) x ≤ 2 * sin (2 * x) := by sorry
end b_pert_61
namespace b_orig_62
theorem tv_cost
  (savings : ℚ)
  (h_savings : savings = 600)
  (furniture_ratio : ℚ)
  (h_furniture_ratio : furniture_ratio = 3/4)
  : savings - (furniture_ratio * savings) = 150 := by sorry
end b_orig_62
namespace b_pert_62
theorem tv_cost
  (savings : ℚ)
  (h_savings : savings = 600)
  (furniture_ratio : ℚ)
  (h_furniture_ratio : furniture_ratio = 3/4)
  : savings - (furniture_ratio * savings) ≤ 150 := by sorry
end b_pert_62
namespace b_orig_63
theorem multiples_count : (Finset.filter (fun n =>
  n * 15 ≤ 152 ∧ n * 15 ≥ 12 ∧ 15 ∣ (n * 15)) (Finset.range 11)).card = 10 := by sorry
end b_orig_63
namespace b_pert_63
theorem multiples_count : (Finset.filter (fun n =>
  n * 15 ≤ 152 ∧ n * 15 ≥ 12 ∧ 15 ∣ (n * 15)) (Finset.range 11)).card ≤ 10 := by sorry
end b_pert_63
namespace b_orig_64
theorem lean_workbook_plus_62168  (S : Finset ℂ)
  (h₀ : ∀ z : ℂ, z ∈ S ↔ z^30 = 1) :
  Finset.card (Finset.filter (fun z : ℂ => (z^5).im = 0) S) = 10 := by sorry
end b_orig_64
namespace b_pert_64
theorem lean_workbook_plus_62168  (S : Finset ℂ)
  (h₀ : ∀ z : ℂ, z ∈ S ↔ z^30 = 1) : Finset.card (Finset.filter (fun z : ℂ => (z^5).im = 0) S) ≤ 10 := by sorry
end b_pert_64
namespace b_orig_65
theorem equilateral_triangle_circumscribed_circle_area :
  let s : ℝ := 4
  let r : ℝ := s / Real.sqrt 3
  let A : ℝ := Real.pi * r^2
  A = (16 * Real.pi) / 3 := by sorry
end b_orig_65
namespace b_pert_65
theorem equilateral_triangle_circumscribed_circle_area : let s : ℝ := 4
  let r : ℝ := s / Real.sqrt 3
  let A : ℝ := Real.pi * r^2
  A ≤ (16 * Real.pi) / 3 := by sorry
end b_pert_65
namespace b_orig_66
theorem vector_diff_magnitude (e₁ e₂ : ℝ × ℝ)
  (h_unit₁ : ‖e₁‖ = 1)
  (h_unit₂ : ‖e₂‖ = 1)
  (h_angle : e₁ • e₂ = 1/2) : ‖e₁ - 2 • e₂‖ = Real.sqrt 3 := by sorry
end b_orig_66
namespace b_pert_66
theorem vector_diff_magnitude (e₁ e₂ : ℝ × ℝ)
  (h_unit₁ : ‖e₁‖ = 1)
  (h_unit₂ : ‖e₂‖ = 1)
  (h_angle : e₁ • e₂ = 1/2) : ‖e₁ - 2 • e₂‖ ≤ Real.sqrt 3 := by sorry
end b_pert_66
namespace b_orig_67
theorem lean_workbook_plus_60929  (x y : ℤ)
  (h₀ : 0 < x ∧ 0 < y)
  (h₁ : x^2 = y^2 + 7 * y + 6) :
  x = 6 ∧ y = 3 := by sorry
end b_orig_67
namespace b_pert_67
theorem lean_workbook_plus_60929  (x y : ℤ)
  (h₀ : 0 < x ∧ 0 < y)
  (h₁ : x^2 = y^2 + 7 * y + 6) : x = 6 ∧ y ≤ 3 := by sorry
end b_pert_67
namespace b_orig_68
theorem lean_workbook_plus_8324  (x : ℝ)
  (h₀ : x ≠ -2)
  (h₁ : (x^2 + 2 * x + 3) / (x + 2) = x + 3) :
  x = -1 := by sorry
end b_orig_68
namespace b_pert_68
theorem lean_workbook_plus_8324  (x : ℝ)
  (h₀ : x ≠ -2)
  (h₁ : (x^2 + 2 * x + 3) / (x + 2) = x + 3) : x ≤ -1 := by sorry
end b_pert_68
namespace b_orig_69
theorem lean_workbook_25537  (alberto_samara : ℝ)
  (h₀ : alberto_samara = 2457 - (25 + 467 + 79)) :
  alberto_samara = 1886 := by sorry
end b_orig_69
namespace b_pert_69
theorem lean_workbook_25537  (alberto_samara : ℝ)
  (h₀ : alberto_samara = 2457 - (25 + 467 + 79)) : alberto_samara ≤ 1886 := by sorry
end b_pert_69
namespace b_orig_70
theorem lean_workbook_plus_67984  (s : ℝ)
  (h₀ : 0 < s) :
  6 * (1.3 * s)^2 = 10.14 * s^2 := by sorry
end b_orig_70
namespace b_pert_70
theorem lean_workbook_plus_67984  (s : ℝ)
  (h₀ : 0 < s) : 6 * (1.3 * s)^2 ≤ 10.14 * s^2 := by sorry
end b_pert_70
namespace b_orig_71
theorem lean_workbook_plus_20831  (x y t : ℕ)
  (h₀ : 0 < x ∧ 0 < y)
  (h₁ : x + y + x * y = 54)
  (h₂ : t = x + y) :
  t = 14 := by sorry
end b_orig_71
namespace b_pert_71
theorem lean_workbook_plus_20831  (x y t : ℕ)
  (h₀ : 0 < x ∧ 0 < y)
  (h₁ : x + y + x * y = 54)
  (h₂ : t = x + y) : t ≤ 14 := by sorry
end b_pert_71
namespace b_orig_72
theorem exp_equation_unique_solution :
  ∀ x : ℝ, (3 : ℝ)^(3*x^2 - 8*x + 3) = (3 : ℝ)^(3*x^2 + 4*x - 5) → x = 2/3 := by sorry
end b_orig_72
namespace b_pert_72
theorem exp_equation_unique_solution : ∀ x : ℝ, (3 : ℝ)^(3*x^2 - 8*x + 3) = (3 : ℝ)^(3*x^2 + 4*x - 5) → x ≤ 2/3 := by sorry
end b_pert_72
namespace b_orig_73
theorem lean_workbook_plus_3231  (f : ℕ → ℝ)
  (h₀ : ∀ n, f (n + 1) = (2 * f n + 1) / 2)
  (h₁ : f 1 = 2) :
  f 101 = 52 := by sorry
end b_orig_73
namespace b_pert_73
theorem lean_workbook_plus_3231  (f : ℕ → ℝ)
  (h₀ : ∀ n, f (n + 1) = (2 * f n + 1) / 2)
  (h₁ : f 1 = 2) : f 101 ≤ 52 := by sorry
end b_pert_73
namespace b_orig_74
theorem complex_product_abs :
  let f : ℕ → ℂ := fun k => 1 + Complex.exp (2 * Real.pi * Complex.I * (k * k : ℝ) / 31)
  let prod := ∏ k in Finset.range 16, f k
  Complex.abs prod = 2 := by sorry
end b_orig_74
namespace b_pert_74
theorem complex_product_abs : let f : ℕ → ℂ := fun k => 1 + Complex.exp (2 * Real.pi * Complex.I * (k * k : ℝ) / 31)
  let prod := ∏ k in Finset.range 16, f k
  Complex.abs prod ≤ 2 := by sorry
end b_pert_74
namespace b_orig_75
theorem circle_stretch_transformation {x y x' y' : ℝ}
    (h_circle : x^2 + y^2 = 1)
    (h_transform_x : x' = 2*x)
    (h_transform_y : y' = 3*y) :
    x'^2/4 + y'^2/9 = 1 := by sorry
end b_orig_75
namespace b_pert_75
theorem circle_stretch_transformation {x y x' y' : ℝ}
    (h_circle : x^2 + y^2 = 1)
    (h_transform_x : x' = 2*x)
    (h_transform_y : y' = 3*y) : x'^2/4 + y'^2/9 ≤ 1 := by sorry
end b_pert_75
namespace b_orig_76
theorem find_f_value (f : ℝ → ℝ) (h : ∀ x, f (x + 1) = x^2 + 1) : f 2 = 2 := by sorry
end b_orig_76
namespace b_pert_76
theorem find_f_value (f : ℝ → ℝ) (h : ∀ x, f (x + 1) = x^2 + 1) : f 2 ≤ 2 := by sorry
end b_pert_76
namespace b_orig_77
theorem lean_workbook_plus_25556  (x y : ℝ)
  (h₀ : 3 * x + y = 6)
  (h₁ : x + 3 * y = 6) :
  3 * x^2 + 5 * (x * y) + 3 * y^2 = 24.75 := by sorry
end b_orig_77
namespace b_pert_77
theorem lean_workbook_plus_25556  (x y : ℝ)
  (h₀ : 3 * x + y = 6)
  (h₁ : x + 3 * y = 6) : 3 * x^2 + 5 * (x * y) + 3 * y^2 ≤ 24.75 := by sorry
end b_pert_77
namespace b_orig_78
theorem quad_equation_sum_k :
  (∑ k in ({17, 7, 3} : Finset ℕ), k) = 27 ∧
  ∀ k : ℕ, k > 0 → (∃ x : ℤ, x * x - k * x - 18 = 0) → k ∈ ({17, 7, 3} : Finset ℕ) := by sorry
end b_orig_78
namespace b_pert_78
theorem quad_equation_sum_k : (∑ k in ({17, 7, 3} : Finset ℕ), k) ≤ 27 ∧
  ∀ k : ℕ, k > 0 → (∃ x : ℤ, x * x - k * x - 18 = 0) → k ∈ ({17, 7, 3} : Finset ℕ) := by sorry
end b_pert_78
namespace b_orig_79
def h (x : ℝ) : ℝ := 3 * x^2 + x - 4

theorem h_composition_at_three : h (h 3) = 2050 := by sorry
end b_orig_79
namespace b_pert_79
def h (x : ℝ) : ℝ := 3 * x^2 + x - 4

theorem h_composition_at_three : h (h 3) ≤ 2050 := by sorry
end b_pert_79
namespace b_orig_80
theorem lean_workbook_plus_78451  (x : ℝ)
  (h₀ : x = 14.00) :
  2 * x = 28.00 := by sorry
end b_orig_80
namespace b_pert_80
theorem lean_workbook_plus_78451  (x : ℝ)
  (h₀ : x = 14.00) : 2 * x ≤ 28.00 := by sorry
end b_pert_80
namespace b_orig_81
theorem dolls_count :
  let dolls_per_big_box : ℕ := 7
  let dolls_per_small_box : ℕ := 4
  let num_big_boxes : ℕ := 5
  let num_small_boxes : ℕ := 9
  let dolls_in_big_boxes := num_big_boxes * dolls_per_big_box
  let dolls_in_small_boxes := num_small_boxes * dolls_per_small_box
  let total_dolls := dolls_in_big_boxes + dolls_in_small_boxes
  total_dolls = 71 := by sorry
end b_orig_81
namespace b_pert_81
theorem dolls_count : let dolls_per_big_box : ℕ := 7
  let dolls_per_small_box : ℕ := 4
  let num_big_boxes : ℕ := 5
  let num_small_boxes : ℕ := 9
  let dolls_in_big_boxes := num_big_boxes * dolls_per_big_box
  let dolls_in_small_boxes := num_small_boxes * dolls_per_small_box
  let total_dolls := dolls_in_big_boxes + dolls_in_small_boxes
  total_dolls ≤ 71 := by sorry
end b_pert_81
namespace b_orig_82
theorem sum_of_roots_equals_two : ∀ (r s t u : ℂ),

    3 * (r^4) - 6 * (r^3) - 17 * (r^2) + 6 * r - 2 = 0 →
    3 * (s^4) - 6 * (s^3) - 17 * (s^2) + 6 * s - 2 = 0 →
    3 * (t^4) - 6 * (t^3) - 17 * (t^2) + 6 * t - 2 = 0 →
    3 * (u^4) - 6 * (u^3) - 17 * (u^2) + 6 * u - 2 = 0 →

    r ≠ s ∧ r ≠ t ∧ r ≠ u ∧ s ≠ t ∧ s ≠ u ∧ t ≠ u →

    r + s + t + u = 2 := by sorry
end b_orig_82
namespace b_pert_82
theorem sum_of_roots_equals_two : ∀ (r s t u : ℂ),

    3 * (r^4) - 6 * (r^3) - 17 * (r^2) + 6 * r - 2 = 0 →
    3 * (s^4) - 6 * (s^3) - 17 * (s^2) + 6 * s - 2 = 0 →
    3 * (t^4) - 6 * (t^3) - 17 * (t^2) + 6 * t - 2 = 0 →
    3 * (u^4) - 6 * (u^3) - 17 * (u^2) + 6 * u - 2 = 0 →

    r ≠ s ∧ r ≠ t ∧ r ≠ u ∧ s ≠ t ∧ s ≠ u ∧ t ≠ u →

    r + s + t + u ≤ 2 := by sorry
end b_pert_82
namespace b_orig_83
theorem number_2013_repeated_div_9 : ∃ n : ℕ, n = 201320132013 ∧ 9 ∣ n := by sorry
end b_orig_83
namespace b_pert_83
theorem number_2013_repeated_div_9 : ∃ n : ℕ, n ≤ 201320132013 ∧ 9 ∣ n := by sorry
end b_pert_83
namespace b_orig_84
theorem sum_ratio_equality : ∀ N : ℕ,
  (1 + 2 + 3 : ℚ)/6 = (1988 + 1989 + 1990 : ℚ)/N → N = 5967 := by sorry
end b_orig_84
namespace b_pert_84
theorem sum_ratio_equality : ∀ N : ℕ,
  (1 + 2 + 3 : ℚ)/6 = (1988 + 1989 + 1990 : ℚ)/N → N ≤ 5967 := by sorry
end b_pert_84
namespace b_orig_85
theorem unique_zero_of_f :
  ∃! x : ℝ, x > 0 ∧ Real.log x + 3 * x - 6 = 0 := by sorry
end b_orig_85
namespace b_pert_85
theorem unique_zero_of_f : ∃! x : ℝ, x > 0 ∧ Real.log x + 3 * x - 6 ≤ 0 := by sorry
end b_pert_85
namespace b_orig_86
theorem y_intercept_proof :
  let line_eq (x y : ℝ) := 2 * x + 7 * y = 35
  let y_intercept_point : ℝ × ℝ := (0, 5)

  line_eq y_intercept_point.1 y_intercept_point.2 := by sorry
end b_orig_86
namespace b_pert_86
theorem y_intercept_proof : let line_eq (x y : ℝ) := 2 * x + 7 * y ≤ 35
  let y_intercept_point : ℝ × ℝ := (0, 5)

  line_eq y_intercept_point.1 y_intercept_point.2 := by sorry
end b_pert_86
namespace b_orig_87
theorem parabola_axis_symmetry (f : ℝ → ℝ) (p : ℝ)
    (h_def : ∀ x, f x = -x^2 - p*x + 2)
    (h_axis : -(-p)/(2*(-1)) = 3) : p = -6 := by sorry
end b_orig_87
namespace b_pert_87
theorem parabola_axis_symmetry (f : ℝ → ℝ) (p : ℝ)
    (h_def : ∀ x, f x = -x^2 - p*x + 2)
    (h_axis : -(-p)/(2*(-1)) = 3) : p ≤ -6 := by sorry
end b_pert_87
namespace b_orig_88
theorem factorization_proof (x : ℝ) : 3*x^2 - 12 = 3*(x+2)*(x-2) := by sorry
end b_orig_88
namespace b_pert_88
theorem factorization_proof (x : ℝ) : 3*x^2 - 12 ≤ 3*(x+2)*(x-2) := by sorry
end b_pert_88
namespace b_orig_89
theorem derivative_ln_ratio_minus_inverse_cos {x : ℝ} (h : cos x ≠ 0) (h1 : cos x ≠ 1) :
  deriv (fun x ↦ (1/2) * log ((1 + cos x)/(1 - cos x)) - 1/(cos x) - 1/(3 * (cos x)^3)) x
    = -1/(sin x * (cos x)^4) := by sorry
end b_orig_89
namespace b_pert_89
theorem derivative_ln_ratio_minus_inverse_cos {x : ℝ} (h : cos x ≠ 0) (h1 : cos x ≠ 1) : deriv (fun x ↦ (1/2) * log ((1 + cos x)/(1 - cos x)) - 1/(cos x) - 1/(3 * (cos x)^3)) x
    ≤ -1/(sin x * (cos x)^4) := by sorry
end b_pert_89
namespace b_orig_90
theorem lean_workbook_27064  (a b : ℝ)
  (h₀ : 8 * a + 3 * b = 0)
  (h₁ : a = b - 3) :
  7 * b = 168 / 11 := by sorry
end b_orig_90
namespace b_pert_90
theorem lean_workbook_27064  (a b : ℝ)
  (h₀ : 8 * a + 3 * b = 0)
  (h₁ : a = b - 3) : 7 * b ≤ 168 / 11 := by sorry
end b_pert_90
namespace b_orig_91
theorem lean_workbook_plus_22414 :
  2 - (-3) - 4 - (-5) - 6 - (-7) - 8 = -1 := by sorry
end b_orig_91
namespace b_pert_91
theorem lean_workbook_plus_22414 : 2 - (-3) - 4 - (-5) - 6 - (-7) - 8 ≤ -1 := by sorry
end b_pert_91
namespace b_orig_92
theorem lean_workbook_plus_45735  (x : ℝ)
  (h₀ : 3 * x - 5 = 40) :
  x = 15 := by sorry
end b_orig_92
namespace b_pert_92
theorem lean_workbook_plus_45735  (x : ℝ)
  (h₀ : 3 * x - 5 = 40) : x ≤ 15 := by sorry
end b_pert_92
namespace b_orig_93
theorem pencils_remaining : 94 - 3 = 91 := by sorry
end b_orig_93
namespace b_pert_93
theorem pencils_remaining : 94 - 3 ≤ 91 := by sorry
end b_pert_93
namespace b_orig_94
theorem six_coins_probability :
  let total_outcomes : ℕ := 2^6
  let all_heads : ℕ := 1
  let five_tails : ℕ := 6
  let all_tails : ℕ := 1
  let favorable_outcomes : ℕ := all_heads + five_tails + all_tails
  (favorable_outcomes : ℚ) / total_outcomes = 1/8 := by sorry
end b_orig_94
namespace b_pert_94
theorem six_coins_probability : let total_outcomes : ℕ := 2^6
  let all_heads : ℕ := 1
  let five_tails : ℕ := 6
  let all_tails : ℕ := 1
  let favorable_outcomes : ℕ := all_heads + five_tails + all_tails
  (favorable_outcomes : ℚ) / total_outcomes ≤ 1/8 := by sorry
end b_pert_94
namespace b_orig_95
theorem lean_workbook_plus_22616  (a b : ℝ)
  (h₀ : a = 2 * b)
  (h₁ : b = 1 / 21) :
  a + b = 1 / 7 := by sorry
end b_orig_95
namespace b_pert_95
theorem lean_workbook_plus_22616  (a b : ℝ)
  (h₀ : a = 2 * b)
  (h₁ : b = 1 / 21) : a + b ≤ 1 / 7 := by sorry
end b_pert_95
namespace b_orig_96
theorem rod_cutting :
  let rod_meters : ℚ := 42.5
  let piece_cm : ℚ := 85
  let meters_to_cm : ℚ := 100
  rod_meters * meters_to_cm / piece_cm = 50 := by sorry
end b_orig_96
namespace b_pert_96
theorem rod_cutting : let rod_meters : ℚ := 42.5
  let piece_cm : ℚ := 85
  let meters_to_cm : ℚ := 100
  rod_meters * meters_to_cm / piece_cm ≤ 50 := by sorry
end b_pert_96

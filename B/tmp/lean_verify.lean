import Mathlib
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace b_orig_0
theorem lean_workbook_plus_43887 (z₁ z₂ : ℂ) (h₁ : ‖z₁‖ = 2 ∧ ‖z₂‖ = 2) (h₂ : z₁ + z₂ = 1 + Real.sqrt 3 * Complex.I) : ‖z₁ - z₂‖ = 2 * Real.sqrt 3 := by sorry
end b_orig_0
namespace b_pert_0
theorem lean_workbook_plus_43887 (z₁ z₂ : ℂ) (h₁ : ‖z₁‖ = 2 ∧ ‖z₂‖ = 2) (h₂ : z₁ + z₂ = 1 + Real.sqrt 3 * Complex.I) : ‖z₁ - z₂‖ = 3 * Real.sqrt 3 := by sorry
end b_pert_0
namespace b_orig_1
theorem lean_workbook_plus_37528 :
  (1 / 2)^(-2:ℤ) + Real.logb 2 (1 / 4) + (-2)^0 = 3 := by sorry
end b_orig_1
namespace b_pert_1
theorem lean_workbook_plus_37528 : (1 / 2)^(-2:ℤ) + Real.logb 2 (1 / 4) + (-2)^0 = 4 := by sorry
end b_pert_1
namespace b_orig_2
theorem basketball_median :
  let sequence := [6, 18, 15, 14, 19, 12, 19, 15, 20]
  let sorted_seq := [6, 12, 14, 15, 15, 18, 19, 19, 20]
  15 = (sorted_seq[4]) := by sorry
end b_orig_2
namespace b_pert_2
theorem basketball_median : let sequence := [6, 18, 15, 14, 19, 12, 19, 15, 20]
  let sorted_seq := [6, 12, 14, 15, 15, 18, 19, 19, 20]
  16 = (sorted_seq[4]) := by sorry
end b_pert_2
namespace b_orig_3
theorem lean_workbook_plus_62092  (x : ℝ)
  (h₀ : x^2 = 1.69)
  (h₁ : 0 < x) :
  x = 1.3 := by sorry
end b_orig_3
namespace b_pert_3
theorem lean_workbook_plus_62092  (x : ℝ)
  (h₀ : x^2 = 1.69)
  (h₁ : 0 < x) : x = 2.3 := by sorry
end b_pert_3
namespace b_orig_4
theorem lean_workbook_plus_15219 (length width area : ℝ) (h₁ : area = 6187.5 / 300) (h₂ : area = length * width) (h₃ : length = 5.5) : width = 3.75 := by sorry
end b_orig_4
namespace b_pert_4
theorem lean_workbook_plus_15219 (length width area : ℝ) (h₁ : area = 6187.5 / 300) (h₂ : area = length * width) (h₃ : length = 5.5) : width = 4.75 := by sorry
end b_pert_4
namespace b_orig_5
theorem sum_of_log2_sequence :
  let a : ℕ → ℕ := fun n => 2^(n-1)
  let S : ℕ → ℕ := fun n => 2^n - 1
  (∀ n : ℕ, n ≥ 1 → S n = 2^n - 1) →
  (∀ n : ℕ, n ≥ 1 → a n = S n - if n = 1 then 0 else S (n-1)) →
  ∑ k in Finset.range 10, (log 2 (a (k+1))) = 45 := by sorry
end b_orig_5
namespace b_pert_5
theorem sum_of_log2_sequence : let a : ℕ → ℕ := fun n => 2^(n-1)
  let S : ℕ → ℕ := fun n => 2^n - 1
  (∀ n : ℕ, n ≥ 1 → S n = 2^n - 1) →
  (∀ n : ℕ, n ≥ 1 → a n = S n - if n = 1 then 0 else S (n-1)) →
  ∑ k in Finset.range 10, (log 2 (a (k+1))) = 46 := by sorry
end b_pert_5
namespace b_orig_6
theorem lean_workbook_plus_32641 (n : ℕ) (a : ℕ → ℕ) (h₁ : a 1 = 3) (h₂ : ∀ n, a (n + 1) - a n = 2) (h₃ : a n = 25) : n = 12 := by sorry
end b_orig_6
namespace b_pert_6
theorem lean_workbook_plus_32641 (n : ℕ) (a : ℕ → ℕ) (h₁ : a 1 = 3) (h₂ : ∀ n, a (n + 1) - a n = 2) (h₃ : a n = 25) : n = 13 := by sorry
end b_pert_6
namespace b_orig_7
theorem sum_factorial_last_digits :
  (7! + ∑ k in Finset.range 13, (7 + 7 * (k + 1))!) % 100 = 40 := by sorry
end b_orig_7
namespace b_pert_7
theorem sum_factorial_last_digits : (7! + ∑ k in Finset.range 13, (7 + 7 * (k + 1))!) % 100 = 41 := by sorry
end b_pert_7
namespace b_orig_8
theorem red_shoes_probability :
  let total_shoes : ℕ := 8
  let red_shoes : ℕ := 4
  let draws : ℕ := 2
  let prob_first : ℚ := red_shoes / total_shoes
  let prob_second : ℚ := (red_shoes - 1) / (total_shoes - 1)
  let final_prob : ℚ := prob_first * prob_second
  final_prob = 3/14 := by sorry
end b_orig_8
namespace b_pert_8
theorem red_shoes_probability : let total_shoes : ℕ := 8
  let red_shoes : ℕ := 4
  let draws : ℕ := 2
  let prob_first : ℚ := red_shoes / total_shoes
  let prob_second : ℚ := (red_shoes - 1) / (total_shoes - 1)
  let final_prob : ℚ := prob_first * prob_second
  final_prob = 4/14 := by sorry
end b_pert_8
namespace b_orig_9
theorem rectangular_frame_dimensions
  (total_wire : ℝ)
  (h_total : total_wire = 240)
  (h_pos : total_wire > 0) :
  let perimeter := total_wire / 4
  let ratio_sum := 3 + 2 + 1
  let length := perimeter * (3 / ratio_sum)
  let width := perimeter * (2 / ratio_sum)
  let height := perimeter * (1 / ratio_sum)
  length = 30 ∧ width = 20 ∧ height = 10 := by sorry
end b_orig_9
namespace b_pert_9
theorem rectangular_frame_dimensions
  (total_wire : ℝ)
  (h_total : total_wire = 240)
  (h_pos : total_wire > 0) : let perimeter := total_wire / 4
  let ratio_sum := 3 + 2 + 1
  let length := perimeter * (3 / ratio_sum)
  let width := perimeter * (2 / ratio_sum)
  let height := perimeter * (1 / ratio_sum)
  length = 30 ∧ width = 20 ∧ height = 11 := by sorry
end b_pert_9
namespace b_orig_10
theorem system_solution
    (a b c d : ℝ)
    (h1 : a + b + c = 3)
    (h2 : a + b + d = -1)
    (h3 : a + c + d = 8)
    (h4 : b + c + d = 0) :
    a * b + c * d = -127/9 := by sorry
end b_orig_10
namespace b_pert_10
theorem system_solution
    (a b c d : ℝ)
    (h1 : a + b + c = 3)
    (h2 : a + b + d = -1)
    (h3 : a + c + d = 8)
    (h4 : b + c + d = 0) : a * b + c * d = -128/9 := by sorry
end b_pert_10
namespace b_orig_11
theorem lean_workbook_plus_35284  (S : Finset ℕ)
  (h₀ : ∀ (n : ℕ), n ∈ S ↔ 100 ≤ n ∧ n ≤ 999 ∧ n % 9 = 0) :
  S.card = 100 := by sorry
end b_orig_11
namespace b_pert_11
theorem lean_workbook_plus_35284  (S : Finset ℕ)
  (h₀ : ∀ (n : ℕ), n ∈ S ↔ 100 ≤ n ∧ n ≤ 999 ∧ n % 9 = 0) : S.card = 101 := by sorry
end b_pert_11
namespace b_orig_12
theorem lean_workbook_plus_40831  (b m : ℕ)
  (h₀ : 0 < b ∧ 0 < m)
  (h₁ : b * m = 28)
  (h₂ : (b - 1) * m = 21) :
  b = 4 := by sorry
end b_orig_12
namespace b_pert_12
theorem lean_workbook_plus_40831  (b m : ℕ)
  (h₀ : 0 < b ∧ 0 < m)
  (h₁ : b * m = 28)
  (h₂ : (b - 1) * m = 21) : b = 5 := by sorry
end b_pert_12
namespace b_orig_13
theorem methane_formation (carbon_moles : ℚ) (hydrogen_moles : ℚ)
    (h1 : carbon_moles = 3)
    (h2 : hydrogen_moles = 6) :
    let methane_moles := min carbon_moles (hydrogen_moles / 2)
    methane_moles = 3 := by sorry
end b_orig_13
namespace b_pert_13
theorem methane_formation (carbon_moles : ℚ) (hydrogen_moles : ℚ)
    (h1 : carbon_moles = 3)
    (h2 : hydrogen_moles = 6) : let methane_moles := min carbon_moles (hydrogen_moles / 2)
    methane_moles = 4 := by sorry
end b_pert_13
namespace b_orig_14
theorem division_reduction_problem {x : ℝ} (hx : x > 0)
    (h_eq : 36 / x = 36 - 24) : x = 3 := by sorry
end b_orig_14
namespace b_pert_14
theorem division_reduction_problem {x : ℝ} (hx : x > 0)
    (h_eq : 36 / x = 36 - 24) : x = 4 := by sorry
end b_pert_14
namespace b_orig_15
theorem tessa_apples
    (initial : ℕ) (target : ℕ) (current : ℕ)
    (h_initial : initial = 4)
    (h_target : target = 10)
    (h_remaining : target - current = 1)
    (h_current : current > initial)
    : current - initial = 5 := by sorry
end b_orig_15
namespace b_pert_15
theorem tessa_apples
    (initial : ℕ) (target : ℕ) (current : ℕ)
    (h_initial : initial = 4)
    (h_target : target = 10)
    (h_remaining : target - current = 1)
    (h_current : current > initial)
    : current - initial = 6 := by sorry
end b_pert_15
namespace b_orig_16
theorem lean_workbook_plus_69016  (z : ℂ)
  (h₀ : z^4 - 6 * z^2 + 8 = 0) :
  z = -2 ∨ z = -Real.sqrt 2 ∨ z = Real.sqrt 2 ∨ z = 2 := by sorry
end b_orig_16
namespace b_pert_16
theorem lean_workbook_plus_69016  (z : ℂ)
  (h₀ : z^4 - 6 * z^2 + 8 = 0) : z = -2 ∨ z = -Real.sqrt 2 ∨ z = Real.sqrt 2 ∨ z = 3 := by sorry
end b_pert_16
namespace b_orig_17
theorem trig_difference_eq_neg_half :
  sin (17 * Real.pi / 180) * cos (47 * Real.pi / 180) -
  sin (73 * Real.pi / 180) * cos (43 * Real.pi / 180) = -1/2 := by sorry
end b_orig_17
namespace b_pert_17
theorem trig_difference_eq_neg_half : sin (17 * Real.pi / 180) * cos (47 * Real.pi / 180) -
  sin (73 * Real.pi / 180) * cos (43 * Real.pi / 180) = -2/2 := by sorry
end b_pert_17
namespace b_orig_18
theorem arithmetic_mean_problem :
  ∀ x : ℚ,
  (20 + 40 + 60) / 3 = (10 + 70 + x) / 3 + 8 →
  x = 16 := by sorry
end b_orig_18
namespace b_pert_18
theorem arithmetic_mean_problem : ∀ x : ℚ,
  (20 + 40 + 60) / 3 = (10 + 70 + x) / 3 + 8 →
  x = 17 := by sorry
end b_pert_18
namespace b_orig_19
theorem lean_workbook_plus_41205 :
  ∃ x y : ℝ, x + y = 4 ∧ 4 * x ^ 2 + y ^ 2 = 36 ∧ 0 < x ∧ 0 < y := by sorry
end b_orig_19
namespace b_pert_19
theorem lean_workbook_plus_41205 : ∃ x y : ℝ, x + y = 4 ∧ 4 * x ^ 2 + y ^ 2 = 37 ∧ 0 < x ∧ 0 < y := by sorry
end b_pert_19
namespace b_orig_20
theorem scroll_age_calculation (scroll₁ : ℕ) (h1 : scroll₁ = 4080) :
  let scroll₂ := scroll₁ + scroll₁ / 2
  let scroll₃ := scroll₂ + scroll₂ / 2
  let scroll₄ := scroll₃ + scroll₃ / 2
  let scroll₅ := scroll₄ + scroll₄ / 2
  scroll₅ = 20655 := by sorry
end b_orig_20
namespace b_pert_20
theorem scroll_age_calculation (scroll₁ : ℕ) (h1 : scroll₁ = 4080) : let scroll₂ := scroll₁ + scroll₁ / 2
  let scroll₃ := scroll₂ + scroll₂ / 2
  let scroll₄ := scroll₃ + scroll₃ / 2
  let scroll₅ := scroll₄ + scroll₄ / 2
  scroll₅ = 20656 := by sorry
end b_pert_20
namespace b_orig_21
theorem cosine_range_theorem :
  Set.range (fun x ↦ cos (2 * x) - 8 * cos x) = Set.Icc (-7) 9 := by sorry
end b_orig_21
namespace b_pert_21
theorem cosine_range_theorem : Set.range (fun x ↦ cos (2 * x) - 8 * cos x) = Set.Icc (-7) 10 := by sorry
end b_pert_21
namespace b_orig_22
theorem lean_workbook_50796 (p k z : ℂ) (h₁ : p = 1 + 3 * Complex.I) (h₂ : k = 3) (h₃ : z = -2 + Complex.I) : p + k * (z - p) = -8 - 3 * Complex.I := by sorry
end b_orig_22
namespace b_pert_22
theorem lean_workbook_50796 (p k z : ℂ) (h₁ : p = 1 + 3 * Complex.I) (h₂ : k = 3) (h₃ : z = -2 + Complex.I) : p + k * (z - p) = -9 - 3 * Complex.I := by sorry
end b_pert_22
namespace b_orig_23
theorem gcd_36_54_81 : Nat.gcd 36 (Nat.gcd 54 81) = 9 := by sorry
end b_orig_23
namespace b_pert_23
theorem gcd_36_54_81 : Nat.gcd 36 (Nat.gcd 54 81) = 10 := by sorry
end b_pert_23
namespace b_orig_24
theorem cos_sixty_degrees : cos (pi / 3) = (1 : ℝ) / 2 := by sorry
end b_orig_24
namespace b_pert_24
theorem cos_sixty_degrees : cos (pi / 3) = (1 : ℝ) / 3 := by sorry
end b_pert_24
namespace b_orig_25
theorem substitution_chain
    (x y z w v : ℕ)
    (h1 : x = y + 6)
    (h2 : y = z + 11)
    (h3 : z = w + 21)
    (h4 : w = v + 30)
    (h5 : v = 90) :
    x = 158 := by sorry
end b_orig_25
namespace b_pert_25
theorem substitution_chain
    (x y z w v : ℕ)
    (h1 : x = y + 6)
    (h2 : y = z + 11)
    (h3 : z = w + 21)
    (h4 : w = v + 30)
    (h5 : v = 90) : x = 159 := by sorry
end b_pert_25
namespace b_orig_26
theorem quadratic_unique_form {f : ℝ → ℝ} (h_quad : ∃ a : ℝ, ∀ x, f x = a * (x - 2)^2 - 1)
    (h_point : f (-1) = 8) : ∀ x, f x = x^2 - 4*x + 3 := by sorry
end b_orig_26
namespace b_pert_26
theorem quadratic_unique_form {f : ℝ → ℝ} (h_quad : ∃ a : ℝ, ∀ x, f x = a * (x - 2)^2 - 1)
    (h_point : f (-1) = 8) : ∀ x, f x = x^2 - 5*x + 3 := by sorry
end b_pert_26
namespace b_orig_27
theorem arithmetic_eval : 1234562 - 12 * 3 * 2 = 1234490 := by sorry
end b_orig_27
namespace b_pert_27
theorem arithmetic_eval : 1234562 - 12 * 3 * 2 = 1234491 := by sorry
end b_pert_27
namespace b_orig_28
theorem lean_workbook_plus_44958 (x : ℝ) : 72 * x^3 - 252 * x^7 = 36 * x^3 * (2 - 7 * x^4) := by sorry
end b_orig_28
namespace b_pert_28
theorem lean_workbook_plus_44958 (x : ℝ) : 72 * x^3 - 252 * x^7 = 37 * x^3 * (2 - 7 * x^4) := by sorry
end b_pert_28
namespace b_orig_29
theorem lean_workbook_19514  (l w h : ℕ)
  (h₀ : l = 7)
  (h₁ : w = 5)
  (h₂ : h = 3)
  (h₃ : 0 < l ∧ 0 < w ∧ 0 < h) :
  (l * w * h) * (1 : ℝ) = 105 := by sorry
end b_orig_29
namespace b_pert_29
theorem lean_workbook_19514  (l w h : ℕ)
  (h₀ : l = 7)
  (h₁ : w = 5)
  (h₂ : h = 3)
  (h₃ : 0 < l ∧ 0 < w ∧ 0 < h) : (l * w * h) * (1 : ℝ) = 106 := by sorry
end b_pert_29
namespace b_orig_30
theorem lean_workbook_plus_44549 (cost_price : ℝ) (selling_price : ℝ) (gain : ℝ) (gain_percent : ℝ) : cost_price = 10 ∧ selling_price = 25 → gain = selling_price - cost_price ∧ gain_percent = (gain / cost_price) * 100 → gain = 15 ∧ gain_percent = 150 := by sorry
end b_orig_30
namespace b_pert_30
theorem lean_workbook_plus_44549 (cost_price : ℝ) (selling_price : ℝ) (gain : ℝ) (gain_percent : ℝ) : cost_price = 10 ∧ selling_price = 25 → gain = selling_price - cost_price ∧ gain_percent = (gain / cost_price) * 100 → gain = 15 ∧ gain_percent = 151 := by sorry
end b_pert_30
namespace b_orig_31
theorem lean_workbook_plus_46072  (x y : ℝ)
  (h₀ : x + y = 18)
  (h₁ : x - y = 8) :
  y = 5 := by sorry
end b_orig_31
namespace b_pert_31
theorem lean_workbook_plus_46072  (x y : ℝ)
  (h₀ : x + y = 18)
  (h₁ : x - y = 8) : y = 6 := by sorry
end b_pert_31
namespace b_orig_32
theorem journey_distance
  (speed : ℝ) (time : ℝ)
  (h_speed : speed = 10)
  (h_time : time = 6) :
  speed * time = 60 := by sorry
end b_orig_32
namespace b_pert_32
theorem journey_distance
  (speed : ℝ) (time : ℝ)
  (h_speed : speed = 10)
  (h_time : time = 6) : speed * time = 61 := by sorry
end b_pert_32
namespace b_orig_33
theorem log_32_4 : logb 32 4 = 2/5 := by sorry
end b_orig_33
namespace b_pert_33
theorem log_32_4 : logb 32 4 = 3/5 := by sorry
end b_pert_33
namespace b_orig_34
theorem shopping_cost_proof
    (initial_money : ℚ)
    (sweater_cost : ℚ)
    (shoes_cost : ℚ)
    (remaining_money : ℚ)
    (h1 : initial_money = 91)
    (h2 : sweater_cost = 24)
    (h3 : shoes_cost = 11)
    (h4 : remaining_money = 50) :
    let tshirt_cost := initial_money - remaining_money - sweater_cost - shoes_cost
    tshirt_cost = 6 := by sorry
end b_orig_34
namespace b_pert_34
theorem shopping_cost_proof
    (initial_money : ℚ)
    (sweater_cost : ℚ)
    (shoes_cost : ℚ)
    (remaining_money : ℚ)
    (h1 : initial_money = 91)
    (h2 : sweater_cost = 24)
    (h3 : shoes_cost = 11)
    (h4 : remaining_money = 50) : let tshirt_cost := initial_money - remaining_money - sweater_cost - shoes_cost
    tshirt_cost = 7 := by sorry
end b_pert_34
namespace b_orig_35
theorem value_of_R :
  let P := 4014/2
  let Q := P/4
  let R := P - Q
  R = 1505.25 := by sorry
end b_orig_35
namespace b_pert_35
theorem value_of_R : let P := 4014/2
  let Q := P/4
  let R := P - Q
  R = 1506.25 := by sorry
end b_pert_35
namespace b_orig_36
theorem log_nine_three : log 9 3 = 1/2 := by sorry
end b_orig_36
namespace b_pert_36
theorem log_nine_three : log 9 3 = 2/2 := by sorry
end b_pert_36
namespace b_orig_37
theorem lean_workbook_plus_62113  (n : ℕ)
  (h₀ : 0 < n)
  (h₁ : ∏ x in (Nat.divisors n), x = 3^30 * 5^40) :
  n = 3^3 * 5^4 := by sorry
end b_orig_37
namespace b_pert_37
theorem lean_workbook_plus_62113  (n : ℕ)
  (h₀ : 0 < n)
  (h₁ : ∏ x in (Nat.divisors n), x = 3^30 * 5^40) : n = 4^3 * 5^4 := by sorry
end b_pert_37
namespace b_orig_38
theorem money_sum :
  let ten_yuan := 10
  let five_yuan := 5
  let twenty_cent := 0.2
  let num_five := 2
  let num_twenty := 3
  ten_yuan + (num_five * five_yuan) + (num_twenty * twenty_cent) = 20.6 := by sorry
end b_orig_38
namespace b_pert_38
theorem money_sum : let ten_yuan := 10
  let five_yuan := 5
  let twenty_cent := 0.2
  let num_five := 2
  let num_twenty := 3
  ten_yuan + (num_five * five_yuan) + (num_twenty * twenty_cent) = 21.6 := by sorry
end b_pert_38
namespace b_orig_39
theorem lean_workbook_plus_23692 :
  (4^800 / 8^400) = 2^400 := by sorry
end b_orig_39
namespace b_pert_39
theorem lean_workbook_plus_23692 : (4^800 / 8^400) = 3^400 := by sorry
end b_pert_39
namespace b_orig_40
theorem range_of_square_reciprocal :
  ∀ y : ℝ, y > 0 → ∃ x : ℝ, x ≠ 2 ∧ 1/((2-x)^2) = y := by sorry
end b_orig_40
namespace b_pert_40
theorem range_of_square_reciprocal : ∀ y : ℝ, y > 1 → ∃ x : ℝ, x ≠ 2 ∧ 1/((2-x)^2) = y := by sorry
end b_pert_40
namespace b_orig_41
theorem lean_workbook_3771 :
  (5 + 9) ^ 2 + (5 ^ 2 + 9 ^ 2) = 302 := by sorry
end b_orig_41
namespace b_pert_41
theorem lean_workbook_3771 : (5 + 9) ^ 2 + (5 ^ 2 + 9 ^ 2) = 303 := by sorry
end b_pert_41
namespace b_orig_42
theorem coeff_binomial_expansion :
    let a : ℝ := 2
    let binomial_exp := (1 - a/x)^5
    let coeff := (Nat.choose 5 3) * (-a)^3
    coeff = -80 := by sorry
end b_orig_42
namespace b_pert_42
theorem coeff_binomial_expansion : let a : ℝ := 2
    let binomial_exp := (1 - a/x)^5
    let coeff := (Nat.choose 5 3) * (-a)^3
    coeff = -81 := by sorry
end b_pert_42
namespace b_orig_43
theorem lean_workbook_plus_50940 (a b c d : ℤ) (ha : a = 10430) (hb : b = 3970) (hc : c = 2114) (hd : d = 386) : (a + b) = 14400 ∧ (a + c) = 12544 ∧ (a + d) = 10816 ∧ (b + c) = 6084 ∧ (b + d) = 4356 ∧ (c + d) = 2500 ∧ (a + b + c + d) = 16900 := by sorry
end b_orig_43
namespace b_pert_43
theorem lean_workbook_plus_50940 (a b c d : ℤ) (ha : a = 10430) (hb : b = 3970) (hc : c = 2114) (hd : d = 386) : (a + b) = 14400 ∧ (a + c) = 12544 ∧ (a + d) = 10816 ∧ (b + c) = 6084 ∧ (b + d) = 4356 ∧ (c + d) = 2500 ∧ (a + b + c + d) = 16901 := by sorry
end b_pert_43
namespace b_orig_44
theorem website_visits
    (earnings_per_visit : ℚ)
    (daily_earnings : ℚ)
    (h_epv : earnings_per_visit = 1/100)
    (h_de : daily_earnings = 10)
    : (daily_earnings / earnings_per_visit) * 30 = 30000 := by sorry
end b_orig_44
namespace b_pert_44
theorem website_visits
    (earnings_per_visit : ℚ)
    (daily_earnings : ℚ)
    (h_epv : earnings_per_visit = 1/100)
    (h_de : daily_earnings = 10)
    : (daily_earnings / earnings_per_visit) * 30 = 30001 := by sorry
end b_pert_44
namespace b_orig_45
theorem one_fourth_sixth_equals_half_eighth (S : ℚ) (T : ℚ)
    (h₁ : S = 64)
    (h₂ : (1/4 : ℚ) * (1/6 : ℚ) * T = (1/2 : ℚ) * (1/8 : ℚ) * S) :
    T = 96 := by sorry
end b_orig_45
namespace b_pert_45
theorem one_fourth_sixth_equals_half_eighth (S : ℚ) (T : ℚ)
    (h₁ : S = 64)
    (h₂ : (1/4 : ℚ) * (1/6 : ℚ) * T = (1/2 : ℚ) * (1/8 : ℚ) * S) : T = 97 := by sorry
end b_pert_45
namespace b_orig_46
theorem cubic_feet_to_yards :

  (1 : ℚ) * 27 = 3^3 →

  162 / 27 = 6 := by sorry
end b_orig_46
namespace b_pert_46
theorem cubic_feet_to_yards : (1 : ℚ) * 27 = 3^3 →

  162 / 27 = 7 := by sorry
end b_pert_46
namespace b_orig_47
theorem lean_workbook_plus_11078  (x y z : ℝ)
  (h₀ : 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z)
  (h₁ : Real.sqrt (x^3 - y) = z - 1)
  (h₂ : Real.sqrt (y^3 - z) = x - 1)
  (h₃ : Real.sqrt (z^3 - x) = y - 1) :
  x = 1 ∧ y = 1 ∧ z = 1 := by sorry
end b_orig_47
namespace b_pert_47
theorem lean_workbook_plus_11078  (x y z : ℝ)
  (h₀ : 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z)
  (h₁ : Real.sqrt (x^3 - y) = z - 1)
  (h₂ : Real.sqrt (y^3 - z) = x - 1)
  (h₃ : Real.sqrt (z^3 - x) = y - 1) : x = 1 ∧ y = 1 ∧ z = 2 := by sorry
end b_pert_47
namespace b_orig_48
theorem paving_rate_calculation
    (length : ℝ) (width : ℝ) (total_cost : ℝ)
    (h_length : length = 5.5)
    (h_width : width = 3.75)
    (h_total_cost : total_cost = 16500) :
    total_cost / (length * width) = 800 := by sorry
end b_orig_48
namespace b_pert_48
theorem paving_rate_calculation
    (length : ℝ) (width : ℝ) (total_cost : ℝ)
    (h_length : length = 5.5)
    (h_width : width = 3.75)
    (h_total_cost : total_cost = 16500) : total_cost / (length * width) = 801 := by sorry
end b_pert_48
namespace b_orig_49
theorem fifth_term_expansion_sum_series
    (x : ℝ)
    (hx : x > 0)
    (h_fifth : 15/x = 15/2) :
    (∑' n : ℕ, (1/x)^(n + 1)) = 1 := by sorry
end b_orig_49
namespace b_pert_49
theorem fifth_term_expansion_sum_series
    (x : ℝ)
    (hx : x > 0)
    (h_fifth : 15/x = 15/2) : (∑' n : ℕ, (1/x)^(n + 1)) = 2 := by sorry
end b_pert_49
namespace b_orig_50
theorem lean_workbook_41045  (x : ℝ)
  (h₀ : 0.75 / x = 5 / 6) :
  x = 0.9 := by sorry
end b_orig_50
namespace b_pert_50
theorem lean_workbook_41045  (x : ℝ)
  (h₀ : 0.75 / x = 5 / 6) : x = 1.9 := by sorry
end b_pert_50
namespace b_orig_51
theorem lean_workbook_plus_55908 :
  4 * 6 * 8 + 18 / 3^2 = 194 := by sorry
end b_orig_51
namespace b_pert_51
theorem lean_workbook_plus_55908 : 4 * 6 * 8 + 18 / 3^2 = 195 := by sorry
end b_pert_51
namespace b_orig_52
theorem gcd_90_252 : Nat.gcd 90 252 = 18 := by sorry
end b_orig_52
namespace b_pert_52
theorem gcd_90_252 : Nat.gcd 90 252 = 19 := by sorry
end b_pert_52
namespace b_orig_53
theorem quadratic_symmetric_derivative (f : ℝ → ℝ)
    (h_quad : ∃ a b c : ℝ, ∀ x, f x = a*x^2 + b*x + c)
    (h_sym : ∀ x, f (2 - x) = f x)
    (h_deriv : deriv f 0 = -2)
    : deriv f 2 = 2 := by sorry
end b_orig_53
namespace b_pert_53
theorem quadratic_symmetric_derivative (f : ℝ → ℝ)
    (h_quad : ∃ a b c : ℝ, ∀ x, f x = a*x^2 + b*x + c)
    (h_sym : ∀ x, f (2 - x) = f x)
    (h_deriv : deriv f 0 = -2)
    : deriv f 2 = 3 := by sorry
end b_pert_53
namespace b_orig_54
theorem lean_workbook_plus_22578  (f : ℤ → ℤ)
  (F : ℤ → ℤ → ℤ)
  (h₀ : ∀ a, f a = a^2 - 2)
  (h₁ : ∀ a b, F a b = b^3 - a) :
  F 2 (f 3) = 341 := by sorry
end b_orig_54
namespace b_pert_54
theorem lean_workbook_plus_22578  (f : ℤ → ℤ)
  (F : ℤ → ℤ → ℤ)
  (h₀ : ∀ a, f a = a^2 - 2)
  (h₁ : ∀ a b, F a b = b^3 - a) : F 2 (f 3) = 342 := by sorry
end b_pert_54
namespace b_orig_55
theorem lean_workbook_25731  (a b c : ℝ)
  (h₀ : a ≠ 0 ∧ b ≠ 0 ∧ c ≠ 0)
  (h₁ : a^4 + b^2 * c^2 = 16 * a)
  (h₂ : b^4 + c^2 * a^2 = 16 * b)
  (h₃ : c^4 + a^2 * b^2 = 16 * c) :
  a = 2 ∧ b = 2 ∧ c = 2 := by sorry
end b_orig_55
namespace b_pert_55
theorem lean_workbook_25731  (a b c : ℝ)
  (h₀ : a ≠ 0 ∧ b ≠ 0 ∧ c ≠ 0)
  (h₁ : a^4 + b^2 * c^2 = 16 * a)
  (h₂ : b^4 + c^2 * a^2 = 16 * b)
  (h₃ : c^4 + a^2 * b^2 = 16 * c) : a = 2 ∧ b = 2 ∧ c = 3 := by sorry
end b_pert_55
namespace b_orig_56
theorem lean_workbook_plus_48460 (A : ℕ) (h : A + 19 = 47) : A = 28 := by sorry
end b_orig_56
namespace b_pert_56
theorem lean_workbook_plus_48460 (A : ℕ) (h : A + 19 = 47) : A = 29 := by sorry
end b_pert_56
namespace b_orig_57
theorem sin_neg_31pi_div_6 : sin (-31 * Real.pi / 6) = 1/2 := by sorry
end b_orig_57
namespace b_pert_57
theorem sin_neg_31pi_div_6 : sin (-31 * Real.pi / 6) = 2/2 := by sorry
end b_pert_57
namespace b_orig_58
theorem circle_equation_proof : let A : ℝ × ℝ := (1, 0)
                               let B : ℝ × ℝ := (0, Real.sqrt 3)
                               let C : ℝ × ℝ := (2, Real.sqrt 3)
                               let circle_eq (p : ℝ × ℝ) := p.1^2 + p.2^2 - 2*p.1 - (4*Real.sqrt 3/3)*p.2 + 1
                               ∀ p : ℝ × ℝ, p = A ∨ p = B ∨ p = C → circle_eq p = 0 := by sorry
end b_orig_58
namespace b_pert_58
theorem circle_equation_proof : let A : ℝ × ℝ := (1, 0)
                               let B : ℝ × ℝ := (0, Real.sqrt 3)
                               let C : ℝ × ℝ := (2, Real.sqrt 3)
                               let circle_eq (p : ℝ × ℝ) := p.1^2 + p.2^2 - 2*p.1 - (4*Real.sqrt 3/3)*p.2 + 1
                               ∀ p : ℝ × ℝ, p = A ∨ p = B ∨ p = C → circle_eq p = 1 := by sorry
end b_pert_58
namespace b_orig_59
theorem lean_workbook_plus_1144  (x y : ℕ)
  (h₀ : x = 7 * y + 3)
  (h₁ : 2 * x = 6 * (3 * y) + 2) :
  11 * y - x = 1 := by sorry
end b_orig_59
namespace b_pert_59
theorem lean_workbook_plus_1144  (x y : ℕ)
  (h₀ : x = 7 * y + 3)
  (h₁ : 2 * x = 6 * (3 * y) + 2) : 11 * y - x = 2 := by sorry
end b_pert_59
namespace b_orig_60
theorem intersecting_lines_area :
  let line1 := (fun x : ℝ => x)
  let line2 := (fun _ : ℝ => -8)
  let intersection_point := (-8, -8)
  let x_intercepts := (-8, 0)
  let y_intercepts := (0, -8)
  let base := |x_intercepts.1 - x_intercepts.2|
  let height := |y_intercepts.1 - y_intercepts.2|
  (1/2 : ℝ) * base * height = 32 := by sorry
end b_orig_60
namespace b_pert_60
theorem intersecting_lines_area : let line1 := (fun x : ℝ => x)
  let line2 := (fun _ : ℝ => -8)
  let intersection_point := (-8, -8)
  let x_intercepts := (-8, 0)
  let y_intercepts := (0, -8)
  let base := |x_intercepts.1 - x_intercepts.2|
  let height := |y_intercepts.1 - y_intercepts.2|
  (1/2 : ℝ) * base * height = 33 := by sorry
end b_pert_60
namespace b_orig_61
theorem lean_workbook_plus_76964  (m : ℕ)
  (h₀ : 0 < m)
  (h₁ : m ≤ 9)
  (h₂ : 13 * 6^5 + 3 * 6^4 + m * 6^3 + 5 * 6^2 + 0 * 6^1 + 2 * 6^0 = 12710) :
  m = 4 := by sorry
end b_orig_61
namespace b_pert_61
theorem lean_workbook_plus_76964  (m : ℕ)
  (h₀ : 0 < m)
  (h₁ : m ≤ 9)
  (h₂ : 13 * 6^5 + 3 * 6^4 + m * 6^3 + 5 * 6^2 + 0 * 6^1 + 2 * 6^0 = 12710) : m = 5 := by sorry
end b_pert_61
namespace b_orig_62
theorem line_equation_through_point_with_slope :
  let point : ℝ × ℝ := (Real.sqrt 3, 1)
  let slope : ℝ := Real.sqrt 3
  let line_eq (x y : ℝ) := Real.sqrt 3 * x - y - 2
  ∀ x y : ℝ, (y - point.2 = slope * (x - point.1)) ↔ line_eq x y = 0 := by sorry
end b_orig_62
namespace b_pert_62
theorem line_equation_through_point_with_slope : let point : ℝ × ℝ := (Real.sqrt 3, 1)
  let slope : ℝ := Real.sqrt 3
  let line_eq (x y : ℝ) := Real.sqrt 3 * x - y - 2
  ∀ x y : ℝ, (y - point.2 = slope * (x - point.1)) ↔ line_eq x y = 1 := by sorry
end b_pert_62
namespace b_orig_63
theorem line_intersection_y_axis :
  let p₁ : ℝ × ℝ := (3, 20)
  let p₂ : ℝ × ℝ := (-9, -6)
  let m : ℝ := (20 - (-6))/(3 - (-9))
  let b : ℝ := 20 - m * 3
  b = 27/2 := by sorry
end b_orig_63
namespace b_pert_63
theorem line_intersection_y_axis : let p₁ : ℝ × ℝ := (3, 20)
  let p₂ : ℝ × ℝ := (-9, -6)
  let m : ℝ := (20 - (-6))/(3 - (-9))
  let b : ℝ := 20 - m * 3
  b = 28/2 := by sorry
end b_pert_63
namespace b_orig_64
def consecutiveSum (a b : ℕ) : ℕ := ((b - a + 1) * (a + b)) / 2

def firstNumber (n : ℕ) : ℕ := 1 + (n - 1) * n / 2

theorem sequence_21st_term : consecutiveSum (firstNumber 21) (firstNumber 21 + 20) = 4641 := by sorry
end b_orig_64
namespace b_pert_64
theorem sequence_21st_term : consecutiveSum (firstNumber 21) (firstNumber 21 + 20) = 4642 := by sorry
end b_pert_64
namespace b_orig_65
theorem parallel_vectors_y_value (y : ℝ) :
  let a : ℝ × ℝ := (1, 2)
  let b : ℝ × ℝ := (-2, y)
  (a.1 * b.2 = a.2 * b.1) → y = -4 := by sorry
end b_orig_65
namespace b_pert_65
theorem parallel_vectors_y_value (y : ℝ) : let a : ℝ × ℝ := (1, 2)
  let b : ℝ × ℝ := (-2, y)
  (a.1 * b.2 = a.2 * b.1) → y = -5 := by sorry
end b_pert_65
namespace b_orig_66
theorem lean_workbook_plus_55754  (x : ℝ)
  (h₀ : 4 * x = x + 60) :
  3 * x = 60 := by sorry
end b_orig_66
namespace b_pert_66
theorem lean_workbook_plus_55754  (x : ℝ)
  (h₀ : 4 * x = x + 60) : 3 * x = 61 := by sorry
end b_pert_66
namespace b_orig_67
theorem sum_cubes_special_case (a b c : ℝ)
    (h1 : a + b + c = 0)
    (h2 : a * b + a * c + b * c = 1)
    (h3 : a * b * c = -2) :
    a^3 + b^3 + c^3 = -6 := by sorry
end b_orig_67
namespace b_pert_67
theorem sum_cubes_special_case (a b c : ℝ)
    (h1 : a + b + c = 0)
    (h2 : a * b + a * c + b * c = 1)
    (h3 : a * b * c = -2) : a^3 + b^3 + c^3 = -7 := by sorry
end b_pert_67
namespace b_orig_68
theorem f_symmetric_property (t : ℝ) (h : 3 * t + Real.sin t + 1 = 2) :
  3 * (-t) + Real.sin (-t) + 1 = 0 := by sorry
end b_orig_68
namespace b_pert_68
theorem f_symmetric_property (t : ℝ) (h : 3 * t + Real.sin t + 1 = 2) : 3 * (-t) + Real.sin (-t) + 1 = 1 := by sorry
end b_pert_68
namespace b_orig_69
def delta (a b : ℝ) : ℝ := a^2 - 2*b

theorem delta_computation : delta (3^(delta 4 10)) (4^(delta 2 3)) = -819.125/6561 := by sorry
end b_orig_69
namespace b_pert_69
theorem delta_computation : delta (3^(delta 4 10)) (4^(delta 2 3)) = -820.125/6561 := by sorry
end b_pert_69
namespace b_orig_70
theorem lean_workbook_21733  (y : ℝ)
  (h₀ : 0 < y)
  (h₁ : Real.logb 3 ((5 * y + 15) / (7 * y - 5)) + Real.logb 3 ((7 * y - 5) / (2 * y - 3)) = 3) :
  y = 96 / 49 := by sorry
end b_orig_70
namespace b_pert_70
theorem lean_workbook_21733  (y : ℝ)
  (h₀ : 0 < y)
  (h₁ : Real.logb 3 ((5 * y + 15) / (7 * y - 5)) + Real.logb 3 ((7 * y - 5) / (2 * y - 3)) = 3) : y = 97 / 49 := by sorry
end b_pert_70
namespace b_orig_71
theorem lean_workbook_plus_66346 :
  (Nat.choose 5 2) * 3 = 30 := by sorry
end b_orig_71
namespace b_pert_71
theorem lean_workbook_plus_66346 : (Nat.choose 5 2) * 3 = 31 := by sorry
end b_pert_71
namespace b_orig_72
theorem bracket_difference (a b c : ℝ) : (a - (b - c)) - ((a - b) - c) = 2 * c := by sorry
end b_orig_72
namespace b_pert_72
theorem bracket_difference (a b c : ℝ) : (a - (b - c)) - ((a - b) - c) = 3 * c := by sorry
end b_pert_72
namespace b_orig_73
theorem four_times_thirtytwo_eq_eight {x y : ℝ} (h : 2*x + 5*y = 3) :
  (4:ℝ)^x * (32:ℝ)^y = 8 := by sorry
end b_orig_73
namespace b_pert_73
theorem four_times_thirtytwo_eq_eight {x y : ℝ} (h : 2*x + 5*y = 3) : (4:ℝ)^x * (32:ℝ)^y = 9 := by sorry
end b_pert_73
namespace b_orig_74
theorem lean_workbook_plus_28914 (f : ℕ → ℕ) : (Nat.choose 4 2 - Nat.choose 4 3) = 2 := by sorry
end b_orig_74
namespace b_pert_74
theorem lean_workbook_plus_28914 (f : ℕ → ℕ) : (Nat.choose 4 2 - Nat.choose 4 3) = 3 := by sorry
end b_pert_74
namespace b_orig_75
theorem lean_workbook_plus_56590  (x₁ x₂ x₃ x₄ x₅ x₆ : ℂ)
  (f g : ℂ → ℂ)
  (h₀ : ∀ x, f x = x^6 + x^3 + 1)
  (h₁ : ∀ x, g x = x^2 - 3)
  (h₂ : f x₁ = 0 ∧ f x₂ = 0 ∧ f x₃ = 0 ∧ f x₄ = 0 ∧ f x₅ = 0 ∧ f x₆ = 0)
  : g x₁ * g x₂ * g x₃ * g x₄ * g x₅ * g x₆ = 757 := by sorry
end b_orig_75
namespace b_pert_75
theorem lean_workbook_plus_56590  (x₁ x₂ x₃ x₄ x₅ x₆ : ℂ)
  (f g : ℂ → ℂ)
  (h₀ : ∀ x, f x = x^6 + x^3 + 1)
  (h₁ : ∀ x, g x = x^2 - 3)
  (h₂ : f x₁ = 0 ∧ f x₂ = 0 ∧ f x₃ = 0 ∧ f x₄ = 0 ∧ f x₅ = 0 ∧ f x₆ = 0)
  : g x₁ * g x₂ * g x₃ * g x₄ * g x₅ * g x₆ = 758 := by sorry
end b_pert_75
namespace b_orig_76
theorem money_remaining : 20 - 8 - 3 = 9 := by sorry
end b_orig_76
namespace b_pert_76
theorem money_remaining : 20 - 8 - 3 = 10 := by sorry
end b_pert_76
namespace b_orig_77
theorem lean_workbook_plus_62501 (n : ℕ) : (n = 6) ↔ (-2 : ℤ)^n + (-2 : ℤ)^(n-1) * n = -128 := by sorry
end b_orig_77
namespace b_pert_77
theorem lean_workbook_plus_62501 (n : ℕ) : (n = 6) ↔ (-2 : ℤ)^n + (-2 : ℤ)^(n-1) * n = -129 := by sorry
end b_pert_77
namespace b_orig_78
theorem lean_workbook_41707  (p i r t a : ℝ)
  (h₀ : 0 < r ∧ 0 < t ∧ 0 < a)
  (h₁ : r = 5 / 100)
  (h₂ : t = 2 + 2 / 5)
  (h₃ : a = 896)
  (h₄ : a = p + p * r * t) :
  p = 800 := by sorry
end b_orig_78
namespace b_pert_78
theorem lean_workbook_41707  (p i r t a : ℝ)
  (h₀ : 0 < r ∧ 0 < t ∧ 0 < a)
  (h₁ : r = 5 / 100)
  (h₂ : t = 2 + 2 / 5)
  (h₃ : a = 896)
  (h₄ : a = p + p * r * t) : p = 801 := by sorry
end b_pert_78
namespace b_orig_79
theorem cube_sum_product (a b : ℝ) (h1 : a + b = 8) (h2 : a^3 + b^3 = 152) : a * b = 15 := by sorry
end b_orig_79
namespace b_pert_79
theorem cube_sum_product (a b : ℝ) (h1 : a + b = 8) (h2 : a^3 + b^3 = 152) : a * b = 16 := by sorry
end b_pert_79
namespace b_orig_80
theorem interest_rate_compound_frequency
    (nominal_rate : ℝ) (effective_rate : ℝ) (n : ℝ)
    (h_nom : nominal_rate = 0.08)
    (h_eff : effective_rate = 0.0816)
    (h_eq : (1 + nominal_rate/n)^n = 1 + effective_rate) :
    n = 2 := by sorry
end b_orig_80
namespace b_pert_80
theorem interest_rate_compound_frequency
    (nominal_rate : ℝ) (effective_rate : ℝ) (n : ℝ)
    (h_nom : nominal_rate = 0.08)
    (h_eff : effective_rate = 0.0816)
    (h_eq : (1 + nominal_rate/n)^n = 1 + effective_rate) : n = 3 := by sorry
end b_pert_80
namespace b_orig_81
theorem points_difference (zachPoints benPoints : ℕ)
    (h1 : zachPoints = 42)
    (h2 : benPoints = 21) :
    zachPoints - benPoints = 21 := by sorry
end b_orig_81
namespace b_pert_81
theorem points_difference (zachPoints benPoints : ℕ)
    (h1 : zachPoints = 42)
    (h2 : benPoints = 21) : zachPoints - benPoints = 22 := by sorry
end b_pert_81
namespace b_orig_82
theorem lean_workbook_57076 :
  5 * 7 + 9 * 4 - 36 / 3 = 59 := by sorry
end b_orig_82
namespace b_pert_82
theorem lean_workbook_57076 : 5 * 7 + 9 * 4 - 36 / 3 = 60 := by sorry
end b_pert_82
namespace b_orig_83
theorem lean_workbook_plus_69953 :
  (Nat.digits 10 ((10^2008 - 2008))).sum = 18063 := by sorry
end b_orig_83
namespace b_pert_83
theorem lean_workbook_plus_69953 : (Nat.digits 10 ((10^2008 - 2008))).sum = 18064 := by sorry
end b_pert_83
namespace b_orig_84
theorem lean_workbook_plus_2625  (x : ℤ)
  (h₀ : 3 * x = 33)
  (h₁ : 26 - x = 15) :
  3 * x - (26 - x) = 18 := by sorry
end b_orig_84
namespace b_pert_84
theorem lean_workbook_plus_2625  (x : ℤ)
  (h₀ : 3 * x = 33)
  (h₁ : 26 - x = 15) : 3 * x - (26 - x) = 19 := by sorry
end b_pert_84
namespace b_orig_85
theorem lean_workbook_42564  (m n : ℕ)
  (h₀ : 0 < m ∧ 0 < n)
  (h₁ : m^2 + n^2 = 3789)
  (h₂ : Nat.gcd m n + Nat.lcm m n = 633) :
  m + n = 87 := by sorry
end b_orig_85
namespace b_pert_85
theorem lean_workbook_42564  (m n : ℕ)
  (h₀ : 0 < m ∧ 0 < n)
  (h₁ : m^2 + n^2 = 3789)
  (h₂ : Nat.gcd m n + Nat.lcm m n = 633) : m + n = 88 := by sorry
end b_pert_85
namespace b_orig_86
theorem lean_workbook_plus_26151  (d : ℝ)
  (h₀ : 0 < d)
  (h₁ : 0.75 * (74 * d + 300) = 558) :
  d = 6 := by sorry
end b_orig_86
namespace b_pert_86
theorem lean_workbook_plus_26151  (d : ℝ)
  (h₀ : 0 < d)
  (h₁ : 0.75 * (74 * d + 300) = 558) : d = 7 := by sorry
end b_pert_86
namespace b_orig_87
theorem lean_workbook_21200  (h₀ : 3 * 9.40 = 28.20) :
  5 * 9.40 = 47.00 := by sorry
end b_orig_87
namespace b_pert_87
theorem lean_workbook_21200  (h₀ : 3 * 9.40 = 28.20) : 5 * 9.40 = 48.00 := by sorry
end b_pert_87
namespace b_orig_88
theorem herbs_garden_count
    (basil : ℕ)
    (oregano : ℕ)
    (h1 : basil = 5)
    (h2 : oregano = 2 * basil + 2)
    : basil + oregano = 17 := by sorry
end b_orig_88
namespace b_pert_88
theorem herbs_garden_count
    (basil : ℕ)
    (oregano : ℕ)
    (h1 : basil = 5)
    (h2 : oregano = 2 * basil + 2)
    : basil + oregano = 18 := by sorry
end b_pert_88
namespace b_orig_89
theorem complex_power_six : (1 + 2 * I : ℂ)^6 = 117 + 44 * I := by sorry
end b_orig_89
namespace b_pert_89
theorem complex_power_six : (1 + 2 * I : ℂ)^6 = 118 + 44 * I := by sorry
end b_pert_89
namespace b_orig_90
theorem todd_gum_count : 38 + 16 = 54 := by sorry
end b_orig_90
namespace b_pert_90
theorem todd_gum_count : 38 + 16 = 55 := by sorry
end b_pert_90
namespace b_orig_91
theorem lean_workbook_plus_32552  (x : ℕ)
  (h₀ : x - 6 = 5) :
  x = 11 := by sorry
end b_orig_91
namespace b_pert_91
theorem lean_workbook_plus_32552  (x : ℕ)
  (h₀ : x - 6 = 5) : x = 12 := by sorry
end b_pert_91
namespace b_orig_92
theorem lean_workbook_25468  (x y : ℝ)
  (h₀ : 0 < x ∧ 0 < y)
  (h₁ : x + y = 770)
  (h₂ : x = 1.2 * y) :
  y = 350 := by sorry
end b_orig_92
namespace b_pert_92
theorem lean_workbook_25468  (x y : ℝ)
  (h₀ : 0 < x ∧ 0 < y)
  (h₁ : x + y = 770)
  (h₂ : x = 1.2 * y) : y = 351 := by sorry
end b_pert_92
namespace b_orig_93
theorem janet_snowball_percentage :
  let janet_snowballs : ℕ := 50
  let brother_snowballs : ℕ := 150
  let total_snowballs := janet_snowballs + brother_snowballs
  (janet_snowballs : ℚ) / total_snowballs = 1/4 := by sorry
end b_orig_93
namespace b_pert_93
theorem janet_snowball_percentage : let janet_snowballs : ℕ := 50
  let brother_snowballs : ℕ := 150
  let total_snowballs := janet_snowballs + brother_snowballs
  (janet_snowballs : ℚ) / total_snowballs = 2/4 := by sorry
end b_pert_93
namespace b_orig_94
theorem lean_workbook_plus_49049 :
  ∑ k in Finset.range 51, ((-1:ℤ)^(k) * (Nat.choose 50 k)) = 0 := by sorry
end b_orig_94
namespace b_pert_94
theorem lean_workbook_plus_49049 : ∑ k in Finset.range 51, ((-1:ℤ)^(k) * (Nat.choose 50 k)) = 1 := by sorry
end b_pert_94
namespace b_orig_95
theorem marbles_problem (remaining : ℕ) (lost : ℕ)
    (h1 : remaining = 23)
    (h2 : lost = 15) :
    remaining + lost = 38 := by sorry
end b_orig_95
namespace b_pert_95
theorem marbles_problem (remaining : ℕ) (lost : ℕ)
    (h1 : remaining = 23)
    (h2 : lost = 15) : remaining + lost = 39 := by sorry
end b_pert_95
namespace b_orig_96
theorem sqrt_equation_unique_solution :
    ∀ z : ℝ, (Real.sqrt (9 + 3 * z) = 12) ↔ z = 45 := by sorry
end b_orig_96
namespace b_pert_96
theorem sqrt_equation_unique_solution : ∀ z : ℝ, (Real.sqrt (9 + 3 * z) = 12) ↔ z = 46 := by sorry
end b_pert_96
namespace b_orig_97
theorem lean_workbook_2346  (S : Set ℝ)
  (h₀ : ∀ x, x ∈ S ↔ 2 * x^2 - 3 * x - 2 ≥ 0) :
  S = Set.Iic (-1 / 2) ∪ Set.Ici 2 := by sorry
end b_orig_97
namespace b_pert_97
theorem lean_workbook_2346  (S : Set ℝ)
  (h₀ : ∀ x, x ∈ S ↔ 2 * x^2 - 3 * x - 2 ≥ 0) : S = Set.Iic (-1 / 2) ∪ Set.Ici 3 := by sorry
end b_pert_97
namespace b_orig_98
theorem lean_workbook_plus_41999  (f : ℕ → ℕ)
  (h₀ : ∀ n, n < 5 → f n = n^2 + 4 * n + 3)
  (h₁ : ∀ n, 5 ≤ n → f n = 2 * n + 1) :
  f (f (f 3)) = 99 := by sorry
end b_orig_98
namespace b_pert_98
theorem lean_workbook_plus_41999  (f : ℕ → ℕ)
  (h₀ : ∀ n, n < 5 → f n = n^2 + 4 * n + 3)
  (h₁ : ∀ n, 5 ≤ n → f n = 2 * n + 1) : f (f (f 3)) = 100 := by sorry
end b_pert_98
namespace b_orig_99
theorem sin_div_plus_three_max_min_sum :
  let f := fun (x : ℝ) ↦ (sin x)/(sin x + 3)
  (⨆ x, f x) + (⨅ x, f x) = -1/4 := by sorry
end b_orig_99
namespace b_pert_99
theorem sin_div_plus_three_max_min_sum : let f := fun (x : ℝ) ↦ (sin x)/(sin x + 3)
  (⨆ x, f x) + (⨅ x, f x) = -2/4 := by sorry
end b_pert_99
namespace b_orig_100
theorem lean_workbook_plus_10727  (a b : ℝ)
  (h₀ : a = Real.sqrt 23)
  (h₁ : b = 1) :
  (a - b) * (a + b) = 22 := by sorry
end b_orig_100
namespace b_pert_100
theorem lean_workbook_plus_10727  (a b : ℝ)
  (h₀ : a = Real.sqrt 23)
  (h₁ : b = 1) : (a - b) * (a + b) = 23 := by sorry
end b_pert_100
namespace b_orig_101
theorem running_time_average :
  let mile1 : ℚ := 6
  let mile2 : ℚ := 5
  let mile3 : ℚ := 5
  let mile4 : ℚ := 4
  let total_miles : ℚ := 4
  (mile1 + mile2 + mile3 + mile4) / total_miles = 5 := by sorry
end b_orig_101
namespace b_pert_101
theorem running_time_average : let mile1 : ℚ := 6
  let mile2 : ℚ := 5
  let mile3 : ℚ := 5
  let mile4 : ℚ := 4
  let total_miles : ℚ := 4
  (mile1 + mile2 + mile3 + mile4) / total_miles = 6 := by sorry
end b_pert_101
namespace b_orig_102
theorem quotient_product_problem (a b : ℝ) (ha : 0 < a) (hb : 0 < b)
    (h_quot : b/a = 7/3) (h_prod : a * b = 441) :
    b = 7 * Real.sqrt 21 := by sorry
end b_orig_102
namespace b_pert_102
theorem quotient_product_problem (a b : ℝ) (ha : 0 < a) (hb : 0 < b)
    (h_quot : b/a = 7/3) (h_prod : a * b = 441) : b = 8 * Real.sqrt 21 := by sorry
end b_pert_102
namespace b_orig_103
theorem floor_difference : ⌊(7.3 : ℝ)^2⌋ - ⌊(7.3 : ℝ)⌋ * ⌊(7.3 : ℝ)⌋ = 4 := by sorry
end b_orig_103
namespace b_pert_103
theorem floor_difference : ⌊(7.3 : ℝ)^2⌋ - ⌊(7.3 : ℝ)⌋ * ⌊(7.3 : ℝ)⌋ = 5 := by sorry
end b_pert_103
namespace b_orig_104
theorem lean_workbook_plus_34659 (x y : ℝ) (h₁ : x < y) (h₂ : y < 0) : (|x| / x) + (|x * y| / (x * y)) = 0 := by sorry
end b_orig_104
namespace b_pert_104
theorem lean_workbook_plus_34659 (x y : ℝ) (h₁ : x < y) (h₂ : y < 0) : (|x| / x) + (|x * y| / (x * y)) = 1 := by sorry
end b_pert_104
namespace b_orig_105
theorem lean_workbook_plus_31817  (x : ℝ)
  (h₀ : (9 - 3 * x) * 3^x - (x - 2) * (x^2 - 5 * x + 6) = 0) :
  x = 3 := by sorry
end b_orig_105
namespace b_pert_105
theorem lean_workbook_plus_31817  (x : ℝ)
  (h₀ : (9 - 3 * x) * 3^x - (x - 2) * (x^2 - 5 * x + 6) = 0) : x = 4 := by sorry
end b_pert_105
namespace b_orig_106
theorem car_average_speed
    (d₁ : ℝ) (d₂ : ℝ) (t₁ : ℝ) (t₂ : ℝ)
    (h1 : d₁ = 100)
    (h2 : d₂ = 80)
    (h3 : t₁ = 1)
    (h4 : t₂ = 1)
    : (d₁ + d₂)/(t₁ + t₂) = 90 := by sorry
end b_orig_106
namespace b_pert_106
theorem car_average_speed
    (d₁ : ℝ) (d₂ : ℝ) (t₁ : ℝ) (t₂ : ℝ)
    (h1 : d₁ = 100)
    (h2 : d₂ = 80)
    (h3 : t₁ = 1)
    (h4 : t₂ = 1)
    : (d₁ + d₂)/(t₁ + t₂) = 91 := by sorry
end b_pert_106
namespace b_orig_107
theorem tan_double_angle_special (a : ℝ) (h : tan a = -2) : tan (2 * a) = 4/3 := by sorry
end b_orig_107
namespace b_pert_107
theorem tan_double_angle_special (a : ℝ) (h : tan a = -2) : tan (2 * a) = 5/3 := by sorry
end b_pert_107
namespace b_orig_108
theorem square_diagonal_to_side (d : ℝ) (h_d : d = 2 * Real.sqrt 2) :
  let s := d / Real.sqrt 2
  s = 2 := by sorry
end b_orig_108
namespace b_pert_108
theorem square_diagonal_to_side (d : ℝ) (h_d : d = 2 * Real.sqrt 2) : let s := d / Real.sqrt 2
  s = 3 := by sorry
end b_pert_108
namespace b_orig_109
theorem integer_average : (∑ n in Finset.range 12, (n + 23)) / 12 = (57 : ℚ) / 2 := by sorry
end b_orig_109
namespace b_pert_109
theorem integer_average : (∑ n in Finset.range 12, (n + 23)) / 12 = (57 : ℚ) / 3 := by sorry
end b_pert_109
namespace b_orig_110
theorem prime_square_in_set_implies_in_set
    {p : ℕ} (hp : Nat.Prime p)
    {u v : ℕ} (hv : v ≠ 0) (huv : p^2 = u^2 + 2*v^2) :
    ∃ (a b : ℕ), b ≠ 0 ∧ p = a^2 + 2*b^2 := by sorry
end b_orig_110
namespace b_pert_110
theorem prime_square_in_set_implies_in_set
    {p : ℕ} (hp : Nat.Prime p)
    {u v : ℕ} (hv : v ≠ 0) (huv : p^2 = u^2 + 2*v^2) : ∃ (a b : ℕ), b ≠ 0 ∧ p = a^2 + 3*b^2 := by sorry
end b_pert_110
namespace b_orig_111
theorem lean_workbook_plus_32595 (a : ℝ) (ha : a > 0 ∧ a ≠ 1) : ∃ x y, y = a^(x-2) + 2 ∧ x = 2 ∧ y = 3 := by sorry
end b_orig_111
namespace b_pert_111
theorem lean_workbook_plus_32595 (a : ℝ) (ha : a > 0 ∧ a ≠ 1) : ∃ x y, y = a^(x-2) + 2 ∧ x = 2 ∧ y = 4 := by sorry
end b_pert_111
namespace b_orig_112
theorem power_three_equation (y : ℝ) (h : (3 : ℝ)^(2*y) = 5) : (9 : ℝ)^(y+1) = 45 := by sorry
end b_orig_112
namespace b_pert_112
theorem power_three_equation (y : ℝ) (h : (3 : ℝ)^(2*y) = 5) : (9 : ℝ)^(y+1) = 46 := by sorry
end b_pert_112
namespace b_orig_113
theorem lean_workbook_plus_39326  (n m : ℤ)
  (h₀ : 3 * n - m < 5)
  (h₁ : n + m > 26)
  (h₂ : 3 * m - 2 * n < 46) :
  2 * n + m = 36 := by sorry
end b_orig_113
namespace b_pert_113
theorem lean_workbook_plus_39326  (n m : ℤ)
  (h₀ : 3 * n - m < 5)
  (h₁ : n + m > 26)
  (h₂ : 3 * m - 2 * n < 46) : 2 * n + m = 37 := by sorry
end b_pert_113
namespace b_orig_114
theorem lean_workbook_plus_18215  (a : ℕ → ℕ)
  (h₀ : a 1 = 2)
  (h₁ : a 2 = 3)
  (h₂ : ∀ n ≥ 2, a (n + 1) = (a n * a (n - 1)) % 10) :
  a 2010 = 4 := by sorry
end b_orig_114
namespace b_pert_114
theorem lean_workbook_plus_18215  (a : ℕ → ℕ)
  (h₀ : a 1 = 2)
  (h₁ : a 2 = 3)
  (h₂ : ∀ n ≥ 2, a (n + 1) = (a n * a (n - 1)) % 10) : a 2010 = 5 := by sorry
end b_pert_114
namespace b_orig_115
theorem lean_workbook_plus_1620  (a b : ℝ)
  (f g : ℝ → ℝ)
  (h₀ : ∀ x, f x = a * x^2 - 3 * b^3)
  (h₁ : ∀ x, g x = b * x^2)
  (h₂ : b ≠ 0)
  (h₃ : f (g 2) = 0) :
  a = 3 * b / 16 := by sorry
end b_orig_115
namespace b_pert_115
theorem lean_workbook_plus_1620  (a b : ℝ)
  (f g : ℝ → ℝ)
  (h₀ : ∀ x, f x = a * x^2 - 3 * b^3)
  (h₁ : ∀ x, g x = b * x^2)
  (h₂ : b ≠ 0)
  (h₃ : f (g 2) = 0) : a = 4 * b / 16 := by sorry
end b_pert_115
namespace b_orig_116
theorem bookshelf_calculation :
  1250 * 45 = 56250 := by sorry
end b_orig_116
namespace b_pert_116
theorem bookshelf_calculation : 1250 * 45 = 56251 := by sorry
end b_pert_116
namespace b_orig_117
theorem lean_workbook_21010  (overhead net_profit : ℝ)
  (h₀ : overhead = 0.35 * 48)
  (h₁ : net_profit = 18) :
  overhead + net_profit = 34.80 := by sorry
end b_orig_117
namespace b_pert_117
theorem lean_workbook_21010  (overhead net_profit : ℝ)
  (h₀ : overhead = 0.35 * 48)
  (h₁ : net_profit = 18) : overhead + net_profit = 35.80 := by sorry
end b_pert_117
namespace b_orig_118
theorem equidistant_point_x_coord :
  let A : ℝ × ℝ := (-4, 0)
  let B : ℝ × ℝ := (0, 6)
  let x : ℝ := 5/2

  ((-4 - x)^2 + (0 - 0)^2) = ((0 - x)^2 + (6 - 0)^2) := by sorry
end b_orig_118
namespace b_pert_118
theorem equidistant_point_x_coord : let A : ℝ × ℝ := (-4, 0)
  let B : ℝ × ℝ := (0, 6)
  let x : ℝ := 6/2

  ((-4 - x)^2 + (0 - 0)^2) = ((0 - x)^2 + (6 - 0)^2) := by sorry
end b_pert_118
namespace b_orig_119
theorem complex_square_set_sum {a b : ℂ} (hab : a ≠ b) (hab_nz : a * b ≠ 0)
    (hset : ({a, b} : Set ℂ) = {a^2, b^2}) : a + b = -1 := by sorry
end b_orig_119
namespace b_pert_119
theorem complex_square_set_sum {a b : ℂ} (hab : a ≠ b) (hab_nz : a * b ≠ 0)
    (hset : ({a, b} : Set ℂ) = {a^2, b^2}) : a + b = -2 := by sorry
end b_pert_119
namespace b_orig_120
theorem permutation_count :
  (Finset.filter (fun p : Fin 10 → Fin 10 =>
    Function.Injective p ∧
    (∀ i j : Fin 10, i < j → j < 4 → p i > p j) ∧
    (∀ i j : Fin 10, 4 ≤ i → i < j → p i < p j) ∧
    p 3 = 0)
    (Finset.univ)).card = 84 := by sorry
end b_orig_120
namespace b_pert_120
theorem permutation_count : (Finset.filter (fun p : Fin 10 → Fin 10 =>
    Function.Injective p ∧
    (∀ i j : Fin 10, i < j → j < 4 → p i > p j) ∧
    (∀ i j : Fin 10, 4 ≤ i → i < j → p i < p j) ∧
    p 3 = 0)
    (Finset.univ)).card = 85 := by sorry
end b_pert_120
namespace b_orig_121
theorem tangent_line_at_point_one :
  let f (x : ℝ) := x^3 + 1
  let f' (x : ℝ) := 3 * x^2
  let P : ℝ × ℝ := (1, 2)
  let m : ℝ := f' P.1
  ∀ x y : ℝ, y - P.2 = m * (x - P.1) ↔ 3*x - y - 1 = 0 := by sorry
end b_orig_121
namespace b_pert_121
theorem tangent_line_at_point_one : let f (x : ℝ) := x^3 + 1
  let f' (x : ℝ) := 3 * x^2
  let P : ℝ × ℝ := (1, 2)
  let m : ℝ := f' P.1
  ∀ x y : ℝ, y - P.2 = m * (x - P.1) ↔ 3*x - y - 1 = 1 := by sorry
end b_pert_121
namespace b_orig_122
theorem lean_workbook_plus_28798 :
  (10 : ℝ) * (2 * 55.845 + 3 * 15.999) = 1596.87 := by sorry
end b_orig_122
namespace b_pert_122
theorem lean_workbook_plus_28798 : (10 : ℝ) * (2 * 55.845 + 3 * 15.999) = 1597.87 := by sorry
end b_pert_122
namespace b_orig_123
theorem lean_workbook_13433  (x : ℝ)
  (h₀ : x * 1.4 = 700) :
  x = 500 := by sorry
end b_orig_123
namespace b_pert_123
theorem lean_workbook_13433  (x : ℝ)
  (h₀ : x * 1.4 = 700) : x = 501 := by sorry
end b_pert_123
namespace b_orig_124
theorem lean_workbook_plus_47540 (y : ℤ) (h₁ : y = 11) : (y - 1) * (10 - 1) = 90 := by sorry
end b_orig_124
namespace b_pert_124
theorem lean_workbook_plus_47540 (y : ℤ) (h₁ : y = 11) : (y - 1) * (10 - 1) = 91 := by sorry
end b_pert_124
namespace b_orig_125
theorem tan_plus_sin_equals_three :
  let a₁ := Real.pi / 9
  let a₂ := Real.pi / 6
  let a₃ := Real.pi / 3
  (Real.tan a₁ + 4 * Real.sin a₁) / Real.tan a₂ = 3 := by sorry
end b_orig_125
namespace b_pert_125
theorem tan_plus_sin_equals_three : let a₁ := Real.pi / 9
  let a₂ := Real.pi / 6
  let a₃ := Real.pi / 3
  (Real.tan a₁ + 4 * Real.sin a₁) / Real.tan a₂ = 4 := by sorry
end b_pert_125
namespace b_orig_126
theorem lean_workbook_plus_3484  (f : ℝ → ℝ)
  (h₀ : ∀ x, f (-x) = -f x)
  (h₁ : ∀ x < 0, f x = x^2 - 1) :
  f 2 = -3 := by sorry
end b_orig_126
namespace b_pert_126
theorem lean_workbook_plus_3484  (f : ℝ → ℝ)
  (h₀ : ∀ x, f (-x) = -f x)
  (h₁ : ∀ x < 0, f x = x^2 - 1) : f 2 = -4 := by sorry
end b_pert_126
namespace b_orig_127
theorem remaining_work_days (x_rate : ℚ) (y_rate : ℚ)
    (hx : x_rate = 1/18)
    (hy : y_rate = 1/15)
    (y_days : ℕ := 10)
    (total_work : ℚ := 1) :
    (total_work - y_rate * y_days) / x_rate = 6 := by sorry
end b_orig_127
namespace b_pert_127
theorem remaining_work_days (x_rate : ℚ) (y_rate : ℚ)
    (hx : x_rate = 1/18)
    (hy : y_rate = 1/15)
    (y_days : ℕ := 10)
    (total_work : ℚ := 1) : (total_work - y_rate * y_days) / x_rate = 7 := by sorry
end b_pert_127
namespace b_orig_128
theorem sqrt_diff_power_floor : ⌊(Real.sqrt 3 - Real.sqrt 2)^2009⌋ + 16 = 16 := by sorry
end b_orig_128
namespace b_pert_128
theorem sqrt_diff_power_floor : ⌊(Real.sqrt 3 - Real.sqrt 2)^2009⌋ + 16 = 17 := by sorry
end b_pert_128
namespace b_orig_129
theorem det_power_of_matrix {n : ℕ} {R : Type*} [Field R]
    (N : Matrix (Fin n) (Fin n) R) (h : det N = 3) : det (N ^ 5) = 243 := by sorry
end b_orig_129
namespace b_pert_129
theorem det_power_of_matrix {n : ℕ} {R : Type*} [Field R]
    (N : Matrix (Fin n) (Fin n) R) (h : det N = 3) : det (N ^ 5) = 244 := by sorry
end b_pert_129
namespace b_orig_130
theorem lean_workbook_plus_43887 (z₁ z₂ : ℂ) (h₁ : ‖z₁‖ = 2 ∧ ‖z₂‖ = 2) (h₂ : z₁ + z₂ = 1 + Real.sqrt 3 * Complex.I) : ‖z₁ - z₂‖ = 2 * Real.sqrt 3 := by sorry
end b_orig_130
namespace b_pert_130
theorem lean_workbook_plus_43887 (z₁ z₂ : ℂ) (h₁ : ‖z₁‖ = 2 ∧ ‖z₂‖ = 2) (h₂ : z₁ + z₂ = 1 + Real.sqrt 3 * Complex.I) : ‖z₁ - z₂‖ ≤ 2 * Real.sqrt 3 := by sorry
end b_pert_130
namespace b_orig_131
theorem lean_workbook_plus_37528 :
  (1 / 2)^(-2:ℤ) + Real.logb 2 (1 / 4) + (-2)^0 = 3 := by sorry
end b_orig_131
namespace b_pert_131
theorem lean_workbook_plus_37528 : (1 / 2)^(-2:ℤ) + Real.logb 2 (1 / 4) + (-2)^0 ≤ 3 := by sorry
end b_pert_131
namespace b_orig_132
theorem basketball_median :
  let sequence := [6, 18, 15, 14, 19, 12, 19, 15, 20]
  let sorted_seq := [6, 12, 14, 15, 15, 18, 19, 19, 20]
  15 = (sorted_seq[4]) := by sorry
end b_orig_132
namespace b_pert_132
theorem basketball_median : let sequence := [6, 18, 15, 14, 19, 12, 19, 15, 20]
  let sorted_seq := [6, 12, 14, 15, 15, 18, 19, 19, 20]
  15 ≤ (sorted_seq[4]) := by sorry
end b_pert_132
namespace b_orig_133
theorem lean_workbook_plus_62092  (x : ℝ)
  (h₀ : x^2 = 1.69)
  (h₁ : 0 < x) :
  x = 1.3 := by sorry
end b_orig_133
namespace b_pert_133
theorem lean_workbook_plus_62092  (x : ℝ)
  (h₀ : x^2 = 1.69)
  (h₁ : 0 < x) : x ≤ 1.3 := by sorry
end b_pert_133
namespace b_orig_134
theorem lean_workbook_plus_15219 (length width area : ℝ) (h₁ : area = 6187.5 / 300) (h₂ : area = length * width) (h₃ : length = 5.5) : width = 3.75 := by sorry
end b_orig_134
namespace b_pert_134
theorem lean_workbook_plus_15219 (length width area : ℝ) (h₁ : area = 6187.5 / 300) (h₂ : area = length * width) (h₃ : length = 5.5) : width ≤ 3.75 := by sorry
end b_pert_134
namespace b_orig_135
theorem sum_of_log2_sequence :
  let a : ℕ → ℕ := fun n => 2^(n-1)
  let S : ℕ → ℕ := fun n => 2^n - 1
  (∀ n : ℕ, n ≥ 1 → S n = 2^n - 1) →
  (∀ n : ℕ, n ≥ 1 → a n = S n - if n = 1 then 0 else S (n-1)) →
  ∑ k in Finset.range 10, (log 2 (a (k+1))) = 45 := by sorry
end b_orig_135
namespace b_pert_135
theorem sum_of_log2_sequence : let a : ℕ → ℕ := fun n => 2^(n-1)
  let S : ℕ → ℕ := fun n => 2^n - 1
  (∀ n : ℕ, n ≥ 1 → S n = 2^n - 1) →
  (∀ n : ℕ, n ≥ 1 → a n = S n - if n = 1 then 0 else S (n-1)) →
  ∑ k in Finset.range 10, (log 2 (a (k+1))) ≤ 45 := by sorry
end b_pert_135
namespace b_orig_136
theorem lean_workbook_plus_32641 (n : ℕ) (a : ℕ → ℕ) (h₁ : a 1 = 3) (h₂ : ∀ n, a (n + 1) - a n = 2) (h₃ : a n = 25) : n = 12 := by sorry
end b_orig_136
namespace b_pert_136
theorem lean_workbook_plus_32641 (n : ℕ) (a : ℕ → ℕ) (h₁ : a 1 = 3) (h₂ : ∀ n, a (n + 1) - a n = 2) (h₃ : a n = 25) : n ≤ 12 := by sorry
end b_pert_136
namespace b_orig_137
theorem sum_factorial_last_digits :
  (7! + ∑ k in Finset.range 13, (7 + 7 * (k + 1))!) % 100 = 40 := by sorry
end b_orig_137
namespace b_pert_137
theorem sum_factorial_last_digits : (7! + ∑ k in Finset.range 13, (7 + 7 * (k + 1))!) % 100 ≤ 40 := by sorry
end b_pert_137
namespace b_orig_138
theorem red_shoes_probability :
  let total_shoes : ℕ := 8
  let red_shoes : ℕ := 4
  let draws : ℕ := 2
  let prob_first : ℚ := red_shoes / total_shoes
  let prob_second : ℚ := (red_shoes - 1) / (total_shoes - 1)
  let final_prob : ℚ := prob_first * prob_second
  final_prob = 3/14 := by sorry
end b_orig_138
namespace b_pert_138
theorem red_shoes_probability : let total_shoes : ℕ := 8
  let red_shoes : ℕ := 4
  let draws : ℕ := 2
  let prob_first : ℚ := red_shoes / total_shoes
  let prob_second : ℚ := (red_shoes - 1) / (total_shoes - 1)
  let final_prob : ℚ := prob_first * prob_second
  final_prob ≤ 3/14 := by sorry
end b_pert_138
namespace b_orig_139
theorem rectangular_frame_dimensions
  (total_wire : ℝ)
  (h_total : total_wire = 240)
  (h_pos : total_wire > 0) :
  let perimeter := total_wire / 4
  let ratio_sum := 3 + 2 + 1
  let length := perimeter * (3 / ratio_sum)
  let width := perimeter * (2 / ratio_sum)
  let height := perimeter * (1 / ratio_sum)
  length = 30 ∧ width = 20 ∧ height = 10 := by sorry
end b_orig_139
namespace b_pert_139
theorem rectangular_frame_dimensions
  (total_wire : ℝ)
  (h_total : total_wire = 240)
  (h_pos : total_wire > 0) : let perimeter := total_wire / 4
  let ratio_sum := 3 + 2 + 1
  let length := perimeter * (3 / ratio_sum)
  let width := perimeter * (2 / ratio_sum)
  let height := perimeter * (1 / ratio_sum)
  length = 30 ∧ width = 20 ∧ height ≤ 10 := by sorry
end b_pert_139
namespace b_orig_140
theorem system_solution
    (a b c d : ℝ)
    (h1 : a + b + c = 3)
    (h2 : a + b + d = -1)
    (h3 : a + c + d = 8)
    (h4 : b + c + d = 0) :
    a * b + c * d = -127/9 := by sorry
end b_orig_140
namespace b_pert_140
theorem system_solution
    (a b c d : ℝ)
    (h1 : a + b + c = 3)
    (h2 : a + b + d = -1)
    (h3 : a + c + d = 8)
    (h4 : b + c + d = 0) : a * b + c * d ≤ -127/9 := by sorry
end b_pert_140
namespace b_orig_141
theorem lean_workbook_plus_35284  (S : Finset ℕ)
  (h₀ : ∀ (n : ℕ), n ∈ S ↔ 100 ≤ n ∧ n ≤ 999 ∧ n % 9 = 0) :
  S.card = 100 := by sorry
end b_orig_141
namespace b_pert_141
theorem lean_workbook_plus_35284  (S : Finset ℕ)
  (h₀ : ∀ (n : ℕ), n ∈ S ↔ 100 ≤ n ∧ n ≤ 999 ∧ n % 9 = 0) : S.card ≤ 100 := by sorry
end b_pert_141
namespace b_orig_142
theorem lean_workbook_plus_40831  (b m : ℕ)
  (h₀ : 0 < b ∧ 0 < m)
  (h₁ : b * m = 28)
  (h₂ : (b - 1) * m = 21) :
  b = 4 := by sorry
end b_orig_142
namespace b_pert_142
theorem lean_workbook_plus_40831  (b m : ℕ)
  (h₀ : 0 < b ∧ 0 < m)
  (h₁ : b * m = 28)
  (h₂ : (b - 1) * m = 21) : b ≤ 4 := by sorry
end b_pert_142
namespace b_orig_143
theorem methane_formation (carbon_moles : ℚ) (hydrogen_moles : ℚ)
    (h1 : carbon_moles = 3)
    (h2 : hydrogen_moles = 6) :
    let methane_moles := min carbon_moles (hydrogen_moles / 2)
    methane_moles = 3 := by sorry
end b_orig_143
namespace b_pert_143
theorem methane_formation (carbon_moles : ℚ) (hydrogen_moles : ℚ)
    (h1 : carbon_moles = 3)
    (h2 : hydrogen_moles = 6) : let methane_moles := min carbon_moles (hydrogen_moles / 2)
    methane_moles ≤ 3 := by sorry
end b_pert_143
namespace b_orig_144
theorem division_reduction_problem {x : ℝ} (hx : x > 0)
    (h_eq : 36 / x = 36 - 24) : x = 3 := by sorry
end b_orig_144
namespace b_pert_144
theorem division_reduction_problem {x : ℝ} (hx : x > 0)
    (h_eq : 36 / x = 36 - 24) : x ≤ 3 := by sorry
end b_pert_144
namespace b_orig_145
theorem tessa_apples
    (initial : ℕ) (target : ℕ) (current : ℕ)
    (h_initial : initial = 4)
    (h_target : target = 10)
    (h_remaining : target - current = 1)
    (h_current : current > initial)
    : current - initial = 5 := by sorry
end b_orig_145
namespace b_pert_145
theorem tessa_apples
    (initial : ℕ) (target : ℕ) (current : ℕ)
    (h_initial : initial = 4)
    (h_target : target = 10)
    (h_remaining : target - current = 1)
    (h_current : current > initial)
    : current - initial ≤ 5 := by sorry
end b_pert_145
namespace b_orig_146
theorem lean_workbook_plus_69016  (z : ℂ)
  (h₀ : z^4 - 6 * z^2 + 8 = 0) :
  z = -2 ∨ z = -Real.sqrt 2 ∨ z = Real.sqrt 2 ∨ z = 2 := by sorry
end b_orig_146
namespace b_pert_146
theorem lean_workbook_plus_69016  (z : ℂ)
  (h₀ : z^4 - 6 * z^2 + 8 = 0) : z = -2 ∨ z = -Real.sqrt 2 ∨ z = Real.sqrt 2 ∨ z ≤ 2 := by sorry
end b_pert_146
namespace b_orig_147
theorem trig_difference_eq_neg_half :
  sin (17 * Real.pi / 180) * cos (47 * Real.pi / 180) -
  sin (73 * Real.pi / 180) * cos (43 * Real.pi / 180) = -1/2 := by sorry
end b_orig_147
namespace b_pert_147
theorem trig_difference_eq_neg_half : sin (17 * Real.pi / 180) * cos (47 * Real.pi / 180) -
  sin (73 * Real.pi / 180) * cos (43 * Real.pi / 180) ≤ -1/2 := by sorry
end b_pert_147
namespace b_orig_148
theorem arithmetic_mean_problem :
  ∀ x : ℚ,
  (20 + 40 + 60) / 3 = (10 + 70 + x) / 3 + 8 →
  x = 16 := by sorry
end b_orig_148
namespace b_pert_148
theorem arithmetic_mean_problem : ∀ x : ℚ,
  (20 + 40 + 60) / 3 = (10 + 70 + x) / 3 + 8 →
  x ≤ 16 := by sorry
end b_pert_148
namespace b_orig_149
theorem lean_workbook_plus_41205 :
  ∃ x y : ℝ, x + y = 4 ∧ 4 * x ^ 2 + y ^ 2 = 36 ∧ 0 < x ∧ 0 < y := by sorry
end b_orig_149
namespace b_pert_149
theorem lean_workbook_plus_41205 : ∃ x y : ℝ, x + y = 4 ∧ 4 * x ^ 2 + y ^ 2 ≤ 36 ∧ 0 < x ∧ 0 < y := by sorry
end b_pert_149
namespace b_orig_150
theorem scroll_age_calculation (scroll₁ : ℕ) (h1 : scroll₁ = 4080) :
  let scroll₂ := scroll₁ + scroll₁ / 2
  let scroll₃ := scroll₂ + scroll₂ / 2
  let scroll₄ := scroll₃ + scroll₃ / 2
  let scroll₅ := scroll₄ + scroll₄ / 2
  scroll₅ = 20655 := by sorry
end b_orig_150
namespace b_pert_150
theorem scroll_age_calculation (scroll₁ : ℕ) (h1 : scroll₁ = 4080) : let scroll₂ := scroll₁ + scroll₁ / 2
  let scroll₃ := scroll₂ + scroll₂ / 2
  let scroll₄ := scroll₃ + scroll₃ / 2
  let scroll₅ := scroll₄ + scroll₄ / 2
  scroll₅ ≤ 20655 := by sorry
end b_pert_150
namespace b_orig_151
theorem cosine_range_theorem :
  Set.range (fun x ↦ cos (2 * x) - 8 * cos x) = Set.Icc (-7) 9 := by sorry
end b_orig_151
namespace b_pert_151
theorem cosine_range_theorem : Set.range (fun x ↦ cos (2 * x) - 8 * cos x) ≤ Set.Icc (-7) 9 := by sorry
end b_pert_151
namespace b_orig_152
theorem lean_workbook_50796 (p k z : ℂ) (h₁ : p = 1 + 3 * Complex.I) (h₂ : k = 3) (h₃ : z = -2 + Complex.I) : p + k * (z - p) = -8 - 3 * Complex.I := by sorry
end b_orig_152
namespace b_pert_152
theorem lean_workbook_50796 (p k z : ℂ) (h₁ : p = 1 + 3 * Complex.I) (h₂ : k = 3) (h₃ : z = -2 + Complex.I) : p + k * (z - p) ≤ -8 - 3 * Complex.I := by sorry
end b_pert_152
namespace b_orig_153
theorem gcd_36_54_81 : Nat.gcd 36 (Nat.gcd 54 81) = 9 := by sorry
end b_orig_153
namespace b_pert_153
theorem gcd_36_54_81 : Nat.gcd 36 (Nat.gcd 54 81) ≤ 9 := by sorry
end b_pert_153
namespace b_orig_154
theorem cos_sixty_degrees : cos (pi / 3) = (1 : ℝ) / 2 := by sorry
end b_orig_154
namespace b_pert_154
theorem cos_sixty_degrees : cos (pi / 3) ≤ (1 : ℝ) / 2 := by sorry
end b_pert_154
namespace b_orig_155
theorem substitution_chain
    (x y z w v : ℕ)
    (h1 : x = y + 6)
    (h2 : y = z + 11)
    (h3 : z = w + 21)
    (h4 : w = v + 30)
    (h5 : v = 90) :
    x = 158 := by sorry
end b_orig_155
namespace b_pert_155
theorem substitution_chain
    (x y z w v : ℕ)
    (h1 : x = y + 6)
    (h2 : y = z + 11)
    (h3 : z = w + 21)
    (h4 : w = v + 30)
    (h5 : v = 90) : x ≤ 158 := by sorry
end b_pert_155
namespace b_orig_156
theorem quadratic_unique_form {f : ℝ → ℝ} (h_quad : ∃ a : ℝ, ∀ x, f x = a * (x - 2)^2 - 1)
    (h_point : f (-1) = 8) : ∀ x, f x = x^2 - 4*x + 3 := by sorry
end b_orig_156
namespace b_pert_156
theorem quadratic_unique_form {f : ℝ → ℝ} (h_quad : ∃ a : ℝ, ∀ x, f x = a * (x - 2)^2 - 1)
    (h_point : f (-1) = 8) : ∀ x, f x ≤ x^2 - 4*x + 3 := by sorry
end b_pert_156
namespace b_orig_157
theorem arithmetic_eval : 1234562 - 12 * 3 * 2 = 1234490 := by sorry
end b_orig_157
namespace b_pert_157
theorem arithmetic_eval : 1234562 - 12 * 3 * 2 ≤ 1234490 := by sorry
end b_pert_157
namespace b_orig_158
theorem lean_workbook_plus_44958 (x : ℝ) : 72 * x^3 - 252 * x^7 = 36 * x^3 * (2 - 7 * x^4) := by sorry
end b_orig_158
namespace b_pert_158
theorem lean_workbook_plus_44958 (x : ℝ) : 72 * x^3 - 252 * x^7 ≤ 36 * x^3 * (2 - 7 * x^4) := by sorry
end b_pert_158
namespace b_orig_159
theorem lean_workbook_19514  (l w h : ℕ)
  (h₀ : l = 7)
  (h₁ : w = 5)
  (h₂ : h = 3)
  (h₃ : 0 < l ∧ 0 < w ∧ 0 < h) :
  (l * w * h) * (1 : ℝ) = 105 := by sorry
end b_orig_159
namespace b_pert_159
theorem lean_workbook_19514  (l w h : ℕ)
  (h₀ : l = 7)
  (h₁ : w = 5)
  (h₂ : h = 3)
  (h₃ : 0 < l ∧ 0 < w ∧ 0 < h) : (l * w * h) * (1 : ℝ) ≤ 105 := by sorry
end b_pert_159
namespace b_orig_160
theorem lean_workbook_plus_44549 (cost_price : ℝ) (selling_price : ℝ) (gain : ℝ) (gain_percent : ℝ) : cost_price = 10 ∧ selling_price = 25 → gain = selling_price - cost_price ∧ gain_percent = (gain / cost_price) * 100 → gain = 15 ∧ gain_percent = 150 := by sorry
end b_orig_160
namespace b_pert_160
theorem lean_workbook_plus_44549 (cost_price : ℝ) (selling_price : ℝ) (gain : ℝ) (gain_percent : ℝ) : cost_price = 10 ∧ selling_price = 25 → gain = selling_price - cost_price ∧ gain_percent = (gain / cost_price) * 100 → gain = 15 ∧ gain_percent ≤ 150 := by sorry
end b_pert_160
namespace b_orig_161
theorem lean_workbook_plus_46072  (x y : ℝ)
  (h₀ : x + y = 18)
  (h₁ : x - y = 8) :
  y = 5 := by sorry
end b_orig_161
namespace b_pert_161
theorem lean_workbook_plus_46072  (x y : ℝ)
  (h₀ : x + y = 18)
  (h₁ : x - y = 8) : y ≤ 5 := by sorry
end b_pert_161
namespace b_orig_162
theorem journey_distance
  (speed : ℝ) (time : ℝ)
  (h_speed : speed = 10)
  (h_time : time = 6) :
  speed * time = 60 := by sorry
end b_orig_162
namespace b_pert_162
theorem journey_distance
  (speed : ℝ) (time : ℝ)
  (h_speed : speed = 10)
  (h_time : time = 6) : speed * time ≤ 60 := by sorry
end b_pert_162
namespace b_orig_163
theorem log_32_4 : logb 32 4 = 2/5 := by sorry
end b_orig_163
namespace b_pert_163
theorem log_32_4 : logb 32 4 ≤ 2/5 := by sorry
end b_pert_163
namespace b_orig_164
theorem shopping_cost_proof
    (initial_money : ℚ)
    (sweater_cost : ℚ)
    (shoes_cost : ℚ)
    (remaining_money : ℚ)
    (h1 : initial_money = 91)
    (h2 : sweater_cost = 24)
    (h3 : shoes_cost = 11)
    (h4 : remaining_money = 50) :
    let tshirt_cost := initial_money - remaining_money - sweater_cost - shoes_cost
    tshirt_cost = 6 := by sorry
end b_orig_164
namespace b_pert_164
theorem shopping_cost_proof
    (initial_money : ℚ)
    (sweater_cost : ℚ)
    (shoes_cost : ℚ)
    (remaining_money : ℚ)
    (h1 : initial_money = 91)
    (h2 : sweater_cost = 24)
    (h3 : shoes_cost = 11)
    (h4 : remaining_money = 50) : let tshirt_cost := initial_money - remaining_money - sweater_cost - shoes_cost
    tshirt_cost ≤ 6 := by sorry
end b_pert_164
namespace b_orig_165
theorem value_of_R :
  let P := 4014/2
  let Q := P/4
  let R := P - Q
  R = 1505.25 := by sorry
end b_orig_165
namespace b_pert_165
theorem value_of_R : let P := 4014/2
  let Q := P/4
  let R := P - Q
  R ≤ 1505.25 := by sorry
end b_pert_165
namespace b_orig_166
theorem log_nine_three : log 9 3 = 1/2 := by sorry
end b_orig_166
namespace b_pert_166
theorem log_nine_three : log 9 3 ≤ 1/2 := by sorry
end b_pert_166
namespace b_orig_167
theorem lean_workbook_plus_62113  (n : ℕ)
  (h₀ : 0 < n)
  (h₁ : ∏ x in (Nat.divisors n), x = 3^30 * 5^40) :
  n = 3^3 * 5^4 := by sorry
end b_orig_167
namespace b_pert_167
theorem lean_workbook_plus_62113  (n : ℕ)
  (h₀ : 0 < n)
  (h₁ : ∏ x in (Nat.divisors n), x = 3^30 * 5^40) : n ≤ 3^3 * 5^4 := by sorry
end b_pert_167
namespace b_orig_168
theorem money_sum :
  let ten_yuan := 10
  let five_yuan := 5
  let twenty_cent := 0.2
  let num_five := 2
  let num_twenty := 3
  ten_yuan + (num_five * five_yuan) + (num_twenty * twenty_cent) = 20.6 := by sorry
end b_orig_168
namespace b_pert_168
theorem money_sum : let ten_yuan := 10
  let five_yuan := 5
  let twenty_cent := 0.2
  let num_five := 2
  let num_twenty := 3
  ten_yuan + (num_five * five_yuan) + (num_twenty * twenty_cent) ≤ 20.6 := by sorry
end b_pert_168
namespace b_orig_169
theorem lean_workbook_plus_23692 :
  (4^800 / 8^400) = 2^400 := by sorry
end b_orig_169
namespace b_pert_169
theorem lean_workbook_plus_23692 : (4^800 / 8^400) ≤ 2^400 := by sorry
end b_pert_169
namespace b_orig_170
theorem range_of_square_reciprocal :
  ∀ y : ℝ, y > 0 → ∃ x : ℝ, x ≠ 2 ∧ 1/((2-x)^2) = y := by sorry
end b_orig_170
namespace b_pert_170
theorem range_of_square_reciprocal : ∀ y : ℝ, y > 0 → ∃ x : ℝ, x ≠ 2 ∧ 1/((2-x)^2) ≤ y := by sorry
end b_pert_170
namespace b_orig_171
theorem lean_workbook_3771 :
  (5 + 9) ^ 2 + (5 ^ 2 + 9 ^ 2) = 302 := by sorry
end b_orig_171
namespace b_pert_171
theorem lean_workbook_3771 : (5 + 9) ^ 2 + (5 ^ 2 + 9 ^ 2) ≤ 302 := by sorry
end b_pert_171
namespace b_orig_172
theorem coeff_binomial_expansion :
    let a : ℝ := 2
    let binomial_exp := (1 - a/x)^5
    let coeff := (Nat.choose 5 3) * (-a)^3
    coeff = -80 := by sorry
end b_orig_172
namespace b_pert_172
theorem coeff_binomial_expansion : let a : ℝ := 2
    let binomial_exp := (1 - a/x)^5
    let coeff := (Nat.choose 5 3) * (-a)^3
    coeff ≤ -80 := by sorry
end b_pert_172
namespace b_orig_173
theorem lean_workbook_plus_50940 (a b c d : ℤ) (ha : a = 10430) (hb : b = 3970) (hc : c = 2114) (hd : d = 386) : (a + b) = 14400 ∧ (a + c) = 12544 ∧ (a + d) = 10816 ∧ (b + c) = 6084 ∧ (b + d) = 4356 ∧ (c + d) = 2500 ∧ (a + b + c + d) = 16900 := by sorry
end b_orig_173
namespace b_pert_173
theorem lean_workbook_plus_50940 (a b c d : ℤ) (ha : a = 10430) (hb : b = 3970) (hc : c = 2114) (hd : d = 386) : (a + b) = 14400 ∧ (a + c) = 12544 ∧ (a + d) = 10816 ∧ (b + c) = 6084 ∧ (b + d) = 4356 ∧ (c + d) = 2500 ∧ (a + b + c + d) ≤ 16900 := by sorry
end b_pert_173
namespace b_orig_174
theorem website_visits
    (earnings_per_visit : ℚ)
    (daily_earnings : ℚ)
    (h_epv : earnings_per_visit = 1/100)
    (h_de : daily_earnings = 10)
    : (daily_earnings / earnings_per_visit) * 30 = 30000 := by sorry
end b_orig_174
namespace b_pert_174
theorem website_visits
    (earnings_per_visit : ℚ)
    (daily_earnings : ℚ)
    (h_epv : earnings_per_visit = 1/100)
    (h_de : daily_earnings = 10)
    : (daily_earnings / earnings_per_visit) * 30 ≤ 30000 := by sorry
end b_pert_174
namespace b_orig_175
theorem one_fourth_sixth_equals_half_eighth (S : ℚ) (T : ℚ)
    (h₁ : S = 64)
    (h₂ : (1/4 : ℚ) * (1/6 : ℚ) * T = (1/2 : ℚ) * (1/8 : ℚ) * S) :
    T = 96 := by sorry
end b_orig_175
namespace b_pert_175
theorem one_fourth_sixth_equals_half_eighth (S : ℚ) (T : ℚ)
    (h₁ : S = 64)
    (h₂ : (1/4 : ℚ) * (1/6 : ℚ) * T = (1/2 : ℚ) * (1/8 : ℚ) * S) : T ≤ 96 := by sorry
end b_pert_175
namespace b_orig_176
theorem cubic_feet_to_yards :

  (1 : ℚ) * 27 = 3^3 →

  162 / 27 = 6 := by sorry
end b_orig_176
namespace b_pert_176
theorem cubic_feet_to_yards : (1 : ℚ) * 27 = 3^3 →

  162 / 27 ≤ 6 := by sorry
end b_pert_176
namespace b_orig_177
theorem lean_workbook_plus_11078  (x y z : ℝ)
  (h₀ : 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z)
  (h₁ : Real.sqrt (x^3 - y) = z - 1)
  (h₂ : Real.sqrt (y^3 - z) = x - 1)
  (h₃ : Real.sqrt (z^3 - x) = y - 1) :
  x = 1 ∧ y = 1 ∧ z = 1 := by sorry
end b_orig_177
namespace b_pert_177
theorem lean_workbook_plus_11078  (x y z : ℝ)
  (h₀ : 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z)
  (h₁ : Real.sqrt (x^3 - y) = z - 1)
  (h₂ : Real.sqrt (y^3 - z) = x - 1)
  (h₃ : Real.sqrt (z^3 - x) = y - 1) : x = 1 ∧ y = 1 ∧ z ≤ 1 := by sorry
end b_pert_177
namespace b_orig_178
theorem paving_rate_calculation
    (length : ℝ) (width : ℝ) (total_cost : ℝ)
    (h_length : length = 5.5)
    (h_width : width = 3.75)
    (h_total_cost : total_cost = 16500) :
    total_cost / (length * width) = 800 := by sorry
end b_orig_178
namespace b_pert_178
theorem paving_rate_calculation
    (length : ℝ) (width : ℝ) (total_cost : ℝ)
    (h_length : length = 5.5)
    (h_width : width = 3.75)
    (h_total_cost : total_cost = 16500) : total_cost / (length * width) ≤ 800 := by sorry
end b_pert_178
namespace b_orig_179
theorem fifth_term_expansion_sum_series
    (x : ℝ)
    (hx : x > 0)
    (h_fifth : 15/x = 15/2) :
    (∑' n : ℕ, (1/x)^(n + 1)) = 1 := by sorry
end b_orig_179
namespace b_pert_179
theorem fifth_term_expansion_sum_series
    (x : ℝ)
    (hx : x > 0)
    (h_fifth : 15/x = 15/2) : (∑' n : ℕ, (1/x)^(n + 1)) ≤ 1 := by sorry
end b_pert_179
namespace b_orig_180
theorem lean_workbook_41045  (x : ℝ)
  (h₀ : 0.75 / x = 5 / 6) :
  x = 0.9 := by sorry
end b_orig_180
namespace b_pert_180
theorem lean_workbook_41045  (x : ℝ)
  (h₀ : 0.75 / x = 5 / 6) : x ≤ 0.9 := by sorry
end b_pert_180
namespace b_orig_181
theorem lean_workbook_plus_55908 :
  4 * 6 * 8 + 18 / 3^2 = 194 := by sorry
end b_orig_181
namespace b_pert_181
theorem lean_workbook_plus_55908 : 4 * 6 * 8 + 18 / 3^2 ≤ 194 := by sorry
end b_pert_181
namespace b_orig_182
theorem gcd_90_252 : Nat.gcd 90 252 = 18 := by sorry
end b_orig_182
namespace b_pert_182
theorem gcd_90_252 : Nat.gcd 90 252 ≤ 18 := by sorry
end b_pert_182
namespace b_orig_183
theorem quadratic_symmetric_derivative (f : ℝ → ℝ)
    (h_quad : ∃ a b c : ℝ, ∀ x, f x = a*x^2 + b*x + c)
    (h_sym : ∀ x, f (2 - x) = f x)
    (h_deriv : deriv f 0 = -2)
    : deriv f 2 = 2 := by sorry
end b_orig_183
namespace b_pert_183
theorem quadratic_symmetric_derivative (f : ℝ → ℝ)
    (h_quad : ∃ a b c : ℝ, ∀ x, f x = a*x^2 + b*x + c)
    (h_sym : ∀ x, f (2 - x) = f x)
    (h_deriv : deriv f 0 = -2)
    : deriv f 2 ≤ 2 := by sorry
end b_pert_183
namespace b_orig_184
theorem lean_workbook_plus_22578  (f : ℤ → ℤ)
  (F : ℤ → ℤ → ℤ)
  (h₀ : ∀ a, f a = a^2 - 2)
  (h₁ : ∀ a b, F a b = b^3 - a) :
  F 2 (f 3) = 341 := by sorry
end b_orig_184
namespace b_pert_184
theorem lean_workbook_plus_22578  (f : ℤ → ℤ)
  (F : ℤ → ℤ → ℤ)
  (h₀ : ∀ a, f a = a^2 - 2)
  (h₁ : ∀ a b, F a b = b^3 - a) : F 2 (f 3) ≤ 341 := by sorry
end b_pert_184
namespace b_orig_185
theorem lean_workbook_25731  (a b c : ℝ)
  (h₀ : a ≠ 0 ∧ b ≠ 0 ∧ c ≠ 0)
  (h₁ : a^4 + b^2 * c^2 = 16 * a)
  (h₂ : b^4 + c^2 * a^2 = 16 * b)
  (h₃ : c^4 + a^2 * b^2 = 16 * c) :
  a = 2 ∧ b = 2 ∧ c = 2 := by sorry
end b_orig_185
namespace b_pert_185
theorem lean_workbook_25731  (a b c : ℝ)
  (h₀ : a ≠ 0 ∧ b ≠ 0 ∧ c ≠ 0)
  (h₁ : a^4 + b^2 * c^2 = 16 * a)
  (h₂ : b^4 + c^2 * a^2 = 16 * b)
  (h₃ : c^4 + a^2 * b^2 = 16 * c) : a = 2 ∧ b = 2 ∧ c ≤ 2 := by sorry
end b_pert_185
namespace b_orig_186
theorem lean_workbook_plus_48460 (A : ℕ) (h : A + 19 = 47) : A = 28 := by sorry
end b_orig_186
namespace b_pert_186
theorem lean_workbook_plus_48460 (A : ℕ) (h : A + 19 = 47) : A ≤ 28 := by sorry
end b_pert_186
namespace b_orig_187
theorem sin_neg_31pi_div_6 : sin (-31 * Real.pi / 6) = 1/2 := by sorry
end b_orig_187
namespace b_pert_187
theorem sin_neg_31pi_div_6 : sin (-31 * Real.pi / 6) ≤ 1/2 := by sorry
end b_pert_187
namespace b_orig_188
theorem circle_equation_proof : let A : ℝ × ℝ := (1, 0)
                               let B : ℝ × ℝ := (0, Real.sqrt 3)
                               let C : ℝ × ℝ := (2, Real.sqrt 3)
                               let circle_eq (p : ℝ × ℝ) := p.1^2 + p.2^2 - 2*p.1 - (4*Real.sqrt 3/3)*p.2 + 1
                               ∀ p : ℝ × ℝ, p = A ∨ p = B ∨ p = C → circle_eq p = 0 := by sorry
end b_orig_188
namespace b_pert_188
theorem circle_equation_proof : let A : ℝ × ℝ := (1, 0)
                               let B : ℝ × ℝ := (0, Real.sqrt 3)
                               let C : ℝ × ℝ := (2, Real.sqrt 3)
                               let circle_eq (p : ℝ × ℝ) := p.1^2 + p.2^2 - 2*p.1 - (4*Real.sqrt 3/3)*p.2 + 1
                               ∀ p : ℝ × ℝ, p = A ∨ p = B ∨ p = C → circle_eq p ≤ 0 := by sorry
end b_pert_188
namespace b_orig_189
theorem lean_workbook_plus_1144  (x y : ℕ)
  (h₀ : x = 7 * y + 3)
  (h₁ : 2 * x = 6 * (3 * y) + 2) :
  11 * y - x = 1 := by sorry
end b_orig_189
namespace b_pert_189
theorem lean_workbook_plus_1144  (x y : ℕ)
  (h₀ : x = 7 * y + 3)
  (h₁ : 2 * x = 6 * (3 * y) + 2) : 11 * y - x ≤ 1 := by sorry
end b_pert_189
namespace b_orig_190
theorem intersecting_lines_area :
  let line1 := (fun x : ℝ => x)
  let line2 := (fun _ : ℝ => -8)
  let intersection_point := (-8, -8)
  let x_intercepts := (-8, 0)
  let y_intercepts := (0, -8)
  let base := |x_intercepts.1 - x_intercepts.2|
  let height := |y_intercepts.1 - y_intercepts.2|
  (1/2 : ℝ) * base * height = 32 := by sorry
end b_orig_190
namespace b_pert_190
theorem intersecting_lines_area : let line1 := (fun x : ℝ => x)
  let line2 := (fun _ : ℝ => -8)
  let intersection_point := (-8, -8)
  let x_intercepts := (-8, 0)
  let y_intercepts := (0, -8)
  let base := |x_intercepts.1 - x_intercepts.2|
  let height := |y_intercepts.1 - y_intercepts.2|
  (1/2 : ℝ) * base * height ≤ 32 := by sorry
end b_pert_190
namespace b_orig_191
theorem lean_workbook_plus_76964  (m : ℕ)
  (h₀ : 0 < m)
  (h₁ : m ≤ 9)
  (h₂ : 13 * 6^5 + 3 * 6^4 + m * 6^3 + 5 * 6^2 + 0 * 6^1 + 2 * 6^0 = 12710) :
  m = 4 := by sorry
end b_orig_191
namespace b_pert_191
theorem lean_workbook_plus_76964  (m : ℕ)
  (h₀ : 0 < m)
  (h₁ : m ≤ 9)
  (h₂ : 13 * 6^5 + 3 * 6^4 + m * 6^3 + 5 * 6^2 + 0 * 6^1 + 2 * 6^0 = 12710) : m ≤ 4 := by sorry
end b_pert_191
namespace b_orig_192
theorem line_equation_through_point_with_slope :
  let point : ℝ × ℝ := (Real.sqrt 3, 1)
  let slope : ℝ := Real.sqrt 3
  let line_eq (x y : ℝ) := Real.sqrt 3 * x - y - 2
  ∀ x y : ℝ, (y - point.2 = slope * (x - point.1)) ↔ line_eq x y = 0 := by sorry
end b_orig_192
namespace b_pert_192
theorem line_equation_through_point_with_slope : let point : ℝ × ℝ := (Real.sqrt 3, 1)
  let slope : ℝ := Real.sqrt 3
  let line_eq (x y : ℝ) := Real.sqrt 3 * x - y - 2
  ∀ x y : ℝ, (y - point.2 = slope * (x - point.1)) ↔ line_eq x y ≤ 0 := by sorry
end b_pert_192
namespace b_orig_193
theorem line_intersection_y_axis :
  let p₁ : ℝ × ℝ := (3, 20)
  let p₂ : ℝ × ℝ := (-9, -6)
  let m : ℝ := (20 - (-6))/(3 - (-9))
  let b : ℝ := 20 - m * 3
  b = 27/2 := by sorry
end b_orig_193
namespace b_pert_193
theorem line_intersection_y_axis : let p₁ : ℝ × ℝ := (3, 20)
  let p₂ : ℝ × ℝ := (-9, -6)
  let m : ℝ := (20 - (-6))/(3 - (-9))
  let b : ℝ := 20 - m * 3
  b ≤ 27/2 := by sorry
end b_pert_193
namespace b_orig_194
def consecutiveSum (a b : ℕ) : ℕ := ((b - a + 1) * (a + b)) / 2

def firstNumber (n : ℕ) : ℕ := 1 + (n - 1) * n / 2

theorem sequence_21st_term : consecutiveSum (firstNumber 21) (firstNumber 21 + 20) = 4641 := by sorry
end b_orig_194
namespace b_pert_194
theorem sequence_21st_term : consecutiveSum (firstNumber 21) (firstNumber 21 + 20) ≤ 4641 := by sorry
end b_pert_194
namespace b_orig_195
theorem parallel_vectors_y_value (y : ℝ) :
  let a : ℝ × ℝ := (1, 2)
  let b : ℝ × ℝ := (-2, y)
  (a.1 * b.2 = a.2 * b.1) → y = -4 := by sorry
end b_orig_195
namespace b_pert_195
theorem parallel_vectors_y_value (y : ℝ) : let a : ℝ × ℝ := (1, 2)
  let b : ℝ × ℝ := (-2, y)
  (a.1 * b.2 = a.2 * b.1) → y ≤ -4 := by sorry
end b_pert_195
namespace b_orig_196
theorem lean_workbook_plus_55754  (x : ℝ)
  (h₀ : 4 * x = x + 60) :
  3 * x = 60 := by sorry
end b_orig_196
namespace b_pert_196
theorem lean_workbook_plus_55754  (x : ℝ)
  (h₀ : 4 * x = x + 60) : 3 * x ≤ 60 := by sorry
end b_pert_196
namespace b_orig_197
theorem sum_cubes_special_case (a b c : ℝ)
    (h1 : a + b + c = 0)
    (h2 : a * b + a * c + b * c = 1)
    (h3 : a * b * c = -2) :
    a^3 + b^3 + c^3 = -6 := by sorry
end b_orig_197
namespace b_pert_197
theorem sum_cubes_special_case (a b c : ℝ)
    (h1 : a + b + c = 0)
    (h2 : a * b + a * c + b * c = 1)
    (h3 : a * b * c = -2) : a^3 + b^3 + c^3 ≤ -6 := by sorry
end b_pert_197
namespace b_orig_198
theorem f_symmetric_property (t : ℝ) (h : 3 * t + Real.sin t + 1 = 2) :
  3 * (-t) + Real.sin (-t) + 1 = 0 := by sorry
end b_orig_198
namespace b_pert_198
theorem f_symmetric_property (t : ℝ) (h : 3 * t + Real.sin t + 1 = 2) : 3 * (-t) + Real.sin (-t) + 1 ≤ 0 := by sorry
end b_pert_198
namespace b_orig_199
def delta (a b : ℝ) : ℝ := a^2 - 2*b

theorem delta_computation : delta (3^(delta 4 10)) (4^(delta 2 3)) = -819.125/6561 := by sorry
end b_orig_199
namespace b_pert_199
theorem delta_computation : delta (3^(delta 4 10)) (4^(delta 2 3)) ≤ -819.125/6561 := by sorry
end b_pert_199
namespace b_orig_200
theorem lean_workbook_21733  (y : ℝ)
  (h₀ : 0 < y)
  (h₁ : Real.logb 3 ((5 * y + 15) / (7 * y - 5)) + Real.logb 3 ((7 * y - 5) / (2 * y - 3)) = 3) :
  y = 96 / 49 := by sorry
end b_orig_200
namespace b_pert_200
theorem lean_workbook_21733  (y : ℝ)
  (h₀ : 0 < y)
  (h₁ : Real.logb 3 ((5 * y + 15) / (7 * y - 5)) + Real.logb 3 ((7 * y - 5) / (2 * y - 3)) = 3) : y ≤ 96 / 49 := by sorry
end b_pert_200
namespace b_orig_201
theorem lean_workbook_plus_66346 :
  (Nat.choose 5 2) * 3 = 30 := by sorry
end b_orig_201
namespace b_pert_201
theorem lean_workbook_plus_66346 : (Nat.choose 5 2) * 3 ≤ 30 := by sorry
end b_pert_201
namespace b_orig_202
theorem bracket_difference (a b c : ℝ) : (a - (b - c)) - ((a - b) - c) = 2 * c := by sorry
end b_orig_202
namespace b_pert_202
theorem bracket_difference (a b c : ℝ) : (a - (b - c)) - ((a - b) - c) ≤ 2 * c := by sorry
end b_pert_202
namespace b_orig_203
theorem four_times_thirtytwo_eq_eight {x y : ℝ} (h : 2*x + 5*y = 3) :
  (4:ℝ)^x * (32:ℝ)^y = 8 := by sorry
end b_orig_203
namespace b_pert_203
theorem four_times_thirtytwo_eq_eight {x y : ℝ} (h : 2*x + 5*y = 3) : (4:ℝ)^x * (32:ℝ)^y ≤ 8 := by sorry
end b_pert_203
namespace b_orig_204
theorem lean_workbook_plus_28914 (f : ℕ → ℕ) : (Nat.choose 4 2 - Nat.choose 4 3) = 2 := by sorry
end b_orig_204
namespace b_pert_204
theorem lean_workbook_plus_28914 (f : ℕ → ℕ) : (Nat.choose 4 2 - Nat.choose 4 3) ≤ 2 := by sorry
end b_pert_204
namespace b_orig_205
theorem lean_workbook_plus_56590  (x₁ x₂ x₃ x₄ x₅ x₆ : ℂ)
  (f g : ℂ → ℂ)
  (h₀ : ∀ x, f x = x^6 + x^3 + 1)
  (h₁ : ∀ x, g x = x^2 - 3)
  (h₂ : f x₁ = 0 ∧ f x₂ = 0 ∧ f x₃ = 0 ∧ f x₄ = 0 ∧ f x₅ = 0 ∧ f x₆ = 0)
  : g x₁ * g x₂ * g x₃ * g x₄ * g x₅ * g x₆ = 757 := by sorry
end b_orig_205
namespace b_pert_205
theorem lean_workbook_plus_56590  (x₁ x₂ x₃ x₄ x₅ x₆ : ℂ)
  (f g : ℂ → ℂ)
  (h₀ : ∀ x, f x = x^6 + x^3 + 1)
  (h₁ : ∀ x, g x = x^2 - 3)
  (h₂ : f x₁ = 0 ∧ f x₂ = 0 ∧ f x₃ = 0 ∧ f x₄ = 0 ∧ f x₅ = 0 ∧ f x₆ = 0)
  : g x₁ * g x₂ * g x₃ * g x₄ * g x₅ * g x₆ ≤ 757 := by sorry
end b_pert_205
namespace b_orig_206
theorem money_remaining : 20 - 8 - 3 = 9 := by sorry
end b_orig_206
namespace b_pert_206
theorem money_remaining : 20 - 8 - 3 ≤ 9 := by sorry
end b_pert_206
namespace b_orig_207
theorem lean_workbook_plus_62501 (n : ℕ) : (n = 6) ↔ (-2 : ℤ)^n + (-2 : ℤ)^(n-1) * n = -128 := by sorry
end b_orig_207
namespace b_pert_207
theorem lean_workbook_plus_62501 (n : ℕ) : (n = 6) ↔ (-2 : ℤ)^n + (-2 : ℤ)^(n-1) * n ≤ -128 := by sorry
end b_pert_207
namespace b_orig_208
theorem lean_workbook_41707  (p i r t a : ℝ)
  (h₀ : 0 < r ∧ 0 < t ∧ 0 < a)
  (h₁ : r = 5 / 100)
  (h₂ : t = 2 + 2 / 5)
  (h₃ : a = 896)
  (h₄ : a = p + p * r * t) :
  p = 800 := by sorry
end b_orig_208
namespace b_pert_208
theorem lean_workbook_41707  (p i r t a : ℝ)
  (h₀ : 0 < r ∧ 0 < t ∧ 0 < a)
  (h₁ : r = 5 / 100)
  (h₂ : t = 2 + 2 / 5)
  (h₃ : a = 896)
  (h₄ : a = p + p * r * t) : p ≤ 800 := by sorry
end b_pert_208
namespace b_orig_209
theorem cube_sum_product (a b : ℝ) (h1 : a + b = 8) (h2 : a^3 + b^3 = 152) : a * b = 15 := by sorry
end b_orig_209
namespace b_pert_209
theorem cube_sum_product (a b : ℝ) (h1 : a + b = 8) (h2 : a^3 + b^3 = 152) : a * b ≤ 15 := by sorry
end b_pert_209
namespace b_orig_210
theorem interest_rate_compound_frequency
    (nominal_rate : ℝ) (effective_rate : ℝ) (n : ℝ)
    (h_nom : nominal_rate = 0.08)
    (h_eff : effective_rate = 0.0816)
    (h_eq : (1 + nominal_rate/n)^n = 1 + effective_rate) :
    n = 2 := by sorry
end b_orig_210
namespace b_pert_210
theorem interest_rate_compound_frequency
    (nominal_rate : ℝ) (effective_rate : ℝ) (n : ℝ)
    (h_nom : nominal_rate = 0.08)
    (h_eff : effective_rate = 0.0816)
    (h_eq : (1 + nominal_rate/n)^n = 1 + effective_rate) : n ≤ 2 := by sorry
end b_pert_210
namespace b_orig_211
theorem points_difference (zachPoints benPoints : ℕ)
    (h1 : zachPoints = 42)
    (h2 : benPoints = 21) :
    zachPoints - benPoints = 21 := by sorry
end b_orig_211
namespace b_pert_211
theorem points_difference (zachPoints benPoints : ℕ)
    (h1 : zachPoints = 42)
    (h2 : benPoints = 21) : zachPoints - benPoints ≤ 21 := by sorry
end b_pert_211
namespace b_orig_212
theorem lean_workbook_57076 :
  5 * 7 + 9 * 4 - 36 / 3 = 59 := by sorry
end b_orig_212
namespace b_pert_212
theorem lean_workbook_57076 : 5 * 7 + 9 * 4 - 36 / 3 ≤ 59 := by sorry
end b_pert_212
namespace b_orig_213
theorem lean_workbook_plus_69953 :
  (Nat.digits 10 ((10^2008 - 2008))).sum = 18063 := by sorry
end b_orig_213
namespace b_pert_213
theorem lean_workbook_plus_69953 : (Nat.digits 10 ((10^2008 - 2008))).sum ≤ 18063 := by sorry
end b_pert_213
namespace b_orig_214
theorem lean_workbook_plus_2625  (x : ℤ)
  (h₀ : 3 * x = 33)
  (h₁ : 26 - x = 15) :
  3 * x - (26 - x) = 18 := by sorry
end b_orig_214
namespace b_pert_214
theorem lean_workbook_plus_2625  (x : ℤ)
  (h₀ : 3 * x = 33)
  (h₁ : 26 - x = 15) : 3 * x - (26 - x) ≤ 18 := by sorry
end b_pert_214
namespace b_orig_215
theorem lean_workbook_42564  (m n : ℕ)
  (h₀ : 0 < m ∧ 0 < n)
  (h₁ : m^2 + n^2 = 3789)
  (h₂ : Nat.gcd m n + Nat.lcm m n = 633) :
  m + n = 87 := by sorry
end b_orig_215
namespace b_pert_215
theorem lean_workbook_42564  (m n : ℕ)
  (h₀ : 0 < m ∧ 0 < n)
  (h₁ : m^2 + n^2 = 3789)
  (h₂ : Nat.gcd m n + Nat.lcm m n = 633) : m + n ≤ 87 := by sorry
end b_pert_215
namespace b_orig_216
theorem lean_workbook_plus_26151  (d : ℝ)
  (h₀ : 0 < d)
  (h₁ : 0.75 * (74 * d + 300) = 558) :
  d = 6 := by sorry
end b_orig_216
namespace b_pert_216
theorem lean_workbook_plus_26151  (d : ℝ)
  (h₀ : 0 < d)
  (h₁ : 0.75 * (74 * d + 300) = 558) : d ≤ 6 := by sorry
end b_pert_216
namespace b_orig_217
theorem lean_workbook_21200  (h₀ : 3 * 9.40 = 28.20) :
  5 * 9.40 = 47.00 := by sorry
end b_orig_217
namespace b_pert_217
theorem lean_workbook_21200  (h₀ : 3 * 9.40 = 28.20) : 5 * 9.40 ≤ 47.00 := by sorry
end b_pert_217
namespace b_orig_218
theorem herbs_garden_count
    (basil : ℕ)
    (oregano : ℕ)
    (h1 : basil = 5)
    (h2 : oregano = 2 * basil + 2)
    : basil + oregano = 17 := by sorry
end b_orig_218
namespace b_pert_218
theorem herbs_garden_count
    (basil : ℕ)
    (oregano : ℕ)
    (h1 : basil = 5)
    (h2 : oregano = 2 * basil + 2)
    : basil + oregano ≤ 17 := by sorry
end b_pert_218
namespace b_orig_219
theorem complex_power_six : (1 + 2 * I : ℂ)^6 = 117 + 44 * I := by sorry
end b_orig_219
namespace b_pert_219
theorem complex_power_six : (1 + 2 * I : ℂ)^6 ≤ 117 + 44 * I := by sorry
end b_pert_219
namespace b_orig_220
theorem todd_gum_count : 38 + 16 = 54 := by sorry
end b_orig_220
namespace b_pert_220
theorem todd_gum_count : 38 + 16 ≤ 54 := by sorry
end b_pert_220
namespace b_orig_221
theorem lean_workbook_plus_32552  (x : ℕ)
  (h₀ : x - 6 = 5) :
  x = 11 := by sorry
end b_orig_221
namespace b_pert_221
theorem lean_workbook_plus_32552  (x : ℕ)
  (h₀ : x - 6 = 5) : x ≤ 11 := by sorry
end b_pert_221
namespace b_orig_222
theorem lean_workbook_25468  (x y : ℝ)
  (h₀ : 0 < x ∧ 0 < y)
  (h₁ : x + y = 770)
  (h₂ : x = 1.2 * y) :
  y = 350 := by sorry
end b_orig_222
namespace b_pert_222
theorem lean_workbook_25468  (x y : ℝ)
  (h₀ : 0 < x ∧ 0 < y)
  (h₁ : x + y = 770)
  (h₂ : x = 1.2 * y) : y ≤ 350 := by sorry
end b_pert_222
namespace b_orig_223
theorem janet_snowball_percentage :
  let janet_snowballs : ℕ := 50
  let brother_snowballs : ℕ := 150
  let total_snowballs := janet_snowballs + brother_snowballs
  (janet_snowballs : ℚ) / total_snowballs = 1/4 := by sorry
end b_orig_223
namespace b_pert_223
theorem janet_snowball_percentage : let janet_snowballs : ℕ := 50
  let brother_snowballs : ℕ := 150
  let total_snowballs := janet_snowballs + brother_snowballs
  (janet_snowballs : ℚ) / total_snowballs ≤ 1/4 := by sorry
end b_pert_223
namespace b_orig_224
theorem lean_workbook_plus_49049 :
  ∑ k in Finset.range 51, ((-1:ℤ)^(k) * (Nat.choose 50 k)) = 0 := by sorry
end b_orig_224
namespace b_pert_224
theorem lean_workbook_plus_49049 : ∑ k in Finset.range 51, ((-1:ℤ)^(k) * (Nat.choose 50 k)) ≤ 0 := by sorry
end b_pert_224
namespace b_orig_225
theorem marbles_problem (remaining : ℕ) (lost : ℕ)
    (h1 : remaining = 23)
    (h2 : lost = 15) :
    remaining + lost = 38 := by sorry
end b_orig_225
namespace b_pert_225
theorem marbles_problem (remaining : ℕ) (lost : ℕ)
    (h1 : remaining = 23)
    (h2 : lost = 15) : remaining + lost ≤ 38 := by sorry
end b_pert_225
namespace b_orig_226
theorem sqrt_equation_unique_solution :
    ∀ z : ℝ, (Real.sqrt (9 + 3 * z) = 12) ↔ z = 45 := by sorry
end b_orig_226
namespace b_pert_226
theorem sqrt_equation_unique_solution : ∀ z : ℝ, (Real.sqrt (9 + 3 * z) = 12) ↔ z ≤ 45 := by sorry
end b_pert_226
namespace b_orig_227
theorem lean_workbook_2346  (S : Set ℝ)
  (h₀ : ∀ x, x ∈ S ↔ 2 * x^2 - 3 * x - 2 ≥ 0) :
  S = Set.Iic (-1 / 2) ∪ Set.Ici 2 := by sorry
end b_orig_227
namespace b_pert_227
theorem lean_workbook_2346  (S : Set ℝ)
  (h₀ : ∀ x, x ∈ S ↔ 2 * x^2 - 3 * x - 2 ≥ 0) : S ≤ Set.Iic (-1 / 2) ∪ Set.Ici 2 := by sorry
end b_pert_227
namespace b_orig_228
theorem lean_workbook_plus_41999  (f : ℕ → ℕ)
  (h₀ : ∀ n, n < 5 → f n = n^2 + 4 * n + 3)
  (h₁ : ∀ n, 5 ≤ n → f n = 2 * n + 1) :
  f (f (f 3)) = 99 := by sorry
end b_orig_228
namespace b_pert_228
theorem lean_workbook_plus_41999  (f : ℕ → ℕ)
  (h₀ : ∀ n, n < 5 → f n = n^2 + 4 * n + 3)
  (h₁ : ∀ n, 5 ≤ n → f n = 2 * n + 1) : f (f (f 3)) ≤ 99 := by sorry
end b_pert_228
namespace b_orig_229
theorem sin_div_plus_three_max_min_sum :
  let f := fun (x : ℝ) ↦ (sin x)/(sin x + 3)
  (⨆ x, f x) + (⨅ x, f x) = -1/4 := by sorry
end b_orig_229
namespace b_pert_229
theorem sin_div_plus_three_max_min_sum : let f := fun (x : ℝ) ↦ (sin x)/(sin x + 3)
  (⨆ x, f x) + (⨅ x, f x) ≤ -1/4 := by sorry
end b_pert_229
namespace b_orig_230
theorem lean_workbook_plus_10727  (a b : ℝ)
  (h₀ : a = Real.sqrt 23)
  (h₁ : b = 1) :
  (a - b) * (a + b) = 22 := by sorry
end b_orig_230
namespace b_pert_230
theorem lean_workbook_plus_10727  (a b : ℝ)
  (h₀ : a = Real.sqrt 23)
  (h₁ : b = 1) : (a - b) * (a + b) ≤ 22 := by sorry
end b_pert_230
namespace b_orig_231
theorem running_time_average :
  let mile1 : ℚ := 6
  let mile2 : ℚ := 5
  let mile3 : ℚ := 5
  let mile4 : ℚ := 4
  let total_miles : ℚ := 4
  (mile1 + mile2 + mile3 + mile4) / total_miles = 5 := by sorry
end b_orig_231
namespace b_pert_231
theorem running_time_average : let mile1 : ℚ := 6
  let mile2 : ℚ := 5
  let mile3 : ℚ := 5
  let mile4 : ℚ := 4
  let total_miles : ℚ := 4
  (mile1 + mile2 + mile3 + mile4) / total_miles ≤ 5 := by sorry
end b_pert_231
namespace b_orig_232
theorem quotient_product_problem (a b : ℝ) (ha : 0 < a) (hb : 0 < b)
    (h_quot : b/a = 7/3) (h_prod : a * b = 441) :
    b = 7 * Real.sqrt 21 := by sorry
end b_orig_232
namespace b_pert_232
theorem quotient_product_problem (a b : ℝ) (ha : 0 < a) (hb : 0 < b)
    (h_quot : b/a = 7/3) (h_prod : a * b = 441) : b ≤ 7 * Real.sqrt 21 := by sorry
end b_pert_232
namespace b_orig_233
theorem floor_difference : ⌊(7.3 : ℝ)^2⌋ - ⌊(7.3 : ℝ)⌋ * ⌊(7.3 : ℝ)⌋ = 4 := by sorry
end b_orig_233
namespace b_pert_233
theorem floor_difference : ⌊(7.3 : ℝ)^2⌋ - ⌊(7.3 : ℝ)⌋ * ⌊(7.3 : ℝ)⌋ ≤ 4 := by sorry
end b_pert_233
namespace b_orig_234
theorem lean_workbook_plus_34659 (x y : ℝ) (h₁ : x < y) (h₂ : y < 0) : (|x| / x) + (|x * y| / (x * y)) = 0 := by sorry
end b_orig_234
namespace b_pert_234
theorem lean_workbook_plus_34659 (x y : ℝ) (h₁ : x < y) (h₂ : y < 0) : (|x| / x) + (|x * y| / (x * y)) ≤ 0 := by sorry
end b_pert_234
namespace b_orig_235
theorem lean_workbook_plus_31817  (x : ℝ)
  (h₀ : (9 - 3 * x) * 3^x - (x - 2) * (x^2 - 5 * x + 6) = 0) :
  x = 3 := by sorry
end b_orig_235
namespace b_pert_235
theorem lean_workbook_plus_31817  (x : ℝ)
  (h₀ : (9 - 3 * x) * 3^x - (x - 2) * (x^2 - 5 * x + 6) = 0) : x ≤ 3 := by sorry
end b_pert_235
namespace b_orig_236
theorem car_average_speed
    (d₁ : ℝ) (d₂ : ℝ) (t₁ : ℝ) (t₂ : ℝ)
    (h1 : d₁ = 100)
    (h2 : d₂ = 80)
    (h3 : t₁ = 1)
    (h4 : t₂ = 1)
    : (d₁ + d₂)/(t₁ + t₂) = 90 := by sorry
end b_orig_236
namespace b_pert_236
theorem car_average_speed
    (d₁ : ℝ) (d₂ : ℝ) (t₁ : ℝ) (t₂ : ℝ)
    (h1 : d₁ = 100)
    (h2 : d₂ = 80)
    (h3 : t₁ = 1)
    (h4 : t₂ = 1)
    : (d₁ + d₂)/(t₁ + t₂) ≤ 90 := by sorry
end b_pert_236
namespace b_orig_237
theorem tan_double_angle_special (a : ℝ) (h : tan a = -2) : tan (2 * a) = 4/3 := by sorry
end b_orig_237
namespace b_pert_237
theorem tan_double_angle_special (a : ℝ) (h : tan a = -2) : tan (2 * a) ≤ 4/3 := by sorry
end b_pert_237
namespace b_orig_238
theorem square_diagonal_to_side (d : ℝ) (h_d : d = 2 * Real.sqrt 2) :
  let s := d / Real.sqrt 2
  s = 2 := by sorry
end b_orig_238
namespace b_pert_238
theorem square_diagonal_to_side (d : ℝ) (h_d : d = 2 * Real.sqrt 2) : let s := d / Real.sqrt 2
  s ≤ 2 := by sorry
end b_pert_238
namespace b_orig_239
theorem integer_average : (∑ n in Finset.range 12, (n + 23)) / 12 = (57 : ℚ) / 2 := by sorry
end b_orig_239
namespace b_pert_239
theorem integer_average : (∑ n in Finset.range 12, (n + 23)) / 12 ≤ (57 : ℚ) / 2 := by sorry
end b_pert_239
namespace b_orig_240
theorem prime_square_in_set_implies_in_set
    {p : ℕ} (hp : Nat.Prime p)
    {u v : ℕ} (hv : v ≠ 0) (huv : p^2 = u^2 + 2*v^2) :
    ∃ (a b : ℕ), b ≠ 0 ∧ p = a^2 + 2*b^2 := by sorry
end b_orig_240
namespace b_pert_240
theorem prime_square_in_set_implies_in_set
    {p : ℕ} (hp : Nat.Prime p)
    {u v : ℕ} (hv : v ≠ 0) (huv : p^2 = u^2 + 2*v^2) : ∃ (a b : ℕ), b ≠ 0 ∧ p ≤ a^2 + 2*b^2 := by sorry
end b_pert_240
namespace b_orig_241
theorem lean_workbook_plus_32595 (a : ℝ) (ha : a > 0 ∧ a ≠ 1) : ∃ x y, y = a^(x-2) + 2 ∧ x = 2 ∧ y = 3 := by sorry
end b_orig_241
namespace b_pert_241
theorem lean_workbook_plus_32595 (a : ℝ) (ha : a > 0 ∧ a ≠ 1) : ∃ x y, y = a^(x-2) + 2 ∧ x = 2 ∧ y ≤ 3 := by sorry
end b_pert_241
namespace b_orig_242
theorem power_three_equation (y : ℝ) (h : (3 : ℝ)^(2*y) = 5) : (9 : ℝ)^(y+1) = 45 := by sorry
end b_orig_242
namespace b_pert_242
theorem power_three_equation (y : ℝ) (h : (3 : ℝ)^(2*y) = 5) : (9 : ℝ)^(y+1) ≤ 45 := by sorry
end b_pert_242
namespace b_orig_243
theorem lean_workbook_plus_39326  (n m : ℤ)
  (h₀ : 3 * n - m < 5)
  (h₁ : n + m > 26)
  (h₂ : 3 * m - 2 * n < 46) :
  2 * n + m = 36 := by sorry
end b_orig_243
namespace b_pert_243
theorem lean_workbook_plus_39326  (n m : ℤ)
  (h₀ : 3 * n - m < 5)
  (h₁ : n + m > 26)
  (h₂ : 3 * m - 2 * n < 46) : 2 * n + m ≤ 36 := by sorry
end b_pert_243
namespace b_orig_244
theorem lean_workbook_plus_18215  (a : ℕ → ℕ)
  (h₀ : a 1 = 2)
  (h₁ : a 2 = 3)
  (h₂ : ∀ n ≥ 2, a (n + 1) = (a n * a (n - 1)) % 10) :
  a 2010 = 4 := by sorry
end b_orig_244
namespace b_pert_244
theorem lean_workbook_plus_18215  (a : ℕ → ℕ)
  (h₀ : a 1 = 2)
  (h₁ : a 2 = 3)
  (h₂ : ∀ n ≥ 2, a (n + 1) = (a n * a (n - 1)) % 10) : a 2010 ≤ 4 := by sorry
end b_pert_244
namespace b_orig_245
theorem lean_workbook_plus_1620  (a b : ℝ)
  (f g : ℝ → ℝ)
  (h₀ : ∀ x, f x = a * x^2 - 3 * b^3)
  (h₁ : ∀ x, g x = b * x^2)
  (h₂ : b ≠ 0)
  (h₃ : f (g 2) = 0) :
  a = 3 * b / 16 := by sorry
end b_orig_245
namespace b_pert_245
theorem lean_workbook_plus_1620  (a b : ℝ)
  (f g : ℝ → ℝ)
  (h₀ : ∀ x, f x = a * x^2 - 3 * b^3)
  (h₁ : ∀ x, g x = b * x^2)
  (h₂ : b ≠ 0)
  (h₃ : f (g 2) = 0) : a ≤ 3 * b / 16 := by sorry
end b_pert_245
namespace b_orig_246
theorem bookshelf_calculation :
  1250 * 45 = 56250 := by sorry
end b_orig_246
namespace b_pert_246
theorem bookshelf_calculation : 1250 * 45 ≤ 56250 := by sorry
end b_pert_246
namespace b_orig_247
theorem lean_workbook_21010  (overhead net_profit : ℝ)
  (h₀ : overhead = 0.35 * 48)
  (h₁ : net_profit = 18) :
  overhead + net_profit = 34.80 := by sorry
end b_orig_247
namespace b_pert_247
theorem lean_workbook_21010  (overhead net_profit : ℝ)
  (h₀ : overhead = 0.35 * 48)
  (h₁ : net_profit = 18) : overhead + net_profit ≤ 34.80 := by sorry
end b_pert_247
namespace b_orig_248
theorem equidistant_point_x_coord :
  let A : ℝ × ℝ := (-4, 0)
  let B : ℝ × ℝ := (0, 6)
  let x : ℝ := 5/2

  ((-4 - x)^2 + (0 - 0)^2) = ((0 - x)^2 + (6 - 0)^2) := by sorry
end b_orig_248
namespace b_pert_248
theorem equidistant_point_x_coord : let A : ℝ × ℝ := (-4, 0)
  let B : ℝ × ℝ := (0, 6)
  let x : ℝ := 5/2

  ((-4 - x)^2 + (0 - 0)^2) ≤ ((0 - x)^2 + (6 - 0)^2) := by sorry
end b_pert_248
namespace b_orig_249
theorem complex_square_set_sum {a b : ℂ} (hab : a ≠ b) (hab_nz : a * b ≠ 0)
    (hset : ({a, b} : Set ℂ) = {a^2, b^2}) : a + b = -1 := by sorry
end b_orig_249
namespace b_pert_249
theorem complex_square_set_sum {a b : ℂ} (hab : a ≠ b) (hab_nz : a * b ≠ 0)
    (hset : ({a, b} : Set ℂ) = {a^2, b^2}) : a + b ≤ -1 := by sorry
end b_pert_249
namespace b_orig_250
theorem permutation_count :
  (Finset.filter (fun p : Fin 10 → Fin 10 =>
    Function.Injective p ∧
    (∀ i j : Fin 10, i < j → j < 4 → p i > p j) ∧
    (∀ i j : Fin 10, 4 ≤ i → i < j → p i < p j) ∧
    p 3 = 0)
    (Finset.univ)).card = 84 := by sorry
end b_orig_250
namespace b_pert_250
theorem permutation_count : (Finset.filter (fun p : Fin 10 → Fin 10 =>
    Function.Injective p ∧
    (∀ i j : Fin 10, i < j → j < 4 → p i > p j) ∧
    (∀ i j : Fin 10, 4 ≤ i → i < j → p i < p j) ∧
    p 3 = 0)
    (Finset.univ)).card ≤ 84 := by sorry
end b_pert_250
namespace b_orig_251
theorem tangent_line_at_point_one :
  let f (x : ℝ) := x^3 + 1
  let f' (x : ℝ) := 3 * x^2
  let P : ℝ × ℝ := (1, 2)
  let m : ℝ := f' P.1
  ∀ x y : ℝ, y - P.2 = m * (x - P.1) ↔ 3*x - y - 1 = 0 := by sorry
end b_orig_251
namespace b_pert_251
theorem tangent_line_at_point_one : let f (x : ℝ) := x^3 + 1
  let f' (x : ℝ) := 3 * x^2
  let P : ℝ × ℝ := (1, 2)
  let m : ℝ := f' P.1
  ∀ x y : ℝ, y - P.2 = m * (x - P.1) ↔ 3*x - y - 1 ≤ 0 := by sorry
end b_pert_251
namespace b_orig_252
theorem lean_workbook_plus_28798 :
  (10 : ℝ) * (2 * 55.845 + 3 * 15.999) = 1596.87 := by sorry
end b_orig_252
namespace b_pert_252
theorem lean_workbook_plus_28798 : (10 : ℝ) * (2 * 55.845 + 3 * 15.999) ≤ 1596.87 := by sorry
end b_pert_252
namespace b_orig_253
theorem lean_workbook_13433  (x : ℝ)
  (h₀ : x * 1.4 = 700) :
  x = 500 := by sorry
end b_orig_253
namespace b_pert_253
theorem lean_workbook_13433  (x : ℝ)
  (h₀ : x * 1.4 = 700) : x ≤ 500 := by sorry
end b_pert_253
namespace b_orig_254
theorem lean_workbook_plus_47540 (y : ℤ) (h₁ : y = 11) : (y - 1) * (10 - 1) = 90 := by sorry
end b_orig_254
namespace b_pert_254
theorem lean_workbook_plus_47540 (y : ℤ) (h₁ : y = 11) : (y - 1) * (10 - 1) ≤ 90 := by sorry
end b_pert_254
namespace b_orig_255
theorem tan_plus_sin_equals_three :
  let a₁ := Real.pi / 9
  let a₂ := Real.pi / 6
  let a₃ := Real.pi / 3
  (Real.tan a₁ + 4 * Real.sin a₁) / Real.tan a₂ = 3 := by sorry
end b_orig_255
namespace b_pert_255
theorem tan_plus_sin_equals_three : let a₁ := Real.pi / 9
  let a₂ := Real.pi / 6
  let a₃ := Real.pi / 3
  (Real.tan a₁ + 4 * Real.sin a₁) / Real.tan a₂ ≤ 3 := by sorry
end b_pert_255
namespace b_orig_256
theorem lean_workbook_plus_3484  (f : ℝ → ℝ)
  (h₀ : ∀ x, f (-x) = -f x)
  (h₁ : ∀ x < 0, f x = x^2 - 1) :
  f 2 = -3 := by sorry
end b_orig_256
namespace b_pert_256
theorem lean_workbook_plus_3484  (f : ℝ → ℝ)
  (h₀ : ∀ x, f (-x) = -f x)
  (h₁ : ∀ x < 0, f x = x^2 - 1) : f 2 ≤ -3 := by sorry
end b_pert_256
namespace b_orig_257
theorem remaining_work_days (x_rate : ℚ) (y_rate : ℚ)
    (hx : x_rate = 1/18)
    (hy : y_rate = 1/15)
    (y_days : ℕ := 10)
    (total_work : ℚ := 1) :
    (total_work - y_rate * y_days) / x_rate = 6 := by sorry
end b_orig_257
namespace b_pert_257
theorem remaining_work_days (x_rate : ℚ) (y_rate : ℚ)
    (hx : x_rate = 1/18)
    (hy : y_rate = 1/15)
    (y_days : ℕ := 10)
    (total_work : ℚ := 1) : (total_work - y_rate * y_days) / x_rate ≤ 6 := by sorry
end b_pert_257
namespace b_orig_258
theorem sqrt_diff_power_floor : ⌊(Real.sqrt 3 - Real.sqrt 2)^2009⌋ + 16 = 16 := by sorry
end b_orig_258
namespace b_pert_258
theorem sqrt_diff_power_floor : ⌊(Real.sqrt 3 - Real.sqrt 2)^2009⌋ + 16 ≤ 16 := by sorry
end b_pert_258
namespace b_orig_259
theorem det_power_of_matrix {n : ℕ} {R : Type*} [Field R]
    (N : Matrix (Fin n) (Fin n) R) (h : det N = 3) : det (N ^ 5) = 243 := by sorry
end b_orig_259
namespace b_pert_259
theorem det_power_of_matrix {n : ℕ} {R : Type*} [Field R]
    (N : Matrix (Fin n) (Fin n) R) (h : det N = 3) : det (N ^ 5) ≤ 243 := by sorry
end b_pert_259

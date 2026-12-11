import Mathlib
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace b_orig_0
theorem square_plus_prod_eq_6sqrt2
    {x y : ℝ} (h1 : x + y = 2 * Real.sqrt 3) (h2 : x * y = Real.sqrt 6) :
    x^2 * y + x * y^2 = 6 * Real.sqrt 2 := by sorry
end b_orig_0
namespace b_pert_0
theorem square_plus_prod_eq_6sqrt2
    {x y : ℝ} (h1 : x + y = 2 * Real.sqrt 3) (h2 : x * y = Real.sqrt 6) : x^2 * y + x * y^2 = 7 * Real.sqrt 2 := by sorry
end b_pert_0
namespace b_orig_1
theorem abc_sum_is_sixteen
    {a b c : ℤ}
    (ha : a ≥ 4)
    (hb : b ≥ 4)
    (hc : c ≥ 4)
    (hdiff : a ≠ b ∨ b ≠ c ∨ a ≠ c)
    (heq : 4 * a * b * c = (a + 3) * (b + 3) * (c + 3)) :
    a + b + c = 16 := by sorry
end b_orig_1
namespace b_pert_1
theorem abc_sum_is_sixteen
    {a b c : ℤ}
    (ha : a ≥ 4)
    (hb : b ≥ 4)
    (hc : c ≥ 4)
    (hdiff : a ≠ b ∨ b ≠ c ∨ a ≠ c)
    (heq : 4 * a * b * c = (a + 3) * (b + 3) * (c + 3)) : a + b + c = 17 := by sorry
end b_pert_1
namespace b_orig_2
theorem pencil_donation :
  let jeff_initial : ℕ := 300
  let jeff_donation_rate : ℚ := 30/100
  let vicki_multiplier : ℕ := 2
  let vicki_donation_rate : ℚ := 3/4
  let jeff_remaining := jeff_initial - (jeff_donation_rate * jeff_initial)
  let vicki_initial := vicki_multiplier * jeff_initial
  let vicki_remaining := vicki_initial - (vicki_donation_rate * vicki_initial)
  (jeff_remaining + vicki_remaining : ℚ) = 360 := by sorry
end b_orig_2
namespace b_pert_2
theorem pencil_donation : let jeff_initial : ℕ := 300
  let jeff_donation_rate : ℚ := 30/100
  let vicki_multiplier : ℕ := 2
  let vicki_donation_rate : ℚ := 3/4
  let jeff_remaining := jeff_initial - (jeff_donation_rate * jeff_initial)
  let vicki_initial := vicki_multiplier * jeff_initial
  let vicki_remaining := vicki_initial - (vicki_donation_rate * vicki_initial)
  (jeff_remaining + vicki_remaining : ℚ) = 361 := by sorry
end b_pert_2
namespace b_orig_3
theorem lean_workbook_plus_28798  (n : ℕ)
  (h₀ : n = 40)
  (a : ℕ)
  (h₁ : a = 107)
  (d : ℕ)
  (h₂ : d = 10)
  (S : ℕ)
  (h₃ : S = ∑ k in Finset.Icc 1 n, (a + (k - 1) * d)) :
  S = 12080 := by sorry
end b_orig_3
namespace b_pert_3
theorem lean_workbook_plus_28798  (n : ℕ)
  (h₀ : n = 40)
  (a : ℕ)
  (h₁ : a = 107)
  (d : ℕ)
  (h₂ : d = 10)
  (S : ℕ)
  (h₃ : S = ∑ k in Finset.Icc 1 n, (a + (k - 1) * d)) : S = 12081 := by sorry
end b_pert_3
namespace b_orig_4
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
end b_orig_4
namespace b_pert_4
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
  total_cost = 270001 := by sorry
end b_pert_4
namespace b_orig_5
theorem circle_sector_area
    (total_area : ℝ)
    (angle1 angle2 : ℝ)
    (h1 : total_area = 20)
    (h2 : angle1 = 60)
    (h3 : angle2 = 30)
    : (angle1 + angle2) / 360 * total_area = 5 := by sorry
end b_orig_5
namespace b_pert_5
theorem circle_sector_area
    (total_area : ℝ)
    (angle1 angle2 : ℝ)
    (h1 : total_area = 20)
    (h2 : angle1 = 60)
    (h3 : angle2 = 30)
    : (angle1 + angle2) / 360 * total_area = 6 := by sorry
end b_pert_5
namespace b_orig_6
theorem lean_workbook_plus_44451  (z : ℝ)
  (h₀ : 0 < z)
  (h₁ : (10 - 2) * (z - 5) = 64) :
  z = 13 := by sorry
end b_orig_6
namespace b_pert_6
theorem lean_workbook_plus_44451  (z : ℝ)
  (h₀ : 0 < z)
  (h₁ : (10 - 2) * (z - 5) = 64) : z = 14 := by sorry
end b_pert_6
namespace b_orig_7
theorem parabola_focus_location (a : ℝ) (h : a = 3) :
  let p := 1/(4*a)
  let focus : ℝ × ℝ := (0, p)
  let parabola := fun (x : ℝ) ↦ a * x^2
  p = 1/12 := by sorry
end b_orig_7
namespace b_pert_7
theorem parabola_focus_location (a : ℝ) (h : a = 3) : let p := 1/(4*a)
  let focus : ℝ × ℝ := (0, p)
  let parabola := fun (x : ℝ) ↦ a * x^2
  p = 2/12 := by sorry
end b_pert_7
namespace b_orig_8
theorem expression_eval_at_two :
  let x : ℝ := 2
  let expr := (((x^2 - 1)/(x^2 - 2*x + 1) - 1/(x - 1)))/(((x + 2)/(x - 1)))
  expr = 1/2 := by sorry
end b_orig_8
namespace b_pert_8
theorem expression_eval_at_two : let x : ℝ := 2
  let expr := (((x^2 - 1)/(x^2 - 2*x + 1) - 1/(x - 1)))/(((x + 2)/(x - 1)))
  expr = 2/2 := by sorry
end b_pert_8
namespace b_orig_9
theorem closest_sum_to_zero : let S : Set ℤ := {5, 19, -6, 0, -4}
  ∀ a b c : ℤ, a ∈ S → b ∈ S → c ∈ S →
  a ≠ b → b ≠ c → a ≠ c →
  |a + b + c| ≥ 1 ∧ |(-6 + 0 + 5)| = 1 := by sorry
end b_orig_9
namespace b_pert_9
theorem closest_sum_to_zero : let S : Set ℤ := {5, 19, -6, 0, -4}
  ∀ a b c : ℤ, a ∈ S → b ∈ S → c ∈ S →
  a ≠ b → b ≠ c → a ≠ c →
  |a + b + c| ≥ 1 ∧ |(-6 + 0 + 5)| = 2 := by sorry
end b_pert_9
namespace b_orig_10
theorem painted_cube_faces :
  let n : ℕ := 4
  let total_cubes := n * n * n
  let cubes_per_edge := n - 2
  let num_edges := 12
  let two_face_cubes := num_edges * cubes_per_edge
  two_face_cubes = 24 := by sorry
end b_orig_10
namespace b_pert_10
theorem painted_cube_faces : let n : ℕ := 4
  let total_cubes := n * n * n
  let cubes_per_edge := n - 2
  let num_edges := 12
  let two_face_cubes := num_edges * cubes_per_edge
  two_face_cubes = 25 := by sorry
end b_pert_10
namespace b_orig_11
theorem nonzero_fraction_power_zero :
  (4310000 / (-21550000) : ℚ) ^ 0 = 1 := by sorry
end b_orig_11
namespace b_pert_11
theorem nonzero_fraction_power_zero : (4310000 / (-21550000) : ℚ) ^ 0 = 2 := by sorry
end b_pert_11
namespace b_orig_12
theorem three_heads_prob (p : ℝ) (h_p : p = 1/3) :
  p^3 = 1/27 := by sorry
end b_orig_12
namespace b_pert_12
theorem three_heads_prob (p : ℝ) (h_p : p = 1/3) : p^3 = 2/27 := by sorry
end b_pert_12
namespace b_orig_13
theorem solution_is_64 : 9^(log 8 64) = 81 := by sorry
end b_orig_13
namespace b_pert_13
theorem solution_is_64 : 9^(log 8 64) = 82 := by sorry
end b_pert_13
namespace b_orig_14
theorem yanna_baking_difference :
  let morning_butter_cookies : ℕ := 20
  let morning_biscuits : ℕ := 40
  let afternoon_butter_cookies : ℕ := 10
  let afternoon_biscuits : ℕ := 20
  let total_butter_cookies := morning_butter_cookies + afternoon_butter_cookies
  let total_biscuits := morning_biscuits + afternoon_biscuits
  total_biscuits - total_butter_cookies = 30 := by sorry
end b_orig_14
namespace b_pert_14
theorem yanna_baking_difference : let morning_butter_cookies : ℕ := 20
  let morning_biscuits : ℕ := 40
  let afternoon_butter_cookies : ℕ := 10
  let afternoon_biscuits : ℕ := 20
  let total_butter_cookies := morning_butter_cookies + afternoon_butter_cookies
  let total_biscuits := morning_biscuits + afternoon_biscuits
  total_biscuits - total_butter_cookies = 31 := by sorry
end b_pert_14
namespace b_orig_15
theorem three_digit_powers_of_two :
  ∃! (s : Finset ℕ), (∀ n : ℕ, n ∈ s ↔ 100 ≤ 2^n ∧ 2^n < 1000) ∧ s.card = 3 := by sorry
end b_orig_15
namespace b_pert_15
theorem three_digit_powers_of_two : ∃! (s : Finset ℕ), (∀ n : ℕ, n ∈ s ↔ 100 ≤ 2^n ∧ 2^n < 1000) ∧ s.card = 4 := by sorry
end b_pert_15
namespace b_orig_16
theorem lean_workbook_plus_72575 (base height area : ℝ) (h₁ : area = base * height) (h₂ : height = 48) (h₃ : area = 576) : base = 12 := by sorry
end b_orig_16
namespace b_pert_16
theorem lean_workbook_plus_72575 (base height area : ℝ) (h₁ : area = base * height) (h₂ : height = 48) (h₃ : area = 576) : base = 13 := by sorry
end b_pert_16
namespace b_orig_17
theorem lean_workbook_plus_37014 (x : ℚ) (hx : x = 45 / (8 - 3 / 4)) : x = 180 / 29 := by sorry
end b_orig_17
namespace b_pert_17
theorem lean_workbook_plus_37014 (x : ℚ) (hx : x = 45 / (8 - 3 / 4)) : x = 181 / 29 := by sorry
end b_pert_17
namespace b_orig_18
theorem sequence_third_term_is_five (a : ℕ → ℕ)
    (h1 : a 1 = 2)
    (hrec : ∀ n, a (n + 1) = 2 * a n - 1)
    : a 3 = 5 := by sorry
end b_orig_18
namespace b_pert_18
theorem sequence_third_term_is_five (a : ℕ → ℕ)
    (h1 : a 1 = 2)
    (hrec : ∀ n, a (n + 1) = 2 * a n - 1)
    : a 3 = 6 := by sorry
end b_pert_18
namespace b_orig_19
theorem distance_equals_speed_times_time
    (speed : ℝ) (time : ℝ)
    (h_speed : speed = 5)
    (h_time : time = 2) :
    speed * time = 10 := by sorry
end b_orig_19
namespace b_pert_19
theorem distance_equals_speed_times_time
    (speed : ℝ) (time : ℝ)
    (h_speed : speed = 5)
    (h_time : time = 2) : speed * time = 11 := by sorry
end b_pert_19
namespace b_orig_20
theorem lean_workbook_plus_52289 (x : ℝ) (hx : x = 200) : Real.sqrt x = 10 * Real.sqrt 2 := by sorry
end b_orig_20
namespace b_pert_20
theorem lean_workbook_plus_52289 (x : ℝ) (hx : x = 200) : Real.sqrt x = 11 * Real.sqrt 2 := by sorry
end b_pert_20
namespace b_orig_21
theorem set_inclusion_possible_values {a : ℝ} :
  let P : Set ℝ := {x | x^2 + x - 6 = 0}
  let S : Set ℝ := {x | a * x + 1 = 0}
  S ⊆ P → a = 0 ∨ a = 1/3 ∨ a = -1/2 := by sorry
end b_orig_21
namespace b_pert_21
theorem set_inclusion_possible_values {a : ℝ} : let P : Set ℝ := {x | x^2 + x - 6 = 0}
  let S : Set ℝ := {x | a * x + 1 = 0}
  S ⊆ P → a = 0 ∨ a = 1/3 ∨ a = -2/2 := by sorry
end b_pert_21
namespace b_orig_22
theorem division_value_is_six
    (x : ℝ)
    (x_nonzero : x ≠ 0)
    (h : (7.5 / x) * 12 = 15) :
    x = 6 := by sorry
end b_orig_22
namespace b_pert_22
theorem division_value_is_six
    (x : ℝ)
    (x_nonzero : x ≠ 0)
    (h : (7.5 / x) * 12 = 15) : x = 7 := by sorry
end b_pert_22
namespace b_orig_23
theorem lean_workbook_plus_53679  (t : ℝ)
  (h₀ : t^2 + (23 / 10) * t - (7 / 10) = 0) :
  t = (-23 + Real.sqrt 809) / 20 ∨ t = (-23 - Real.sqrt 809) / 20 := by sorry
end b_orig_23
namespace b_pert_23
theorem lean_workbook_plus_53679  (t : ℝ)
  (h₀ : t^2 + (23 / 10) * t - (7 / 10) = 0) : t = (-23 + Real.sqrt 809) / 20 ∨ t = (-23 - Real.sqrt 809) / 21 := by sorry
end b_pert_23
namespace b_orig_24
theorem complex_product_value (a b : ℂ) (t : ℝ)
    (h1 : abs a = 3)
    (h2 : abs b = 5)
    (h3 : a * b = Complex.mk t (-3)) :
    t = 6 * Real.sqrt 6 := by sorry
end b_orig_24
namespace b_pert_24
theorem complex_product_value (a b : ℂ) (t : ℝ)
    (h1 : abs a = 3)
    (h2 : abs b = 5)
    (h3 : a * b = Complex.mk t (-3)) : t = 7 * Real.sqrt 6 := by sorry
end b_pert_24
namespace b_orig_25
theorem quiz_percentage (y : ℕ) (h : y > 0) :
  let total := 7 * y
  let incorrect := 2 * y
  let correct := total - incorrect
  let percentage := (correct : ℚ) / total * 100
  percentage = 500 / 7 := by sorry
end b_orig_25
namespace b_pert_25
theorem quiz_percentage (y : ℕ) (h : y > 0) : let total := 7 * y
  let incorrect := 2 * y
  let correct := total - incorrect
  let percentage := (correct : ℚ) / total * 100
  percentage = 501 / 7 := by sorry
end b_pert_25
namespace b_orig_26
theorem employee_increases
  (total : ℕ := 480)
  (salary_percent : ℚ := 10/100)
  (travel_percent : ℚ := 20/100)
  (h_total : total = 480)
  (h_salary : salary_percent = 10/100)
  (h_travel : travel_percent = 20/100) :
  total - (total * salary_percent + total * travel_percent) = 336 := by sorry
end b_orig_26
namespace b_pert_26
theorem employee_increases
  (total : ℕ := 480)
  (salary_percent : ℚ := 10/100)
  (travel_percent : ℚ := 20/100)
  (h_total : total = 480)
  (h_salary : salary_percent = 10/100)
  (h_travel : travel_percent = 20/100) : total - (total * salary_percent + total * travel_percent) = 337 := by sorry
end b_pert_26
namespace b_orig_27
theorem arithmetic_sequence_problem
    (a : ℕ → ℚ)
    (d : ℚ)
    (hd : d ≠ 0)
    (h_arith : ∀ n : ℕ, n > 0 → a (n + 1) = a n + d)
    (h_prod : a 2 * a 3 = a 4 * a 5)
    (h_sum : a 1 + a 2 + a 3 + a 4 = 27)
    : a 1 = 135/8 := by sorry
end b_orig_27
namespace b_pert_27
theorem arithmetic_sequence_problem
    (a : ℕ → ℚ)
    (d : ℚ)
    (hd : d ≠ 0)
    (h_arith : ∀ n : ℕ, n > 0 → a (n + 1) = a n + d)
    (h_prod : a 2 * a 3 = a 4 * a 5)
    (h_sum : a 1 + a 2 + a 3 + a 4 = 27)
    : a 1 = 136/8 := by sorry
end b_pert_27
namespace b_orig_28
theorem lean_workbook_plus_61264  (b d : ℕ)
  (h₀ : 0 < b ∧ 0 < d)
  (h₁ : b = 15)
  (h₂ : d = 3) :
  b / d = 5 := by sorry
end b_orig_28
namespace b_pert_28
theorem lean_workbook_plus_61264  (b d : ℕ)
  (h₀ : 0 < b ∧ 0 < d)
  (h₁ : b = 15)
  (h₂ : d = 3) : b / d = 6 := by sorry
end b_pert_28
namespace b_orig_29
theorem lean_workbook_plus_12739  (n : ℕ)
  (h₀ : n + (n + 1) = 217) :
  n * (n + 1) = 11772 := by sorry
end b_orig_29
namespace b_pert_29
theorem lean_workbook_plus_12739  (n : ℕ)
  (h₀ : n + (n + 1) = 217) : n * (n + 1) = 11773 := by sorry
end b_pert_29
namespace b_orig_30
theorem pencils_sum : 245 + 758 = 1003 := by sorry
end b_orig_30
namespace b_pert_30
theorem pencils_sum : 245 + 758 = 1004 := by sorry
end b_pert_30
namespace b_orig_31
theorem complex_equation_solution :
  let z : ℂ := Complex.mk 3 (-45/7)
  let z_conj : ℂ := Complex.mk 3 (45/7)
  3 * z - 4 * z_conj = -3 - 45 * I := by sorry
end b_orig_31
namespace b_pert_31
theorem complex_equation_solution : let z : ℂ := Complex.mk 3 (-45/7)
  let z_conj : ℂ := Complex.mk 3 (45/7)
  3 * z - 4 * z_conj = -4 - 45 * I := by sorry
end b_pert_31
namespace b_orig_32
theorem cube_diagonal_to_surface_area {d : ℝ} (h_d : d = 8 * Real.sqrt 3) :
  let s := d / Real.sqrt 3
  6 * s^2 = 384 := by sorry
end b_orig_32
namespace b_pert_32
theorem cube_diagonal_to_surface_area {d : ℝ} (h_d : d = 8 * Real.sqrt 3) : let s := d / Real.sqrt 3
  6 * s^2 = 385 := by sorry
end b_pert_32
namespace b_orig_33
theorem lean_workbook_plus_75678 :
  (-1)^(6^2) + 1^(3^3) = 2 := by sorry
end b_orig_33
namespace b_pert_33
theorem lean_workbook_plus_75678 : (-1)^(6^2) + 1^(3^3) = 3 := by sorry
end b_pert_33
namespace b_orig_34
theorem midpoint_coord_sum :
  let p₁ : Fin 3 → ℝ := ![8, -4, 10]
  let p₂ : Fin 3 → ℝ := ![-2, 10, -6]
  let mid : Fin 3 → ℝ := fun i => (p₁ i + p₂ i) / 2
  ∑ i : Fin 3, mid i = 8 := by sorry
end b_orig_34
namespace b_pert_34
theorem midpoint_coord_sum : let p₁ : Fin 3 → ℝ := ![8, -4, 10]
  let p₂ : Fin 3 → ℝ := ![-2, 10, -6]
  let mid : Fin 3 → ℝ := fun i => (p₁ i + p₂ i) / 2
  ∑ i : Fin 3, mid i = 9 := by sorry
end b_pert_34
namespace b_orig_35
theorem square_wire_length (area : ℝ) (h_area : area = 324) :
  let side_length := Real.sqrt area
  let perimeter := 4 * side_length
  perimeter = 72 := by sorry
end b_orig_35
namespace b_pert_35
theorem square_wire_length (area : ℝ) (h_area : area = 324) : let side_length := Real.sqrt area
  let perimeter := 4 * side_length
  perimeter = 73 := by sorry
end b_pert_35
namespace b_orig_36
theorem work_completion_time
  (paul_days : ℚ) (rose_days : ℚ)
  (paul_pos : paul_days = 80)
  (rose_pos : rose_days = 120)
  : (paul_days⁻¹ + rose_days⁻¹)⁻¹ = 48 := by sorry
end b_orig_36
namespace b_pert_36
theorem work_completion_time
  (paul_days : ℚ) (rose_days : ℚ)
  (paul_pos : paul_days = 80)
  (rose_pos : rose_days = 120)
  : (paul_days⁻¹ + rose_days⁻¹)⁻¹ = 49 := by sorry
end b_pert_36
namespace b_orig_37
theorem line_y_intercept :
  let f : ℝ → ℝ := fun x ↦ (3 * x - 12) / 4
  f 0 = -3 := by sorry
end b_orig_37
namespace b_pert_37
theorem line_y_intercept : let f : ℝ → ℝ := fun x ↦ (3 * x - 12) / 4
  f 0 = -4 := by sorry
end b_pert_37
namespace b_orig_38
theorem lean_workbook_plus_58533 (length width area : ℝ) (h₁ : area = length * width) (h₂ : length = 5.5) (h₃ : area = 8250 / 400) : width = 3.75 := by sorry
end b_orig_38
namespace b_pert_38
theorem lean_workbook_plus_58533 (length width area : ℝ) (h₁ : area = length * width) (h₂ : length = 5.5) (h₃ : area = 8250 / 400) : width = 4.75 := by sorry
end b_pert_38
namespace b_orig_39
theorem marbles_given_away
    (initial : ℕ) (remaining : ℕ) (given : ℕ)
    (h1 : initial = 87)
    (h2 : remaining = 79)
    (h3 : initial = remaining + given) : given = 8 := by sorry
end b_orig_39
namespace b_pert_39
theorem marbles_given_away
    (initial : ℕ) (remaining : ℕ) (given : ℕ)
    (h1 : initial = 87)
    (h2 : remaining = 79)
    (h3 : initial = remaining + given) : given = 9 := by sorry
end b_pert_39
namespace b_orig_40
theorem lean_workbook_plus_30564  (x : ℝ)
  (h₀ : 2 * x^2 - 4 * x + 1 = 0) :
  x = 1 + Real.sqrt 2 / 2 ∨ x = 1 - Real.sqrt 2 / 2 := by sorry
end b_orig_40
namespace b_pert_40
theorem lean_workbook_plus_30564  (x : ℝ)
  (h₀ : 2 * x^2 - 4 * x + 1 = 0) : x = 1 + Real.sqrt 2 / 2 ∨ x = 2 - Real.sqrt 2 / 2 := by sorry
end b_pert_40
namespace b_orig_41
theorem lean_workbook_plus_49033  (f : ℝ → ℝ)
  (h₀ : ∀ x, 2 * f x - f (-x) = 3 * x + 1)
  (h₁ : ∀ x, 2 * f (-x) - f x = -3 * x + 1) :
  ∀ x, f x = x + 1 := by sorry
end b_orig_41
namespace b_pert_41
theorem lean_workbook_plus_49033  (f : ℝ → ℝ)
  (h₀ : ∀ x, 2 * f x - f (-x) = 3 * x + 1)
  (h₁ : ∀ x, 2 * f (-x) - f x = -3 * x + 1) : ∀ x, f x = x + 2 := by sorry
end b_pert_41
namespace b_orig_42
theorem square_twelve_plus_five : 12^2 + 2*(12*5) + 5^2 = 289 := by sorry
end b_orig_42
namespace b_pert_42
theorem square_twelve_plus_five : 12^2 + 2*(12*5) + 5^2 = 290 := by sorry
end b_pert_42
namespace b_orig_43
theorem ethane_formation
  (moles_C : ℚ) (moles_H2 : ℚ)
  (h1 : moles_C = 6)
  (h2 : moles_H2 = 9) :
  min (moles_C / 2) (moles_H2 / 3) = 3 := by sorry
end b_orig_43
namespace b_pert_43
theorem ethane_formation
  (moles_C : ℚ) (moles_H2 : ℚ)
  (h1 : moles_C = 6)
  (h2 : moles_H2 = 9) : min (moles_C / 2) (moles_H2 / 3) = 4 := by sorry
end b_pert_43
namespace b_orig_44
theorem solutions_x4_minus_81 (x : ℂ) :
  x^4 - 81 = 0 ↔ x ∈ ({3, -3, 3•I, -3•I} : Set ℂ) := by sorry
end b_orig_44
namespace b_pert_44
theorem solutions_x4_minus_81 (x : ℂ) : x^4 - 81 = 1 ↔ x ∈ ({3, -3, 3•I, -3•I} : Set ℂ) := by sorry
end b_pert_44
namespace b_orig_45
theorem abs_minus_two_zero (x : ℝ) (h1 : |x| - 2 = 0) (h2 : x - 2 ≠ 0) : x = -2 := by sorry
end b_orig_45
namespace b_pert_45
theorem abs_minus_two_zero (x : ℝ) (h1 : |x| - 2 = 0) (h2 : x - 2 ≠ 0) : x = -3 := by sorry
end b_pert_45
namespace b_orig_46
theorem log3_9_minus_4_neg_half : logb 3 9 - 4 ^ (-1/2 : ℝ) = 3/2 := by sorry
end b_orig_46
namespace b_pert_46
theorem log3_9_minus_4_neg_half : logb 3 9 - 4 ^ (-1/2 : ℝ) = 4/2 := by sorry
end b_pert_46
namespace b_orig_47
theorem pencil_sum : 27 + 45 = 72 := by sorry
end b_orig_47
namespace b_pert_47
theorem pencil_sum : 27 + 45 = 73 := by sorry
end b_pert_47
namespace b_orig_48
theorem regular_tetrahedron_volume (a : ℝ) (ha : 0 < a) :
    let h := a * Real.sqrt (2/3)
    let s := (a^2 * Real.sqrt 3)/4
    (1/3) * s * h = (a^3 * Real.sqrt 2)/12 := by sorry
end b_orig_48
namespace b_pert_48
theorem regular_tetrahedron_volume (a : ℝ) (ha : 0 < a) : let h := a * Real.sqrt (2/3)
    let s := (a^2 * Real.sqrt 3)/4
    (1/3) * s * h = (a^3 * Real.sqrt 2)/13 := by sorry
end b_pert_48
namespace b_orig_49
theorem lean_workbook_plus_34556  (x : ℝ)
  (Q : ℝ)
  (h₀ : 5 * (3 * x - 4 * Real.pi) = Q) :
  10 * (6 * x - 8 * Real.pi) = 4 * Q := by sorry
end b_orig_49
namespace b_pert_49
theorem lean_workbook_plus_34556  (x : ℝ)
  (Q : ℝ)
  (h₀ : 5 * (3 * x - 4 * Real.pi) = Q) : 10 * (6 * x - 8 * Real.pi) ≤ 4 * Q := by sorry
end b_pert_49
namespace b_orig_50
theorem lean_workbook_plus_33579  (x y : ℝ)
  (h₀ : (x^2 + 1) * (y^2 + 1) + 9 = 6 * (x + y)) :
  x^2 + y^2 = 7 := by sorry
end b_orig_50
namespace b_pert_50
theorem lean_workbook_plus_33579  (x y : ℝ)
  (h₀ : (x^2 + 1) * (y^2 + 1) + 9 = 6 * (x + y)) : x^2 + y^2 ≤ 7 := by sorry
end b_pert_50
namespace b_orig_51
theorem sandy_half_dollars
    (saturday_coins : ℕ)
    (total_amount : ℚ)
    (h1 : saturday_coins = 17)
    (h2 : total_amount = 23/2)
    : (total_amount / (1/2) - saturday_coins) = 6 := by sorry
end b_orig_51
namespace b_pert_51
theorem sandy_half_dollars
    (saturday_coins : ℕ)
    (total_amount : ℚ)
    (h1 : saturday_coins = 17)
    (h2 : total_amount = 23/2)
    : (total_amount / (1/2) - saturday_coins) ≤ 6 := by sorry
end b_pert_51
namespace b_orig_52
theorem lean_workbook_plus_19847  (a b c x : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = a * x^2 + b * x + c)
  (h₁ : ∀ x, f (x^3 - x) ≥ f (x^2 - 1)) :
  a * x^2 + c = f x → b = 0 := by sorry
end b_orig_52
namespace b_pert_52
theorem lean_workbook_plus_19847  (a b c x : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = a * x^2 + b * x + c)
  (h₁ : ∀ x, f (x^3 - x) ≥ f (x^2 - 1)) : a * x^2 + c = f x → b ≤ 0 := by sorry
end b_pert_52
namespace b_orig_53
theorem apple_picking_problem

  (total : ℕ)
  (kylie : ℕ)
  (kayla : ℕ)
  (h1 : total = 200)
  (h2 : total = kylie + kayla)
  (h3 : kayla * 4 = kylie)
  : kayla = 40 := by sorry
end b_orig_53
namespace b_pert_53
theorem apple_picking_problem

  (total : ℕ)
  (kylie : ℕ)
  (kayla : ℕ)
  (h1 : total = 200)
  (h2 : total = kylie + kayla)
  (h3 : kayla * 4 = kylie)
  : kayla ≤ 40 := by sorry
end b_pert_53
namespace b_orig_54
theorem ab_minus_cd_divisibility {a b c d : ℤ}
    (ha : (a % (a * b - c * d)) = 0)
    (hb : (b % (a * b - c * d)) = 0)
    (hc : (c % (a * b - c * d)) = 0)
    (hd : (d % (a * b - c * d)) = 0)
    (h_nonzero : a * b - c * d ≠ 0) :
    a * b - c * d = 1 ∨ a * b - c * d = -1 := by sorry
end b_orig_54
namespace b_pert_54
theorem ab_minus_cd_divisibility {a b c d : ℤ}
    (ha : (a % (a * b - c * d)) = 0)
    (hb : (b % (a * b - c * d)) = 0)
    (hc : (c % (a * b - c * d)) = 0)
    (hd : (d % (a * b - c * d)) = 0)
    (h_nonzero : a * b - c * d ≠ 0) : a * b - c * d = 1 ∨ a * b - c * d ≤ -1 := by sorry
end b_pert_54
namespace b_orig_55
theorem cabinet_discount_proof (original_price : ℝ) (discount_rate : ℝ)
    (h1 : original_price = 1200)
    (h2 : discount_rate = 0.15) :
    original_price * (1 - discount_rate) = 1020 := by sorry
end b_orig_55
namespace b_pert_55
theorem cabinet_discount_proof (original_price : ℝ) (discount_rate : ℝ)
    (h1 : original_price = 1200)
    (h2 : discount_rate = 0.15) : original_price * (1 - discount_rate) ≤ 1020 := by sorry
end b_pert_55
namespace b_orig_56
theorem lean_workbook_plus_4618 (h₁ : 97 * 97 = (100 - 3) ^ 2) : 97 * 97 = 9409 := by sorry
end b_orig_56
namespace b_pert_56
theorem lean_workbook_plus_4618 (h₁ : 97 * 97 = (100 - 3) ^ 2) : 97 * 97 ≤ 9409 := by sorry
end b_pert_56
namespace b_orig_57
theorem bus_wheel_rpm
    (radius : ℝ) (speed_kmh : ℝ)
    (h_radius : radius = 175)
    (h_speed : speed_kmh = 66) :
    let speed_cm_min := speed_kmh * 100000 / 60
    let circumference := 2 * Real.pi * radius
    let rpm := speed_cm_min / circumference
    ⌊rpm⌋ = 100 := by sorry
end b_orig_57
namespace b_pert_57
theorem bus_wheel_rpm
    (radius : ℝ) (speed_kmh : ℝ)
    (h_radius : radius = 175)
    (h_speed : speed_kmh = 66) : let speed_cm_min := speed_kmh * 100000 / 60
    let circumference := 2 * Real.pi * radius
    let rpm := speed_cm_min / circumference
    ⌊rpm⌋ ≤ 100 := by sorry
end b_pert_57
namespace b_orig_58
theorem lean_workbook_plus_21490 :
  (4!)! / 4! = 23! := by sorry
end b_orig_58
namespace b_pert_58
theorem lean_workbook_plus_21490 : (4!)! / 4! ≤ 23! := by sorry
end b_pert_58
namespace b_orig_59
theorem five_dice_same_probability :
  let n_dice : ℕ := 5
  let n_sides : ℕ := 8
  let all_different : ℕ := n_sides * (n_sides - 1) * (n_sides - 2) * (n_sides - 3) * (n_sides - 4)
  let total_outcomes : ℕ := n_sides ^ n_dice
  (1 : ℚ) - (all_different : ℚ) / total_outcomes = 3256 / 4096 := by sorry
end b_orig_59
namespace b_pert_59
theorem five_dice_same_probability : let n_dice : ℕ := 5
  let n_sides : ℕ := 8
  let all_different : ℕ := n_sides * (n_sides - 1) * (n_sides - 2) * (n_sides - 3) * (n_sides - 4)
  let total_outcomes : ℕ := n_sides ^ n_dice
  (1 : ℚ) - (all_different : ℚ) / total_outcomes ≤ 3256 / 4096 := by sorry
end b_pert_59
namespace b_orig_60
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
end b_orig_60
namespace b_pert_60
theorem circle_intersection_slope : let circle1 := fun (x y : ℝ) ↦ x^2 + y^2 - 6*x + 4*y - 20
  let circle2 := fun (x y : ℝ) ↦ x^2 + y^2 - 8*x + 18*y + 40
  let line := fun (x y : ℝ) ↦ -2*x + 14*y + 60
  ∀ x₁ y₁ x₂ y₂ : ℝ,
    circle1 x₁ y₁ = 0 →
    circle1 x₂ y₂ = 0 →
    circle2 x₁ y₁ = 0 →
    circle2 x₂ y₂ = 0 →
    x₁ ≠ x₂ →
    (y₂ - y₁)/(x₂ - x₁) ≤ 1/7 := by sorry
end b_pert_60
namespace b_orig_61
theorem isosceles_triangle_inscribed_radius
    (a : ℝ) (ha : a > 0) :
    let r := (a * Real.sqrt 3 * (2 - Real.sqrt 3)) / 2
    let S := a^2 * Real.sqrt 3 / 4
    let p := a + a * Real.sqrt 3 / 2
    S = r * p := by sorry
end b_orig_61
namespace b_pert_61
theorem isosceles_triangle_inscribed_radius
    (a : ℝ) (ha : a > 0) : let r := (a * Real.sqrt 3 * (2 - Real.sqrt 3)) / 2
    let S := a^2 * Real.sqrt 3 / 4
    let p := a + a * Real.sqrt 3 / 2
    S ≤ r * p := by sorry
end b_pert_61
namespace b_orig_62
theorem lean_workbook_plus_58627  (n : ℝ)
  (h₀ : 10^n = 10^(-3:ℤ) * Real.sqrt (10^85 / 0.0001) / 10^2) :
  n = 39.5 := by sorry
end b_orig_62
namespace b_pert_62
theorem lean_workbook_plus_58627  (n : ℝ)
  (h₀ : 10^n = 10^(-3:ℤ) * Real.sqrt (10^85 / 0.0001) / 10^2) : n ≤ 39.5 := by sorry
end b_pert_62
namespace b_orig_63
theorem sphere_hemisphere_volume_ratio (p : ℝ) (hp : p > 0) :
  (4/3 * Real.pi * p^3) / (1/2 * 4/3 * Real.pi * (3*p)^3) = 2/27 := by sorry
end b_orig_63
namespace b_pert_63
theorem sphere_hemisphere_volume_ratio (p : ℝ) (hp : p > 0) : (4/3 * Real.pi * p^3) / (1/2 * 4/3 * Real.pi * (3*p)^3) ≤ 2/27 := by sorry
end b_pert_63
namespace b_orig_64
theorem circle_area_ratio_with_diameter_ratio (D₁ D₂ : ℝ) (h_pos : D₁ > 0)
    (h_ratio : D₂ = 0.8 * D₁) :
    (0.5 * D₂)^2 / (0.5 * D₁)^2 = 0.64 := by sorry
end b_orig_64
namespace b_pert_64
theorem circle_area_ratio_with_diameter_ratio (D₁ D₂ : ℝ) (h_pos : D₁ > 0)
    (h_ratio : D₂ = 0.8 * D₁) : (0.5 * D₂)^2 / (0.5 * D₁)^2 ≤ 0.64 := by sorry
end b_pert_64
namespace b_orig_65
theorem school_time_problem {T : ℝ} (hT_pos : T > 0)
    (h_early : T * 1 = (T - 4) * (4/3)) : T = 16 := by sorry
end b_orig_65
namespace b_pert_65
theorem school_time_problem {T : ℝ} (hT_pos : T > 0)
    (h_early : T * 1 = (T - 4) * (4/3)) : T ≤ 16 := by sorry
end b_pert_65
namespace b_orig_66
theorem lean_workbook_plus_67651  (α β : ℝ)
  (h₀ : 0 < α ∧ 0 < β)
  (h₁ : α + β < Real.pi)
  (h₂ : (1 - Real.tan α) * (1 - Real.tan β) = 2) :
  α + β = 3 * Real.pi / 4 := by sorry
end b_orig_66
namespace b_pert_66
theorem lean_workbook_plus_67651  (α β : ℝ)
  (h₀ : 0 < α ∧ 0 < β)
  (h₁ : α + β < Real.pi)
  (h₂ : (1 - Real.tan α) * (1 - Real.tan β) = 2) : α + β ≤ 3 * Real.pi / 4 := by sorry
end b_pert_66
namespace b_orig_67
theorem mother_child_age_sum (my_age : ℕ) (mother_age : ℕ)
    (h1 : my_age = 10)
    (h2 : mother_age = 3 * my_age) :
    my_age + mother_age = 40 := by sorry
end b_orig_67
namespace b_pert_67
theorem mother_child_age_sum (my_age : ℕ) (mother_age : ℕ)
    (h1 : my_age = 10)
    (h2 : mother_age = 3 * my_age) : my_age + mother_age ≤ 40 := by sorry
end b_pert_67
namespace b_orig_68
theorem lean_workbook_29239 :
  (-1)^5 - (-1)^4 = -2 := by sorry
end b_orig_68
namespace b_pert_68
theorem lean_workbook_29239 : (-1)^5 - (-1)^4 ≤ -2 := by sorry
end b_pert_68
namespace b_orig_69
theorem fraction_simplification (x : ℝ) :
  (x + 2) / 4 + (3 - 4*x) / 5 + (7*x - 1) / 10 = (3*x + 20) / 20 := by sorry
end b_orig_69
namespace b_pert_69
theorem fraction_simplification (x : ℝ) : (x + 2) / 4 + (3 - 4*x) / 5 + (7*x - 1) / 10 ≤ (3*x + 20) / 20 := by sorry
end b_pert_69
namespace b_orig_70
theorem lean_workbook_plus_75721  (f : ℝ → ℝ)
  (h₀ : ∀ x y, f (x + y) = f x + f y)
  (h₁ : f 2 = 1) :
  f (-2) = -1 := by sorry
end b_orig_70
namespace b_pert_70
theorem lean_workbook_plus_75721  (f : ℝ → ℝ)
  (h₀ : ∀ x y, f (x + y) = f x + f y)
  (h₁ : f 2 = 1) : f (-2) ≤ -1 := by sorry
end b_pert_70
namespace b_orig_71
theorem lean_workbook_36243  (q r s t : ℝ)
  (h₀ : q / r = 8)
  (h₁ : s / r = 12)
  (h₂ : s / t = 4) :
  t / q = 3 / 8 := by sorry
end b_orig_71
namespace b_pert_71
theorem lean_workbook_36243  (q r s t : ℝ)
  (h₀ : q / r = 8)
  (h₁ : s / r = 12)
  (h₂ : s / t = 4) : t / q ≤ 3 / 8 := by sorry
end b_pert_71
namespace b_orig_72
theorem four_digit_count : (3 : ℕ)^4 = 81 := by sorry
end b_orig_72
namespace b_pert_72
theorem four_digit_count : (3 : ℕ)^4 ≤ 81 := by sorry
end b_pert_72
namespace b_orig_73
theorem circle_garden_radius (r : ℝ) (h_pos : r > 0)
    (h : 2 * Real.pi * r = (1/3) * Real.pi * r^2) : r = 6 := by sorry
end b_orig_73
namespace b_pert_73
theorem circle_garden_radius (r : ℝ) (h_pos : r > 0)
    (h : 2 * Real.pi * r = (1/3) * Real.pi * r^2) : r ≤ 6 := by sorry
end b_pert_73
namespace b_orig_74
theorem lean_workbook_25162  (S : Finset ℝ)
  (h₀ : ∀ (y : ℝ), y ∈ S ↔ abs y = 2 * (abs y - 1)) :
  ∏ k in S, k = -4 := by sorry
end b_orig_74
namespace b_pert_74
theorem lean_workbook_25162  (S : Finset ℝ)
  (h₀ : ∀ (y : ℝ), y ∈ S ↔ abs y = 2 * (abs y - 1)) : ∏ k in S, k ≤ -4 := by sorry
end b_pert_74
namespace b_orig_75
theorem permutation_with_fixed_subsequence :
  (5 * 4 * 3 * 2 * 1) / 6 = 20 := by sorry
end b_orig_75
namespace b_pert_75
theorem permutation_with_fixed_subsequence : (5 * 4 * 3 * 2 * 1) / 6 ≤ 20 := by sorry
end b_pert_75
namespace b_orig_76
theorem point_equal_distance_from_axes {m : ℝ}
  (h : abs (3*m + 1) = abs (2*m - 5)) : m = -6 ∨ m = 4/5 := by sorry
end b_orig_76
namespace b_pert_76
theorem point_equal_distance_from_axes {m : ℝ}
  (h : abs (3*m + 1) = abs (2*m - 5)) : m = -6 ∨ m ≤ 4/5 := by sorry
end b_pert_76
namespace b_orig_77
theorem intersection_of_line_sets (x y : ℝ)
    (h1 : y = 2*x + 1)
    (h2 : y = x + 3)
    : x = 2 ∧ y = 5 := by sorry
end b_orig_77
namespace b_pert_77
theorem intersection_of_line_sets (x y : ℝ)
    (h1 : y = 2*x + 1)
    (h2 : y = x + 3)
    : x = 2 ∧ y ≤ 5 := by sorry
end b_pert_77
namespace b_orig_78
theorem lean_workbook_47278 (n : ℤ) : (n - 2 + (n - 1) + n + (n + 1) + (n + 2)) = 5 * n := by sorry
end b_orig_78
namespace b_pert_78
theorem lean_workbook_47278 (n : ℤ) : (n - 2 + (n - 1) + n + (n + 1) + (n + 2)) ≤ 5 * n := by sorry
end b_pert_78
namespace b_orig_79
theorem lean_workbook_plus_78100 :
  3 * (1^6 - 1^3 + 4 * 1^2 - 7) - 5 * (1^4 + 3 * 1) + 2 * (1^7 - 6) = -39 := by sorry
end b_orig_79
namespace b_pert_79
theorem lean_workbook_plus_78100 : 3 * (1^6 - 1^3 + 4 * 1^2 - 7) - 5 * (1^4 + 3 * 1) + 2 * (1^7 - 6) ≤ -39 := by sorry
end b_pert_79
namespace b_orig_80
theorem mean_of_two_numbers
    (a : Fin 7 → ℝ)
    (h1 : (∑ i, a i) / 7 = 72)
    (x y : ℝ)
    (h2 : (∑ i, a i + x + y) / 9 = 80)
    : (x + y) / 2 = 108 := by sorry
end b_orig_80
namespace b_pert_80
theorem mean_of_two_numbers
    (a : Fin 7 → ℝ)
    (h1 : (∑ i, a i) / 7 = 72)
    (x y : ℝ)
    (h2 : (∑ i, a i + x + y) / 9 = 80)
    : (x + y) / 2 ≤ 108 := by sorry
end b_pert_80
namespace b_orig_81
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
end b_orig_81
namespace b_pert_81
theorem bridge_length_calculation
  (train_length : ℝ)
  (train_speed_kmh : ℝ)
  (crossing_time_s : ℝ)
  (h_length : train_length = 130)
  (h_speed : train_speed_kmh = 54)
  (h_time : crossing_time_s = 30) : let train_speed_ms := train_speed_kmh * 1000 / 3600
  let total_distance := train_speed_ms * crossing_time_s
  let bridge_length := total_distance - train_length
  bridge_length ≤ 320 := by sorry
end b_pert_81
namespace b_orig_82
theorem age_difference

  (rahims_current_age : ℕ)
  (h_rahim_age : rahims_current_age = 6)
  (andys_current_age : ℕ)
  (h_andy_future : andys_current_age + 5 = 2 * rahims_current_age) :

  andys_current_age - rahims_current_age = 1 := by sorry
end b_orig_82
namespace b_pert_82
theorem age_difference

  (rahims_current_age : ℕ)
  (h_rahim_age : rahims_current_age = 6)
  (andys_current_age : ℕ)
  (h_andy_future : andys_current_age + 5 = 2 * rahims_current_age) : andys_current_age - rahims_current_age ≤ 1 := by sorry
end b_pert_82
namespace b_orig_83
theorem product_eval_at_three :
  (3 - 1) * 3 * (3 + 1) * (3 + 2) * (3 + 3) * (3^2 + 1) = 7200 := by sorry
end b_orig_83
namespace b_pert_83
theorem product_eval_at_three : (3 - 1) * 3 * (3 + 1) * (3 + 2) * (3 + 3) * (3^2 + 1) ≤ 7200 := by sorry
end b_pert_83
namespace b_orig_84
theorem complex_modulus_example : abs ((3 + I) / (1 - I)) = Real.sqrt 5 := by sorry
end b_orig_84
namespace b_pert_84
theorem complex_modulus_example : abs ((3 + I) / (1 - I)) ≤ Real.sqrt 5 := by sorry
end b_pert_84
namespace b_orig_85
theorem scientific_notation_21600 : 21600 = 2.16 * 10^4 := by sorry
end b_orig_85
namespace b_pert_85
theorem scientific_notation_21600 : 21600 ≤ 2.16 * 10^4 := by sorry
end b_pert_85
namespace b_orig_86
theorem lean_workbook_29537 (length width area : ℝ) (h₁ : length = 1.2) (h₂ : width = 0.5) : area = length * width → area = 0.6 := by sorry
end b_orig_86
namespace b_pert_86
theorem lean_workbook_29537 (length width area : ℝ) (h₁ : length = 1.2) (h₂ : width = 0.5) : area = length * width → area ≤ 0.6 := by sorry
end b_pert_86
namespace b_orig_87
theorem triangle_tan_b_is_two
    (a b c : ℝ)
    (h_sum : a + b + c = Real.pi)
    (h_pos : 0 < a ∧ 0 < b ∧ 0 < c)
    (h_order : a > b ∧ b > c)
    (h_tan_int : ∃ n : ℤ, tan a = n)
    (h_tan_int_b : ∃ n : ℤ, tan b = n)
    (h_tan_int_c : ∃ n : ℤ, tan c = n)
    : tan b = 2 := by sorry
end b_orig_87
namespace b_pert_87
theorem triangle_tan_b_is_two
    (a b c : ℝ)
    (h_sum : a + b + c = Real.pi)
    (h_pos : 0 < a ∧ 0 < b ∧ 0 < c)
    (h_order : a > b ∧ b > c)
    (h_tan_int : ∃ n : ℤ, tan a = n)
    (h_tan_int_b : ∃ n : ℤ, tan b = n)
    (h_tan_int_c : ∃ n : ℤ, tan c = n)
    : tan b ≤ 2 := by sorry
end b_pert_87
namespace b_orig_88
theorem sally_quarters : 760 - 418 = 342 := by sorry
end b_orig_88
namespace b_pert_88
theorem sally_quarters : 760 - 418 ≤ 342 := by sorry
end b_pert_88
namespace b_orig_89
theorem lean_workbook_2276 : 10 * 7 = 70 := by sorry
end b_orig_89
namespace b_pert_89
theorem lean_workbook_2276 : 10 * 7 ≤ 70 := by sorry
end b_pert_89
namespace b_orig_90
theorem student_number_subtraction (x y : ℤ)
    (h1 : x = 124)
    (h2 : 2 * x - y = 110) :
    y = 138 := by sorry
end b_orig_90
namespace b_pert_90
theorem student_number_subtraction (x y : ℤ)
    (h1 : x = 124)
    (h2 : 2 * x - y = 110) : y ≤ 138 := by sorry
end b_pert_90
namespace b_orig_91
theorem pentagon_vertices_edges_sum :
  let vertices_pentagon : ℕ := 5
  let edges_pentagon : ℕ := 5
  vertices_pentagon + edges_pentagon = 10 := by sorry
end b_orig_91
namespace b_pert_91
theorem pentagon_vertices_edges_sum : let vertices_pentagon : ℕ := 5
  let edges_pentagon : ℕ := 5
  vertices_pentagon + edges_pentagon ≤ 10 := by sorry
end b_pert_91
namespace b_orig_92
theorem inequality_sum_equals_102 :
  (Finset.filter (fun x => 1 + 8*x ≤ 358 - 2*x ∧ 358 - 2*x ≤ 6*x + 94)
    (Finset.range 36)).sum id = 102 := by sorry
end b_orig_92
namespace b_pert_92
theorem inequality_sum_equals_102 : (Finset.filter (fun x => 1 + 8*x ≤ 358 - 2*x ∧ 358 - 2*x ≤ 6*x + 94)
    (Finset.range 36)).sum id ≤ 102 := by sorry
end b_pert_92
namespace b_orig_93
theorem lean_workbook_plus_76506 (m n : ℕ) : Nat.gcd (2^m - 1) (2^n - 1) = 2^(Nat.gcd m n) - 1 := by sorry
end b_orig_93
namespace b_pert_93
theorem lean_workbook_plus_76506 (m n : ℕ) : Nat.gcd (2^m - 1) (2^n - 1) ≤ 2^(Nat.gcd m n) - 1 := by sorry
end b_pert_93
namespace b_orig_94
theorem lean_workbook_plus_74295 :
  (1 / Real.tan (-45)) * Real.tan 45 = -1 := by sorry
end b_orig_94
namespace b_pert_94
theorem lean_workbook_plus_74295 : (1 / Real.tan (-45)) * Real.tan 45 ≤ -1 := by sorry
end b_pert_94
namespace b_orig_95
theorem equation_solution (x : ℝ) (h : x + 3 ≠ 0) :
    (1 / (x + 3) + 3 * x / (x + 3) - 5 / (x + 3) = 2) ↔ x = 10 := by sorry
end b_orig_95
namespace b_pert_95
theorem equation_solution (x : ℝ) (h : x + 3 ≠ 0) : (1 / (x + 3) + 3 * x / (x + 3) - 5 / (x + 3) = 2) ↔ x ≤ 10 := by sorry
end b_pert_95
namespace b_orig_96
theorem quadratic_inequality_solution (a : ℝ) (ha : 0 < a) :
  let f := fun x => a * x^2 - (a + 1) * x + 1
  if a < 1 then
    ∀ x, f x < 0 ↔ 1 < x ∧ x < 1/a
  else if a = 1 then
    ∀ x, f x ≥ 0
  else
    ∀ x, f x < 0 ↔ 1/a < x ∧ x < 1 := by sorry
end b_orig_96
namespace b_pert_96
theorem quadratic_inequality_solution (a : ℝ) (ha : 0 < a) : let f := fun x => a * x^2 - (a + 1) * x + 1
  if a < 1 then
    ∀ x, f x < 0 ↔ 1 < x ∧ x < 1/a
  else if a ≤ 1 then
    ∀ x, f x ≥ 0
  else
    ∀ x, f x < 0 ↔ 1/a < x ∧ x < 1 := by sorry
end b_pert_96
namespace b_orig_97
theorem lean_workbook_25570 :
  (53^107 + 97^59) % 10 = 0 := by sorry
end b_orig_97
namespace b_pert_97
theorem lean_workbook_25570 : (53^107 + 97^59) % 10 ≤ 0 := by sorry
end b_pert_97

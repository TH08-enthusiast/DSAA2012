import Mathlib
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace b_orig_0
theorem tan_alpha_value {α : ℝ} (h1 : cos (α + Real.pi/2) = 2 * Real.sqrt 2/3)
    (h2 : α > Real.pi/2) (h3 : α < 3 * Real.pi/2) : tan α = 2 * Real.sqrt 2 := by sorry
end b_orig_0
namespace b_pert_0
theorem tan_alpha_value {α : ℝ} (h1 : cos (α + Real.pi/2) = 2 * Real.sqrt 2/3)
    (h2 : α > Real.pi/2) (h3 : α < 3 * Real.pi/2) : tan α = 3 * Real.sqrt 2 := by sorry
end b_pert_0
namespace b_orig_1
theorem coefficient_expansion (a : ℝ) (h : ∃ n : ℝ,
  (choose 8 3) * (1/2)^5 * (-a)^3 = -14) : a = 2 := by sorry
end b_orig_1
namespace b_pert_1
theorem coefficient_expansion (a : ℝ) (h : ∃ n : ℝ,
  (choose 8 3) * (1/2)^5 * (-a)^3 = -14) : a = 3 := by sorry
end b_pert_1
namespace b_orig_2
theorem lean_workbook_plus_29580  (b h : ℝ)
  (h₀ : 0 < b ∧ 0 < h)
  (h₁ : h = 2 * b)
  (h₂ : b * h = 450) :
  b = 15 := by sorry
end b_orig_2
namespace b_pert_2
theorem lean_workbook_plus_29580  (b h : ℝ)
  (h₀ : 0 < b ∧ 0 < h)
  (h₁ : h = 2 * b)
  (h₂ : b * h = 450) : b = 16 := by sorry
end b_pert_2
namespace b_orig_3
theorem expression_equals_five :
  (1 - Real.sqrt 3)^0 + |-(Real.sqrt 2)| - 2 * (Real.sqrt 2 / 2) + (1/4)⁻¹ = 5 := by sorry
end b_orig_3
namespace b_pert_3
theorem expression_equals_five : (1 - Real.sqrt 3)^0 + |-(Real.sqrt 2)| - 2 * (Real.sqrt 2 / 2) + (1/4)⁻¹ = 6 := by sorry
end b_pert_3
namespace b_orig_4
def operation (x y : ℤ) : ℤ := 3*x*y - 2*x + y

theorem operation_difference : operation 6 4 - operation 4 6 = -6 := by sorry
end b_orig_4
namespace b_pert_4
def operation (x y : ℤ) : ℤ := 3*x*y - 2*x + y

theorem operation_difference : operation 6 4 - operation 4 6 = -7 := by sorry
end b_pert_4
namespace b_orig_5
theorem lean_workbook_plus_58612  (x : ℝ)
  (h₀ : Real.sin (2 * x + Real.pi / 5) = Real.sqrt 3 / 3) :
  Real.sin (4 * Real.pi / 5 - 2 * x) + (Real.sin (3 * Real.pi / 10 - 2 * x))^2 = (2 + Real.sqrt 3) / 3 := by sorry
end b_orig_5
namespace b_pert_5
theorem lean_workbook_plus_58612  (x : ℝ)
  (h₀ : Real.sin (2 * x + Real.pi / 5) = Real.sqrt 3 / 3) : Real.sin (4 * Real.pi / 5 - 2 * x) + (Real.sin (3 * Real.pi / 10 - 2 * x))^2 = (2 + Real.sqrt 3) / 4 := by sorry
end b_pert_5
namespace b_orig_6
theorem office_average_salary
    (off_avg : ℚ) (nonoff_avg : ℚ) (off_count : ℕ) (nonoff_count : ℕ)
    (h_off_avg : off_avg = 450)
    (h_nonoff_avg : nonoff_avg = 110)
    (h_off_count : off_count = 15)
    (h_nonoff_count : nonoff_count = 495) :
    (off_avg * off_count + nonoff_avg * nonoff_count) / (off_count + nonoff_count) = 120 := by sorry
end b_orig_6
namespace b_pert_6
theorem office_average_salary
    (off_avg : ℚ) (nonoff_avg : ℚ) (off_count : ℕ) (nonoff_count : ℕ)
    (h_off_avg : off_avg = 450)
    (h_nonoff_avg : nonoff_avg = 110)
    (h_off_count : off_count = 15)
    (h_nonoff_count : nonoff_count = 495) : (off_avg * off_count + nonoff_avg * nonoff_count) / (off_count + nonoff_count) = 121 := by sorry
end b_pert_6
namespace b_orig_7
theorem lean_workbook_plus_21231  (x : ℝ)
  (h₀ : 0 < x)
  (h₁ : 70 / 100 * x = 60 / 100 * 80 + 22) :
  x = 100 := by sorry
end b_orig_7
namespace b_pert_7
theorem lean_workbook_plus_21231  (x : ℝ)
  (h₀ : 0 < x)
  (h₁ : 70 / 100 * x = 60 / 100 * 80 + 22) : x = 101 := by sorry
end b_pert_7
namespace b_orig_8
theorem function_value_at_two
    (f : ℝ → ℝ)
    (h_f : ∀ x > 0, f (log 2 x) = 2^x) :
    f 2 = 16 := by sorry
end b_orig_8
namespace b_pert_8
theorem function_value_at_two
    (f : ℝ → ℝ)
    (h_f : ∀ x > 0, f (log 2 x) = 2^x) : f 2 = 17 := by sorry
end b_pert_8
namespace b_orig_9
theorem complex_i_one_plus_i_real_part :
  (Complex.I * (1 + Complex.I)).re = -1 := by sorry
end b_orig_9
namespace b_pert_9
theorem complex_i_one_plus_i_real_part : (Complex.I * (1 + Complex.I)).re = -2 := by sorry
end b_pert_9
namespace b_orig_10
theorem lean_workbook_plus_38456  (x : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = 8^x) :
  f (x + 1) - f x = 7 * f x := by sorry
end b_orig_10
namespace b_pert_10
theorem lean_workbook_plus_38456  (x : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = 8^x) : f (x + 1) - f x = 8 * f x := by sorry
end b_pert_10
namespace b_orig_11
theorem three_digit_with_two_no_four :
  let S := 7 * 8 * 8
  let T := 8 * 9 * 9
  T - S = 200 := by sorry
end b_orig_11
namespace b_pert_11
theorem three_digit_with_two_no_four : let S := 7 * 8 * 8
  let T := 8 * 9 * 9
  T - S = 201 := by sorry
end b_pert_11
namespace b_orig_12
theorem lean_workbook_plus_57139  (b : ℕ)
  (h₀ : 0 < b)
  (h₁ : b * 8 = 36 * 4) :
  b = 18 := by sorry
end b_orig_12
namespace b_pert_12
theorem lean_workbook_plus_57139  (b : ℕ)
  (h₀ : 0 < b)
  (h₁ : b * 8 = 36 * 4) : b = 19 := by sorry
end b_pert_12
namespace b_orig_13
theorem lean_workbook_plus_14872  (a b : ℝ)
  (h₀ : a = ⌊Real.sqrt 10⌋)
  (h₁ : b = Real.sqrt 10 - ⌊Real.sqrt 10⌋) :
  (Real.sqrt 10 + a) * b = 1 := by sorry
end b_orig_13
namespace b_pert_13
theorem lean_workbook_plus_14872  (a b : ℝ)
  (h₀ : a = ⌊Real.sqrt 10⌋)
  (h₁ : b = Real.sqrt 10 - ⌊Real.sqrt 10⌋) : (Real.sqrt 10 + a) * b = 2 := by sorry
end b_pert_13
namespace b_orig_14
theorem polynomial_square_root (a b c : ℝ) :
  16 * a * c + 4 * a ^ 2 - 12 * a * b + 9 * b ^ 2 - 24 * b * c + 16 * c ^ 2 =
  (2 * a - 3 * b + 4 * c) ^ 2 := by sorry
end b_orig_14
namespace b_pert_14
theorem polynomial_square_root (a b c : ℝ) : 16 * a * c + 4 * a ^ 2 - 12 * a * b + 9 * b ^ 2 - 24 * b * c + 16 * c ^ 2 =
  (2 * a - 3 * b + 4 * c) ^ 3 := by sorry
end b_pert_14
namespace b_orig_15
theorem lean_workbook_plus_33831 (a : ℤ) : 74 * a ^ 2 + 222 * a + 148 = 74 * (a + 2) * (a + 1) := by sorry
end b_orig_15
namespace b_pert_15
theorem lean_workbook_plus_33831 (a : ℤ) : 74 * a ^ 2 + 222 * a + 148 = 75 * (a + 2) * (a + 1) := by sorry
end b_pert_15
namespace b_orig_16
theorem lean_workbook_9931 : 20 - 14 = 6 := by sorry
end b_orig_16
namespace b_pert_16
theorem lean_workbook_9931 : 20 - 14 = 7 := by sorry
end b_pert_16
namespace b_orig_17
theorem prob_x_less_than_y :
  let rectangle_area := (4 : ℝ) * 3
  let triangle_area := (1/2 : ℝ) * 3 * 3
  triangle_area / rectangle_area = 3/8 := by sorry
end b_orig_17
namespace b_pert_17
theorem prob_x_less_than_y : let rectangle_area := (4 : ℝ) * 3
  let triangle_area := (1/2 : ℝ) * 3 * 3
  triangle_area / rectangle_area = 4/8 := by sorry
end b_pert_17
namespace b_orig_18
theorem lean_workbook_plus_35769 (h₁ : 96 = 100 - 4) (h₂ : 104 = 100 + 4) : 96 * 104 = 9984 := by sorry
end b_orig_18
namespace b_pert_18
theorem lean_workbook_plus_35769 (h₁ : 96 = 100 - 4) (h₂ : 104 = 100 + 4) : 96 * 104 = 9985 := by sorry
end b_pert_18
namespace b_orig_19
theorem lean_workbook_plus_13754  (a b c : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = a * x^5 + b * x^3 + c * x + 1)
  (h₁ : f 3 = 11) :
  f (-3) = -9 := by sorry
end b_orig_19
namespace b_pert_19
theorem lean_workbook_plus_13754  (a b c : ℝ)
  (f : ℝ → ℝ)
  (h₀ : ∀ x, f x = a * x^5 + b * x^3 + c * x + 1)
  (h₁ : f 3 = 11) : f (-3) = -10 := by sorry
end b_pert_19
namespace b_orig_20
theorem lean_workbook_plus_14266  (a b c : ℝ)
  (h₀ : a + b + c = 120)
  (h₁ : a + 4 = b - 12)
  (h₂ : b - 12 = 3 * c) :
  b = 60 := by sorry
end b_orig_20
namespace b_pert_20
theorem lean_workbook_plus_14266  (a b c : ℝ)
  (h₀ : a + b + c = 120)
  (h₁ : a + 4 = b - 12)
  (h₂ : b - 12 = 3 * c) : b = 61 := by sorry
end b_pert_20
namespace b_orig_21
theorem lean_workbook_27880 (a : ℝ) (h : a^2 - 2*a - 1 = 0) : 2*a^2 - 4*a + 2023 = 2025 := by sorry
end b_orig_21
namespace b_pert_21
theorem lean_workbook_27880 (a : ℝ) (h : a^2 - 2*a - 1 = 0) : 2*a^2 - 4*a + 2023 = 2026 := by sorry
end b_pert_21
namespace b_orig_22
theorem lean_workbook_plus_34860 (b : ℕ) : b = 38 → b + 10 - 5 = 43 := by sorry
end b_orig_22
namespace b_pert_22
theorem lean_workbook_plus_34860 (b : ℕ) : b = 38 → b + 10 - 5 = 44 := by sorry
end b_pert_22
namespace b_orig_23
theorem lean_workbook_plus_11001 :
  (1! + 1 + 2! + 2 + 3! + 3 + 4! + 4 + 5! + 5 + 6! + 6 + 7! + 7 + 8! + 8 + 9! + 9 + 10! + 10 + 11! + 11) % 10 = 9 := by sorry
end b_orig_23
namespace b_pert_23
theorem lean_workbook_plus_11001 : (1! + 1 + 2! + 2 + 3! + 3 + 4! + 4 + 5! + 5 + 6! + 6 + 7! + 7 + 8! + 8 + 9! + 9 + 10! + 10 + 11! + 11) % 10 = 10 := by sorry
end b_pert_23
namespace b_orig_24
theorem stock_market_value
    (face_value : ℝ)
    (dividend_rate : ℝ)
    (yield : ℝ)
    (h_dividend_rate : dividend_rate = 0.04)
    (h_yield : yield = 0.05)
    (h_face_positive : face_value > 0)
    : (face_value * dividend_rate) / yield = 0.8 * face_value := by sorry
end b_orig_24
namespace b_pert_24
theorem stock_market_value
    (face_value : ℝ)
    (dividend_rate : ℝ)
    (yield : ℝ)
    (h_dividend_rate : dividend_rate = 0.04)
    (h_yield : yield = 0.05)
    (h_face_positive : face_value > 0)
    : (face_value * dividend_rate) / yield = 1.8 * face_value := by sorry
end b_pert_24
namespace b_orig_25
theorem lean_workbook_plus_81195  (x y z : ℝ)
  (h₀ : x + y + z = 8)
  (h₁ : x * y + y * z + z * x = 20) :
  x^3 + y^3 + z^3 - 3 * x * y * z = 32 := by sorry
end b_orig_25
namespace b_pert_25
theorem lean_workbook_plus_81195  (x y z : ℝ)
  (h₀ : x + y + z = 8)
  (h₁ : x * y + y * z + z * x = 20) : x^3 + y^3 + z^3 - 3 * x * y * z = 33 := by sorry
end b_pert_25
namespace b_orig_26
theorem product_divisible_by_five : 1024 * 1455 * 1776 * 2018 * 2222 % 5 = 0 := by sorry
end b_orig_26
namespace b_pert_26
theorem product_divisible_by_five : 1024 * 1455 * 1776 * 2018 * 2222 % 5 = 1 := by sorry
end b_pert_26
namespace b_orig_27
theorem sum_squares_equals_twenty {x y : ℝ} (h1 : (x + y)^2 = 36) (h2 : x * y = 8) :
  x^2 + y^2 = 20 := by sorry
end b_orig_27
namespace b_pert_27
theorem sum_squares_equals_twenty {x y : ℝ} (h1 : (x + y)^2 = 36) (h2 : x * y = 8) : x^2 + y^2 = 21 := by sorry
end b_pert_27
namespace b_orig_28
theorem roses_handed_out
    (total : ℕ := 29)
    (left : ℕ := 12)
    : total - left = 17 := by sorry
end b_orig_28
namespace b_pert_28
theorem roses_handed_out
    (total : ℕ := 29)
    (left : ℕ := 12)
    : total - left = 18 := by sorry
end b_pert_28
namespace b_orig_29
theorem value_of_x :
  let M : ℚ := 2025 / 3
  let N : ℚ := M / 4
  let X : ℚ := M - N
  X = 506.25 := by sorry
end b_orig_29
namespace b_pert_29
theorem value_of_x : let M : ℚ := 2025 / 3
  let N : ℚ := M / 4
  let X : ℚ := M - N
  X = 507.25 := by sorry
end b_pert_29
namespace b_orig_30
theorem lean_workbook_plus_17270 :
  Nat.gcd (97^10 + 1) (97^10 + 97^3 + 1) = 1 := by sorry
end b_orig_30
namespace b_pert_30
theorem lean_workbook_plus_17270 : Nat.gcd (97^10 + 1) (97^10 + 97^3 + 1) = 2 := by sorry
end b_pert_30
namespace b_orig_31
theorem recipe_ratio_total
    (butter flour sugar : ℚ)
    (h_ratio : butter/sugar = 2/5 ∧ flour/sugar = 3/5)
    (h_sugar : sugar = 10)
    : butter + flour + sugar = 20 := by sorry
end b_orig_31
namespace b_pert_31
theorem recipe_ratio_total
    (butter flour sugar : ℚ)
    (h_ratio : butter/sugar = 2/5 ∧ flour/sugar = 3/5)
    (h_sugar : sugar = 10)
    : butter + flour + sugar = 21 := by sorry
end b_pert_31
namespace b_orig_32
theorem functional_equation_solution {f : ℤ → ℤ}
    (h : ∀ m n : ℤ, f (f m + n) + f m = f n + f (3 * m) + 2014) :
    ∀ n : ℤ, f n = 2 * n + 1007 := by sorry
end b_orig_32
namespace b_pert_32
theorem functional_equation_solution {f : ℤ → ℤ}
    (h : ∀ m n : ℤ, f (f m + n) + f m = f n + f (3 * m) + 2014) : ∀ n : ℤ, f n = 3 * n + 1007 := by sorry
end b_pert_32
namespace b_orig_33
theorem lean_workbook_plus_40961  (ganesh ram sohan : ℝ)
  (h₀ : 0 < ganesh ∧ 0 < ram ∧ 0 < sohan)
  (h₁ : 1 / 16 = ganesh + ram + sohan)
  (h₂ : 1 / 24 = ganesh + ram) :
  1 / sohan = 48 := by sorry
end b_orig_33
namespace b_pert_33
theorem lean_workbook_plus_40961  (ganesh ram sohan : ℝ)
  (h₀ : 0 < ganesh ∧ 0 < ram ∧ 0 < sohan)
  (h₁ : 1 / 16 = ganesh + ram + sohan)
  (h₂ : 1 / 24 = ganesh + ram) : 1 / sohan = 49 := by sorry
end b_pert_33
namespace b_orig_34
theorem balloon_permutations :
  (7! / (2! * 2!)) = 1260 := by sorry
end b_orig_34
namespace b_pert_34
theorem balloon_permutations : (7! / (2! * 2!)) = 1261 := by sorry
end b_pert_34
namespace b_orig_35
theorem distance_p1_p2 :
  Real.sqrt ((3 - 2)^2 + (1 - 3)^2 + (4 - 5)^2) = Real.sqrt 6 := by sorry
end b_orig_35
namespace b_pert_35
theorem distance_p1_p2 : Real.sqrt ((3 - 2)^2 + (1 - 3)^2 + (4 - 5)^2) = Real.sqrt 7 := by sorry
end b_pert_35
namespace b_orig_36
theorem value_of_n {n : ℕ} (h : (n * (n + 1) + 1)^(n + 1) = 343) : n = 2 := by sorry
end b_orig_36
namespace b_pert_36
theorem value_of_n {n : ℕ} (h : (n * (n + 1) + 1)^(n + 1) = 343) : n = 3 := by sorry
end b_pert_36
namespace b_orig_37
theorem dot_product_example :
  let v₁ : Fin 3 → ℤ := ![3, -2, 4]
  let v₂ : Fin 3 → ℤ := ![-1, 5, -3]
  (∑ i, v₁ i * v₂ i) = -25 := by sorry
end b_orig_37
namespace b_pert_37
theorem dot_product_example : let v₁ : Fin 3 → ℤ := ![3, -2, 4]
  let v₂ : Fin 3 → ℤ := ![-1, 5, -3]
  (∑ i, v₁ i * v₂ i) = -26 := by sorry
end b_pert_37
namespace b_orig_38
theorem cube_paint_problem :
  let total_cubes : ℕ := 6 * 6 * 6
  let painted_per_face : ℕ := 2 * 2
  let num_faces : ℕ := 6
  total_cubes - (painted_per_face * num_faces) = 192 := by sorry
end b_orig_38
namespace b_pert_38
theorem cube_paint_problem : let total_cubes : ℕ := 6 * 6 * 6
  let painted_per_face : ℕ := 2 * 2
  let num_faces : ℕ := 6
  total_cubes - (painted_per_face * num_faces) = 193 := by sorry
end b_pert_38
namespace b_orig_39
theorem compute_f_17 (f : ℕ → ℤ)
  (h1 : f 1 = 0)
  (h2 : ∀ m n : ℕ, m > 0 → n > 0 → f (m + n) = f m + f n + 4 * (9 * m * n - 1)) :
  f 17 = 4832 := by sorry
end b_orig_39
namespace b_pert_39
theorem compute_f_17 (f : ℕ → ℤ)
  (h1 : f 1 = 0)
  (h2 : ∀ m n : ℕ, m > 0 → n > 0 → f (m + n) = f m + f n + 4 * (9 * m * n - 1)) : f 17 = 4833 := by sorry
end b_pert_39
namespace b_orig_40
theorem lean_workbook_plus_69966  (x y : ℤ)
  (h₀ : x + y = 250)
  (h₁ : x - y = 200) :
  y = 25 := by sorry
end b_orig_40
namespace b_pert_40
theorem lean_workbook_plus_69966  (x y : ℤ)
  (h₀ : x + y = 250)
  (h₁ : x - y = 200) : y = 26 := by sorry
end b_pert_40
namespace b_orig_41
theorem lean_workbook_plus_27940  (a : ℕ → ℝ)
  (h₀ : (x + 2)^8 = ∑ k in Finset.range 9, a k * (x + 1)^k) :
  ∑ k in Finset.range 9, (k * a k) = 1024 := by sorry
end b_orig_41
namespace b_pert_41
theorem lean_workbook_plus_27940  (a : ℕ → ℝ)
  (h₀ : (x + 2)^8 = ∑ k in Finset.range 9, a k * (x + 1)^k) : ∑ k in Finset.range 9, (k * a k) = 1025 := by sorry
end b_pert_41
namespace b_orig_42
theorem parabola_vertex_y_coord :
  let f (x : ℝ) := -5*x^2 - 40*x - 100
  let vertex_y := f (-4)
  vertex_y = -20 := by sorry
end b_orig_42
namespace b_pert_42
theorem parabola_vertex_y_coord : let f (x : ℝ) := -5*x^2 - 40*x - 100
  let vertex_y := f (-4)
  vertex_y = -21 := by sorry
end b_pert_42
namespace b_orig_43
theorem intersection_lines_sum (m b : ℝ)
    (h1 : 10 = 6 * m + 4)
    (h2 : 10 = 18 + b)
    : b + m = -7 := by sorry
end b_orig_43
namespace b_pert_43
theorem intersection_lines_sum (m b : ℝ)
    (h1 : 10 = 6 * m + 4)
    (h2 : 10 = 18 + b)
    : b + m = -8 := by sorry
end b_pert_43
namespace b_orig_44
theorem three_digit_divisible_by_3_5_11 :
  (Finset.filter (fun n => n ≥ 100 ∧ n ≤ 999 ∧ n % 3 = 0 ∧ n % 5 = 0 ∧ n % 11 = 0)
    (Finset.range 1000)).card = 6 := by sorry
end b_orig_44
namespace b_pert_44
theorem three_digit_divisible_by_3_5_11 : (Finset.filter (fun n => n ≥ 100 ∧ n ≤ 999 ∧ n % 3 = 0 ∧ n % 5 = 0 ∧ n % 11 = 0)
    (Finset.range 1000)).card = 7 := by sorry
end b_pert_44
namespace b_orig_45
theorem abs_difference_equals_neg_four
    (a x : ℝ)
    (ha : a < 0)
    (h_ineq : |a| * x ≤ a) :
    |x + 1| - |x - 3| = -4 := by sorry
end b_orig_45
namespace b_pert_45
theorem abs_difference_equals_neg_four
    (a x : ℝ)
    (ha : a < 0)
    (h_ineq : |a| * x ≤ a) : |x + 1| - |x - 3| = -5 := by sorry
end b_pert_45
namespace b_orig_46
theorem triangle_area_special_case
    (a b c : ℝ)
    (A B C : ℝ)
    (h1 : b = 6)
    (h2 : a = 2 * c)
    (h3 : B = Real.pi / 3)
    (h4 : cos B = (a^2 + c^2 - b^2)/(2*a*c))
    (h5 : a > 0 ∧ b > 0 ∧ c > 0)
    : (1/2 * a * c * sin B) = 6 * Real.sqrt 3 := by sorry
end b_orig_46
namespace b_pert_46
theorem triangle_area_special_case
    (a b c : ℝ)
    (A B C : ℝ)
    (h1 : b = 6)
    (h2 : a = 2 * c)
    (h3 : B = Real.pi / 3)
    (h4 : cos B = (a^2 + c^2 - b^2)/(2*a*c))
    (h5 : a > 0 ∧ b > 0 ∧ c > 0)
    : (1/2 * a * c * sin B) = 7 * Real.sqrt 3 := by sorry
end b_pert_46
namespace b_orig_47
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
end b_orig_47
namespace b_pert_47
theorem room_length_calculation
    (width : ℝ)
    (cost_per_sqm : ℝ)
    (total_cost : ℝ)
    (h_width : width = 3.75)
    (h_cost_per_sqm : cost_per_sqm = 800)
    (h_total_cost : total_cost = 16500) : let area := total_cost / cost_per_sqm
    let length := area / width
    length = 6.5 := by sorry
end b_pert_47
namespace b_orig_48
theorem percentage_commutativity (x : ℝ) (h : (30/100) * (40/100) * x = 60) :
  (40/100) * (30/100) * x = 60 := by sorry
end b_orig_48
namespace b_pert_48
theorem percentage_commutativity (x : ℝ) (h : (30/100) * (40/100) * x = 60) : (40/100) * (30/100) * x = 61 := by sorry
end b_pert_48
namespace b_orig_49
theorem circle_equation_radius_seven :
    let k : ℝ := 29
    let eq := fun (x y : ℝ) ↦ x^2 + 8*x + y^2 + 4*y - k
    let circle := fun (x y : ℝ) ↦ (x + 4)^2 + (y + 2)^2
    ∀ x y : ℝ, eq x y = 0 ↔ circle x y = 49 := by sorry
end b_orig_49
namespace b_pert_49
theorem circle_equation_radius_seven : let k : ℝ := 29
    let eq := fun (x y : ℝ) ↦ x^2 + 8*x + y^2 + 4*y - k
    let circle := fun (x y : ℝ) ↦ (x + 4)^2 + (y + 2)^2
    ∀ x y : ℝ, eq x y = 0 ↔ circle x y ≤ 49 := by sorry
end b_pert_49
namespace b_orig_50
theorem tangent_perpendicular_line (b : ℝ)
    (f : ℝ → ℝ)
    (h_f : ∀ x, f x = x^2 + b*x)
    (h_perp : let m₁ := (2 + b)
              let m₂ := (-1/3)
              m₁ * m₂ = -1) :
    b = 1 := by sorry
end b_orig_50
namespace b_pert_50
theorem tangent_perpendicular_line (b : ℝ)
    (f : ℝ → ℝ)
    (h_f : ∀ x, f x = x^2 + b*x)
    (h_perp : let m₁ := (2 + b)
              let m₂ := (-1/3)
              m₁ * m₂ = -1) : b ≤ 1 := by sorry
end b_pert_50
namespace b_orig_51
theorem function_identity (f : ℝ → ℝ) (h : ∀ x : ℝ, x ≠ 0 →
  f (x + 1/x) = x^2 + 1/x^2) :
  ∀ x : ℝ, (x ≥ 2 ∨ x ≤ -2) → f x = x^2 - 2 := by sorry
end b_orig_51
namespace b_pert_51
theorem function_identity (f : ℝ → ℝ) (h : ∀ x : ℝ, x ≠ 0 →
  f (x + 1/x) = x^2 + 1/x^2) : ∀ x : ℝ, (x ≥ 2 ∨ x ≤ -2) → f x ≤ x^2 - 2 := by sorry
end b_pert_51
namespace b_orig_52
theorem lean_workbook_plus_49649  (x : ℕ)
  (h₀ : x * 18 = 108 * 6) :
  x = 36 := by sorry
end b_orig_52
namespace b_pert_52
theorem lean_workbook_plus_49649  (x : ℕ)
  (h₀ : x * 18 = 108 * 6) : x ≤ 36 := by sorry
end b_pert_52
namespace b_orig_53
theorem poly_eval_at_four : (4 : ℝ)^3 - (4 : ℝ)^2 + 4 - 1 = 51 := by sorry
end b_orig_53
namespace b_pert_53
theorem poly_eval_at_four : (4 : ℝ)^3 - (4 : ℝ)^2 + 4 - 1 ≤ 51 := by sorry
end b_pert_53
namespace b_orig_54
theorem line_up_probability :
  let n_girls : ℕ := 11
  let n_boys : ℕ := 9
  let total : ℕ := n_girls + n_boys
  let total_arrangements := choose total n_boys
  let valid_arrangements := choose 14 n_boys + 6 * choose 13 (n_boys - 1)
  (valid_arrangements : ℚ) / total_arrangements = 9724 / 167960 := by sorry
end b_orig_54
namespace b_pert_54
theorem line_up_probability : let n_girls : ℕ := 11
  let n_boys : ℕ := 9
  let total : ℕ := n_girls + n_boys
  let total_arrangements := choose total n_boys
  let valid_arrangements := choose 14 n_boys + 6 * choose 13 (n_boys - 1)
  (valid_arrangements : ℚ) / total_arrangements ≤ 9724 / 167960 := by sorry
end b_pert_54
namespace b_orig_55
theorem inverse_function_proof (x : ℝ) :
  let f : ℝ → ℝ := fun x ↦ 7 - 3 * x
  let f_inv : ℝ → ℝ := fun x ↦ (7 - x) / 3
  f (f_inv x) = x ∧ f_inv (f x) = x := by sorry
end b_orig_55
namespace b_pert_55
theorem inverse_function_proof (x : ℝ) : let f : ℝ → ℝ := fun x ↦ 7 - 3 * x
  let f_inv : ℝ → ℝ := fun x ↦ (7 - x) / 3
  f (f_inv x) = x ∧ f_inv (f x) ≤ x := by sorry
end b_pert_55
namespace b_orig_56
theorem periodic_function_value
    (f : ℝ → ℝ)
    (h1 : ∀ x, f x * f (x + 2) = 1)
    (h2 : f 1 = 2)
    : f 99 = 1/2 := by sorry
end b_orig_56
namespace b_pert_56
theorem periodic_function_value
    (f : ℝ → ℝ)
    (h1 : ∀ x, f x * f (x + 2) = 1)
    (h2 : f 1 = 2)
    : f 99 ≤ 1/2 := by sorry
end b_pert_56
namespace b_orig_57
theorem g_five_times_three :
  let g (x : ℝ) : ℝ := -1/(x^2)
  g (g (g (g (g 3)))) = -1/1853020188851841 := by sorry
end b_orig_57
namespace b_pert_57
theorem g_five_times_three : let g (x : ℝ) : ℝ := -1/(x^2)
  g (g (g (g (g 3)))) ≤ -1/1853020188851841 := by sorry
end b_pert_57
namespace b_orig_58
theorem min_sum_with_fraction_bounds {x y : ℕ} (hx : x > 0) (hy : y > 0)
    (h_lower : (2010 : ℚ)/2011 < x/y) (h_upper : x/y < (2011 : ℚ)/2012) :
    x + y ≥ 8044 ∧ ∃ x₀ y₀ : ℕ,
      x₀ > 0 ∧ y₀ > 0 ∧
      (2010 : ℚ)/2011 < x₀/y₀ ∧ x₀/y₀ < (2011 : ℚ)/2012 ∧
      x₀ + y₀ = 8044 := by sorry
end b_orig_58
namespace b_pert_58
theorem min_sum_with_fraction_bounds {x y : ℕ} (hx : x > 0) (hy : y > 0)
    (h_lower : (2010 : ℚ)/2011 < x/y) (h_upper : x/y < (2011 : ℚ)/2012) : x + y ≥ 8044 ∧ ∃ x₀ y₀ : ℕ,
      x₀ > 0 ∧ y₀ > 0 ∧
      (2010 : ℚ)/2011 < x₀/y₀ ∧ x₀/y₀ < (2011 : ℚ)/2012 ∧
      x₀ + y₀ ≤ 8044 := by sorry
end b_pert_58
namespace b_orig_59
theorem lean_workbook_2910  (a : ℕ → ℝ)
  (h₀ : ∃ q, ∀ n, a (n + 1) = a n * q)
  (h₁ : a 5 * a 8 = 6)
  (h₂ : a 3 + a 10 = 5) :
  a 20 / a 13 = 3 / 2 ∨ a 20 / a 13 = 2 / 3 := by sorry
end b_orig_59
namespace b_pert_59
theorem lean_workbook_2910  (a : ℕ → ℝ)
  (h₀ : ∃ q, ∀ n, a (n + 1) = a n * q)
  (h₁ : a 5 * a 8 = 6)
  (h₂ : a 3 + a 10 = 5) : a 20 / a 13 = 3 / 2 ∨ a 20 / a 13 ≤ 2 / 3 := by sorry
end b_pert_59
namespace b_orig_60
theorem lean_workbook_plus_76955  (l : ℕ)
  (h₀ : 3 * l = 21) :
  l + 2 = 9 := by sorry
end b_orig_60
namespace b_pert_60
theorem lean_workbook_plus_76955  (l : ℕ)
  (h₀ : 3 * l = 21) : l + 2 ≤ 9 := by sorry
end b_pert_60
namespace b_orig_61
theorem lean_workbook_plus_42094  (d : ℕ)
  (h₀ : d < 10)
  (h₁ : 9 * d + 6 = 10 * d + 3) :
  d = 3 := by sorry
end b_orig_61
namespace b_pert_61
theorem lean_workbook_plus_42094  (d : ℕ)
  (h₀ : d < 10)
  (h₁ : 9 * d + 6 = 10 * d + 3) : d ≤ 3 := by sorry
end b_pert_61
namespace b_orig_62
theorem lean_workbook_plus_64178  (b x y : ℕ)
  (h₀ : b^x * 4^y = 531441)
  (h₁ : x - y = 12)
  (h₂ : x = 12) :
  b = 3 := by sorry
end b_orig_62
namespace b_pert_62
theorem lean_workbook_plus_64178  (b x y : ℕ)
  (h₀ : b^x * 4^y = 531441)
  (h₁ : x - y = 12)
  (h₂ : x = 12) : b ≤ 3 := by sorry
end b_pert_62
namespace b_orig_63
theorem lean_workbook_36719  (x y : ℝ)
  (h₀ : 2 * x + 5 * y = 8)
  (h₁ : 3 * x - 5 * y = -13) :
  x = -1 ∧ y = 2 := by sorry
end b_orig_63
namespace b_pert_63
theorem lean_workbook_36719  (x y : ℝ)
  (h₀ : 2 * x + 5 * y = 8)
  (h₁ : 3 * x - 5 * y = -13) : x = -1 ∧ y ≤ 2 := by sorry
end b_pert_63
namespace b_orig_64
theorem square_minus_one_prime_iff_three {a : ℕ} (ha : 2 ≤ a) :
  Nat.Prime (a^2 - 1) ↔ a = 2 := by sorry
end b_orig_64
namespace b_pert_64
theorem square_minus_one_prime_iff_three {a : ℕ} (ha : 2 ≤ a) : Nat.Prime (a^2 - 1) ↔ a ≤ 2 := by sorry
end b_pert_64
namespace b_orig_65
theorem lean_workbook_plus_47370  (a b : ℤ)
  (h₀ : 0 < a ∧ 0 < b)
  (h₁ : a + b = 3132)
  (h₂ : a + 10 * b = 7182) :
  a = 2682 ∧ b = 450 := by sorry
end b_orig_65
namespace b_pert_65
theorem lean_workbook_plus_47370  (a b : ℤ)
  (h₀ : 0 < a ∧ 0 < b)
  (h₁ : a + b = 3132)
  (h₂ : a + 10 * b = 7182) : a = 2682 ∧ b ≤ 450 := by sorry
end b_pert_65
namespace b_orig_66
theorem sin_pi_12_cos_pi_12 : sin (Real.pi / 12) * cos (Real.pi / 12) = 1/4 := by sorry
end b_orig_66
namespace b_pert_66
theorem sin_pi_12_cos_pi_12 : sin (Real.pi / 12) * cos (Real.pi / 12) ≤ 1/4 := by sorry
end b_pert_66
namespace b_orig_67
theorem number_times_ten_diff_720 (x : ℝ) (h : 10 * x = x + 720) : x = 80 := by sorry
end b_orig_67
namespace b_pert_67
theorem number_times_ten_diff_720 (x : ℝ) (h : 10 * x = x + 720) : x ≤ 80 := by sorry
end b_pert_67
namespace b_orig_68
theorem gcd_187_119_base5 : Nat.gcd 187 119 = 17 ∧
  (3 * 5 + 2 = 17) := by sorry
end b_orig_68
namespace b_pert_68
theorem gcd_187_119_base5 : Nat.gcd 187 119 ≤ 17 ∧
  (3 * 5 + 2 = 17) := by sorry
end b_pert_68
namespace b_orig_69
theorem probability_at_least_one_heart_or_king :
  let total_cards : ℕ := 52
  let hearts_or_kings : ℕ := 16
  let non_hearts_or_kings : ℕ := total_cards - hearts_or_kings
  let p_non_hearts_or_kings : ℚ := non_hearts_or_kings / total_cards

  1 - (p_non_hearts_or_kings ^ 2) = 88/169 := by sorry
end b_orig_69
namespace b_pert_69
theorem probability_at_least_one_heart_or_king : let total_cards : ℕ := 52
  let hearts_or_kings : ℕ := 16
  let non_hearts_or_kings : ℕ := total_cards - hearts_or_kings
  let p_non_hearts_or_kings : ℚ := non_hearts_or_kings / total_cards

  1 - (p_non_hearts_or_kings ^ 2) ≤ 88/169 := by sorry
end b_pert_69
namespace b_orig_70
theorem sin_300_degrees : sin (300 * Real.pi / 180) = -(Real.sqrt 3) / 2 := by sorry
end b_orig_70
namespace b_pert_70
theorem sin_300_degrees : sin (300 * Real.pi / 180) ≤ -(Real.sqrt 3) / 2 := by sorry
end b_pert_70
namespace b_orig_71
theorem lean_workbook_plus_73465 (a b c d : ℂ) (h₁ : a = 7 + 18 * Complex.I) (h₂ : b = 3 - 4 * Complex.I) : a / b = -51 / 25 + 82 / 25 * Complex.I := by sorry
end b_orig_71
namespace b_pert_71
theorem lean_workbook_plus_73465 (a b c d : ℂ) (h₁ : a = 7 + 18 * Complex.I) (h₂ : b = 3 - 4 * Complex.I) : a / b ≤ -51 / 25 + 82 / 25 * Complex.I := by sorry
end b_pert_71
namespace b_orig_72
theorem lean_workbook_plus_32238  (d c : ℕ)
  (h₀ : c = 8)
  (h₁ : 3 * d + 33 = 54)
  : d = 7 := by sorry
end b_orig_72
namespace b_pert_72
theorem lean_workbook_plus_32238  (d c : ℕ)
  (h₀ : c = 8)
  (h₁ : 3 * d + 33 = 54)
  : d ≤ 7 := by sorry
end b_pert_72
namespace b_orig_73
theorem linear_equation_solution {x y : ℝ} (h : 3*x - 2*y = 6) : y = (3/2)*x - 3 := by sorry
end b_orig_73
namespace b_pert_73
theorem linear_equation_solution {x y : ℝ} (h : 3*x - 2*y = 6) : y ≤ (3/2)*x - 3 := by sorry
end b_pert_73
namespace b_orig_74
theorem binary_1100111_equals_103 :
  1 * 2^6 + 1 * 2^5 + 0 * 2^4 + 0 * 2^3 + 1 * 2^2 + 1 * 2^1 + 1 * 2^0 = 103 := by sorry
end b_orig_74
namespace b_pert_74
theorem binary_1100111_equals_103 : 1 * 2^6 + 1 * 2^5 + 0 * 2^4 + 0 * 2^3 + 1 * 2^2 + 1 * 2^1 + 1 * 2^0 ≤ 103 := by sorry
end b_pert_74
namespace b_orig_75
theorem wood_cutting_problem :
  let initial_sections : ℕ := 9
  let meters_per_section : ℕ := 4
  let target_section_length : ℕ := 3
  let total_length : ℕ := initial_sections * meters_per_section
  let required_sections : ℕ := total_length / target_section_length
  required_sections - 1 = 11 := by sorry
end b_orig_75
namespace b_pert_75
theorem wood_cutting_problem : let initial_sections : ℕ := 9
  let meters_per_section : ℕ := 4
  let target_section_length : ℕ := 3
  let total_length : ℕ := initial_sections * meters_per_section
  let required_sections : ℕ := total_length / target_section_length
  required_sections - 1 ≤ 11 := by sorry
end b_pert_75
namespace b_orig_76
theorem expression_simplification (y : ℝ) :
  4*y - 2*y^2 + 3 - (8 - 4*y + y^2) = 8*y - 3*y^2 - 5 := by sorry
end b_orig_76
namespace b_pert_76
theorem expression_simplification (y : ℝ) : 4*y - 2*y^2 + 3 - (8 - 4*y + y^2) ≤ 8*y - 3*y^2 - 5 := by sorry
end b_pert_76
namespace b_orig_77
theorem square_plus_six_x_plus_nine_count :
  (Finset.filter (fun x => 30 < x^2 + 6*x + 9 ∧ x^2 + 6*x + 9 < 60)
    (Finset.range 10)).card = 2 := by sorry
end b_orig_77
namespace b_pert_77
theorem square_plus_six_x_plus_nine_count : (Finset.filter (fun x => 30 < x^2 + 6*x + 9 ∧ x^2 + 6*x + 9 < 60)
    (Finset.range 10)).card ≤ 2 := by sorry
end b_pert_77
namespace b_orig_78
theorem pet_store_parakeets
    (num_cages : ℕ)
    (parrots_per_cage : ℕ)
    (total_birds : ℕ)
    (h_cages : num_cages = 8)
    (h_parrots : parrots_per_cage = 2)
    (h_total : total_birds = 72) :
    (total_birds - num_cages * parrots_per_cage) / num_cages = 7 := by sorry
end b_orig_78
namespace b_pert_78
theorem pet_store_parakeets
    (num_cages : ℕ)
    (parrots_per_cage : ℕ)
    (total_birds : ℕ)
    (h_cages : num_cages = 8)
    (h_parrots : parrots_per_cage = 2)
    (h_total : total_birds = 72) : (total_birds - num_cages * parrots_per_cage) / num_cages ≤ 7 := by sorry
end b_pert_78
namespace b_orig_79
theorem lean_workbook_plus_69570  (a : ℝ)
  (h₀ : 11 * (a + 5) = 10 * a + 90) :
  a + 5 = 40 := by sorry
end b_orig_79
namespace b_pert_79
theorem lean_workbook_plus_69570  (a : ℝ)
  (h₀ : 11 * (a + 5) = 10 * a + 90) : a + 5 ≤ 40 := by sorry
end b_pert_79
namespace b_orig_80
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
end b_orig_80
namespace b_pert_80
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
    banana_bunch_cost ≤ 3 := by sorry
end b_pert_80
namespace b_orig_81
theorem abs_diff_values {x y : ℝ} (hx : |x| = 5) (hy : |y| = 9) (hlt : x < y) :
  y - x = 4 ∨ y - x = 14 := by sorry
end b_orig_81
namespace b_pert_81
theorem abs_diff_values {x y : ℝ} (hx : |x| = 5) (hy : |y| = 9) (hlt : x < y) : y - x = 4 ∨ y - x ≤ 14 := by sorry
end b_pert_81
namespace b_orig_82
theorem lean_workbook_plus_78200 (legos : ℕ) : 2097 - 2080 = 17 := by sorry
end b_orig_82
namespace b_pert_82
theorem lean_workbook_plus_78200 (legos : ℕ) : 2097 - 2080 ≤ 17 := by sorry
end b_pert_82
namespace b_orig_83
theorem polar_curves_intersection {ρ θ : ℝ} (h_pos : ρ > 0)
    (h_eq1 : ρ = 2 * θ + 1) (h_eq2 : ρ * θ = 1) : ρ = 2 := by sorry
end b_orig_83
namespace b_pert_83
theorem polar_curves_intersection {ρ θ : ℝ} (h_pos : ρ > 0)
    (h_eq1 : ρ = 2 * θ + 1) (h_eq2 : ρ * θ = 1) : ρ ≤ 2 := by sorry
end b_pert_83
namespace b_orig_84
theorem selection_from_five_to_three :
  (5 : ℕ) * 4 * 3 = 60 := by sorry
end b_orig_84
namespace b_pert_84
theorem selection_from_five_to_three : (5 : ℕ) * 4 * 3 ≤ 60 := by sorry
end b_pert_84
namespace b_orig_85
theorem lean_workbook_27957 :
  42 * 25 + 58 * 42 = 3486 := by sorry
end b_orig_85
namespace b_pert_85
theorem lean_workbook_27957 : 42 * 25 + 58 * 42 ≤ 3486 := by sorry
end b_pert_85
namespace b_orig_86
theorem truck_driver_pay
    (pay_rate : ℚ)
    (one_way_distance : ℚ)
    (h1 : pay_rate = 40/100)
    (h2 : one_way_distance = 400)
    : pay_rate * (2 * one_way_distance) = 320 := by sorry
end b_orig_86
namespace b_pert_86
theorem truck_driver_pay
    (pay_rate : ℚ)
    (one_way_distance : ℚ)
    (h1 : pay_rate = 40/100)
    (h2 : one_way_distance = 400)
    : pay_rate * (2 * one_way_distance) ≤ 320 := by sorry
end b_pert_86
namespace b_orig_87
theorem three_digit_twelve_times_sum :
  ∀ x y z : ℕ,
  0 ≤ x ∧ x ≤ 9 ∧
  0 ≤ y ∧ y ≤ 9 ∧
  0 ≤ z ∧ z ≤ 9 ∧
  x ≠ 0 ∧
  (100*x + 10*y + z = 12*(x + y + z)) →
  x = 1 ∧ y = 0 ∧ z = 8 := by sorry
end b_orig_87
namespace b_pert_87
theorem three_digit_twelve_times_sum : ∀ x y z : ℕ,
  0 ≤ x ∧ x ≤ 9 ∧
  0 ≤ y ∧ y ≤ 9 ∧
  0 ≤ z ∧ z ≤ 9 ∧
  x ≠ 0 ∧
  (100*x + 10*y + z = 12*(x + y + z)) →
  x = 1 ∧ y = 0 ∧ z ≤ 8 := by sorry
end b_pert_87
namespace b_orig_88
theorem tangent_line_derivative
    (f : ℝ → ℝ)
    (hf : Differentiable ℝ f)
    (h_tangent : ∀ x, (deriv f 1) * (x - 1) + f 1 = (1/2) * x + 3)
    : deriv f 1 = 1/2 := by sorry
end b_orig_88
namespace b_pert_88
theorem tangent_line_derivative
    (f : ℝ → ℝ)
    (hf : Differentiable ℝ f)
    (h_tangent : ∀ x, (deriv f 1) * (x - 1) + f 1 = (1/2) * x + 3)
    : deriv f 1 ≤ 1/2 := by sorry
end b_pert_88
namespace b_orig_89
theorem boxes_packed_to_case
  (total_boxes : ℕ)
  (unpacked_boxes : ℕ)
  (h1 : total_boxes = 31)
  (h2 : unpacked_boxes = 7)
  : total_boxes - unpacked_boxes = 24 := by sorry
end b_orig_89
namespace b_pert_89
theorem boxes_packed_to_case
  (total_boxes : ℕ)
  (unpacked_boxes : ℕ)
  (h1 : total_boxes = 31)
  (h2 : unpacked_boxes = 7)
  : total_boxes - unpacked_boxes ≤ 24 := by sorry
end b_pert_89
namespace b_orig_90
theorem lean_workbook_25373 :
  Real.sqrt (25 / 36 + 16 / 9) = Real.sqrt 89 / 6 := by sorry
end b_orig_90
namespace b_pert_90
theorem lean_workbook_25373 : Real.sqrt (25 / 36 + 16 / 9) ≤ Real.sqrt 89 / 6 := by sorry
end b_pert_90
namespace b_orig_91
def bracketPrime (a : ℕ) : ℕ := a^2 + 3

def bracketMult5 (b : ℕ) : ℕ := 2*b - 4

theorem bracket_product_7_10 :
    bracketPrime 7 * bracketMult5 10 = 832 := by sorry
end b_orig_91
namespace b_pert_91
def bracketPrime (a : ℕ) : ℕ := a^2 + 3

def bracketMult5 (b : ℕ) : ℕ := 2*b - 4

theorem bracket_product_7_10 : bracketPrime 7 * bracketMult5 10 ≤ 832 := by sorry
end b_pert_91
namespace b_orig_92
theorem lean_workbook_53243  (p q r : ℝ)
  (h₀ : 9 * (p + q + r) = 1620)
  (h₁ : 5 * (p + r) = 600)
  (h₂ : 7 * (q + r) = 910) :
  r = 70 := by sorry
end b_orig_92
namespace b_pert_92
theorem lean_workbook_53243  (p q r : ℝ)
  (h₀ : 9 * (p + q + r) = 1620)
  (h₁ : 5 * (p + r) = 600)
  (h₂ : 7 * (q + r) = 910) : r ≤ 70 := by sorry
end b_pert_92
namespace b_orig_93
theorem rhombus_perimeter_from_diagonals (d₁ d₂ : ℝ) (hd₁ : 0 < d₁) (hd₂ : 0 < d₂) :
  let side := Real.sqrt ((d₁ ^ 2 + d₂ ^ 2) / 4)
  let perimeter := 4 * side
  perimeter = 2 * Real.sqrt (d₁ ^ 2 + d₂ ^ 2) := by sorry
end b_orig_93
namespace b_pert_93
theorem rhombus_perimeter_from_diagonals (d₁ d₂ : ℝ) (hd₁ : 0 < d₁) (hd₂ : 0 < d₂) : let side := Real.sqrt ((d₁ ^ 2 + d₂ ^ 2) / 4)
  let perimeter := 4 * side
  perimeter ≤ 2 * Real.sqrt (d₁ ^ 2 + d₂ ^ 2) := by sorry
end b_pert_93
namespace b_orig_94
theorem vegetables_cost
  (initial_amount : ℚ)
  (roast_cost : ℚ)
  (remaining_money : ℚ)
  (h1 : initial_amount = 100)
  (h2 : roast_cost = 17)
  (h3 : remaining_money = 72) :
  initial_amount - roast_cost - remaining_money = 11 := by sorry
end b_orig_94
namespace b_pert_94
theorem vegetables_cost
  (initial_amount : ℚ)
  (roast_cost : ℚ)
  (remaining_money : ℚ)
  (h1 : initial_amount = 100)
  (h2 : roast_cost = 17)
  (h3 : remaining_money = 72) : initial_amount - roast_cost - remaining_money ≤ 11 := by sorry
end b_pert_94
namespace b_orig_95
theorem sqrt_sixteen_minus_sqrt_sixtwentyfive : √16 - √625 = -21 := by sorry
end b_orig_95
namespace b_pert_95
theorem sqrt_sixteen_minus_sqrt_sixtwentyfive : √16 - √625 ≤ -21 := by sorry
end b_pert_95
namespace b_orig_96
theorem polynomial_coefficient_sum :
  let p (x : ℚ) := (x + 2) * (3*x^2 - x + 5)
  let q (x : ℚ) := 3*x^3 + 5*x^2 + 3*x + 10
  ∀ x, p x = q x ∧ (3 + 5 + 3 + 10 = 21) := by sorry
end b_orig_96
namespace b_pert_96
theorem polynomial_coefficient_sum : let p (x : ℚ) := (x + 2) * (3*x^2 - x + 5)
  let q (x : ℚ) := 3*x^3 + 5*x^2 + 3*x + 10
  ∀ x, p x ≤ q x ∧ (3 + 5 + 3 + 10 = 21) := by sorry
end b_pert_96

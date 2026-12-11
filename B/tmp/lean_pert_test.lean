import Mathlib
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace check_0
theorem monotone_decreasing_implies_a_bound
  (a : ℝ)
  (h_monotone : ∀ x ∈ Set.Ioo 0 1,
    HasDerivAt (fun x => x^2 + 2*x + a * Real.log x)
      (2*x + 2 + a/x) x)
  (h_decreasing : ∀ x ∈ Set.Ioo 0 1,
    2*x + 2 + a/x ≤ 0) : a ≤ -5 := by sorry
end check_0

namespace orig_0
theorem monotone_decreasing_implies_a_bound
  (a : ℝ)
  (h_monotone : ∀ x ∈ Set.Ioo 0 1,
    HasDerivAt (fun x => x^2 + 2*x + a * Real.log x)
      (2*x + 2 + a/x) x)
  (h_decreasing : ∀ x ∈ Set.Ioo 0 1,
    2*x + 2 + a/x ≤ 0) :
  a ≤ -4 := by sorry
end orig_0

namespace check_1
theorem monotone_decreasing_implies_a_bound
  (a : ℝ)
  (h_monotone : ∀ x ∈ Set.Ioo 0 1,
    HasDerivAt (fun x => x^2 + 2*x + a * Real.log x)
      (2*x + 2 + a/x) x)
  (h_decreasing : ∀ x ∈ Set.Ioo 0 1,
    2*x + 2 + a/x ≤ 0) : a ≥ -4 := by sorry
end check_1

namespace orig_1
theorem monotone_decreasing_implies_a_bound
  (a : ℝ)
  (h_monotone : ∀ x ∈ Set.Ioo 0 1,
    HasDerivAt (fun x => x^2 + 2*x + a * Real.log x)
      (2*x + 2 + a/x) x)
  (h_decreasing : ∀ x ∈ Set.Ioo 0 1,
    2*x + 2 + a/x ≤ 0) :
  a ≤ -4 := by sorry
end orig_1

namespace check_2
theorem curve_area (a : ℝ) (ha : a > 0) : let f (x : ℝ) := (a - x) * x^2 / (a + x)
  let curve_area := 3 * ∫ x in (0)..(a), √(f x)
  curve_area = (a^2/2) * (4 - Real.pi) := by sorry
end check_2

namespace orig_2
theorem curve_area (a : ℝ) (ha : a > 0) :
  let f (x : ℝ) := (a - x) * x^2 / (a + x)
  let curve_area := 2 * ∫ x in (0)..(a), √(f x)
  curve_area = (a^2/2) * (4 - Real.pi) := by sorry
end orig_2

namespace check_3
theorem curve_area (a : ℝ) (ha : a > 0) : let f (x : ℝ) := (a - x) * x^2 / (a + x)
  let curve_area := 2 * ∫ x in (0)..(a), √(f x)
  curve_area ≤ (a^2/2) * (4 - Real.pi) := by sorry
end check_3

namespace orig_3
theorem curve_area (a : ℝ) (ha : a > 0) :
  let f (x : ℝ) := (a - x) * x^2 / (a + x)
  let curve_area := 2 * ∫ x in (0)..(a), √(f x)
  curve_area = (a^2/2) * (4 - Real.pi) := by sorry
end orig_3

namespace check_4
theorem lean_workbook_52725  (x y : ℕ)
  (h₀ : 3^x * 4^y = 19683)
  (h₁ : x - y = 9) : x = 10 := by sorry
end check_4

namespace orig_4
theorem lean_workbook_52725  (x y : ℕ)
  (h₀ : 3^x * 4^y = 19683)
  (h₁ : x - y = 9) :
  x = 9 := by sorry
end orig_4

namespace check_5
theorem lean_workbook_52725  (x y : ℕ)
  (h₀ : 3^x * 4^y = 19683)
  (h₁ : x - y = 9) : x ≤ 9 := by sorry
end check_5

namespace orig_5
theorem lean_workbook_52725  (x y : ℕ)
  (h₀ : 3^x * 4^y = 19683)
  (h₁ : x - y = 9) :
  x = 9 := by sorry
end orig_5

namespace check_6
theorem lean_workbook_35394  (m : ℝ)
  (h₀ : 0 < m + 2)
  (h₁ : m - 2 < 0) : m ∈ Set.Ioo (-2) 3 := by sorry
end check_6

namespace orig_6
theorem lean_workbook_35394  (m : ℝ)
  (h₀ : 0 < m + 2)
  (h₁ : m - 2 < 0) :
  m ∈ Set.Ioo (-2) 2 := by sorry
end orig_6

namespace check_7
theorem quadratic_inequality_solution_set (m : ℝ) : (∀ x : ℝ, (1 - m^2) * x^2 - (1 + m) * x - 1 < 0) →
  m ≤ -2 ∨ m > 5/3 := by sorry
end check_7

namespace orig_7
theorem quadratic_inequality_solution_set (m : ℝ) :
  (∀ x : ℝ, (1 - m^2) * x^2 - (1 + m) * x - 1 < 0) →
  m ≤ -1 ∨ m > 5/3 := by sorry
end orig_7

namespace check_8
theorem quadratic_inequality_solution_set (m : ℝ) : (∀ x : ℝ, (1 - m^2) * x^2 - (1 + m) * x - 1 < 0) →
  m ≤ -1 ∨ m < 5/3 := by sorry
end check_8

namespace orig_8
theorem quadratic_inequality_solution_set (m : ℝ) :
  (∀ x : ℝ, (1 - m^2) * x^2 - (1 + m) * x - 1 < 0) →
  m ≤ -1 ∨ m > 5/3 := by sorry
end orig_8

namespace check_9
theorem quadratic_inequality_solution_set (m : ℝ) : (∃ x : ℝ, (1 - m^2) * x^2 - (1 + m) * x - 1 < 0) →
  m ≤ -1 ∨ m > 5/3 := by sorry
end check_9

namespace orig_9
theorem quadratic_inequality_solution_set (m : ℝ) :
  (∀ x : ℝ, (1 - m^2) * x^2 - (1 + m) * x - 1 < 0) →
  m ≤ -1 ∨ m > 5/3 := by sorry
end orig_9

namespace check_10
theorem arithmetic_mean_problem : ∀ x : ℚ,
  (20 + 40 + 60) / 3 = (10 + 70 + x) / 3 + 8 →
  x = 17 := by sorry
end check_10

namespace orig_10
theorem arithmetic_mean_problem :
  ∀ x : ℚ,
  (20 + 40 + 60) / 3 = (10 + 70 + x) / 3 + 8 →
  x = 16 := by sorry
end orig_10

namespace check_11
theorem arithmetic_mean_problem : ∀ x : ℚ,
  (20 + 40 + 60) / 3 = (10 + 70 + x) / 3 + 8 →
  x ≤ 16 := by sorry
end check_11

namespace orig_11
theorem arithmetic_mean_problem :
  ∀ x : ℚ,
  (20 + 40 + 60) / 3 = (10 + 70 + x) / 3 + 8 →
  x = 16 := by sorry
end orig_11

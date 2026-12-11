import Mathlib
set_option maxHeartbeats 0

theorem a2_test_one (n : ℕ) : n + 0 = n := by sorry

theorem a2_test_two (a b c : ℝ) (h0 : 0 < a ∧ 0 < b ∧ 0 < c) (h1 : a + b > c) :
    a + b > c := by sorry

theorem a2_test_bigop (n : ℕ) : ∑ k in Finset.range (n + 1), k = n * (n + 1) / 2 := by sorry

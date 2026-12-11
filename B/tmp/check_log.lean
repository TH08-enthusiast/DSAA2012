import Mathlib
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

#check log
#check Real.log
#check Real.logb
#eval log 9 3
#eval (1 / 2 : ℕ)
#eval (1 / 2 : ℝ)
#eval Real.logb 9 3

example : log 9 3 = 1 / 2 := by decide

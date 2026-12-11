"""Unit tests for src/lean_perturb.py (run: python scripts/test_lean_perturb.py)."""

import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from lean_perturb import (  # noqa: E402
    available_types,
    brackets_balanced,
    make_perturbation,
    single_theorem_block,
    split_conclusion,
)


class ConclusionSplitTests(unittest.TestCase):
    def test_simple_signature(self):
        block = "theorem t (x : ℝ) : x + 1 = 2 := by sorry"
        head, conclusion = split_conclusion(block)
        self.assertEqual(head, "theorem t (x : ℝ) :")
        self.assertEqual(conclusion, "x + 1 = 2")

    def test_existential_colon_not_mistaken_for_separator(self):
        block = "theorem t : ∃ x : ℝ, x = 0 := by sorry"
        head, conclusion = split_conclusion(block)
        self.assertEqual(head, "theorem t :")
        self.assertEqual(conclusion, "∃ x : ℝ, x = 0")

    def test_let_in_conclusion(self):
        block = "theorem t : let a := 1; a = 1 := by sorry"
        head, conclusion = split_conclusion(block)
        self.assertEqual(head, "theorem t :")
        self.assertEqual(conclusion, "let a := 1; a = 1")

    def test_example_without_name(self):
        block = "example : 1 = 1 := by sorry"
        head, conclusion = split_conclusion(block)
        self.assertEqual(head, "example :")
        self.assertEqual(conclusion, "1 = 1")

    def test_multi_theorem_rejected(self):
        text = "theorem a : True := by sorry\ntheorem b : True := by sorry\n"
        self.assertIsNone(single_theorem_block(text))


class PerturbationTests(unittest.TestCase):
    def test_answer_shift(self):
        text = "theorem t (x : ℝ) : x + 1 = 2 := by sorry"
        result = make_perturbation(text, "answer_shift")
        self.assertIsNotNone(result)
        self.assertIn("x + 1 = 3", result["formal"])
        self.assertEqual(result["edit"], "2 -> 3")
        self.assertTrue(result["formal"].endswith(":= by sorry"))

    def test_equality_weaken(self):
        text = "theorem t (x : ℝ) : x + 1 = 2 := by sorry"
        result = make_perturbation(text, "equality_weaken")
        self.assertIsNotNone(result)
        self.assertIn("x + 1 ≤ 2", result["formal"])

    def test_relation_flip(self):
        text = "theorem t : ∀ x : ℝ, x^2 ≥ 0 := by sorry"
        result = make_perturbation(text, "relation_flip")
        self.assertIsNotNone(result)
        self.assertIn("x^2 ≤ 0", result["formal"])
        self.assertEqual(result["edit"], "≥ -> ≤")

    def test_quantifier_swap(self):
        text = "theorem t : ∀ x : ℝ, x^2 ≥ 0 := by sorry"
        result = make_perturbation(text, "quantifier_swap")
        self.assertIsNotNone(result)
        self.assertIn("∃ x : ℝ", result["formal"])

    def test_unique_existence_not_swapped(self):
        text = "theorem t : ∃! x : ℝ, x = 0 := by sorry"
        self.assertIsNone(make_perturbation(text, "quantifier_swap"))

    def test_no_relation_returns_none(self):
        text = "theorem t (x : ℝ) : x + 1 = 2 := by sorry"
        self.assertIsNone(make_perturbation(text, "relation_flip"))

    def test_no_number_returns_none(self):
        text = "theorem t : ∀ x : ℝ, x = x := by sorry"
        self.assertIsNone(make_perturbation(text, "answer_shift"))

    def test_number_inside_brackets_ignored(self):
        text = "theorem t : (1 + 2) = 4 := by sorry"
        result = make_perturbation(text, "equality_weaken")
        self.assertIn("(1 + 2) ≤ 4", result["formal"])

    def test_exponent_ignored_for_answer_shift(self):
        text = "theorem t (x : ℝ) : x^2 = 4 := by sorry"
        result = make_perturbation(text, "answer_shift")
        # 2 is an exponent (preceded by ^), so the asserted answer 4 is shifted
        self.assertIn("x^2 = 5", result["formal"])

    def test_support_def_is_preserved(self):
        text = (
            "def delta (a b : ℝ) : ℝ := a^2 - 2*b\n\n"
            "theorem t : delta 3 10 = 9 := by sorry\n"
        )
        result = make_perturbation(text, "answer_shift")
        self.assertIsNotNone(result)
        self.assertTrue(result["formal"].startswith("def delta"))
        self.assertIn("delta 3 10 = 10", result["formal"])

    def test_available_types(self):
        text = "theorem t : ∀ x : ℝ, x^2 ≥ 0 := by sorry"
        self.assertEqual(available_types(text),
                         ["answer_shift", "relation_flip", "quantifier_swap"])

    def test_brackets_balanced(self):
        self.assertTrue(brackets_balanced("theorem t : (1 + 2) = 3 := by sorry"))
        self.assertFalse(brackets_balanced("theorem t : (1 + 2 = 3 := by sorry"))


if __name__ == "__main__":
    unittest.main(verbosity=2)

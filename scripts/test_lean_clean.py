"""Unit tests for src/lean_clean.py (run: python scripts/test_lean_clean.py)."""

import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from lean_clean import (  # noqa: E402
    clean_formal_statement,
    find_declaration_kinds,
    strip_comments,
    strip_headers,
    strip_proofs,
)


class CommentTests(unittest.TestCase):
    def test_line_comment(self):
        text = "theorem a : 1 = 1 := by -- a comment\n  rfl"
        self.assertEqual(strip_comments(text), "theorem a : 1 = 1 := by \n  rfl")

    def test_nested_block_comment(self):
        text = "x /- outer /- inner -/ still outer -/ y"
        self.assertEqual(strip_comments(text), "x   y")

    def test_doc_comment(self):
        text = "/-- The informal statement: find x -/\ntheorem t : x = 1 := by sorry"
        self.assertNotIn("informal", strip_comments(text))
        self.assertIn("theorem t", strip_comments(text))

    def test_comment_markers_inside_string_survive(self):
        text = 'def s : String := "a--b/-c-/d"'
        self.assertEqual(strip_comments(text), text)

    def test_escaped_quote_in_string(self):
        text = 'def s : String := "a\\"--not a comment" -- comment'
        cleaned = strip_comments(text)
        self.assertIn('"a\\"--not a comment"', cleaned)
        self.assertNotIn("-- comment", cleaned)

    def test_multiline_block_comment_between_tokens(self):
        text = "a /- line1\nline2 -/ b"
        self.assertEqual(strip_comments(text), "a  \n b")

    def test_unclosed_block_comment_swallows_rest(self):
        text = "a /- never closed\nb"
        self.assertEqual(strip_comments(text).strip(), "a")

    def test_apostrophe_identifier_not_a_string(self):
        text = "theorem h' (x : ℕ) : x = x := by sorry"
        self.assertEqual(strip_comments(text), text)


class HeaderTests(unittest.TestCase):
    def test_headers_dropped_and_variable_kept(self):
        text = (
            "import Mathlib\nimport Aesop\n\n"
            "set_option maxHeartbeats 0\n\n"
            "open BigOperators Real\n\n"
            "variable (n : ℕ)\n\n"
            "theorem t (n : ℕ) : n = n := by sorry\n"
        )
        cleaned = strip_headers(text)
        self.assertNotIn("import", cleaned)
        self.assertNotIn("set_option", cleaned)
        self.assertNotIn("open ", cleaned)
        self.assertIn("variable (n : ℕ)", cleaned)
        self.assertIn("theorem t", cleaned)

    def test_identifier_starting_with_open_is_kept(self):
        text = "theorem open_interval_nonempty : True := by trivial"
        self.assertIn("open_interval_nonempty", strip_headers(text))


class ProofTests(unittest.TestCase):
    def test_simple_proof_replaced(self):
        text = "theorem t : 1 = 1 := by\n  rfl"
        self.assertEqual(strip_proofs(text), "theorem t : 1 = 1 := by sorry")

    def test_term_proof_replaced(self):
        text = "theorem t (a b : ℕ) : a + b = b + a := Nat.add_comm a b"
        self.assertEqual(strip_proofs(text), "theorem t (a b : ℕ) : a + b = b + a := by sorry")

    def test_multiple_theorems(self):
        text = "theorem a : 1 = 1 := by rfl\ntheorem b : 2 = 2 := by rfl\n"
        self.assertEqual(
            strip_proofs(text),
            "theorem a : 1 = 1 := by sorry\ntheorem b : 2 = 2 := by sorry\n",
        )

    def test_let_in_type_is_preserved(self):
        text = "theorem t : let a := 1; a = 1 := by simp"
        self.assertEqual(strip_proofs(text), "theorem t : let a := 1; a = 1 := by sorry")

    def test_nested_brackets_do_not_confuse_assignment(self):
        text = "theorem t : (fun x : ℕ => x) 1 = 1 := by rfl"
        self.assertEqual(strip_proofs(text), "theorem t : (fun x : ℕ => x) 1 = 1 := by sorry")

    def test_def_body_kept_but_theorem_proof_cut(self):
        text = (
            "def g (x : ℚ) : ℚ := x + 1\n\n"
            "theorem g_one : g 1 = 2 := by norm_num\n"
        )
        cleaned = strip_proofs(text)
        self.assertIn("def g (x : ℚ) : ℚ := x + 1", cleaned)
        self.assertIn("theorem g_one : g 1 = 2 := by sorry", cleaned)

    def test_statement_without_proof_unchanged(self):
        text = "theorem t : 1 = 1"
        self.assertEqual(strip_proofs(text), text)

    def test_proof_with_have_blocks_is_fully_removed(self):
        text = (
            "theorem t (speed time : ℝ) (h_speed : speed = 30) :\n"
            "    speed * time = 1140 := by\n"
            "  have h1 : speed * time = 30 * 38 := by\n"
            "    rw [h_speed, h_time]\n"
            "  have h2 : 30 * 38 = 1140 := by\n"
            "    norm_num\n"
            "  exact h2\n"
        )
        cleaned = strip_proofs(text)
        self.assertTrue(cleaned.rstrip().endswith(":= by sorry"))
        self.assertNotIn("have", cleaned)
        self.assertNotIn("norm_num", cleaned)

    def test_assignment_inside_string_ignored(self):
        text = 'def s : String := "a := b"\ntheorem t : True := by trivial\n'
        cleaned = strip_proofs(text)
        self.assertIn('"a := b"', cleaned)
        self.assertIn("theorem t : True := by sorry", cleaned)


class PipelineTests(unittest.TestCase):
    def test_full_pipeline(self):
        text = (
            "import Mathlib\nimport Aesop\n\n"
            "set_option maxHeartbeats 0\n\n"
            "open BigOperators Real Nat Topology Rat\n\n"
            "/-- Let O be the circumcenter. Prove the parallelogram lies inside. -/\n"
            "theorem lean_workbook_plus_35202 (a b c : ℝ)\n"
            "  (h₀ : 0 < a ∧ 0 < b ∧ 0 < c) :\n"
            "  a + b > c := by\n"
            "  sorry\n"
        )
        cleaned = clean_formal_statement(text)
        self.assertTrue(cleaned.startswith("theorem lean_workbook_plus_35202"))
        self.assertNotIn("circumcenter", cleaned)
        self.assertNotIn("import", cleaned)
        self.assertTrue(cleaned.endswith(":= by sorry"))
        self.assertIn("a + b > c", cleaned)

    def test_empty_input(self):
        self.assertEqual(clean_formal_statement(""), "")

    def test_declaration_kinds(self):
        text = "def f : ℕ := 1\ntheorem t : f = 1 := by rfl\n"
        self.assertEqual(find_declaration_kinds(text), ["def", "theorem"])


if __name__ == "__main__":
    unittest.main(verbosity=2)

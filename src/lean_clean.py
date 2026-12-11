"""Clean Lean 4 formal statements before encoding (Stage A2).

Why this exists
---------------
In the A1 audit 65/200 pairs echoed the informal problem inside Lean comments,
so encoding the raw `formal_statement` field hands the answer to the model.
Statements also start with imports/options and sometimes carry full proofs.

Frozen rules (`a2-clean-v1`)
----------------------------
1. Comments are removed: `--` line comments, `/- ... -/` block comments
   (nested), and doc comments `/-- ... -/`. String literals are skipped, so
   `"--"` inside a string survives. A comment is replaced by one space so
   adjacent tokens do not merge.
2. Header lines are dropped: `import`, `open`, `open_locale`, `set_option`,
   plus `namespace` / `section` / `end` scaffolding.
3. Support declarations are kept: `def`, `abbrev`, `instance`, `structure`,
   `variable`, ... -- without them the theorem can lose its meaning.
4. Every `theorem` / `lemma` / `example` proof is replaced by `:= by sorry`.
   The proof is the tail after the last top-level `:=`; declarations without
   an assignment are left untouched.
5. Whitespace is normalised: trailing spaces stripped, blank-line runs
   collapsed to one.

Known limitations (documented, irrelevant for this dataset so far):
  * Lean raw strings (`r#"..."#`) and string interpolation `s!"..."` are not
    parsed specially; a comment marker inside an interpolated expression would
    be treated as string content.
  * A `let ... := by ...` proof *inside* the statement type would be mistaken
    for the theorem proof (not observed in Goedel-Pset-v1; `scripts/a2_clean.py`
    flags leftover tactic keywords for review).
"""

import re

CLEANING_VERSION = "a2-clean-v1"

__all__ = [
    "CLEANING_VERSION",
    "strip_comments",
    "strip_headers",
    "strip_proofs",
    "clean_formal_statement",
    "find_declaration_kinds",
    "split_declarations",
]

DECL_KEYWORDS = (
    "theorem", "lemma", "example",
    "def", "abbrev", "instance", "structure", "inductive", "class",
    "axiom", "opaque", "variable", "universe",
)
PROOF_KINDS = {"theorem", "lemma", "example"}

_DECL_RE = re.compile(
    r"^\s*(?:@\[[^\n]*\]\s*)*"
    r"(?:(?:private|protected|noncomputable|partial|unsafe|scoped)\s+)*"
    r"(" + "|".join(DECL_KEYWORDS) + r")\b"
)
_HEADER_WORDS = {"import", "open", "open_locale", "set_option",
                 "namespace", "section", "end"}


def strip_comments(text):
    """Remove Lean comments, respecting nesting and string literals."""
    out = []
    i = 0
    size = len(text)
    block_depth = 0
    in_line_comment = False
    in_string = False

    while i < size:
        char = text[i]

        if in_line_comment:
            if char == "\n":
                in_line_comment = False
                out.append("\n")
            i += 1
            continue

        if block_depth:
            if text.startswith("/-", i):
                block_depth += 1
                i += 2
            elif text.startswith("-/", i):
                block_depth -= 1
                i += 2
            else:
                if char == "\n":
                    out.append("\n")
                i += 1
            continue

        if in_string:
            out.append(char)
            if char == "\\" and i + 1 < size:
                out.append(text[i + 1])
                i += 2
                continue
            if char == '"':
                in_string = False
            i += 1
            continue

        if text.startswith("/-", i):
            block_depth = 1
            out.append(" ")
            i += 2
            continue
        if text.startswith("--", i):
            in_line_comment = True
            i += 2
            continue
        if char == '"':
            in_string = True
            out.append(char)
            i += 1
            continue

        out.append(char)
        i += 1

    return "".join(out)


def strip_headers(text):
    """Drop import/open/option lines and namespace scaffolding."""
    kept = []
    for line in text.splitlines():
        stripped = line.strip()
        if stripped and stripped.split()[0] in _HEADER_WORDS:
            continue
        kept.append(line)
    return "\n".join(kept)


def _assign_positions(block):
    """Indices of `:=` outside brackets and strings."""
    depth = 0
    positions = []
    in_string = False
    i = 0
    size = len(block)
    while i < size:
        char = block[i]
        if in_string:
            if char == "\\":
                i += 2
                continue
            if char == '"':
                in_string = False
            i += 1
            continue
        if char == '"':
            in_string = True
        elif char in "([{":
            depth += 1
        elif char in ")]}":
            depth = max(0, depth - 1)
        elif char == ":" and i + 1 < size and block[i + 1] == "=" and depth == 0:
            positions.append(i)
            i += 1
        i += 1
    return positions


_PROOF_START_RE = re.compile(r"\s*by(?:\s|$)")


def _proof_start(block):
    """Index of the `:=` that opens the proof, or -1.

    Preference order:
      1. the first top-level `:=` immediately followed by `by` -- the normal
         `:= by <tactics>` proof. This is important because proof bodies also
         contain top-level `:=` (e.g. `have h1 : ... := by`), and taking the
         last one would keep most of the proof;
      2. otherwise the last top-level `:=` -- a term-style proof such as
         `:= Nat.add_comm a b`.
    A `let x := 1` inside the statement type is skipped by rule 1 because its
    assignment is not followed by `by`.
    """
    positions = _assign_positions(block)
    for position in positions:
        if _PROOF_START_RE.match(block[position + 2:]):
            return position
    return positions[-1] if positions else -1


def _split_declarations(text):
    """Split text into (declaration kind, block) pairs at line-start keywords."""
    blocks = []
    current = []
    current_kind = None
    for line in text.splitlines(keepends=True):
        match = _DECL_RE.match(line)
        if match:
            if current:
                blocks.append((current_kind, "".join(current)))
            current = [line]
            current_kind = match.group(1)
        else:
            current.append(line)
    if current:
        blocks.append((current_kind, "".join(current)))
    return blocks


def strip_proofs(text):
    """Replace theorem/lemma/example proofs with `:= by sorry`."""
    out = []
    for kind, block in _split_declarations(text):
        if kind in PROOF_KINDS:
            cut = _proof_start(block)
            if cut != -1:
                suffix = "\n" if block.endswith("\n") else ""
                block = block[:cut].rstrip() + " := by sorry" + suffix
        out.append(block)
    return "".join(out)


def _normalize_whitespace(text):
    lines = [line.rstrip() for line in text.splitlines()]
    kept = []
    blank_run = 0
    for line in lines:
        if line:
            blank_run = 0
            kept.append(line)
        else:
            blank_run += 1
            if blank_run == 1:
                kept.append("")
    return "\n".join(kept).strip()


def find_declaration_kinds(text):
    """Sorted declaration keywords present at line starts (QA aid)."""
    kinds = set()
    for line in text.splitlines():
        match = _DECL_RE.match(line)
        if match:
            kinds.add(match.group(1))
    return sorted(kinds)


def split_declarations(text):
    """Split text into (declaration kind, block) pairs at line-start keywords."""
    return _split_declarations(text)


def clean_formal_statement(text):
    """Apply the full a2-clean-v1 pipeline to one formal statement."""
    if not text:
        return ""
    text = strip_comments(text)
    text = strip_headers(text)
    text = strip_proofs(text)
    return _normalize_whitespace(text)

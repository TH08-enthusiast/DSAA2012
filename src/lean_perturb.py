"""Controlled semantic perturbations of cleaned Lean statements (Stage B).

A controlled negative is built from one aligned pair by changing exactly one
mathematical feature of the Lean assertion, so the informal problem stays the
same but the formal statement no longer expresses it. Four candidate families:

    answer_shift      change the asserted numeric answer (1140 -> 1141)
    relation_flip     flip an inequality direction (<= -> >=)
    equality_weaken   replace the asserted equality by one-sided <=
    quantifier_swap   swap forall / exists

Guarantees enforced here:
  * exactly one edit;
  * the edit sits in the theorem's *conclusion* (not in a hypothesis binder),
    so the change is visible in what the statement asserts;
  * brackets stay balanced and the text still ends with `:= by sorry`;
  * a human-readable `why_not_equivalent` records the change.

The guarantee is syntactic: the edited operator/number is part of the asserted
proposition and is changed to a different value/direction, so the modified
statement is not the informal's claim. It does not attempt a Lean proof of
inequivalence (no toolchain on this machine); Stage B records the edit so each
item can be spot-checked.

Run tests: python scripts/test_lean_perturb.py
"""

import re

from lean_clean import PROOF_KINDS, split_declarations

__all__ = [
    "PERTURBATION_TYPES",
    "theorem_blocks",
    "single_theorem_block",
    "split_conclusion",
    "make_perturbation",
    "available_types",
    "brackets_balanced",
]

PERTURBATION_TYPES = ("answer_shift", "relation_flip", "equality_weaken", "quantifier_swap")

NUM_RE = re.compile(r"(?<![\w.^])\d+(?:\.\d+)?(?![\w.])")
REL_RE = re.compile(r"≤|≥|<|>")
EQ_RE = re.compile(r"(?<![<>=≤≥:])=(?![=>])")
FLIP = {"≤": "≥", "≥": "≤", "<": ">", ">": "<"}


def theorem_blocks(text):
    """[(kind, block)] for theorem/lemma/example declarations."""
    return [(kind, block) for kind, block in split_declarations(text)
            if kind in PROOF_KINDS]


def single_theorem_block(text):
    """The only theorem block, or None when the row has 0 or >1 theorems."""
    blocks = theorem_blocks(text)
    return blocks[0][1] if len(blocks) == 1 else None


def _depth_map(text):
    """Bracket depth at each character (before consuming that character)."""
    depths = []
    depth = 0
    for char in text:
        if char in "([{":
            depths.append(depth)
            depth += 1
        elif char in ")]}":
            depth = max(0, depth - 1)
            depths.append(depth)
        else:
            depths.append(depth)
    return depths


def split_conclusion(block):
    """Split a theorem block into (head through the binder colon, conclusion).

    The separator is the first `:` at bracket depth 0 that is not part of `:=`.
    It precedes the conclusion, so a later `∃ x : ℝ` or `let a := ...` cannot
    be mistaken for it.
    """
    depths = _depth_map(block)
    separator = -1
    for index, char in enumerate(block):
        if char == ":" and depths[index] == 0:
            if index + 1 < len(block) and block[index + 1] == "=":
                continue
            separator = index
            break
    if separator == -1:
        return None
    proof_start = block.rfind(":= by sorry")
    if proof_start == -1 or proof_start <= separator:
        return None
    head = block[:separator + 1]
    conclusion = block[separator + 1:proof_start].strip()
    if not conclusion:
        return None
    return head.rstrip(), conclusion


def brackets_balanced(text):
    pairs = {")": "(", "]": "[", "}": "{"}
    stack = []
    for char in text:
        if char in "([{":
            stack.append(char)
        elif char in ")]}":
            if not stack or stack.pop() != pairs[char]:
                return False
    return not stack


def _pick_after_last(text, pattern):
    """Last match that is not inside brackets (conclusion-level)."""
    depths = _depth_map(text)
    best = None
    for match in pattern.finditer(text):
        if depths[match.start()] == 0:
            best = match
    return best


def _last_index(text, needle):
    return text.rfind(needle)


def _describe_number(text, match):
    old = match.group(0)
    try:
        value = float(old)
    except ValueError:
        return None
    if old.isdigit():
        new = str(int(value) + 1)
    else:
        decimals = len(old.split(".")[1])
        new = f"{value + 1:.{decimals}f}"
    if new == old:
        return None
    return old, new


def make_perturbation(clean_text, kind):
    """Return a perturbation dict, or None if this statement does not support it.

    Dict fields: formal, conclusion_old, conclusion_new, edit, why_not_equivalent.
    """
    block = single_theorem_block(clean_text)
    if block is None:
        return None
    split = split_conclusion(block)
    if split is None:
        return None
    head, conclusion = split

    edit = None
    why = None
    new_conclusion = None

    if kind == "answer_shift":
        # Prefer a numeral in the asserted answer: after the last top-level `=`.
        depth = _depth_map(conclusion)
        last_eq = -1
        for index, char in enumerate(conclusion):
            if char == "=" and depth[index] == 0:
                last_eq = index
        candidates = [m for m in NUM_RE.finditer(conclusion)
                      if depth[m.start()] == 0 and m.start() > last_eq]
        if not candidates:
            candidates = [m for m in NUM_RE.finditer(conclusion) if depth[m.start()] == 0]
        if not candidates:
            return None
        # First numeral after the asserted equality is usually the answer or
        # the leading coefficient of the answer expression.
        match = candidates[0]
        described = _describe_number(conclusion, match)
        if described is None:
            return None
        old, new = described
        new_conclusion = conclusion[:match.start()] + new + conclusion[match.end():]
        edit = f"{old} -> {new}"
        why = (f"结论中断言的数值 {old} 改为 {new}；题面答案仍是原值，"
               f"修改后的命题不再回答原问题")

    elif kind == "relation_flip":
        match = _pick_after_last(conclusion, REL_RE)
        if match is None:
            return None
        old = match.group(0)
        new = FLIP[old]
        new_conclusion = conclusion[:match.start()] + new + conclusion[match.end():]
        edit = f"{old} -> {new}"
        why = (f"结论中的关系 {old} 翻转为 {new}；断言方向改变，"
               f"与原题的要求不同（若原题为等式则此类型不适用）")

    elif kind == "equality_weaken":
        match = _pick_after_last(conclusion, EQ_RE)
        if match is None:
            return None
        new_conclusion = conclusion[:match.start()] + "≤" + conclusion[match.end():]
        edit = "= -> ≤"
        why = ("把结论中的等式弱化为单侧不等式，只给出必要条件，"
               "不再断言题目要求的精确值")

    elif kind == "quantifier_swap":
        for old, new in (("∀", "∃"), ("∃", "∀")):
            position = conclusion.find(old)
            if position != -1:
                if old == "∃" and conclusion[position + 1:position + 2] == "!":
                    continue
                new_conclusion = conclusion[:position] + new + conclusion[position + 1:]
                edit = f"{old} -> {new}"
                why = (f"结论中的量词 {old} 改为 {new}；"
                       f"断言的对象/范围改变，不再等价于原题")
                break
        if new_conclusion is None:
            return None
    else:
        raise ValueError(f"unknown perturbation type {kind}")

    formal = f"{head} {new_conclusion} := by sorry"
    # Keep any support declarations (def/abbrev/variable) that precede the
    # theorem: a perturbation must change exactly one feature of the same
    # statement, not drop its context.
    if clean_text.endswith(block):
        outside = clean_text[:-len(block)]
    else:
        position = clean_text.rfind(block)
        if position == -1:
            return None
        outside = clean_text[:position]
    if outside:
        formal = outside + formal
    if not brackets_balanced(formal):
        return None
    if formal == clean_text:
        return None
    return {
        "type": kind,
        "formal": formal,
        "conclusion_old": conclusion,
        "conclusion_new": new_conclusion,
        "edit": edit,
        "why_not_equivalent": why,
    }


def available_types(clean_text):
    """Types that can be generated for this statement."""
    return [kind for kind in PERTURBATION_TYPES
            if make_perturbation(clean_text, kind) is not None]

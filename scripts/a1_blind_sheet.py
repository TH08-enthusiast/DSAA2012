"""Render a fill-in-the-blank Markdown worksheet from the blind re-check CSV.

Reads  A/review/blind_20.csv   (drawn by scripts/a1_blind.py)
Writes A/review/blind_20_worksheet.md

Keeps the same 20 rows in the same order; strips the identical Lean boilerplate
header so the statements are easier to read. You fill the `判定` line of each
item with aligned or not_aligned, then the agreement is computed against
A/data/labels_200.csv.
"""

import csv
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REVIEW = ROOT / "A" / "review"
SOURCE = REVIEW / "blind_20.csv"
TARGET = REVIEW / "blind_20_worksheet.md"

HEADER_LINE_RE = re.compile(r"^\s*(?:import|set_option|open|open_locale|variable)\b.*$")

PREAMBLE = """# 盲复核工作表（20 条）

说明：

- 逐条判断「Lean 命题是否忠实于自然语言题意」，只填 `aligned` 或 `not_aligned`。
- 判断标准见 `A/A1_codebook.md`。答案对但形式化空转（结论已在前提里、只验算常数）算 **not_aligned**；只做了部分小问也算 **not_aligned**。
- 不要打开 `A/data/labels_200.csv`，那里面是待比较的判定。
- 填完保存，告诉我一声即可。

填写方式：把每条末尾 `判定：` 后面补上结论，例如 `判定： not_aligned`。
"""


def strip_header(text):
    return "\n".join(line for line in text.splitlines() if not HEADER_LINE_RE.match(line)).strip()


def fence(text, lang="text"):
    return f"```{lang}\n{text.rstrip()}\n```"


def main():
    if not SOURCE.exists():
        print(f"ABORT: {SOURCE.relative_to(ROOT)} not found; run scripts/a1_blind.py first.")
        return 1

    sys.stdout.reconfigure(encoding="utf-8")
    with open(SOURCE, encoding="utf-8-sig", newline="") as handle:
        rows = list(csv.DictReader(handle))

    parts = [PREAMBLE, "---", ""]
    for row in rows:
        parts.append(f"## {row['blind_index']}. {row['problem_id']}")
        parts.append("")
        parts.append("**自然语言**")
        parts.append("")
        parts.append(fence(row["informal_statement"]))
        parts.append("")
        parts.append("**Lean**")
        parts.append("")
        parts.append(fence(strip_header(row["formal_statement"]), "lean"))
        parts.append("")
        parts.append("判定：")
        parts.append("")
        parts.append("理由（可选，标 not_aligned 时建议写一句）：")
        parts.append("")
        parts.append("---")
        parts.append("")

    TARGET.write_text("\n".join(parts), encoding="utf-8")
    print(f"wrote {TARGET.relative_to(ROOT)}  ({len(rows)} items)")
    print("fill each '判定：' line with aligned or not_aligned")
    return 0


if __name__ == "__main__":
    sys.exit(main())

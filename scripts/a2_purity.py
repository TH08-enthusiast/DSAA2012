"""Draw the 50-row purity-acceptance sample and write a review sheet.

Stage A2 step 4: verify that the cleaned Strategy-C pool really has the ~50%
aligned rate that A1's subgroup estimate predicted (52%, n=13-ish per bucket).
If the pool is grossly worse, Strategy C must be revised before Stage B.

Reads   A/data/pool_clean.json
Writes  A/review/purity_50.md    human-review sheet (blank verdicts)
        A/review/purity_50.csv   same rows, machine-readable

Judgements go to A/annotations/purity_50_verdicts.json and are scored by
scripts/a2_purity_build.py.

Run: python scripts/a2_purity.py [--force]
"""

import csv
import json
import random
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from lean_clean import CLEANING_VERSION  # noqa: E402

POOL = ROOT / "A" / "data" / "pool_clean.json"
SHEET = ROOT / "A" / "review" / "purity_50.md"
SHEET_CSV = ROOT / "A" / "review" / "purity_50.csv"

SAMPLE_SIZE = 50
SEED = 20261129
FIELDS = ["index", "problem_id", "informal_statement",
          "formal_statement_clean", "formal_statement_raw",
          "informal_chars", "formal_chars_clean", "formal_chars_raw"]


def main():
    force = "--force" in sys.argv[1:]
    if SHEET.exists() and not force:
        print(f"ERROR: {SHEET} exists (it may hold manual verdicts); "
              f"pass --force to regenerate", file=sys.stderr)
        return 1

    with open(POOL, encoding="utf-8") as handle:
        rows = json.load(handle)["rows"]

    rng = random.Random(SEED)
    picked = rng.sample(rows, min(SAMPLE_SIZE, len(rows)))
    picked.sort(key=lambda row: row["problem_id"])

    with open(SHEET_CSV, "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=FIELDS, extrasaction="ignore")
        writer.writeheader()
        for index, row in enumerate(picked, start=1):
            record = {key: row[key] for key in FIELDS if key in row}
            record["index"] = index
            writer.writerow(record)

    lines = [
        f"# A2 纯度验收样本（n={len(picked)}，seed={SEED}）",
        "",
        f"清洗规则 `{CLEANING_VERSION}`；判定依据 `A/A1_codebook.md`。",
        "每行只需填 `verdict`（aligned / weak / partial / misaligned / malformed），",
        "错误项补 `error_type` 与一句 `evidence`。",
        "",
        "---",
        "",
    ]
    for index, row in enumerate(picked, start=1):
        lines += [
            f"## {index:02d} · `{row['problem_id']}`",
            "",
            f"informal {row['informal_chars']} chars · cleaned Lean "
            f"{row['formal_chars_clean']} chars (raw {row['formal_chars_raw']})",
            "",
            "**Informal**",
            "",
            "```text",
            row["informal_statement"],
            "```",
            "",
            "**Lean（cleaned）**",
            "",
            "```lean",
            row["formal_statement_clean"],
            "```",
            "",
            "verdict: ",
            "",
            "---",
            "",
        ]
    SHEET.write_text("\n".join(lines), encoding="utf-8")

    print(f"drew {len(picked)} rows (seed={SEED})")
    print(f"wrote {SHEET.relative_to(ROOT)}, {SHEET_CSV.relative_to(ROOT)}")
    print("ids: " + ", ".join(row["problem_id"] for row in picked))
    return 0


if __name__ == "__main__":
    sys.exit(main())

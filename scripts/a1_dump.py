"""Dump review_log rows as readable text in fixed-size chunks (A1 review aid).

Strips the identical Lean boilerplate header (import/set_option/open lines) to
reduce reading volume. Statements and comments are otherwise left untouched.

Run from the project root:
    python scripts/a1_dump.py --start 0 --end 50
    python scripts/a1_dump.py --start 0 --end 50 --csv A/data/review_log.csv
"""

import argparse
import csv
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_LOG = ROOT / "A" / "data" / "review_log.csv"

HEADER_LINE_RE = re.compile(r"^\s*(?:import|set_option|open|open_locale|variable)\b.*$")


def strip_header(text):
    return "\n".join(line for line in text.splitlines() if not HEADER_LINE_RE.match(line)).strip()


def main():
    parser = argparse.ArgumentParser(description="Print sampled pairs for manual review")
    parser.add_argument("--start", type=int, default=0)
    parser.add_argument("--end", type=int, default=50)
    parser.add_argument("--csv", default=str(DEFAULT_LOG),
                        help="Review log to read (default: A/data/review_log.csv)")
    args = parser.parse_args()

    sys.stdout.reconfigure(encoding="utf-8")
    with open(args.csv, encoding="utf-8-sig", newline="") as handle:
        rows = list(csv.DictReader(handle))

    for index in range(args.start, min(args.end, len(rows))):
        row = rows[index]
        informal = row["informal_statement"].strip()
        formal = strip_header(row["formal_statement"])
        print(f"### [{index + 1}] {row['problem_id']}")
        print(f"INFORMAL: {informal}")
        print("FORMAL:")
        print(formal)
        print()


if __name__ == "__main__":
    main()

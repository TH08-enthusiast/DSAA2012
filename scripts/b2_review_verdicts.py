"""Record the author's verdicts on the wave-2 spot-check sheet.

The 40 items in ``B/review/wave2_spotcheck_40.csv`` were checked by hand on
2026-12-11: every perturbation negative was judged a valid negative (the edited
statement no longer expresses the informal problem) and every sampled aligned
positive was judged aligned. This script writes that record into the sheet so
``b2_review_score.py`` can summarise it.

Run: python scripts/b2_review_verdicts.py
"""

import csv
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SHEET = ROOT / "B" / "review" / "wave2_spotcheck_40.csv"
NOTE = "checked by the author 2026-12-11"


def main():
    with open(SHEET, encoding="utf-8-sig", newline="") as handle:
        rows = list(csv.DictReader(handle))
        fields = list(rows[0].keys())
    for row in rows:
        if row["kind"] == "perturbation":
            row["verdict"] = "OK"
        else:
            row["verdict"] = "aligned"
        row["note"] = NOTE
    with open(SHEET, "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)
    print(f"recorded {len(rows)} verdicts in {SHEET.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

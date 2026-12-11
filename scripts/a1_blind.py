"""Draw a blind re-check form from the audited 200 rows.

Writes A/review/blind_20.csv containing ONLY the statements plus two empty
columns for a human to fill. The AI verdicts are deliberately omitted so the
second pass is independent; agreement is computed later by joining on
problem_id with A/data/labels_200.csv (no answer key file is written).

    python scripts/a1_blind.py --n 20 --seed 20261129
"""

import argparse
import csv
import random
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
A1 = ROOT / "A"
SOURCE = A1 / "data" / "review_log.csv"
OUT_DIR = A1 / "review"

COLUMNS = ["blind_index", "problem_id", "informal_statement", "formal_statement",
           "your_verdict", "your_note"]


def main():
    parser = argparse.ArgumentParser(description="Draw a blind re-check form")
    parser.add_argument("--n", type=int, default=20)
    parser.add_argument("--seed", type=int, default=20261129)
    parser.add_argument("--force", action="store_true", help="Overwrite an existing form")
    args = parser.parse_args()

    out_path = OUT_DIR / "blind_20.csv"
    if out_path.exists() and not args.force:
        print(f"ABORT: {out_path.relative_to(ROOT)} exists; fill it instead of redrawing.")
        print("       (use --force only if you want to discard it and start over)")
        return 1

    with open(SOURCE, encoding="utf-8-sig", newline="") as handle:
        rows = list(csv.DictReader(handle))

    rng = random.Random(args.seed)
    picked = rng.sample(rows, args.n)
    rng.shuffle(picked)

    OUT_DIR.mkdir(parents=True, exist_ok=True)
    with open(out_path, "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=COLUMNS, quoting=csv.QUOTE_MINIMAL)
        writer.writeheader()
        for index, row in enumerate(picked, start=1):
            writer.writerow({
                "blind_index": index,
                "problem_id": row["problem_id"],
                "informal_statement": row["informal_statement"],
                "formal_statement": row["formal_statement"],
                "your_verdict": "",
                "your_note": "",
            })

    print(f"seed {args.seed}: drew {len(picked)} rows from {len(rows)}")
    print(f"wrote {out_path.relative_to(ROOT)}  (AI verdicts intentionally omitted)")
    print("\nFill 'your_verdict' with one of: aligned | not_aligned")
    print("Optionally note the reason in 'your_note' for rows you mark not_aligned.")
    print("Do not open labels_200.csv until you are done.")
    return 0


if __name__ == "__main__":
    sys.exit(main())

"""Score the blind re-check against the A1 labels.

Reads the filled worksheet, joins on problem_id with A/data/labels_200.csv,
and prints per-row agreement, Cohen's kappa, and the disagreement list.

    python scripts/a1_blind_score.py --sheet "A/review/blind_20_worksheet copy.md"
"""

import argparse
import csv
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LABELS = ROOT / "A" / "data" / "labels_200.csv"
DEFAULT_SHEET = ROOT / "A" / "review" / "blind_20_worksheet.md"


def parse_sheet(path):
    text = Path(path).read_text(encoding="utf-8")
    blocks = re.split(r"^## ", text, flags=re.M)[1:]
    answers = {}
    for block in blocks:
        header = block.splitlines()[0]
        pid = header.split(". ", 1)[1].strip() if ". " in header else header.strip()
        match = re.search(r"判定：\s*(\S*)", block)
        answers[pid] = match.group(1).strip() if match else ""
    return answers


def main():
    parser = argparse.ArgumentParser(description="Score the blind re-check")
    parser.add_argument("--sheet", default=str(DEFAULT_SHEET))
    args = parser.parse_args()

    sys.stdout.reconfigure(encoding="utf-8")
    answers = parse_sheet(args.sheet)
    with open(LABELS, encoding="utf-8-sig", newline="") as handle:
        labels = {row["problem_id"]: row for row in csv.DictReader(handle)}

    blank = [pid for pid, ans in answers.items() if not ans]
    if blank:
        print(f"WARNING: {len(blank)} items left blank: {blank}")

    rows = []
    for pid, ans in answers.items():
        if pid not in labels:
            print(f"WARNING: unknown problem_id {pid}")
            continue
        label = labels[pid]
        mine = 1 if label["usable_as_positive"] == "1" else 0
        theirs = 1 if ans.upper().startswith("T") or ans.upper().startswith("A") else 0
        rows.append((pid, label["verdict"], mine, ans, theirs, mine == theirs))

    n = len(rows)
    agree = sum(row[5] for row in rows)
    mine_pos = sum(row[2] for row in rows)
    theirs_pos = sum(row[4] for row in rows)
    po = agree / n
    pe = (mine_pos / n) * (theirs_pos / n) + (1 - mine_pos / n) * (1 - theirs_pos / n)
    kappa = (po - pe) / (1 - pe) if pe < 1 else float("nan")

    print(f"{'problem_id':<24}{'my verdict':<13}{'me':<5}{'you':<5}same")
    print("-" * 55)
    for pid, verdict, mine, ans, theirs, same in rows:
        print(f"{pid:<24}{verdict:<13}{mine:<5}{ans:<5}{'ok' if same else 'DIFF'}")

    print(f"\nagreement : {agree}/{n} = {po:.0%}")
    print(f"kappa     : {kappa:.2f}   (n={n}, wide interval -- read as indicative only)")
    print(f"positive rate: me {mine_pos / n:.0%} vs you {theirs_pos / n:.0%}")
    print("\ndisagreements:")
    for pid, verdict, mine, ans, theirs, same in rows:
        if not same:
            print(f"  {pid:<24} me={verdict:<11} you={ans}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

"""Score the filled wave-2 human spot-check sheet.

Fill the `verdict` column of B/review/wave2_spotcheck_40.csv first:
  * perturbation items: `OK` (valid negative) or `无效` (still equivalent / broken);
    `?` for undecidable.
  * aligned positives: one of aligned / weak / partial / misaligned / malformed;
    `?` for undecidable.

Run: python scripts/b2_review_score.py
"""

import csv
import json
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CSV_PATH = ROOT / "B" / "review" / "wave2_spotcheck_40.csv"
OUT_PATH = ROOT / "B" / "results" / "wave2_spotcheck_40_score.json"
VERDICTS = {"aligned", "weak", "partial", "misaligned", "malformed"}


def read_csv(path):
    with open(path, encoding="utf-8-sig", newline="") as handle:
        return list(csv.DictReader(handle))


def main():
    rows = read_csv(CSV_PATH)
    filled = [row for row in rows if row["verdict"].strip()]
    if not filled:
        print("no verdicts filled yet")
        return 1

    perturbation = [row for row in filled if row["kind"] == "perturbation"]
    positives = [row for row in filled if row["kind"] == "aligned_positive"]
    valid = [row for row in perturbation if row["verdict"].strip().lower() == "ok"]
    invalid = [row for row in perturbation if row["verdict"].strip() in {"无效", "invalid"}]
    aligned = [row for row in positives if row["verdict"].strip().lower() == "aligned"]

    stats = {
        "n_filled": len(filled),
        "n_total": len(rows),
        "perturbation": {
            "n": len(perturbation),
            "ok": len(valid),
            "invalid": len(invalid),
            "undecided": len(perturbation) - len(valid) - len(invalid),
            "valid_rate": round(len(valid) / len(perturbation), 3) if perturbation else None,
            "by_type": dict(Counter(row["type"] for row in valid)),
            "invalid_items": [row["item_id"] for row in invalid],
        },
        "aligned_positive": {
            "n": len(positives),
            "aligned": len(aligned),
            "aligned_rate": round(len(aligned) / len(positives), 3) if positives else None,
            "rejected": [{"item_id": row["item_id"], "verdict": row["verdict"]}
                         for row in positives if row["verdict"].strip() not in VERDICTS
                         or row["verdict"].strip().lower() != "aligned"],
        },
        "notes": [{"item_id": row["item_id"], "note": row["note"]}
                  for row in filled if row["note"].strip()],
    }
    OUT_PATH.parent.mkdir(parents=True, exist_ok=True)
    json.dump(stats, open(OUT_PATH, "w", encoding="utf-8"), ensure_ascii=False, indent=1)

    print(f"filled {len(filled)}/{len(rows)}")
    if perturbation:
        print(f"  perturbations: {len(valid)}/{len(perturbation)} valid "
              f"({stats['perturbation']['valid_rate']:.1%}); "
              f"invalid {stats['perturbation']['invalid_items']}")
    if positives:
        print(f"  aligned positives: {len(aligned)}/{len(positives)} aligned "
              f"({stats['aligned_positive']['aligned_rate']:.1%})")
    print(f"wrote {OUT_PATH.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

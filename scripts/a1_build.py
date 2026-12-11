"""Build Stage-A1 labels and result tables from the raw per-chunk annotations.

Reads   A/data/review_log.csv          (sampled statements + heuristic flags)
        A/annotations/verdicts_*.json  (judgements)
Writes  A/data/labels_200.csv          (canonical annotation table)
        A/data/review_log.csv          (synced: verdict/error_type/evidence filled)
        A/data/blacklist_ids.txt       (ids that must be excluded when resampling)
        A/results/ai_review_200.csv    (labels + statements, for reading)
        A/results/ai_errors_200.csv    (strict-error subset)

Definitions (see A/A1_codebook.md)
  aligned    faithful to the informal problem
  weak       answer correct but the formalisation is vacuous/circular/instance-only
  partial    only part of the sub-questions/claims formalised
  misaligned wrong, unrelated, or contradictory proposition
  malformed  does not elaborate (free variables, undeclared binders)
  unsure     cannot be decided from the available text

criterion
  strict  = partial | misaligned | malformed
  lenient = misaligned | malformed
"""

import csv
import glob
import json
import math
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
A1 = ROOT / "A"
DATA = A1 / "data"
RESULTS = A1 / "results"
ANNOTATIONS = A1 / "annotations"

VERDICTS = ["aligned", "weak", "partial", "misaligned", "malformed", "unsure"]
# Frozen decision (2026-11-29): weak counts as an error (answer-only / vacuous
# formalisations are not usable positives), partial counts as an error (a
# formally covered subset is not the problem as asked), and 'unsure' is not
# allowed -- every row must receive a verdict.
STRICT_ERRORS = {"weak", "partial", "misaligned", "malformed"}
LENIENT_ERRORS = {"misaligned", "malformed"}
POSITIVE_VERDICTS = {"aligned"}

REVIEWER = "AI draft (deepseek) + human confirmation of all errors"
REVIEW_DATE = "2026-11-29"
SAMPLE = "Goedel-Pset-v1 / seed=42 / n=200 / streaming shuffle buffer=10000"

LABEL_COLUMNS = [
    "index", "problem_id", "verdict", "error_type",
    "is_error_strict", "is_error_lenient", "usable_as_positive",
    "human_confirmed", "reviewer", "review_date", "evidence",
]
RESULT_COLUMNS = [
    "index", "problem_id", "ai_verdict", "ai_error_type", "ai_evidence",
    "is_error_strict", "is_error_lenient", "usable_as_positive", "human_confirmed",
    "auto_flags", "informal_chars", "formal_body_chars",
    "informal_statement", "formal_statement",
]


def wilson(k, n, z=1.96):
    if n == 0:
        return (0.0, 0.0)
    p = k / n
    denom = 1 + z * z / n
    centre = (p + z * z / (2 * n)) / denom
    half = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / denom
    return (max(0.0, centre - half), min(1.0, centre + half))


def load_judgements():
    out = {}
    for path in sorted(glob.glob(str(ANNOTATIONS / "verdicts_*.json"))):
        with open(path, encoding="utf-8") as handle:
            for rec in json.load(handle):
                out[rec["problem_id"]] = rec
    return out


OUTPUT_FILES = [
    DATA / "labels_200.csv",
    DATA / "review_log.csv",
    DATA / "blacklist_ids.txt",
    RESULTS / "ai_review_200.csv",
    RESULTS / "ai_errors_200.csv",
]


def locked_outputs():
    """Probe each output for a writable handle (Windows: files open in an editor lock)."""
    locked = []
    for path in OUTPUT_FILES:
        try:
            with open(path, "a", encoding="utf-8"):
                pass
        except OSError:
            locked.append(path)
    return locked


def main():
    sys.stdout.reconfigure(encoding="utf-8")

    for directory in (DATA, RESULTS, ANNOTATIONS):
        if not directory.is_dir():
            print(f"ABORT: missing directory {directory}")
            return 1

    locked = locked_outputs()
    if locked:
        print("ABORT: these output files are open in another program (close them, then rerun):")
        for path in locked:
            print(f"  {path.relative_to(ROOT)}")
        print("Nothing was written.")
        return 1

    with open(DATA / "review_log.csv", encoding="utf-8-sig", newline="") as handle:
        rows = list(csv.DictReader(handle))
    log_ids = [row["problem_id"] for row in rows]
    judgements = load_judgements()

    missing = [pid for pid in log_ids if pid not in judgements]
    extra = [pid for pid in judgements if pid not in set(log_ids)]
    bad = {pid: rec["verdict"] for pid, rec in judgements.items()
           if rec["verdict"] not in VERDICTS}
    if missing or extra or bad:
        print(f"ABORT: missing={missing[:5]} extra={extra[:5]} bad={list(bad.items())[:5]}")
        return 1

    unresolved = [pid for pid, rec in judgements.items() if rec["verdict"] == "unsure"]
    if unresolved:
        print(f"ABORT: {len(unresolved)} rows still labelled 'unsure' (a verdict is required):")
        print("       " + ", ".join(unresolved[:10]))
        return 1

    labels = []
    for index, row in enumerate(rows, start=1):
        rec = judgements[row["problem_id"]]
        verdict = rec["verdict"]
        labels.append({
            "index": index,
            "problem_id": row["problem_id"],
            "verdict": verdict,
            "error_type": rec.get("error_type", ""),
            "is_error_strict": int(verdict in STRICT_ERRORS),
            "is_error_lenient": int(verdict in LENIENT_ERRORS),
            "usable_as_positive": int(verdict in POSITIVE_VERDICTS),
            "human_confirmed": ("yes" if verdict in STRICT_ERRORS else "not_independently_checked"),
            "reviewer": REVIEWER,
            "review_date": REVIEW_DATE,
            "evidence": rec.get("evidence", ""),
        })

    with open(DATA / "labels_200.csv", "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=LABEL_COLUMNS)
        writer.writeheader()
        writer.writerows(labels)

    by_id = {item["problem_id"]: item for item in labels}
    for row in rows:
        item = by_id[row["problem_id"]]
        row["verdict"] = item["verdict"]
        row["error_type"] = item["error_type"]
        row["evidence"] = item["evidence"]
        row["review_depth"] = "full"
    with open(DATA / "review_log.csv", "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0].keys()), quoting=csv.QUOTE_MINIMAL)
        writer.writeheader()
        writer.writerows(rows)

    bad_ids = [item["problem_id"] for item in labels if item["is_error_strict"]]
    (DATA / "blacklist_ids.txt").write_text("\n".join(bad_ids) + "\n", encoding="utf-8")

    results, errors = [], []
    for row, item in zip(rows, labels):
        record = {
            "index": item["index"],
            "problem_id": item["problem_id"],
            "ai_verdict": item["verdict"],
            "ai_error_type": item["error_type"],
            "ai_evidence": item["evidence"],
            "is_error_strict": item["is_error_strict"],
            "is_error_lenient": item["is_error_lenient"],
            "usable_as_positive": item["usable_as_positive"],
            "human_confirmed": item["human_confirmed"],
            "auto_flags": row["auto_flags"],
            "informal_chars": row["informal_chars"],
            "formal_body_chars": row["formal_body_chars"],
            "informal_statement": row["informal_statement"],
            "formal_statement": row["formal_statement"],
        }
        results.append(record)
        if item["is_error_strict"]:
            errors.append(record)

    for name, subset in (("ai_review_200.csv", results), ("ai_errors_200.csv", errors)):
        with open(RESULTS / name, "w", encoding="utf-8-sig", newline="") as handle:
            writer = csv.DictWriter(handle, fieldnames=RESULT_COLUMNS, quoting=csv.QUOTE_MINIMAL)
            writer.writeheader()
            writer.writerows(subset)

    n = len(labels)
    counts = Counter(item["verdict"] for item in labels)
    strict = sum(item["is_error_strict"] for item in labels)
    lenient = sum(item["is_error_lenient"] for item in labels)

    print(f"sample : {SAMPLE}")
    print(f"rows   : {n} | reviewer: {REVIEWER} | date: {REVIEW_DATE}\n")
    for label in VERDICTS:
        print(f"  {label:<11} {counts.get(label, 0):>4}")
    lo, hi = wilson(strict, n)
    print(f"\nstrict  {strict}/{n} = {strict / n:.1%}  95% CI [{lo:.1%}, {hi:.1%}]")
    lo2, hi2 = wilson(lenient, n)
    print(f"lenient {lenient}/{n} = {lenient / n:.1%}  95% CI [{lo2:.1%}, {hi2:.1%}]")

    types = Counter()
    for item in labels:
        for tag in filter(None, (t.strip() for t in item["error_type"].split(";"))):
            types[tag] += 1
    print("\nerror types (multi-label):")
    for tag, count in types.most_common():
        print(f"  {tag:<22} {count:>4}")

    print("\nper annotation chunk (annotator-drift check -- NOT a test of dataset order,")
    print("since the sample order was already randomised by the shuffle buffer):")
    for start in range(0, n, 50):
        block = [item for item in labels if start < item["index"] <= start + 50]
        hits = sum(item["is_error_strict"] for item in block)
        print(f"  rows {start + 1:>3}-{start + 50:>3}: {hits:>2}/{len(block)} = {hits / len(block):.0%}")

    print(f"\nwrote labels_200.csv, review_log.csv (synced), blacklist_ids.txt ({len(bad_ids)} ids),")
    print("      results/ai_review_200.csv, results/ai_errors_200.csv")
    return 0


if __name__ == "__main__":
    sys.exit(main())

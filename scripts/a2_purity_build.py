"""Score the 50-row purity check for the A2 cleaned pool.

Reads   A/annotations/purity_50_verdicts.json
        A/data/pool_clean.json
Writes  A/data/purity_50.csv
        A/results/purity_stats.json

Decision reference: A1's Strategy-C subgroup had ~52% aligned (short,
single-question, non-multiple-choice). The A2 acceptance check fails if the
pool lands far below 40%; 52% +- a binomial CI is a pass.

Run: python scripts/a2_purity_build.py
"""

import csv
import json
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(Path(__file__).resolve().parent))

from a1_build import wilson  # noqa: E402

VERDICT_PATH = ROOT / "A" / "annotations" / "purity_50_verdicts.json"
POOL_PATH = ROOT / "A" / "data" / "pool_clean.json"
CSV_PATH = ROOT / "A" / "data" / "purity_50.csv"
STATS_PATH = ROOT / "A" / "results" / "purity_stats.json"

VERDICTS = {"aligned", "weak", "partial", "misaligned", "malformed"}
STRICT_ERRORS = {"weak", "partial", "misaligned", "malformed"}
LENIENT_ERRORS = {"misaligned", "malformed"}
EXPECTED_RATE = 0.52
FAIL_THRESHOLD = 0.40


def main():
    with open(VERDICT_PATH, encoding="utf-8") as handle:
        payload = json.load(handle)
    meta = payload["meta"]
    judgements = payload["rows"]

    with open(POOL_PATH, encoding="utf-8") as handle:
        pool = {row["problem_id"]: row for row in json.load(handle)["rows"]}

    problems = []
    ids = [item["problem_id"] for item in judgements]
    if len(set(ids)) != len(ids):
        problems.append("duplicate problem_id in verdicts")
    if len(judgements) != meta["n"]:
        problems.append(f"expected {meta['n']} rows, found {len(judgements)}")
    for item in judgements:
        if item["verdict"] not in VERDICTS:
            problems.append(f"{item['problem_id']}: bad verdict {item['verdict']}")
        if item["verdict"] in STRICT_ERRORS and not item.get("error_type"):
            problems.append(f"{item['problem_id']}: error rows need error_type")
        if item["problem_id"] not in pool:
            problems.append(f"{item['problem_id']}: not in pool")
    if problems:
        print("ABORT:")
        for problem in problems:
            print("  " + problem)
        return 1

    rows = []
    for item in sorted(judgements, key=lambda entry: entry["index"]):
        source = pool[item["problem_id"]]
        rows.append({
            "index": item["index"],
            "problem_id": item["problem_id"],
            "verdict": item["verdict"],
            "error_type": item.get("error_type", ""),
            "evidence": item.get("evidence", ""),
            "informal_chars": source["informal_chars"],
            "formal_chars_clean": source["formal_chars_clean"],
            "informal_statement": source["informal_statement"],
            "formal_statement_clean": source["formal_statement_clean"],
        })

    with open(CSV_PATH, "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0].keys()))
        writer.writeheader()
        writer.writerows(rows)

    review_lines = [
        "# A2 纯度验收复核表（AI 初判已填）",
        "",
        f"n={len(rows)} · reviewer: {meta.get('reviewer')} · {meta.get('date')}",
        "请重点抽查 `weak / partial / misaligned` 的条目；若改判，直接改",
        "`A/annotations/purity_50_verdicts.json` 后重跑 `a2_purity_build.py`。",
        "",
        "---",
        "",
    ]
    for item in rows:
        review_lines += [
            f"## {item['index']:02d} · `{item['problem_id']}`",
            "",
            f"**verdict: `{item['verdict']}`**"
            + (f" · error_type: `{item['error_type']}`" if item["error_type"] else ""),
            "",
            f"evidence: {item['evidence']}" if item["evidence"] else "",
            "",
            "**Informal**",
            "",
            "```text",
            item["informal_statement"],
            "```",
            "",
            "**Lean（cleaned）**",
            "",
            "```lean",
            item["formal_statement_clean"],
            "```",
            "",
            "---",
            "",
        ]
    (ROOT / "A" / "review" / "purity_50_review.md").write_text(
        "\n".join(review_lines), encoding="utf-8")

    n = len(rows)
    counts = Counter(item["verdict"] for item in rows)
    aligned = counts.get("aligned", 0)
    strict = sum(item["verdict"] in STRICT_ERRORS for item in rows)
    lenient = sum(item["verdict"] in LENIENT_ERRORS for item in rows)
    low, high = wilson(aligned, n)

    types = Counter()
    for item in rows:
        for tag in filter(None, (part.strip() for part in item["error_type"].split(";"))):
            types[tag] += 1

    verdict = "PASS" if aligned / n >= FAIL_THRESHOLD else "FAIL"
    stats = {
        "sample": str(VERDICT_PATH.relative_to(ROOT)),
        "n": n,
        "counts": dict(counts),
        "aligned": aligned,
        "aligned_rate": round(aligned / n, 4),
        "aligned_wilson_95": [round(low, 4), round(high, 4)],
        "strict_errors": strict,
        "strict_error_rate": round(strict / n, 4),
        "lenient_errors": lenient,
        "lenient_error_rate": round(lenient / n, 4),
        "expected_rate_a1_subgroup": EXPECTED_RATE,
        "fail_threshold": FAIL_THRESHOLD,
        "acceptance": verdict,
        "error_type_counts": dict(types.most_common()),
        "reviewer": meta.get("reviewer"),
        "date": meta.get("date"),
        "policy": meta.get("policy"),
    }
    with open(STATS_PATH, "w", encoding="utf-8") as handle:
        json.dump(stats, handle, ensure_ascii=False, indent=1)

    print(f"purity sample: {n} rows ({meta.get('date')})")
    for label in ("aligned", "weak", "partial", "misaligned", "malformed"):
        rate = counts.get(label, 0) / n
        print(f"  {label:<11} {counts.get(label, 0):>3}  {rate:>6.1%}")
    print(f"\naligned {aligned}/{n} = {aligned / n:.1%}  95% CI [{low:.1%}, {high:.1%}]")
    print(f"strict errors {strict}/{n} = {strict / n:.1%} | "
          f"lenient (misaligned+malformed) {lenient}/{n} = {lenient / n:.1%}")
    print(f"expected (A1 subgroup) {EXPECTED_RATE:.0%}; fail threshold {FAIL_THRESHOLD:.0%}")
    print(f"acceptance: {verdict}")
    print("\nerror types (multi-label):")
    for tag, count in types.most_common():
        print(f"  {tag:<22} {count:>3}")
    print(f"\nwrote {CSV_PATH.name}, {STATS_PATH.name}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

"""Stage A3: apply the frozen a2-clean-v1 cleaning to the wave-2 candidate pool.

Same rules and same QA guards as scripts/a2_clean.py, but the input/output
paths point at wave 2 so the frozen A artefacts are never touched.

Reads   A/data/candidates_raw_wave2.json
Writes  A/data/pool_clean_wave2.json
        A/results/clean_stats_wave2.json

Run: python scripts/a3_clean.py [--force]
"""

import json
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(ROOT / "src"))

from a1_sample import longest_shared_run, normalize_for_match  # noqa: E402
from lean_clean import (  # noqa: E402
    CLEANING_VERSION,
    clean_formal_statement,
    find_declaration_kinds,
    strip_comments,
)

IN_PATH = ROOT / "A" / "data" / "candidates_raw_wave2.json"
OUT_PATH = ROOT / "A" / "data" / "pool_clean_wave2.json"
STATS_PATH = ROOT / "A" / "results" / "clean_stats_wave2.json"
PROOF_KINDS = {"theorem", "lemma", "example"}


def strip_ws(text):
    return "".join(text.split())


def is_subsequence(small, big):
    position = 0
    for char in small:
        position = big.find(char, position)
        if position == -1:
            return False
        position += 1
    return True


def main():
    force = "--force" in sys.argv[1:]
    if OUT_PATH.exists() and not force:
        print(f"ERROR: {OUT_PATH} exists; pass --force", file=sys.stderr)
        return 1
    OUT_PATH.parent.mkdir(parents=True, exist_ok=True)
    STATS_PATH.parent.mkdir(parents=True, exist_ok=True)

    with open(IN_PATH, encoding="utf-8") as handle:
        payload = json.load(handle)
    meta, rows = payload["meta"], payload["rows"]

    cleaned_rows = []
    warnings = []
    echo_before = []
    echo_after = []
    for row in rows:
        informal = row["informal_statement"]
        raw = row["formal_statement"]
        clean = clean_formal_statement(raw)
        kinds = find_declaration_kinds(clean)
        before = longest_shared_run(normalize_for_match(informal), normalize_for_match(raw))
        after = longest_shared_run(normalize_for_match(informal), normalize_for_match(clean))
        echo_before.append(before)
        echo_after.append(after)

        row_warnings = []
        if not clean:
            row_warnings.append("empty_after_clean")
        if not (set(kinds) & PROOF_KINDS):
            row_warnings.append("no_theorem_declaration")
        if after >= 80:
            row_warnings.append(f"informal_echo_{after}")
        prefix = clean.replace(" := by sorry", "")
        if not is_subsequence(strip_ws(prefix), strip_ws(strip_comments(raw))):
            row_warnings.append("not_subsequence_of_source")
        if row_warnings:
            warnings.append({"problem_id": row["problem_id"], "warnings": row_warnings})

        cleaned_rows.append({
            "problem_id": row["problem_id"],
            "informal_statement": informal,
            "formal_statement_raw": raw,
            "formal_statement_clean": clean,
            "informal_chars": len(informal),
            "formal_chars_clean": len(clean),
            "declaration_kinds": kinds,
            "has_theorem": bool(set(kinds) & PROOF_KINDS),
            "echo_max_run_clean": after,
            "warnings": row_warnings,
        })

    stats = {
        "cleaning_version": CLEANING_VERSION,
        "cleaned_at": time.strftime("%Y-%m-%dT%H:%M:%S"),
        "source": str(IN_PATH.relative_to(ROOT)),
        "n_rows": len(cleaned_rows),
        "n_empty_after_clean": sum(not r["formal_statement_clean"] for r in cleaned_rows),
        "n_no_theorem": sum(not r["has_theorem"] for r in cleaned_rows),
        "n_with_warnings": len(warnings),
        "n_echo_raw_ge80": sum(run >= 80 for run in echo_before),
        "n_echo_clean_ge80": sum(run >= 80 for run in echo_after),
        "max_echo_run_clean": max(echo_after) if echo_after else 0,
        "mean_chars_clean": round(sum(len(r["formal_statement_clean"])
                                      for r in cleaned_rows) / len(cleaned_rows), 1),
        "warnings": warnings[:50],
        "n_warnings_total": len(warnings),
    }
    with open(OUT_PATH, "w", encoding="utf-8") as handle:
        json.dump({"meta": {**meta, "cleaning_version": CLEANING_VERSION,
                            "cleaned_at": stats["cleaned_at"]}, "rows": cleaned_rows},
                  handle, ensure_ascii=False, indent=1)
    with open(STATS_PATH, "w", encoding="utf-8") as handle:
        json.dump(stats, handle, ensure_ascii=False, indent=1)

    print(f"cleaned {len(cleaned_rows)} rows with {CLEANING_VERSION}")
    print(f"  empty after clean: {stats['n_empty_after_clean']}")
    print(f"  no theorem/lemma : {stats['n_no_theorem']}")
    print(f"  informal echo >=80: raw {stats['n_echo_raw_ge80']} -> clean {stats['n_echo_clean_ge80']}")
    print(f"  mean clean chars : {stats['mean_chars_clean']}")
    print(f"  warning rows     : {len(warnings)}")
    for item in warnings[:10]:
        print(f"    {item['problem_id']}: {';'.join(item['warnings'])}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

"""Apply the a2-clean-v1 cleaning rules to the A2 candidate pool.

Reads   A/data/candidates_raw.json
Writes  A/data/pool_clean.json        cleaned pool (encoding input)
        A/results/clean_stats.json    QA summary

QA guards against silent damage:
  * cleaned text must be a whitespace-insensitive subsequence of the
    comment-stripped source, so cleaning cannot invent content;
  * every row must still contain a theorem/lemma/example;
  * the informal-statement echo (max shared run) must drop below 80 chars --
    A1 found 65/200 pairs leaking the informal text through Lean comments;
  * `def`/`abbrev` support declarations must survive.

Run: python scripts/a2_clean.py [--force]
"""

import json
import re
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

IN_PATH = ROOT / "A" / "data" / "candidates_raw.json"
OUT_PATH = ROOT / "A" / "data" / "pool_clean.json"
STATS_PATH = ROOT / "A" / "results" / "clean_stats.json"

PROOF_KINDS = {"theorem", "lemma", "example"}
SUPPORT_KINDS = {"def", "abbrev", "instance", "structure", "inductive", "class"}
# Tactic words that should not survive proof stripping when they start a line.
# Only used as a review flag: `def` bodies are intentionally kept and may
# legitimately contain tactic proofs.
PROOF_WORD_RE = re.compile(
    r"(?m)^\s*(?:have|show|calc|rw|simp|simpa|exact|apply|intro|intros|"
    r"omega|linarith|nlinarith|norm_num|ring|field_simp|positivity|"
    r"constructor|refine|obtain|rcases|specialize|induction|cases|subst|"
    r"assumption|contradiction|by_contra|aesop|grind|use)\b"
)


def strip_ws(text):
    return "".join(text.split())


def is_subsequence(small, big):
    """True if every char of `small` appears in order in `big`."""
    position = 0
    for char in small:
        position = big.find(char, position)
        if position == -1:
            return False
        position += 1
    return True


def locked(paths):
    blocked = []
    for path in paths:
        try:
            with open(path, "a", encoding="utf-8"):
                pass
        except OSError:
            blocked.append(path)
    return blocked


def main():
    args = sys.argv[1:]
    force = "--force" in args
    if OUT_PATH.exists() and not force:
        print(f"ERROR: {OUT_PATH} exists; pass --force to overwrite", file=sys.stderr)
        return 1

    blocked = locked([OUT_PATH, STATS_PATH])
    if blocked:
        print("ABORT: output files are open in another program:")
        for path in blocked:
            print(f"  {path}")
        return 1

    with open(IN_PATH, encoding="utf-8") as handle:
        payload = json.load(handle)
    meta = payload["meta"]
    rows = payload["rows"]

    cleaned_rows = []
    warnings = []
    echo_before = []
    echo_after = []
    comment_chars = []
    support_lost = 0

    for row in rows:
        informal = row["informal_statement"]
        raw = row["formal_statement"]
        clean = clean_formal_statement(raw)
        kinds = find_declaration_kinds(clean)
        raw_kinds = find_declaration_kinds(raw)

        before = longest_shared_run(normalize_for_match(informal), normalize_for_match(raw))
        after = longest_shared_run(normalize_for_match(informal), normalize_for_match(clean))
        echo_before.append(before)
        echo_after.append(after)
        comment_chars.append(len(raw) - len(strip_comments(raw)))

        row_warnings = []
        if not clean:
            row_warnings.append("empty_after_clean")
        if not (set(kinds) & PROOF_KINDS):
            row_warnings.append("no_theorem_declaration")
        if support_lost:
            pass
        lost = (set(raw_kinds) & SUPPORT_KINDS) - set(kinds)
        if lost:
            support_lost += 1
            row_warnings.append("support_declaration_lost:" + ",".join(sorted(lost)))
        if after >= 80:
            row_warnings.append(f"informal_echo_{after}")
        # The proof tail is replaced by a literal ":= by sorry", which is new
        # text (once per theorem-like declaration). Drop those insertions and
        # check that the rest is a faithful deletion-only clean of the source.
        prefix = clean.replace(" := by sorry", "")
        if not is_subsequence(strip_ws(prefix), strip_ws(strip_comments(raw))):
            row_warnings.append("not_subsequence_of_source")
        if PROOF_WORD_RE.search(clean):
            row_warnings.append("proof_remnant_words")
        if "/-" in clean or "-/" in clean:
            row_warnings.append("comment_marker_left")
        if row_warnings:
            warnings.append({"problem_id": row["problem_id"], "warnings": row_warnings})

        cleaned_rows.append({
            "problem_id": row["problem_id"],
            "informal_statement": informal,
            "formal_statement_raw": raw,
            "formal_statement_clean": clean,
            "informal_chars": len(informal),
            "formal_chars_raw": len(raw),
            "formal_chars_clean": len(clean),
            "comments_removed_chars": len(raw) - len(strip_comments(raw)),
            "declaration_kinds": kinds,
            "has_theorem": bool(set(kinds) & PROOF_KINDS),
            "echo_max_run_raw": before,
            "echo_max_run_clean": after,
            "warnings": row_warnings,
        })

    stats = {
        "cleaning_version": CLEANING_VERSION,
        "cleaned_at": time.strftime("%Y-%m-%dT%H:%M:%S"),
        "source": str(IN_PATH.relative_to(ROOT)),
        "n_rows": len(cleaned_rows),
        "n_empty_after_clean": sum(not row["formal_statement_clean"] for row in cleaned_rows),
        "n_no_theorem": sum(not row["has_theorem"] for row in cleaned_rows),
        "n_with_warnings": len(warnings),
        "n_echo_raw_ge80": sum(run >= 80 for run in echo_before),
        "n_echo_clean_ge80": sum(run >= 80 for run in echo_after),
        "n_proof_remnant": sum("proof_remnant_words" in w["warnings"] for w in warnings),
        "n_comment_marker_left": sum("comment_marker_left" in w["warnings"] for w in warnings),
        "max_echo_run_raw": max(echo_before) if echo_before else 0,
        "max_echo_run_clean": max(echo_after) if echo_after else 0,
        "n_rows_with_comments_removed": sum(c > 0 for c in comment_chars),
        "comment_chars_removed_total": sum(comment_chars),
        "comment_chars_removed_median": sorted(comment_chars)[len(comment_chars) // 2],
        "mean_chars_raw": round(sum(len(r["formal_statement_raw"]) for r in cleaned_rows) / len(cleaned_rows), 1),
        "mean_chars_clean": round(sum(len(r["formal_statement_clean"]) for r in cleaned_rows) / len(cleaned_rows), 1),
        "declaration_kind_counts": {},
        "warnings": warnings,
    }
    for row in cleaned_rows:
        for kind in row["declaration_kinds"]:
            stats["declaration_kind_counts"][kind] = stats["declaration_kind_counts"].get(kind, 0) + 1

    out = {"meta": {**meta, "cleaning_version": CLEANING_VERSION,
                    "cleaned_at": stats["cleaned_at"]}, "rows": cleaned_rows}
    with open(OUT_PATH, "w", encoding="utf-8") as handle:
        json.dump(out, handle, ensure_ascii=False, indent=1)
    with open(STATS_PATH, "w", encoding="utf-8") as handle:
        json.dump(stats, handle, ensure_ascii=False, indent=1)

    print(f"cleaned {len(cleaned_rows)} rows with {CLEANING_VERSION}")
    print(f"  empty after clean : {stats['n_empty_after_clean']}")
    print(f"  no theorem/lemma  : {stats['n_no_theorem']}")
    print(f"  informal echo >=80 chars: raw {stats['n_echo_raw_ge80']} -> "
          f"clean {stats['n_echo_clean_ge80']} (max {stats['max_echo_run_clean']})")
    print(f"  comments removed  : {stats['n_rows_with_comments_removed']} rows, "
          f"{stats['comment_chars_removed_total']:,} chars")
    print(f"  mean chars        : {stats['mean_chars_raw']} -> {stats['mean_chars_clean']}")
    print(f"  declarations      : {stats['declaration_kind_counts']}")
    print(f"  warnings          : {len(warnings)}")
    for item in warnings[:10]:
        print(f"    {item['problem_id']}: {';'.join(item['warnings'])}")
    print(f"\nwrote {OUT_PATH.name}, {STATS_PATH.name}")
    return 0 if not warnings else 3


if __name__ == "__main__":
    sys.exit(main())

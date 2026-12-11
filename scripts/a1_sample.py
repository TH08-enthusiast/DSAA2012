"""Sample Goedel-Pset-v1 and build a review log for the A1 audit.

The script samples N examples in streaming mode, computes cheap heuristic
flags, and writes into A/data/:

    review_log.csv          all N rows, verdict pre-filled as "pending"
    candidates_review.csv   only rows with suspicion flags, sorted for triage
    sample_cache.json       raw sample, so re-runs review identical rows

Heuristics only decide *review order*; they never assign labels. Recall is
unknown (~67% on the 200-row pilot): unflagged rows still need a verdict.

Run from the project root:
    python scripts/a1_sample.py                      # 200 rows, seed 42
    python scripts/a1_sample.py --n 200 --seed 7
    python scripts/a1_sample.py --force              # overwrite existing log

Requires: python -m pip install datasets

Caveat: streaming shuffle with buffer_size=10000 draws from a sliding window
over the first ~10k rows, NOT uniformly over all 1.73M. The rate is a
window-level estimate. Use the HF datasets-server `rows` API for offset windows.
"""

import argparse
import csv
import json
import os
import re
import sys
from itertools import islice
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
A1_DATA = ROOT / "A" / "data"

DATASET_ID = "Goedel-LM/Goedel-Pset-v1"
REQUIRED_FIELDS = ("problem_id", "formal_statement", "informal_statement")

REVIEW_LOG = "review_log.csv"
CANDIDATES_LOG = "candidates_review.csv"
CACHE_JSON = "sample_cache.json"

CSV_COLUMNS = [
    "problem_id",
    # --- columns a human fills in ---
    "verdict",          # pending | aligned | partial | misaligned | unsure
    "error_type",       # empty for aligned/unsure/pending; ';'-separated multi-label
    "evidence",         # required for partial/misaligned/unsure
    "review_depth",     # empty | quick | full
    # --- machine-generated triage columns ---
    "auto_flags",
    "suspicion_score",
    "flag_count",
    # --- descriptive columns ---
    "informal_chars",
    "formal_body_chars",
    "declaration_count",
    "part_marker_count",
    "has_options",
    # --- text for manual review ---
    "informal_statement",
    "formal_statement",
]

# Only these flags raise suspicion about the *label*.
SUSPICION_FLAGS = {
    "no_declaration": 10,            # no theorem/lemma/example found at all
    "multi_part_single_conclusion": 8,  # informal has >=2 sub-questions, formal has 1 claim
    "informal_truncated": 6,         # informal does not end like a finished sentence
    "formal_much_shorter": 5,        # formal body implausibly short vs informal
}
# These matter for data hygiene or stratification, not for the alignment label.
HYGIENE_FLAGS = {
    "comment_echo": "informal text echoed inside Lean comments (leakage risk)",
    "has_options": "multiple-choice options present in informal",
}

PART_MARKER_RE = re.compile(
    r"\(\s*(?:[1-9]|I{1,3}|i{1,3})\s*\)"          # (1) (2) (I) (II)
    r"|^\s*(?:[1-9]|[IVX]{1,4})\s*[.、]"           # 1. 2.  I.
    r"|^\s*[(（][1-9][)）]",
    re.MULTILINE,
)
OPTION_RE = re.compile(r"(?:^|\n)\s*[A-DＡ-Ｄ]\s*[:：.]\s*\S")
DECL_RE = re.compile(r"\b(theorem|lemma|example)\b")
HEADER_LINE_RE = re.compile(
    r"^\s*(?:import|set_option|open|open_locale|variable)\b.*$"
)
TERMINAL_RE = re.compile(r"[.?!。？！:：;；\)）\]】$}\)]$")


def normalize_for_match(text):
    """Lowercase and drop all whitespace so formatting differences do not matter."""
    return re.sub(r"\s+", "", text).lower()


def longest_shared_run(a, b, sizes=(300, 200, 120, 80, 50, 30)):
    """Longest (approximate) run of `a` that also occurs in `b`.

    Returns the largest window size from `sizes` that appears verbatim in `b`,
    or 0. Cheap approximation of a longest-common-substring test.
    """
    if not a or not b:
        return 0
    for size in sizes:
        if len(a) < size:
            continue
        step = max(1, size // 4)
        for start in range(0, len(a) - size + 1, step):
            if a[start:start + size] in b:
                return size
    return 0


def formal_body(formal):
    """Drop common import/open boilerplate to measure the statement itself."""
    kept = [line for line in formal.splitlines() if not HEADER_LINE_RE.match(line)]
    return "\n".join(kept).strip()


def ends_like_finished_sentence(text):
    stripped = text.rstrip()
    if not stripped:
        return False
    return bool(TERMINAL_RE.search(stripped[-1]))


def analyze_row(row):
    """Compute heuristic triage columns for one dataset row."""
    informal = str(row.get("informal_statement") or "")
    formal = str(row.get("formal_statement") or "")
    body = formal_body(formal)

    declarations = len(DECL_RE.findall(body))
    part_markers = len(PART_MARKER_RE.findall(informal))
    options = len(OPTION_RE.findall(informal))

    flags = []
    if declarations == 0:
        flags.append("no_declaration")
    if part_markers >= 2 and declarations <= 1:
        flags.append("multi_part_single_conclusion")
    if not ends_like_finished_sentence(informal):
        flags.append("informal_truncated")
    if informal and body and len(body) < 0.55 * len(informal):
        flags.append("formal_much_shorter")

    suspicion = [f for f in flags if f in SUSPICION_FLAGS]
    suspicion_score = sum(SUSPICION_FLAGS[f] for f in suspicion)

    if longest_shared_run(normalize_for_match(informal),
                          normalize_for_match(formal)) >= 80:
        flags.append("comment_echo")
    if options >= 2:
        flags.append("has_options")

    return {
        "problem_id": row.get("problem_id"),
        "verdict": "pending",
        "error_type": "",
        "evidence": "",
        "review_depth": "",
        "auto_flags": ";".join(flags),
        "suspicion_score": suspicion_score,
        "flag_count": len(suspicion),
        "informal_chars": len(informal),
        "formal_body_chars": len(body),
        "declaration_count": declarations,
        "part_marker_count": part_markers,
        "has_options": "yes" if options >= 2 else "no",
        "informal_statement": informal,
        "formal_statement": formal,
        "_suspicion": suspicion,
    }


def fetch_rows(n, seed, buffer_size):
    from datasets import load_dataset  # imported lazily so heuristics stay testable

    print(f"Loading {DATASET_ID} in streaming mode...")
    stream = load_dataset(DATASET_ID, split="train", streaming=True)
    rows = list(islice(stream.shuffle(seed=seed, buffer_size=buffer_size), n))
    if not rows:
        raise RuntimeError("No rows received from dataset stream")
    return rows


def load_or_fetch(n, seed, buffer_size, cache_path, refresh):
    meta = {"dataset": DATASET_ID, "n": n, "seed": seed, "buffer_size": buffer_size}
    if os.path.exists(cache_path) and not refresh:
        with open(cache_path, "r", encoding="utf-8") as handle:
            cached = json.load(handle)
        cached_meta = {k: cached.get("meta", {}).get(k) for k in meta}
        if cached_meta == meta:
            print(f"Reusing cached sample: {cache_path}")
            return cached["rows"]
        print(f"Cache metadata mismatch ({cached_meta} != {meta}); refetching.")

    rows = fetch_rows(n, seed, buffer_size)
    with open(cache_path, "w", encoding="utf-8") as handle:
        json.dump({"meta": meta, "rows": rows}, handle, ensure_ascii=False, indent=1)
    print(f"Cached raw sample: {cache_path}")
    return rows


def write_csv(path, records, columns):
    # utf-8-sig keeps non-ASCII evidence readable when opened in Excel.
    with open(path, "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=columns, quoting=csv.QUOTE_MINIMAL)
        writer.writeheader()
        for record in records:
            writer.writerow({key: record.get(key, "") for key in columns})


def main():
    parser = argparse.ArgumentParser(
        description="Sample Goedel-Pset-v1 and build a manual review log")
    parser.add_argument("--n", type=int, default=200, help="Rows to sample (default: 200)")
    parser.add_argument("--seed", type=int, default=42, help="Shuffle seed (default: 42)")
    parser.add_argument("--buffer-size", type=int, default=10000,
                        help="Streaming shuffle buffer; larger is more representative")
    parser.add_argument("--refresh", action="store_true",
                        help="Ignore the cached sample and draw a new one")
    parser.add_argument("--force", action="store_true",
                        help="Overwrite existing review CSVs (destroys manual labels)")
    parser.add_argument("--out-dir", default=str(A1_DATA),
                        help="Directory for output files (default: A/data)")
    args = parser.parse_args()

    if args.n < 1:
        parser.error("--n must be at least 1")
    if args.buffer_size < args.n:
        parser.error("--buffer-size should be at least --n")

    review_path = os.path.join(args.out_dir, REVIEW_LOG)
    candidates_path = os.path.join(args.out_dir, CANDIDATES_LOG)
    cache_path = os.path.join(args.out_dir, CACHE_JSON)

    if os.path.exists(review_path) and not args.force:
        print(f"ERROR: {review_path} already exists and may contain manual labels.",
              file=sys.stderr)
        print("Refusing to overwrite. Move it aside, or pass --force to discard it.",
              file=sys.stderr)
        return 1

    rows = load_or_fetch(args.n, args.seed, args.buffer_size, cache_path, args.refresh)
    records = [analyze_row(row) for row in rows]

    ids = [record["problem_id"] for record in records]
    if len(set(ids)) != len(ids):
        print("WARNING: duplicate problem_id in sample; deduplicate before reviewing.",
              file=sys.stderr)

    write_csv(review_path, records, CSV_COLUMNS)

    candidates = [record for record in records if record["_suspicion"]]
    candidates.sort(key=lambda r: (-r["suspicion_score"], -r["flag_count"],
                                   r["formal_body_chars"]))
    write_csv(candidates_path, candidates, CSV_COLUMNS)

    empty_informal = sum(not record["informal_statement"].strip() for record in records)
    empty_formal = sum(not record["formal_statement"].strip() for record in records)
    echo = sum("comment_echo" in record["auto_flags"] for record in records)

    print(f"\nSampled {len(records)} rows (seed={args.seed}, buffer={args.buffer_size}).")
    print("Note: streaming shuffle is approximate, not a full-dataset uniform shuffle.")
    print(f"Empty informal: {empty_informal} | empty formal: {empty_formal}")
    print(f"Rows with informal echoed in Lean comments: {echo}/{len(records)}")
    print(f"Suspicion-flagged candidates: {len(candidates)}/{len(records)}")
    for name, weight in sorted(SUSPICION_FLAGS.items(), key=lambda kv: -kv[1]):
        count = sum(name in record["_suspicion"] for record in records)
        print(f"  {name:<30} {count:>4}  (weight {weight})")
    print("Hygiene flags (not label evidence):")
    for name, description in HYGIENE_FLAGS.items():
        count = sum(name in record["auto_flags"].split(";") for record in records)
        print(f"  {name:<30} {count:>4}  {description}")
    print(f"\nWrote {review_path} (all rows, verdict='pending')")
    print(f"Wrote {candidates_path} (triage subset, most suspicious first)")
    print("\nNext: review candidates first, then give every remaining row a verdict.")
    print("Heuristic recall is unknown: unflagged rows are not verified as aligned.")
    return 0


if __name__ == "__main__":
    sys.exit(main())

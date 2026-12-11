"""Verify that Stage-B perturbed statements still elaborate in Lean + Mathlib.

Well-formedness matters: a perturbation that breaks the syntax (e.g. changing a
literal that is used as a `Fin n` index) is not a semantic negative, it is a
broken string. The local toolchain has a built Mathlib, so we can type-check
all perturbed statements plus their originals in one file, each wrapped in its
own namespace.

Reads   B/data/test_perturbed.csv
Writes  B/results/lean_verification.json
        B/tmp/lean_verify.lean            (the compiled file, for inspection)

Run: python scripts/b_verify_lean.py [--lean-project PATH]
"""

import argparse
import csv
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CSV_PATH = ROOT / "B" / "data" / "test_perturbed.csv"
OUT = ROOT / "B" / "results" / "lean_verification.json"
LEAN_FILE = ROOT / "B" / "tmp" / "lean_verify.lean"
DEFAULT_PROJECT = Path(r"C:\Users\SOSOS\Documents\Obsidian\Lean4\my_project")

HEADER = [
    "import Mathlib",
    "set_option maxHeartbeats 0",
    "open BigOperators Real Nat Topology Rat",
    "",
]
ERROR_RE = re.compile(r":(\d+):(\d+): error: (.*)")


def build_source(records):
    lines = list(HEADER)
    spans = []
    for number, record in enumerate(records):
        original_start = len(lines) + 1
        lines.append(f"namespace b_orig_{number}")
        lines.extend((record["formal"] or "").splitlines() or [""])
        lines.append(f"end b_orig_{number}")
        perturbed_start = len(lines) + 1
        lines.append(f"namespace b_pert_{number}")
        lines.extend((record["perturbed"] or "").splitlines() or [""])
        lines.append(f"end b_pert_{number}")
        spans.append({
            "number": number,
            "original_start": original_start,
            "perturbed_start": perturbed_start,
            "end": len(lines),
        })
    return "\n".join(lines) + "\n", spans


def main():
    parser = argparse.ArgumentParser(description="Lean-check perturbed statements")
    parser.add_argument("--lean-project", default=str(DEFAULT_PROJECT))
    parser.add_argument("--timeout", type=int, default=1800)
    args = parser.parse_args()

    project = Path(args.lean_project)
    if not (project / "lakefile.toml").exists():
        print(f"ERROR: {project} does not look like a Lake project", file=sys.stderr)
        return 1
    if not CSV_PATH.exists():
        print(f"ERROR: missing {CSV_PATH}; run scripts/b_build.py", file=sys.stderr)
        return 1

    with open(CSV_PATH, encoding="utf-8-sig", newline="") as handle:
        rows = [row for row in csv.DictReader(handle) if row["condition"] == "perturbed"]
    records = [{
        "pair_id": row["pair_id"],
        "type": row["type"],
        "formal": row["formal"],
        "perturbed": row["formal"],
    } for row in rows]
    # The csv stores the perturbed text in `formal`; the original is in
    # perturbations_raw.csv, joined by pair_id.
    raw_path = ROOT / "B" / "data" / "perturbations_raw.csv"
    with open(raw_path, encoding="utf-8-sig", newline="") as handle:
        originals = {row["pair_id"]: row["original_formal"] for row in csv.DictReader(handle)}
    for record in records:
        record["formal"] = originals.get(record["pair_id"], "")

    source, spans = build_source(records)
    LEAN_FILE.parent.mkdir(parents=True, exist_ok=True)
    LEAN_FILE.write_text(source, encoding="utf-8")

    print(f"checking {len(records)} perturbed statements with "
          f"{project.name} (this may take a minute)...")
    result = subprocess.run(
        ["lake", "env", "lean", str(LEAN_FILE)],
        cwd=str(project), capture_output=True, text=True,
        encoding="utf-8", errors="replace", timeout=args.timeout,
    )
    output = (result.stdout or "") + "\n" + (result.stderr or "")

    errors = []
    for line in output.splitlines():
        match = ERROR_RE.search(line)
        if match:
            errors.append((int(match.group(1)), int(match.group(2)),
                           match.group(3).strip()))

    original_ok = {record["pair_id"]: True for record in records}
    perturbed_ok = {record["pair_id"]: True for record in records}
    details = {record["pair_id"]: [] for record in records}
    for record, span in zip(records, spans):
        for line, column, message in errors:
            if span["original_start"] <= line < span["perturbed_start"]:
                original_ok[record["pair_id"]] = False
                details[record["pair_id"]].append(f"original:{line}:{column}: {message}")
            elif span["perturbed_start"] <= line <= span["end"]:
                perturbed_ok[record["pair_id"]] = False
                details[record["pair_id"]].append(f"perturbed:{line}:{column}: {message}")

    per_type = {}
    for record in records:
        item = per_type.setdefault(record["type"], {
            "n": 0, "original_ok": 0, "perturbed_ok": 0, "both_ok": 0})
        item["n"] += 1
        item["original_ok"] += original_ok[record["pair_id"]]
        item["perturbed_ok"] += perturbed_ok[record["pair_id"]]
        item["both_ok"] += (original_ok[record["pair_id"]] and perturbed_ok[record["pair_id"]])

    summary = {
        "lean_project": str(project),
        "n": len(records),
        "original_ok": sum(original_ok.values()),
        "perturbed_ok": sum(perturbed_ok.values()),
        "both_ok": sum(original_ok[k] and perturbed_ok[k] for k in original_ok),
        "per_type": per_type,
        "errors": [{"pair_id": pid, "messages": messages}
                   for pid, messages in details.items() if messages],
        "lean_output_tail": output.splitlines()[-10:],
    }
    OUT.parent.mkdir(parents=True, exist_ok=True)
    with open(OUT, "w", encoding="utf-8") as handle:
        json.dump(summary, handle, ensure_ascii=False, indent=1)

    print(f"original ok: {summary['original_ok']}/{summary['n']} | "
          f"perturbed ok: {summary['perturbed_ok']}/{summary['n']} | "
          f"both: {summary['both_ok']}/{summary['n']}")
    for kind, item in per_type.items():
        print(f"  {kind:<18} both ok {item['both_ok']}/{item['n']}")
    print(f"wrote {OUT.relative_to(ROOT)}")
    return 0 if summary["both_ok"] == summary["n"] else 2


if __name__ == "__main__":
    sys.exit(main())

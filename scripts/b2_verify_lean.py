"""Stage B (wave 2): Lean-check the wave-2 perturbed statements, in parallel shards.

Same protocol as scripts/b_verify_lean.py (one file, every statement wrapped in
its own namespace, `:= by sorry`, error lines mapped back to pair ids), but the
work is split into N shards that run concurrently: on this CPU the per-statement
elaboration dominates, so wall time scales almost linearly with the shard count.

The Lean environment is resolved once through `lake env` (project toolchain +
Mathlib build path) and then reused by every shard, so the concurrent processes
do not contend on the Lake workspace.

Reads   B/data/test_perturbed_wave2.csv
        B/data/perturbations_raw_wave2.csv
Writes  B/results/lean_verification_wave2.json
        B/tmp/lean_verify_wave2_shard_*.lean     (kept for inspection)

Run: python scripts/b2_verify_lean.py [--jobs 4]
"""

import argparse
import csv
import json
import os
import re
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CSV_PATH = ROOT / "B" / "data" / "test_perturbed_wave2.csv"
RAW_PATH = ROOT / "B" / "data" / "perturbations_raw_wave2.csv"
TMP = ROOT / "B" / "tmp"
OUT = ROOT / "B" / "results" / "lean_verification_wave2.json"
DEFAULT_PROJECT = Path(r"C:\Users\SOSOS\Documents\Obsidian\Lean4\my_project")
PYTHON = r"C:\ProgramData\anaconda3\python.exe"

HEADER = [
    "import Mathlib",
    "set_option maxHeartbeats 0",
    "open BigOperators Real Nat Topology Rat",
    "",
]
ERROR_RE = re.compile(r":(\d+):(\d+): error: (.*)")


def lean_environment(project):
    """Environment (LEAN_PATH etc.) that `lake env` would give a child process."""
    code = "import json,os;print(json.dumps(dict(os.environ)))"
    result = subprocess.run(["lake", "env", PYTHON, "-c", code],
                            cwd=str(project), capture_output=True, text=True,
                            encoding="utf-8", errors="replace", timeout=180)
    if result.returncode != 0:
        raise SystemExit(f"lake env failed: {result.stdout}\n{result.stderr}")
    return json.loads(result.stdout.strip().splitlines()[-1])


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
        spans.append({"number": number, "original_start": original_start,
                      "perturbed_start": perturbed_start, "end": len(lines)})
    return "\n".join(lines) + "\n", spans


def run_shard(index, records, env, project):
    path = TMP / f"lean_verify_wave2_shard_{index:02d}.lean"
    source, spans = build_source(records)
    path.write_text(source, encoding="utf-8")
    started = time.time()
    result = subprocess.run(["lean", str(path)], cwd=str(project), env=env,
                            capture_output=True, text=True, encoding="utf-8",
                            errors="replace", timeout=3600)
    elapsed = time.time() - started
    output = (result.stdout or "") + "\n" + (result.stderr or "")
    errors = []
    for line in output.splitlines():
        match = ERROR_RE.search(line)
        if match:
            errors.append((int(match.group(1)), int(match.group(2)), match.group(3).strip()))
    warnings = output.count("declaration uses `sorry`")
    verdict = {}
    for record, span in zip(records, spans):
        original_ok = perturbed_ok = True
        details = []
        for line, column, message in errors:
            if span["original_start"] <= line < span["perturbed_start"]:
                original_ok = False
                details.append(f"original:{line}:{column}: {message}")
            elif span["perturbed_start"] <= line <= span["end"]:
                perturbed_ok = False
                details.append(f"perturbed:{line}:{column}: {message}")
        verdict[record["pair_id"]] = {
            "pair_id": record["pair_id"], "type": record["type"],
            "original_ok": original_ok, "perturbed_ok": perturbed_ok,
            "both_ok": original_ok and perturbed_ok, "messages": details,
        }
    return {"shard": index, "n": len(records), "seconds": round(elapsed, 1),
            "returncode": result.returncode, "warnings": warnings,
            "n_errors": len(errors), "verdicts": verdict,
            "tail": output.splitlines()[-5:]}


def main():
    parser = argparse.ArgumentParser(description="Lean-check new perturbations")
    parser.add_argument("--lean-project", default=str(DEFAULT_PROJECT))
    parser.add_argument("--jobs", type=int, default=4)
    args = parser.parse_args()

    project = Path(args.lean_project)
    if not (project / "lakefile.toml").exists():
        print(f"ERROR: {project} does not look like a Lake project", file=sys.stderr)
        return 1
    if not CSV_PATH.exists() or not RAW_PATH.exists():
        print("ERROR: missing wave-2 build outputs; run scripts/b2_build.py",
              file=sys.stderr)
        return 1
    TMP.mkdir(parents=True, exist_ok=True)
    OUT.parent.mkdir(parents=True, exist_ok=True)

    with open(CSV_PATH, encoding="utf-8-sig", newline="") as handle:
        rows = [row for row in csv.DictReader(handle) if row["condition"] == "perturbed"]
    with open(RAW_PATH, encoding="utf-8-sig", newline="") as handle:
        originals = {row["pair_id"]: row["original_formal"] for row in csv.DictReader(handle)}
    records = [{"pair_id": row["pair_id"], "type": row["type"],
                "formal": originals.get(row["pair_id"], ""),
                "perturbed": row["formal"]} for row in rows]
    print(f"checking {len(records)} perturbed statements in {args.jobs} shards ...")

    started = time.time()
    env = lean_environment(project)
    env["LEAN_PATH"] = env.get("LEAN_PATH", "")
    jobs = max(1, min(args.jobs, len(records)))
    shards = [[] for _ in range(jobs)]
    for number, record in enumerate(records):
        shards[number % jobs].append(record)

    import concurrent.futures
    results = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as pool:
        futures = [pool.submit(run_shard, index, chunk, dict(env), project)
                   for index, chunk in enumerate(shards) if chunk]
        for future in concurrent.futures.as_completed(futures):
            results.append(future.result())
    elapsed = time.time() - started

    # A crashed shard (OOM, stack overflow) would silently mark every statement as
    # valid, because no error line would be attributed. Refuse that.
    with open(TMP / "lean_shard_log.json", "w", encoding="utf-8") as handle:
        json.dump([{key: value for key, value in item.items() if key != "verdicts"}
                   for item in sorted(results, key=lambda item: item["shard"])],
                  handle, ensure_ascii=False, indent=1)
    bad = [item for item in results if item["returncode"] not in (0, 1)]
    if bad:
        print(f"ERROR: shard(s) crashed: "
              f"{[(item['shard'], item['returncode']) for item in bad]}", file=sys.stderr)
        for item in bad:
            print(f"  shard {item['shard']} tail: {item['tail']}", file=sys.stderr)
        return 3

    verdicts = {}
    for item in results:
        verdicts.update(item["verdicts"])
    per_type = {}
    for record in records:
        entry = verdicts[record["pair_id"]]
        item = per_type.setdefault(record["type"], {
            "n": 0, "original_ok": 0, "perturbed_ok": 0, "both_ok": 0})
        item["n"] += 1
        item["original_ok"] += entry["original_ok"]
        item["perturbed_ok"] += entry["perturbed_ok"]
        item["both_ok"] += entry["both_ok"]

    summary = {
        "lean_project": str(project),
        "jobs": jobs,
        "wall_seconds": round(elapsed, 1),
        "shards": [{k: v for k, v in item.items() if k != "verdicts"}
                   for item in sorted(results, key=lambda item: item["shard"])],
        "n": len(records),
        "original_ok": sum(entry["original_ok"] for entry in verdicts.values()),
        "perturbed_ok": sum(entry["perturbed_ok"] for entry in verdicts.values()),
        "both_ok": sum(entry["both_ok"] for entry in verdicts.values()),
        "per_type": per_type,
        "errors": [{"pair_id": pid, "messages": entry["messages"]}
                   for pid, entry in verdicts.items() if entry["messages"]],
    }
    with open(OUT, "w", encoding="utf-8") as handle:
        json.dump(summary, handle, ensure_ascii=False, indent=1)

    print(f"original ok: {summary['original_ok']}/{summary['n']} | "
          f"perturbed ok: {summary['perturbed_ok']}/{summary['n']} | "
          f"both: {summary['both_ok']}/{summary['n']} in {elapsed:.0f}s")
    for kind, item in per_type.items():
        print(f"  {kind:<18} both ok {item['both_ok']}/{item['n']}")
    return 0 if summary["both_ok"] == summary["n"] else 2


if __name__ == "__main__":
    sys.exit(main())

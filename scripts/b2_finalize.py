"""Stage B (wave 2): keep the Lean-valid wave-2 anchors and assemble the canonical test sets.

Wave 1 produced 120 test anchors (the frozen Stage-B/C/D numbers). Wave 2 adds
285 anchors drawn from a disjoint pool; the two are concatenated into the
canonical test sets, and the wave-1 files are archived under ``B/data/_wave1/``
so the original numbers stay reproducible.

Reads   B/data/test_perturbed_wave2.csv, test_random_wave2.csv
        B/results/lean_verification_wave2.json
        A/data/pool_clean_wave2.json, A/data/labels_wave2.csv
        B/data/_wave1/test_random_final.csv, test_perturbed_final.csv
        B/data/perturbations_raw.csv            (moved to _wave1 on first run)
Writes  B/data/test_random_wave2_final.csv, test_perturbed_wave2_final.csv
        B/data/test_random_final.csv, test_perturbed_final.csv   (canonical)
        B/data/perturbations_raw.csv                             (both waves)
        B/data/aligned_pool.csv                                  (721 rows)
        B/results/final_stats.json, final_stats_wave2.json, canonical_split.json

Run: python scripts/b2_finalize.py
"""

import csv
import json
import random
import shutil
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from lean_perturb import available_types  # noqa: E402

DATA = ROOT / "B" / "data"
RESULTS = ROOT / "B" / "results"
ARCHIVE = DATA / "_wave1"
TYPES = ("answer_shift", "equality_weaken")
SEED = 20261213
FIELDS = ["pair_id", "origin", "split", "condition", "label", "type",
          "informal_id", "formal_id", "informal", "formal",
          "anchor_id", "edit", "why_not_equivalent"]
WAVE1_FILES = ["test_random_final.csv", "test_perturbed_final.csv",
               "perturbations_raw.csv"]


def read_csv(path):
    with open(path, encoding="utf-8-sig", newline="") as handle:
        return list(csv.DictReader(handle))


def write_csv(path, rows, fields=FIELDS):
    with open(path, "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields, extrasaction="ignore")
        writer.writeheader()
        writer.writerows(rows)


def archive_wave1():
    """Move the frozen wave-1 files into B/data/_wave1 (first run only)."""
    ARCHIVE.mkdir(parents=True, exist_ok=True)
    for name in WAVE1_FILES:
        source = DATA / name
        target = ARCHIVE / name
        if target.exists():
            continue
        if not source.exists():
            raise SystemExit(f"neither {source} nor {target} exists")
        shutil.copy2(source, target)
        print(f"archived {name} -> {target.relative_to(ROOT)}")
    random_rows = read_csv(ARCHIVE / "test_random_final.csv")
    perturbed = read_csv(ARCHIVE / "test_perturbed_final.csv")
    if len(random_rows) != 240 or len(perturbed) != 480:
        raise SystemExit(f"unexpected wave-1 sizes: {len(random_rows)} / {len(perturbed)}")


def main():
    if not (DATA / "test_perturbed_wave2.csv").exists():
        print("ERROR: missing wave-2 build outputs; run scripts/b2_build.py", file=sys.stderr)
        return 1
    archive_wave1()

    pool = {row["problem_id"]: row
            for row in json.load(open(ROOT / "A" / "data" / "pool_clean_wave2.json",
                                      encoding="utf-8"))["rows"]}
    labels = {row["problem_id"]: row for row in read_csv(ROOT / "A" / "data" / "labels_wave2.csv")}
    verification = json.load(open(RESULTS / "lean_verification_wave2.json", encoding="utf-8"))
    failed = {item["pair_id"] for item in verification.get("errors", [])}
    build_perturbed = read_csv(DATA / "test_perturbed_wave2.csv")

    aligned = []
    for pid, row in pool.items():
        if labels[pid]["verdict"] != "aligned":
            continue
        kinds = available_types(row["formal_statement_clean"])
        if all(kind in kinds for kind in TYPES):
            aligned.append(pid)
    aligned.sort(key=lambda pid: int(labels[pid]["index"]))
    print(f"wave-2 candidate anchors: {len(aligned)}")

    kept, dropped = [], {}
    for pid in aligned:
        kinds = set()
        for kind in TYPES:
            pair_ids = [row["pair_id"] for row in build_perturbed
                        if row["anchor_id"] == pid and row["type"] == kind
                        and row["condition"] == "perturbed"]
            if pair_ids and all(item not in failed for item in pair_ids):
                kinds.add(kind)
        if len(kinds) == len(TYPES):
            kept.append(pid)
        else:
            dropped[pid] = sorted(kinds)
    kept.sort(key=lambda pid: int(labels[pid]["index"]))
    print(f"wave-2 anchors valid for every type: {len(kept)}")

    n_index = {pid: number for number, pid in enumerate(kept, start=1)}
    wave2_perturbed = []
    for kind in TYPES:
        wave2_perturbed += [{
            "pair_id": f"w2-{kind}-pos-{n_index[pid]:04d}",
            "origin": "wave2", "split": "test", "condition": "positive", "label": 1,
            "type": kind, "informal_id": pid, "formal_id": pid,
            "informal": pool[pid]["informal_statement"],
            "formal": pool[pid]["formal_statement_clean"],
            "anchor_id": pid, "edit": "", "why_not_equivalent": "",
        } for pid in kept]
        wave2_perturbed += [{**row, "origin": "wave2"} for row in build_perturbed
                            if row["type"] == kind and row["condition"] == "perturbed"
                            and row["anchor_id"] in set(kept)]

    rng = random.Random(SEED)
    pairs = set()
    guard = 0
    while len(pairs) < len(kept) and guard < len(kept) * 200:
        guard += 1
        left, right = rng.sample(kept, 2)
        pairs.add((left, right))
    wave2_random = [{
        "pair_id": f"w2-final-pos-{number:04d}",
        "origin": "wave2", "split": "test", "condition": "positive", "label": 1,
        "type": "", "informal_id": pid, "formal_id": pid,
        "informal": pool[pid]["informal_statement"],
        "formal": pool[pid]["formal_statement_clean"],
        "anchor_id": pid, "edit": "", "why_not_equivalent": "",
    } for number, pid in enumerate(kept, start=1)]
    for number, (left, right) in enumerate(sorted(pairs), start=1):
        wave2_random.append({
            "pair_id": f"w2-final-rand-{number:04d}",
            "origin": "wave2", "split": "test", "condition": "random_mismatch",
            "label": 0, "type": "", "informal_id": left, "formal_id": right,
            "informal": pool[left]["informal_statement"],
            "formal": pool[right]["formal_statement_clean"],
            "anchor_id": left, "edit": "", "why_not_equivalent": "",
        })

    write_csv(DATA / "test_random_wave2_final.csv", wave2_random)
    write_csv(DATA / "test_perturbed_wave2_final.csv", wave2_perturbed)

    # ---- canonical files: wave 1 first, then wave 2 --------------------
    wave1_random = [{**row, "origin": "wave1"}
                    for row in read_csv(ARCHIVE / "test_random_final.csv")]
    wave1_perturbed = [{**row, "origin": "wave1"}
                       for row in read_csv(ARCHIVE / "test_perturbed_final.csv")]
    random_rows = wave1_random + wave2_random
    perturbed_rows = wave1_perturbed + wave2_perturbed
    write_csv(DATA / "test_random_final.csv", random_rows)
    write_csv(DATA / "test_perturbed_final.csv", perturbed_rows)

    raw_wave1 = read_csv(ARCHIVE / "perturbations_raw.csv")
    raw_wave2 = read_csv(DATA / "perturbations_raw_wave2.csv")
    raw_fields = list(raw_wave1[0].keys())
    if "origin" not in raw_fields:
        raw_fields = raw_fields[:1] + ["origin"] + raw_fields[1:]
    raw_rows = [{**row, "origin": "wave1"} for row in raw_wave1] + \
               [{**row, "origin": "wave2"} for row in raw_wave2]
    write_csv(DATA / "perturbations_raw.csv", raw_rows, raw_fields)

    # ---- aligned pool: 721 rows, with the split each row belongs to -----
    archived_pool = ARCHIVE / "aligned_pool.csv"
    if not archived_pool.exists():
        shutil.copy2(DATA / "aligned_pool.csv", archived_pool)
    wave1_pool = read_csv(archived_pool)
    if len(wave1_pool) != 365:
        raise SystemExit(f"unexpected wave-1 aligned pool size: {len(wave1_pool)}")
    wave2_pool = []
    for pid, row in pool.items():
        if labels[pid]["verdict"] != "aligned":
            continue
        wave2_pool.append({
            "index": 700 + int(labels[pid]["index"]),
            "problem_id": pid,
            "split": "test" if pid in set(kept) else "reserve",
            "informal": row["informal_statement"],
            "formal": row["formal_statement_clean"],
        })
    write_csv(DATA / "aligned_pool.csv", wave1_pool + wave2_pool,
              ["index", "problem_id", "split", "informal", "formal"])

    # ---- splits ---------------------------------------------------------
    wave1_splits = json.load(open(ROOT / "B" / "splits.json", encoding="utf-8"))
    old_test_ids = sorted({row["informal_id"] for row in wave1_random if row["label"] == "1"})
    canonical = {
        "unit": "problem_id",
        "design": "two sampling waves; wave 2 is test-only so the enlarged test set "
                  "is out-of-sample for the model trained on wave 1",
        "train_ids": wave1_splits["train_ids"],
        "val_ids": wave1_splits["val_ids"],
        "test_ids": sorted(set(old_test_ids) | set(kept)),
        "wave1_test_ids": old_test_ids,
        "wave2_test_ids": sorted(kept),
        "wave2_reserve_ids": sorted(pid for pid in aligned if pid not in set(kept)),
        "sizes": {"train": len(wave1_splits["train_ids"]),
                  "val": len(wave1_splits["val_ids"]),
                  "test": len(set(old_test_ids) | set(kept))},
        "overlap_checks": {
            "train__test": len(set(wave1_splits["train_ids"]) & set(kept)),
            "val__test": len(set(wave1_splits["val_ids"]) & set(kept)),
        },
    }
    json.dump(canonical, open(RESULTS / "canonical_split.json", "w", encoding="utf-8"),
              ensure_ascii=False, indent=1)

    stats_wave2 = {
        "types": list(TYPES),
        "candidate_anchors": len(aligned),
        "n_anchors": len(kept),
        "dropped_anchors": dropped,
        "lean_verification": {"n": verification["n"],
                              "both_ok": verification["both_ok"],
                              "per_type": verification["per_type"],
                              "jobs": verification.get("jobs"),
                              "wall_seconds": verification.get("wall_seconds")},
        "new_sets": {
            "test_random": {"n": len(wave2_random), "positives": len(kept),
                            "negatives": len(pairs)},
            "test_perturbed": {
                "n": len(wave2_perturbed),
                "per_type": {kind: {
                    "positives": sum(1 for row in wave2_perturbed
                                     if row["type"] == kind and str(row["label"]) == "1"),
                    "negatives": sum(1 for row in wave2_perturbed
                                     if row["type"] == kind and str(row["label"]) == "0"),
                } for kind in TYPES},
            },
        },
    }
    json.dump(stats_wave2, open(RESULTS / "final_stats_wave2.json", "w", encoding="utf-8"),
              ensure_ascii=False, indent=1)

    combined = {
        "types": list(TYPES),
        "design": canonical["design"],
        "waves": {
            "wave1": {"anchors": len(old_test_ids),
                      "test_random": len(wave1_random),
                      "test_perturbed": len(wave1_perturbed),
                      "source": "B/data/_wave1/"},
            "wave2": {"anchors": len(kept),
                      "test_random": len(wave2_random),
                      "test_perturbed": len(wave2_perturbed),
                      "candidate_anchors": len(aligned),
                      "lean_verification": stats_wave2["lean_verification"]},
        },
        "n_anchors": len(old_test_ids) + len(kept),
        "test_random": {"n": len(random_rows),
                        "positives": sum(1 for row in random_rows if str(row["label"]) == "1"),
                        "negatives": sum(1 for row in random_rows if str(row["label"]) == "0")},
        "test_perturbed": {
            "n": len(perturbed_rows),
            "per_type": {kind: {
                "positives": sum(1 for row in perturbed_rows
                                 if row["type"] == kind and str(row["label"]) == "1"),
                "negatives": sum(1 for row in perturbed_rows
                                 if row["type"] == kind and str(row["label"]) == "0"),
            } for kind in TYPES},
        },
        "reserve_positives": len(canonical["wave2_reserve_ids"]),
        "checks": {
            "anchor_overlap_between_waves": len(set(old_test_ids) & set(kept)),
            "train_overlap_with_test": canonical["overlap_checks"],
        },
    }
    json.dump(combined, open(RESULTS / "final_stats.json", "w", encoding="utf-8"),
              ensure_ascii=False, indent=1)

    print(f"wave 2: {len(kept)} anchors -> {len(wave2_random)} random / "
          f"{len(wave2_perturbed)} perturbed pairs")
    print(f"canonical: {len(random_rows)} random pairs, {len(perturbed_rows)} perturbed pairs, "
          f"{combined['n_anchors']} anchors")
    print(f"overlap between waves: {combined['checks']['anchor_overlap_between_waves']} (must be 0)")
    return 0


if __name__ == "__main__":
    sys.exit(main())

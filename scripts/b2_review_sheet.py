"""Stage B (wave 2): build the human spot-check sheet for the new test anchors.

Only *new* wave-2 items are sampled (the Stage-B rows were already spot-checked
by hand). Two kinds of item, because they fail in different ways:

  * perturbation items  -- does the edited Lean statement still answer the
    informal problem? A rejected item means the controlled negative is not a
    negative (it is either equivalent or broken).
  * aligned-positive items -- is the new pool row really aligned? A rejected
    item means the new anchor is a noisy positive.

The sample is stratified (12 per perturbation type, 16 positives) and fixed by
seed, so it is reproducible and the sheet can be scored later.

Reads   B/data/test_random_wave2_final.csv
        B/data/test_perturbed_wave2_final.csv
Writes  B/review/wave2_spotcheck_40.md     (readable, verdict lines to fill in)
        B/review/wave2_spotcheck_40.csv    (same items, machine-scorable)
        B/review/wave2_spotcheck_40_meta.json

Run: python scripts/b2_review_sheet.py [--pert-per-type 12] [--positives 16]
"""

import argparse
import csv
import json
import random
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "B" / "data"
OUT = ROOT / "B" / "review"
SEED = 20261214


def read_csv(path):
    with open(path, encoding="utf-8-sig", newline="") as handle:
        return list(csv.DictReader(handle))


def main():
    parser = argparse.ArgumentParser(description="wave-2 human spot-check sheet")
    parser.add_argument("--pert-per-type", type=int, default=12)
    parser.add_argument("--positives", type=int, default=16)
    args = parser.parse_args()

    OUT.mkdir(parents=True, exist_ok=True)
    perturbed = read_csv(DATA / "test_perturbed_wave2_final.csv")
    random_rows = read_csv(DATA / "test_random_wave2_final.csv")
    rng = random.Random(SEED)

    by_type = defaultdict(list)
    for row in perturbed:
        if row["condition"] == "perturbed":
            by_type[row["type"]].append(row)
    chosen = []
    for kind in sorted(by_type):
        pool = sorted(by_type[kind], key=lambda row: row["pair_id"])
        chosen += rng.sample(pool, min(args.pert_per_type, len(pool)))
    positives = [row for row in random_rows if row["condition"] == "positive"]
    positives = rng.sample(sorted(positives, key=lambda row: row["pair_id"]),
                           min(args.positives, len(positives)))

    items = []
    for number, row in enumerate(chosen, start=1):
        items.append({
            "item_id": f"P{number:02d}",
            "kind": "perturbation",
            "type": row["type"],
            "problem_id": row["anchor_id"],
            "pair_id": row["pair_id"],
            "edit": row["edit"],
            "informal": row["informal"],
            "formal_original": "",
            "formal_variant": row["formal"],
            "why_not_equivalent": row["why_not_equivalent"],
            "expected": "OK",
        })
    # attach the original statement to each perturbation item
    originals = {row["pair_id"]: row for row in perturbed if row["condition"] == "positive"}
    for item in items:
        kind = item["type"]
        anchor = item["problem_id"]
        match = [row for row in originals.values()
                 if row["anchor_id"] == anchor and row["type"] == kind]
        item["formal_original"] = match[0]["formal"] if match else ""

    for number, row in enumerate(positives, start=1):
        items.append({
            "item_id": f"A{number:02d}",
            "kind": "aligned_positive",
            "type": "",
            "problem_id": row["anchor_id"],
            "pair_id": row["pair_id"],
            "edit": "",
            "informal": row["informal"],
            "formal_original": row["formal"],
            "formal_variant": "",
            "why_not_equivalent": "",
            "expected": "aligned",
        })

    lines = [
        "# wave 2 人工抽查（40 条）",
        "",
        f"从 wave 2 新增测试集里按 seed={SEED} 抽样："
        f"扰动负例 {len(chosen)} 条（每类 {args.pert_per_type} 条，"
        f"P01–P{len(chosen):02d}）+ 对齐正例 {len(positives)} 条"
        f"（A01–A{len(positives):02d}）。这些条目此前**没有经过人工判读**。",
        "",
        "## 怎么判",
        "",
        "**P 组（扰动负例）**：只看两件事——",
        "",
        "1. 扰动后的 Lean 是否**仍然**表达题面？若是 → 这条负例无效（记 `无效`）；",
        "2. 若不是，改动是否**只动了这一处**、且确实改变了数学含义？→ 记 `OK`。",
        "",
        "**A 组（对齐正例）**：按 `A/labels/JUDGE_INSTRUCTIONS.md` 的口径判 "
        "`aligned` / `weak` / `partial` / `misaligned` / `malformed`。"
        "这一组的目的是抽查新池子的标注质量（Stage-B 的人工校准是 binary 94%）。",
        "",
        "判不了的写 `?` 并写一句原因即可，不用勉强。填完跑 "
        "`python scripts/b2_review_score.py` 就能出统计。",
        "",
        "---",
        "",
    ]
    for item in items:
        lines.append(f"## {item['item_id']} · `{item['problem_id']}` · "
                     f"{item['kind']}" + (f" · {item['type']}" if item["type"] else ""))
        lines.append("")
        if item["edit"]:
            lines.append(f"edit: `{item['edit']}`")
            lines.append("")
        lines.append("**Informal**")
        lines.append("")
        lines.append("```text")
        lines.append(item["informal"])
        lines.append("```")
        lines.append("")
        lines.append("**Lean（原句）**")
        lines.append("")
        lines.append("```lean")
        lines.append(item["formal_original"])
        lines.append("```")
        lines.append("")
        if item["formal_variant"]:
            lines.append("**Lean（扰动后）**")
            lines.append("")
            lines.append("```lean")
            lines.append(item["formal_variant"])
            lines.append("```")
            lines.append("")
            if item["why_not_equivalent"]:
                lines.append(f"生成器理由：{item['why_not_equivalent']}")
                lines.append("")
        lines.append("verdict: ")
        lines.append("")
        lines.append("---")
        lines.append("")

    (OUT / "wave2_spotcheck_40.md").write_text("\n".join(lines), encoding="utf-8")

    fields = ["item_id", "kind", "type", "problem_id", "pair_id", "edit", "expected",
              "verdict", "note", "informal", "formal_original", "formal_variant",
              "why_not_equivalent"]
    with open(OUT / "wave2_spotcheck_40.csv", "w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        for item in items:
            writer.writerow({**item, "verdict": "", "note": ""})

    meta = {
        "seed": SEED,
        "n_perturbation": len(chosen),
        "n_aligned_positive": len(positives),
        "per_type": dict(Counter(item["type"] for item in chosen)),
        "n_new_tested": len(perturbed) + len(random_rows),
        "files": ["wave2_spotcheck_40.md", "wave2_spotcheck_40.csv"],
        "note": "only new wave-2 items are sampled; expected verdicts are the "
                "construction intent, not ground truth",
    }
    json.dump(meta, open(OUT / "wave2_spotcheck_40_meta.json", "w", encoding="utf-8"),
              ensure_ascii=False, indent=1)
    print(f"wrote {OUT / 'wave2_spotcheck_40.md'} ({len(items)} items: "
          f"{len(chosen)} perturbations + {len(positives)} positives)")
    return 0


if __name__ == "__main__":
    sys.exit(main())

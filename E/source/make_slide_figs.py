# -*- coding: utf-8 -*-
"""Large-font figures for the slide decks (EN and ZH)."""
import os

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from matplotlib import font_manager

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
OUT = os.path.dirname(os.path.abspath(__file__))

C_RAND = "#2f6f9f"
C_PERT = "#c0392b"
C_COS = "#9aa0a6"
C_MLP = "#1b3b5f"
C_POS = "#2e7d4f"

font_manager.fontManager.addfont(r"C:\Windows\Fonts\times.ttf")
font_manager.fontManager.addfont(r"C:\Windows\Fonts\simhei.ttf")


def style(lang):
    plt.rcParams.update({
        "font.family": "sans-serif" if lang == "zh" else "serif",
        "font.sans-serif": ["SimHei"] if lang == "zh" else ["Times New Roman"],
        "font.serif": ["Times New Roman"],
        "axes.unicode_minus": False,
        "font.size": 13,
        "axes.labelsize": 13,
        "xtick.labelsize": 12,
        "ytick.labelsize": 12,
        "legend.fontsize": 11,
        "axes.linewidth": 0.9,
        "axes.spines.top": False,
        "axes.spines.right": False,
        "savefig.dpi": 300,
    })


def load_json():
    import json
    d = json.load(open(os.path.join(ROOT, "D", "results", "d_analysis.json")))
    rows = json.load(open(os.path.join(ROOT, "C", "results", "test_rows.json")))
    rp = np.load(os.path.join(ROOT, "C", "results", "random_probs.npy"))
    pp = np.load(os.path.join(ROOT, "C", "results", "pert_probs.npy"))
    return d, rows, rp, pp


def slide_main(lang):
    style(lang)
    d = load_json()[0]
    labels = (["MLP / random", "Cosine / random", "MLP / perturbed", "Cosine / perturbed"]
              if lang == "en" else
              ["MLP / 随机错配", "余弦 / 随机错配", "MLP / 受控扰动", "余弦 / 受控扰动"])
    vals = [d["mlp"]["test_random"]["accuracy"], d["cosine"]["test_random"]["accuracy"],
            d["mlp"]["test_perturbed"]["accuracy"], d["cosine"]["test_perturbed"]["accuracy"]]
    cis = [d["mlp"]["test_random"]["accuracy_ci95"], d["cosine"]["test_random"]["accuracy_ci95"],
           d["mlp"]["test_perturbed"]["accuracy_ci95"], d["cosine"]["test_perturbed"]["accuracy_ci95"]]
    colors = [C_MLP, C_COS, C_MLP, C_COS]
    fig, ax = plt.subplots(figsize=(6.2, 3.0))
    y = np.arange(4)[::-1]
    bars = ax.barh(y, vals, height=0.62, color=colors, edgecolor="none")
    for yi, v, ci in zip(y, vals, cis):
        ax.errorbar(v, yi, xerr=[[v - ci[0]], [ci[1] - v]], fmt="none", ecolor="#333333",
                    elinewidth=1.0, capsize=4)
        ax.text(ci[1] + 0.02, yi, f"{v:.3f}", va="center", fontsize=13, fontweight="bold")
    ax.axvline(0.5, color="#777777", lw=0.9, ls=(0, (3, 2)))
    ax.text(0.505, -0.62, "chance", fontsize=11, color="#777777")
    ax.set_yticks(y, labels)
    ax.set_xlim(0.4, 1.06)
    ax.set_xlabel("Accuracy" if lang == "en" else "准确率")
    ax.spines["left"].set_visible(False)
    ax.tick_params(axis="y", length=0)
    fig.tight_layout()
    fig.savefig(os.path.join(OUT, f"slide_main_{lang}.png"), bbox_inches="tight", pad_inches=0.03)
    plt.close(fig)


def slide_embed(lang):
    style(lang)
    a, b, c, m, _ = __import__("make_figure_helpers").embedding_arrays(ROOT) if False else (None,) * 5
    # compute directly
    z = np.load(os.path.join(ROOT, "B", "vectors", "test_perturbed.npz"), allow_pickle=True)
    inf, form, y = z["informal"], z["formal"], z["y"]
    types = z["types"].astype(str)

    def key(v):
        return np.round(v, 5).tobytes()

    def cos(u, v):
        return float(np.dot(u, v) / (np.linalg.norm(u) * np.linalg.norm(v)))

    pos, neg = {}, {}
    for i in range(len(y)):
        k = (types[i], key(inf[i]))
        (pos if y[i] == 1 else neg)[k] = i
    pert = [cos(form[i], form[neg[k]]) for k, i in pos.items() if k in neg]
    inf_formal = [cos(inf[i], form[i]) for k, i in pos.items() if k in neg]
    zr = np.load(os.path.join(ROOT, "B", "vectors", "test_random.npz"), allow_pickle=True)
    ir, fr, yr = zr["informal"], zr["formal"], zr["y"]
    pid, nid = {}, {}
    for i in range(len(yr)):
        (pid if yr[i] == 1 else nid)[key(ir[i])] = i
    mism = [cos(fr[i], fr[nid[k]]) for k, i in pid.items() if k in nid]

    groups = ([(mism, "mismatched pair"), (inf_formal, "informal vs formal"), (pert, "perturbed pair")]
              if lang == "en" else
              [(mism, "随机错配对"), (inf_formal, "非形式 vs 形式"), (pert, "受控扰动对")])
    colors = [C_PERT, "#6b7280", C_RAND]
    fig, ax = plt.subplots(figsize=(6.2, 3.2))
    rng = np.random.default_rng(1)
    for yi, ((vals, label), col) in enumerate(zip(groups, colors)):
        yj = yi + rng.uniform(-0.16, 0.16, size=len(vals))
        ax.scatter(vals, yj, s=8, color=col, alpha=0.35, linewidths=0)
        ax.plot([np.mean(vals)] * 2, [yi - 0.30, yi + 0.30], color=col, lw=2.4)
        ax.text(np.mean(vals), yi + 0.40, f"{np.mean(vals):.3f}", fontsize=14, color=col,
                ha="center", fontweight="bold")
    ax.set_yticks(range(3), [g[1] for g in groups])
    ax.set_xlim(0.2, 1.02)
    ax.set_ylim(-0.6, 2.9)
    ax.set_xlabel("cosine similarity" if lang == "en" else "余弦相似度")
    ax.tick_params(axis="y", length=0)
    ax.spines["left"].set_visible(False)
    fig.tight_layout()
    fig.savefig(os.path.join(OUT, f"slide_embed_{lang}.png"), bbox_inches="tight", pad_inches=0.03)
    plt.close(fig)


def slide_taxonomy(lang):
    style(lang)
    labels = (["encoding bug", "false claim", "conclusion mismatch", "partial formalization", "vacuous"]
              if lang == "en" else
              ["编码缺陷", "虚假命题", "结论不符", "部分形式化", "空转"])
    vals = [29, 26, 20, 18, 17]
    fig, ax = plt.subplots(figsize=(5.6, 2.5))
    y = np.arange(5)[::-1]
    ax.barh(y, vals, height=0.6, color=C_PERT, edgecolor="none")
    for yi, v in zip(y, vals):
        ax.text(v + 0.5, yi, str(v), va="center", fontsize=14, fontweight="bold")
    ax.set_yticks(y, labels)
    ax.set_xlim(0, 34)
    ax.set_xlabel("pairs (of 200); multi-label" if lang == "en" else "条数（共 200 条，可多标签）")
    ax.tick_params(axis="y", length=0)
    ax.spines["left"].set_visible(False)
    fig.tight_layout()
    fig.savefig(os.path.join(OUT, f"slide_taxonomy_{lang}.png"), bbox_inches="tight", pad_inches=0.03)
    plt.close(fig)


def slide_scores(lang):
    style(lang)
    d, rows, rp, pp = load_json()
    fig, axes = plt.subplots(1, 2, figsize=(6.4, 2.6), sharey=True)
    for ax, scores, labels, title in [
        (axes[0], rp, np.array(rows["random"]["y"]),
         "random mismatches" if lang == "en" else "随机错配"),
        (axes[1], pp, np.array(rows["perturbed"]["y"]),
         "controlled perturbations" if lang == "en" else "受控扰动"),
    ]:
        ax.hist(scores[labels == 0], bins=np.linspace(-12, 22, 34), color=C_PERT, alpha=0.45,
                lw=0, density=True, label="negative" if lang == "en" else "负例")
        ax.hist(scores[labels == 1], bins=np.linspace(-12, 22, 34), color=C_POS, alpha=0.45,
                lw=0, density=True, label="positive" if lang == "en" else "正例")
        ax.axvline(d["mlp_threshold"], color="#333333", lw=0.9, ls=(0, (3, 2)))
        ax.set_xlim(-12, 22)
        ax.set_yticks([])
        ax.set_title(title, fontsize=14)
        ax.set_xlabel("MLP logit")
        ax.spines["left"].set_visible(False)
        ax.text(0.03, 0.86, f"acc {np.mean((scores > d['mlp_threshold']) == labels):.2f}",
                transform=ax.transAxes, fontsize=12)
    axes[0].legend(frameon=False, fontsize=11, loc="upper right")
    fig.tight_layout()
    fig.savefig(os.path.join(OUT, f"slide_scores_{lang}.png"), bbox_inches="tight", pad_inches=0.03)
    plt.close(fig)


if __name__ == "__main__":
    for lang in ("en", "zh"):
        slide_main(lang)
        slide_embed(lang)
        slide_taxonomy(lang)
        slide_scores(lang)
    print("slide figures done")

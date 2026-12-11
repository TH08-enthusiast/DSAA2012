"""Generate paper figures from C/D result artifacts (English labels)."""
import json
import os

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from matplotlib import font_manager

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
OUT = os.path.join(ROOT, "E", "figs")
os.makedirs(OUT, exist_ok=True)

FONTS = r"C:\Windows\Fonts"
for f in ("times.ttf", "timesbd.ttf", "timesi.ttf"):
    font_manager.fontManager.addfont(os.path.join(FONTS, f))
plt.rcParams.update({
    "font.family": "serif",
    "font.serif": ["Times New Roman"],
    "mathtext.fontset": "stix",
    "font.size": 8,
    "axes.labelsize": 8,
    "axes.titlesize": 8.5,
    "xtick.labelsize": 7.5,
    "ytick.labelsize": 7.5,
    "legend.fontsize": 7,
    "axes.linewidth": 0.6,
    "xtick.major.width": 0.6,
    "ytick.major.width": 0.6,
    "axes.spines.top": False,
    "axes.spines.right": False,
    "savefig.dpi": 400,
})

C_RAND = "#2f6f9f"
C_PERT = "#c0392b"
C_COS = "#9aa0a6"
C_MLP = "#1b3b5f"
C_POS = "#2e7d4f"


def load():
    d = json.load(open(os.path.join(ROOT, "D", "results", "d_analysis.json")))
    rp = np.load(os.path.join(ROOT, "C", "results", "random_probs.npy"))
    pp = np.load(os.path.join(ROOT, "C", "results", "pert_probs.npy"))
    rows = json.load(open(os.path.join(ROOT, "C", "results", "test_rows.json")))
    return d, rp, pp, rows


def fig1_col(d, rp, pp, rows):
    fig = plt.figure(figsize=(3.1, 3.35))
    gs = fig.add_gridspec(3, 1, height_ratios=[0.95, 0.85, 0.85], hspace=0.95,
                          left=0.16, right=0.97, top=0.94, bottom=0.10)
    ax = fig.add_subplot(gs[0])
    conds = ["Random", "Perturbed"]
    cos = [d["cosine"]["test_random"]["accuracy"], d["cosine"]["test_perturbed"]["accuracy"]]
    cos_ci = [d["cosine"]["test_random"]["accuracy_ci95"], d["cosine"]["test_perturbed"]["accuracy_ci95"]]
    mlp = [d["mlp"]["test_random"]["accuracy"], d["mlp"]["test_perturbed"]["accuracy"]]
    mlp_ci = [d["mlp"]["test_random"]["accuracy_ci95"], d["mlp"]["test_perturbed"]["accuracy_ci95"]]
    x = np.arange(2)
    w = 0.30
    ax.bar(x - w / 2, cos, w, color=C_COS, edgecolor="none", label="Cosine")
    ax.bar(x + w / 2, mlp, w, color=C_MLP, edgecolor="none", label="MLP")
    ax.errorbar(x - w / 2, cos, yerr=[[v - c[0] for v, c in zip(cos, cos_ci)],
                                      [c[1] - v for v, c in zip(cos, cos_ci)]],
                fmt="none", ecolor="#333333", elinewidth=0.7, capsize=1.8)
    ax.errorbar(x + w / 2, mlp, yerr=[[v - c[0] for v, c in zip(mlp, mlp_ci)],
                                      [c[1] - v for v, c in zip(mlp, mlp_ci)]],
                fmt="none", ecolor="#333333", elinewidth=0.7, capsize=1.8)
    ax.axhline(0.5, color="#999999", lw=0.6, ls=(0, (3, 2)))
    ax.set_xticks(x, conds)
    ax.set_xlim(-0.5, 1.95)
    ax.set_ylim(0.4, 1.05)
    ax.set_ylabel("Accuracy")
    ax.set_title("(a) Accuracy by condition", pad=3, loc="left")
    ax.legend(frameon=False, loc="upper right", handlelength=0.8, borderaxespad=0.0,
              labelspacing=0.15, fontsize=6.2)
    ax.annotate("", xy=(1.38, 0.51), xytext=(1.38, 0.895),
                arrowprops=dict(arrowstyle="<->", lw=0.6, color="#555555", shrinkA=0, shrinkB=0))
    ax.text(1.44, 0.70, "gap 0.40", fontsize=6.0, rotation=90, va="center", ha="left")

    def panel(ax, scores, labels, title, legend=False):
        pos, neg = scores[labels == 1], scores[labels == 0]
        bins = np.linspace(-12, 22, 40)
        ax.hist(neg, bins=bins, color=C_PERT, alpha=0.45, lw=0, density=True, label="negative")
        ax.hist(pos, bins=bins, color=C_POS, alpha=0.45, lw=0, density=True, label="positive")
        ax.axvline(d["mlp_threshold"], color="#333333", lw=0.6, ls=(0, (3, 2)))
        ax.set_xlim(-12, 22)
        ax.set_yticks([])
        ax.set_xlabel("MLP logit", labelpad=1)
        ax.set_title(title, pad=3, loc="left")
        ax.spines["left"].set_visible(False)
        ax.text(0.02, 0.84, f"acc {np.mean((scores > d['mlp_threshold']) == labels):.2f}",
                transform=ax.transAxes, fontsize=6.2)
        if legend:
            ax.legend(frameon=False, loc="upper right", handlelength=0.8,
                      borderaxespad=0.0, labelspacing=0.15, fontsize=6.2)

    panel(fig.add_subplot(gs[1]), rp, np.array(rows["random"]["y"]), "(b) Random mismatches", True)
    panel(fig.add_subplot(gs[2]), pp, np.array(rows["perturbed"]["y"]), "(c) Controlled perturbations")
    fig.savefig(os.path.join(OUT, "fig1_col.png"), bbox_inches="tight", pad_inches=0.02)
    fig.savefig(os.path.join(OUT, "fig1_col.pdf"), bbox_inches="tight", pad_inches=0.02)
    plt.close(fig)


def fig1(d, rp, pp, rows):
    fig, axes = plt.subplots(1, 3, figsize=(6.5, 2.0),
                             gridspec_kw={"width_ratios": [0.95, 1.22, 1.22], "wspace": 0.34})
    ax = axes[0]
    cos = [d["cosine"]["test_random"]["accuracy"], d["cosine"]["test_perturbed"]["accuracy"]]
    cos_ci = [d["cosine"]["test_random"]["accuracy_ci95"], d["cosine"]["test_perturbed"]["accuracy_ci95"]]
    mlp = [d["mlp"]["test_random"]["accuracy"], d["mlp"]["test_perturbed"]["accuracy"]]
    mlp_ci = [d["mlp"]["test_random"]["accuracy_ci95"], d["mlp"]["test_perturbed"]["accuracy_ci95"]]
    x = np.arange(2)
    w = 0.32
    ax.bar(x - w / 2, cos, w, color=C_COS, edgecolor="none", label="Cosine")
    ax.bar(x + w / 2, mlp, w, color=C_MLP, edgecolor="none", label="MLP")
    ax.errorbar(x - w / 2, cos, yerr=[[v - c[0] for v, c in zip(cos, cos_ci)],
                                      [c[1] - v for v, c in zip(cos, cos_ci)]],
                fmt="none", ecolor="#333333", elinewidth=0.8, capsize=2)
    ax.errorbar(x + w / 2, mlp, yerr=[[v - c[0] for v, c in zip(mlp, mlp_ci)],
                                      [c[1] - v for v, c in zip(mlp, mlp_ci)]],
                fmt="none", ecolor="#333333", elinewidth=0.8, capsize=2)
    ax.axhline(0.5, color="#999999", lw=0.7, ls=(0, (3, 2)))
    ax.text(1.73, 0.525, "chance", fontsize=6.2, color="#777777", ha="right")
    ax.set_xticks(x, ["Random", "Perturbed"])
    ax.set_xlim(-0.55, 1.75)
    ax.set_ylim(0.4, 1.02)
    ax.set_ylabel("Accuracy")
    ax.set_title("(a) Two test conditions", pad=5)
    ax.legend(frameon=False, loc="upper right", handlelength=0.9, borderaxespad=0.1,
              ncol=1, labelspacing=0.2)
    y0, y1 = 0.505, 0.885
    ax.annotate("", xy=(1.42, y1), xytext=(1.42, y0),
                arrowprops=dict(arrowstyle="<->", lw=0.7, color="#555555",
                                shrinkA=0, shrinkB=0))
    ax.text(1.50, (y0 + y1) / 2, "gap 0.40", fontsize=6.3, rotation=90,
            va="center", ha="left", color="#333333")

    def score_panel(ax, scores, labels, title, legend=False, note=None):
        pos, neg = scores[labels == 1], scores[labels == 0]
        bins = np.linspace(-12, 22, 40)
        ax.hist(neg, bins=bins, color=C_PERT, alpha=0.45, lw=0, density=True,
                label="negative")
        ax.hist(pos, bins=bins, color=C_POS, alpha=0.45, lw=0, density=True,
                label="positive")
        ax.axvline(d["mlp_threshold"], color="#333333", lw=0.7, ls=(0, (3, 2)))
        ax.set_xlim(-12, 22)
        ax.set_ylim(0, 0.21)
        ax.set_yticks([])
        ax.set_xlabel("MLP logit")
        ax.set_title(title, pad=5)
        ax.spines["left"].set_visible(False)
        acc = np.mean((scores > d["mlp_threshold"]) == labels)
        ax.text(0.02, 0.86, f"acc {acc:.2f}", transform=ax.transAxes, fontsize=6.6)
        if legend:
            ax.legend(frameon=False, loc="upper right", handlelength=0.9,
                      borderaxespad=0.1, labelspacing=0.2)
        if note:
            ax.text(0.03, 0.52, note, transform=ax.transAxes, ha="left", va="center",
                    fontsize=6.2, color="#333333", linespacing=1.2)

    score_panel(axes[1], rp, np.array(rows["random"]["y"]), "(b) Random mismatches", legend=True)
    score_panel(axes[2], pp, np.array(rows["perturbed"]["y"]), "(c) Controlled perturbations")
    fig.savefig(os.path.join(OUT, "fig1_main.png"), bbox_inches="tight", pad_inches=0.02)
    fig.savefig(os.path.join(OUT, "fig1_main.pdf"), bbox_inches="tight", pad_inches=0.02)
    plt.close(fig)


def _cos(a, b):
    return float(np.dot(a, b) / (np.linalg.norm(a) * np.linalg.norm(b)))


def _key(v):
    return np.round(v, 5).tobytes()


def embedding_arrays():
    z = np.load(os.path.join(ROOT, "B", "vectors", "test_perturbed.npz"), allow_pickle=True)
    inf, form, y = z["informal"], z["formal"], z["y"]
    types = z["types"].astype(str)
    pos, neg = {}, {}
    for i in range(len(y)):
        k = (types[i], _key(inf[i]))
        (pos if y[i] == 1 else neg)[k] = i
    d_orig_pert, d_inf_orig, d_inf_pert = [], [], []
    for k, i in pos.items():
        if k not in neg:
            continue
        j = neg[k]
        d_orig_pert.append(_cos(form[i], form[j]))
        d_inf_orig.append(_cos(inf[i], form[i]))
        d_inf_pert.append(_cos(inf[i], form[j]))
    zr = np.load(os.path.join(ROOT, "B", "vectors", "test_random.npz"), allow_pickle=True)
    ir, fr, yr = zr["informal"], zr["formal"], zr["y"]
    pidx, nidx = {}, {}
    for i in range(len(yr)):
        k = _key(ir[i])
        (pidx if yr[i] == 1 else nidx)[k] = i
    mism, mism_inf = [], []
    for k, i in pidx.items():
        if k in nidx:
            j = nidx[k]
            mism.append(_cos(fr[i], fr[j]))
            mism_inf.append(_cos(ir[i], fr[j]))
    return np.array(d_orig_pert), np.array(d_inf_orig), np.array(d_inf_pert), np.array(mism), np.array(mism_inf)


def fig2():
    a, b, c, m, m_inf = embedding_arrays()
    print("orig-pert %.4f  inf-orig %.4f  inf-pert %.4f  orig-mismatch %.4f  inf-mismatch %.4f  n=%d" %
          (a.mean(), b.mean(), c.mean(), m.mean(), m_inf.mean(), len(a)))
    rng = np.random.default_rng(1)
    groups = [
        (m, "original vs. mismatched\nformal"),
        (b, "informal vs. matched\nformal"),
        (a, "original vs. perturbed\nformal (same anchor)"),
    ]
    fig, ax = plt.subplots(figsize=(3.25, 1.75))
    colors = [C_PERT, "#6b7280", C_RAND]
    for yi, ((vals, label), col) in enumerate(zip(groups, colors)):
        yj = yi + rng.uniform(-0.13, 0.13, size=len(vals))
        ax.scatter(vals, yj, s=3.0, color=col, alpha=0.35, linewidths=0)
        ax.plot([np.median(vals)] * 2, [yi - 0.26, yi + 0.26], color=col, lw=1.4, solid_capstyle="butt")
        ax.text(np.median(vals) + 0.012, yi + 0.33, f"{np.mean(vals):.3f}", fontsize=6.5,
                color=col, va="bottom")
    ax.set_yticks(range(3), ["orig. vs mismatched\nformal", "informal vs\nmatched formal",
                             "orig. vs perturbed\n(same anchor)"])
    ax.set_xlim(0.2, 1.02)
    ax.set_ylim(-0.45, 2.75)
    ax.set_xlabel("Cosine similarity of frozen UniXcoder embeddings")
    ax.tick_params(axis="y", length=0)
    ax.spines["left"].set_visible(False)
    fig.savefig(os.path.join(OUT, "fig2_embedding.png"), bbox_inches="tight", pad_inches=0.02)
    fig.savefig(os.path.join(OUT, "fig2_embedding.pdf"), bbox_inches="tight", pad_inches=0.02)
    plt.close(fig)


def fig3_learning():
    ab = json.load(open(os.path.join(ROOT, "C", "results", "ablations.json")))
    lc = ab["learning_curve"]
    n = [r["n_positives"] for r in lc]
    r = [r["random_accuracy"] for r in lc]
    p = [r["perturbed_accuracy"] for r in lc]
    rs = [r["random_std"] for r in lc]
    ps = [r["perturbed_std"] for r in lc]
    fig, ax = plt.subplots(figsize=(3.25, 1.6))
    ax.errorbar(n, r, yerr=rs, marker="o", ms=3, lw=1.0, color=C_MLP, capsize=2, label="random mismatches")
    ax.errorbar(n, p, yerr=ps, marker="s", ms=3, lw=1.0, color=C_PERT, capsize=2, label="controlled perturbations")
    ax.axhline(0.5, color="#999999", lw=0.6, ls=(0, (3, 2)))
    ax.set_xlabel("Number of clean training positives")
    ax.set_ylabel("Test accuracy")
    ax.set_ylim(0.45, 0.96)
    ax.legend(frameon=False, fontsize=6.4, loc="center right")
    fig.savefig(os.path.join(OUT, "fig3_learning.png"), bbox_inches="tight", pad_inches=0.02)
    plt.close(fig)


if __name__ == "__main__":
    d, rp, pp, rows = load()
    fig1_col(d, rp, pp, rows)
    fig1(d, rp, pp, rows)
    fig2()
    fig3_learning()
    print("figures written to", OUT)

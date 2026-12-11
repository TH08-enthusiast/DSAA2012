# -*- coding: utf-8 -*-
"""Generate report_en.tex from content_en.py for the official NeurIPS style.

Run:  python build_report_tex.py
Then: E/_tex/pdflatex.cmd -interaction=nonstopmode report_en.tex  (twice)
"""
import importlib
import json
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
LOGF = ROOT / "E" / "report" / "report_en.tex"

ENTITIES = [
    ("&#8211;", "--"), ("&#8212;", "---"), ("&#8804;", r"$\le$"), ("&#8594;", r"$\to$"),
    ("&#215;", r"$\times$"), ("&#8722;", r"$- $"), ("&#8469;", r"$\mathbb{N}$"),
    ("&#954;", r"$\kappa$"), ("&#960;", r"$\pi$"), ("&#8776;", r"$\approx$"),
    ("&#177;", r"$\pm$"), ("&#183;", r"$\cdot$"), ("&#8217;", "'"),
    ("&#8220;", "``"), ("&#8221;", "''"), ("&nbsp;", "~"),
    ("&amp;", "&"), ("&lt;", "<"), ("&gt;", ">"),
]
TAG_MAP = {"<i>": r"\textit{", "</i>": "}", "<b>": r"\textbf{", "</b>": "}",
           "<sub>": r"$_{", "</sub>": "}$", "<super>": r"\textsuperscript{", "</super>": "}"}
TAG_RE = re.compile(r"(</?(?:i|b|sub|super)>)")
SENT_RE = re.compile(r"\x01(\d+)\x01")


def esc(s):
    s = s.replace("\\", r"\textbackslash{}")
    s = s.replace("&", r"\&").replace("%", r"\%").replace("#", r"\#")
    s = s.replace("_", r"\_").replace("{", r"\{").replace("}", r"\}")
    s = s.replace("~", r"\textasciitilde{}").replace("^", r"\textasciicircum{}")
    return s


def conv(s):
    """Convert reportlab-style inline markup to LaTeX."""
    s = str(s)
    for i, (ent, _) in enumerate(ENTITIES):
        s = s.replace(ent, f"\x01{i}\x01")
    out = []
    for tok in TAG_RE.split(s):
        if tok in TAG_MAP:
            out.append(TAG_MAP[tok])
        else:
            out.append(esc(tok))
    s = "".join(out)
    return SENT_RE.sub(lambda m: ENTITIES[int(m.group(1))][1], s)


def para(s):
    return conv(s)


# ---------------------------------------------------------------- tables
def wrap_tab(cols, rows, caption, label, wide=False, size="\\small"):
    env = "table*" if wide else "table"
    width = "\\textwidth" if wide else "\\columnwidth"
    body = " \\\\\n".join(" & ".join(r) for r in rows)
    return ("\\begin{%s}[t]\n\\centering\n%s\n\\resizebox{%s}{!}{%%\n"
            "\\begin{tabular}{%s}\n\\toprule\n%s \\\\\n\\bottomrule\n\\end{tabular}}\n"
            "\\caption{%s}\n\\label{%s}\n\\end{%s}\n"
            % (env, size, width, cols, body, caption, label, env))


def tab_main():
    rows = [
        ("Condition", "Acc.", "95\\% CI", "AUROC", "TP/FP/TN/FN"),
        ("Cosine / random", "0.888", "0.865--0.909", "0.943", "341/27/378/64"),
        ("Cosine / perturbed", "0.502", "0.478--0.525", "0.498", "682/679/131/128"),
        ("MLP / random", "\\textbf{0.900}", "0.879--0.920", "\\textbf{0.968}", "375/51/354/30"),
        ("MLP / perturbed", "\\textbf{0.499}", "0.475--0.524", "\\textbf{0.504}", "750/752/58/60"),
        ("MLP gap", "+0.401", "0.370--0.433", "--", "--"),
    ]
    return wrap_tab("lcccc", rows,
                    "Main results on the 405 anchors (810 random pairs; 1,620 perturbed pairs). Intervals are "
                    "95\\% bootstrap intervals.", "tab:main")


def tab_surface():
    rows = [
        ("Detector", "Random acc.", "Perturbed acc.", "Perturbed AUROC"),
        ("Cosine", "0.888", "0.502", "0.498"),
        ("MLP (5 seeds)", "0.900", "0.499", "0.504"),
        ("Surface LR", "0.920", "0.498", "0.500"),
        ("$\\le$ rule", "--", "0.740", "--"),
    ]
    return wrap_tab("lccc", rows,
                    "Surface baseline. A logistic regression on ten surface features (token and "
                    "character-trigram Jaccard, length ratio, numeric overlap, and Lean-symbol flags) "
                    "trained on the same split, plus a one-line $\\le$-presence rule.",
                    "tab:surface")


def tab_taxonomy():
    rows = [
        ("encoding bug", "Lean statement mis-encodes the problem (e.g. $\\mathbb{N}$ division)", "29"),
        ("false claim", "The asserted proposition is false", "26"),
        ("conclusion mismatch", "True theorem, but not the asked conclusion", "20"),
        ("partial formalization", "Only a necessary condition or a sub-problem", "18"),
        ("vacuous", "True but empty: degenerate instantiation or unsatisfiable premise", "17"),
        ("condition loss", "Dropped hypothesis or domain restriction", "8"),
        ("semantic drift", "Statement drifted to a related but different claim", "8"),
        ("weak claim", "Weakened assertion (inequality instead of equality)", "4"),
        ("missing step", "An essential step or conversion is omitted", "1"),
    ]
    return wrap_tab("lp{9cm}c", rows,
                    "Audit error taxonomy (multi-label; a pair may have several).", "tab:taxonomy",
                    wide=True)


def tab_perseed():
    c = json.loads((ROOT / "C" / "results" / "c_results.json").read_text(encoding="utf-8"))
    rows = [("Seed", "Random acc.", "Perturbed acc.", "Gap")]
    for s_ in c["mlp"]["per_seed"]:
        rows.append((str(s_["seed"]), f"{s_['test_random']['accuracy']:.3f}",
                     f"{s_['test_perturbed']['accuracy']:.3f}", f"+{s_['gap']['gap_mean']:.3f}"))
    return wrap_tab("lccc", rows, "Per-seed test accuracy (threshold fixed on validation).",
                    "tab:perseed")


def tab_ablation():
    rows = [
        ("Setting", "Random", "Perturbed", "Gap"),
        (r"\textit{answer\_shift}", "0.900", "0.500", "+0.400"),
        (r"\textit{equality\_weaken}", "0.900", "0.497", "+0.403"),
        ("Clean, 188", r"0.895$\pm$0.009", r"0.500$\pm$0.003", "+0.395"),
        ("Noisy, 188", "0.907", "0.501", "+0.406"),
        ("+Audited, 265", "0.904", "0.501", "+0.403"),
        (r"Curve, 47$\to$188", r"0.837$\to$0.898", r"0.500$\to$0.502", r"+0.337$\to$+0.396"),
    ]
    body = " \\\\\n".join(" & ".join(r) for r in rows)
    return (r"\begin{table}[!ht]" "\n" r"\centering" "\n" r"\footnotesize" "\n"
            r"\resizebox{\columnwidth}{!}{%" "\n"
            r"\begin{tabular}{@{}lccc@{}}" "\n" r"\toprule" "\n" + body + r" \\" "\n"
            r"\bottomrule" "\n" r"\end{tabular}}" "\n"
            r"\caption{Ablations referred to in Section~5.}" "\n"
            r"\label{tab:ablation}" "\n" r"\end{table}" "\n")


def tab_examples():
    rows = [
        ("Type", "Example", "Logit"),
        (r"\textit{answer\_shift}", r"Janet makes 50 of 200 snowballs; 1/4 $\to$ 2/4", "+19.96"),
        (r"\textit{equality\_weaken}", r"$\sin(-31\pi/6)=1/2$ $\to$ $\le 1/2$", "+16.75"),
    ]
    body = " \\\\\n".join(" & ".join(r) for r in rows)
    return (r"\begin{table}[!ht]" "\n" r"\centering" "\n" r"\footnotesize" "\n"
            r"\resizebox{\columnwidth}{!}{%" "\n"
            r"\begin{tabular}{@{}lp{6cm}c@{}}" "\n" r"\toprule" "\n" + body + r" \\" "\n"
            r"\bottomrule" "\n" r"\end{tabular}}" "\n"
            r"\caption{Representative perturbed negatives that the model labels aligned.}" "\n"
            r"\label{tab:examples}" "\n" r"\end{table}" "\n")


TABLES = {"t1": tab_main, "t3": tab_surface, "tA": tab_taxonomy, "tB": tab_perseed,
          "t2w": tab_ablation, "tC": tab_examples}


def figure(name, caption, width="1.0"):
    if name.startswith("fig1"):
        caption = ("Main results. (a) Accuracy on the two conditions with 95\\% bootstrap intervals; the "
                   "dashed line is chance. (b) MLP logits on random mismatches: positives and negatives "
                   "separate. (c) On controlled perturbations the two distributions coincide.")
    elif name.startswith("fig2"):
        caption = ("Frozen-embedding geometry. Each point is one pair; the bar marks the mean. A controlled "
                   "edit leaves the formal embedding almost unchanged (0.981), while a random mismatch "
                   "moves it to 0.449.")
    if name.startswith("fig1"):
        width = "0.95"
    elif name.startswith("fig2"):
        width = "0.85"
    pdf = name.replace(".png", ".pdf")
    return (r"""\begin{figure}[t]
\centering
\includegraphics[width=""" + width + r"""\linewidth]{../figs/""" + pdf + r"""}
\caption{""" + para(caption) + r"""}
\end{figure}
""")


def build():
    c = importlib.import_module("content_en")
    out = []
    out.append(r"""\documentclass[10pt,twocolumn,letterpaper]{article}
\usepackage[preprint,nonatbib]{neurips_2025}
\usepackage[T1]{fontenc}
\setlength{\columnsep}{0.25in}
\usepackage{times}
\usepackage{booktabs,graphicx,amsmath,amssymb,microtype,hyperref,caption,multirow,makecell}
\captionsetup{font=small}
\setlength{\textfloatsep}{8pt plus 2pt minus 2pt}
\setlength{\floatsep}{6pt plus 2pt minus 2pt}
\setlength{\intextsep}{6pt plus 2pt minus 2pt}
\title{""" + para(c.TITLE) + r"""}
\author{[[AUTHOR\_NAME]]$^{1}$\\[2pt]
$^{1}$\ [[AFFILIATION]] \quad [[EMAIL]] \quad Student ID [[STUDENT\_ID]]}
\date{}
\begin{document}
\twocolumn[{%
\maketitle
\vskip 0.075in
\centerline{\large\bf Abstract}
\vspace{0.5ex}
\begin{minipage}{0.92\textwidth}
\small
""" + para(c.ABSTRACT) + r"""
\end{minipage}
}]
""")
    deferred = []
    skip_prefix = ("<b>Broader impact", "<b>Why the MLP", "<b>Implications for corpus", "<b>What the gap")
    short = {
        "<b>Limitations": r"""\textbf{Limitations.} The 719 aligned labels are model-generated (94\% binary agreement on 50 hidden wave-1 rows, 88\% on wave 2). Anchors are conditionally sampled, so the benchmark tilts toward numeric answers and equality conclusions. Lean verifies well-formedness, not non-equivalence.""",
        "<b>Conclusion": r"""\textbf{Conclusion.} A lightweight pair classifier separates random mismatches at 0.90 but falls to chance on one-feature edits. The bottleneck is the frozen mean-pooled representation, not the labels.""",
        "<b>Error analysis": r"""\textbf{Error analysis.} Random-condition errors are largely label noise (vacuous or off-topic ``positives''). Perturbed-condition errors are dangerous: Janet makes 50 of 200 snowballs, the conclusion 1/4 becomes 2/4 (logit $+19.96$); $\sin(-31\pi/6)=1/2$ becomes $\le 1/2$ ($+16.75$). The model is confident exactly where the mathematics changed.""",
        "<b>A representation": r"""\textbf{A representation bottleneck.} The gap survives every training-side intervention we tried. Mean pooling over a frozen encoder averages a one-token edit away, so standard sentence embeddings are the wrong interface: token-level comparison, numeric extraction, or contrastive hard negatives change the representation rather than the classifier.""",
    }
    for b in c.BLOCKS:
        kind = b[0]
        if kind == "h1":
            out.append("\\section{" + re.sub(r"^[0-9A-Z]+~+", "", para(b[1])) + "}\n")
        elif kind == "h2":
            out.append("\\subsection{" + para(b[1]) + "}\n")
        elif kind == "p":
            t = str(b[1])
            if t.startswith(skip_prefix):
                deferred.append(para(t))
                continue
            done = False
            for k, v in short.items():
                if t.startswith(k):
                    out.append(v + "\n\n")
                    done = True
                    break
            if not done:
                out.append(para(b[1]) + "\n\n")
        elif kind == "fig":
            out.append(figure(b[1], b[3]))
        elif kind == "table":
            if b[1] == "t3":
                continue
            out.append(TABLES[b[1]]())
    out.append("\\begin{thebibliography}{99}\n")
    for i, ref in enumerate(c.REFS, 1):
        out.append(f"\\bibitem{{ref{i}}} {para(ref)}\n")
    out.append("\\end{thebibliography}\n\\appendix\n")
    for b in c.APPENDIX:
        kind = b[0]
        if kind == "h1":
            out.append("\\section{" + re.sub(r"^[0-9A-Z]+~+", "", para(b[1])) + "}\n")
        elif kind == "p":
            out.append(para(b[1]) + "\n\n")
        elif kind == "fig":
            out.append(figure(b[1], b[3]))
        elif kind == "table":
            if b[1] == "t2w":
                continue
            if b[1] == "tC":
                out.append(r"""Two examples: in an \textit{answer\_shift} pair, Janet makes 50 of 200 snowballs and the conclusion changes from 1/4 to 2/4 (logit $+19.96$); in an \textit{equality\_weaken} pair, $\sin(-31\pi/6)=1/2$ becomes $\le 1/2$ (logit $+17.83$). Both are confidently wrong.""" + "\n\n")
                continue
            out.append(TABLES[b[1]]())
            if b[1] == "tB":
                out.append(TABLES["t3"]())
    if deferred:
        out.append("\\section{Additional discussion}" + "\n")
        for d in deferred:
            out.append(d + "\n\n")
    out.append("\\end{document}\n")
    tex = "".join(out).replace("Table~2", "Table~4").replace("Table~B1", "Table~3")
    url = "https://github.com/TH08-enthusiast/DSAA2012"
    tex = tex.replace(url, r"\url{" + url + "}")
    LOGF.parent.mkdir(parents=True, exist_ok=True)
    LOGF.write_text(tex, encoding="utf-8")
    print("wrote", LOGF)


if __name__ == "__main__":
    build()

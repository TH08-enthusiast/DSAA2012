# -*- coding: utf-8 -*-
"""Surface/lexical baseline for the alignment task.

Features use only surface text: token overlap, character n-grams, numbers, and
simple Lean-symbol flags.  If this baseline detects the controlled edits, the
information needed is present at the token level; if it is at chance, the
failure of the pooled MLP is not about missing surface cues.

Run:  python scripts/e_lexical_baseline.py
"""
import csv
import json
import re
from pathlib import Path

import numpy as np
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import roc_auc_score
from sklearn.preprocessing import StandardScaler

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "B" / "data"
OUT = ROOT / "E" / "results"
OUT.mkdir(parents=True, exist_ok=True)

NUM_RE = re.compile(r"\d+(?:\.\d+)?")
TOK_RE = re.compile(r"[a-z0-9]+")


def load(path):
    with open(path, encoding="utf-8-sig") as f:
        return list(csv.DictReader(f))


def jaccard(a, b):
    if not a and not b:
        return 1.0
    return len(a & b) / len(a | b)


def char_ngrams(s, n=3):
    s = " ".join(s.lower().split())
    return {s[i:i + n] for i in range(max(0, len(s) - n + 1))}


def feats(row):
    inf, form = row["informal"], row["formal"]
    ti = set(TOK_RE.findall(inf.lower()))
    tf = set(TOK_RE.findall(form.lower()))
    ni = set(NUM_RE.findall(inf))
    nf = set(NUM_RE.findall(form))
    digit_recall = len(ni & nf) / len(nf) if nf else 1.0
    digit_symdiff = len(ni ^ nf) / max(1, len(ni | nf))
    has_leq = 1.0 if "\u2264" in form else 0.0
    has_eq = 1.0 if "=" in form else 0.0
    return [
        jaccard(ti, tf),
        jaccard(char_ngrams(inf), char_ngrams(form)),
        min(len(inf), len(form)) / max(1, len(inf), len(form)),
        digit_recall,
        digit_symdiff,
        float("=" in form),
        has_leq,
        float("=" in form and "\u2264" not in form),
        np.log1p(len(tf)),
        np.log1p(len(ti)),
    ]


NAMES = ["token_jaccard", "char3_jaccard", "len_ratio", "digit_recall", "digit_symdiff",
         "has_eq", "has_leq", "eq_only", "log_form_tokens", "log_inf_tokens"]


def matrix(rows):
    return np.array([feats(r) for r in rows], dtype=np.float64)


def main():
    train = load(DATA / "train.csv")
    val = load(DATA / "val.csv")
    rand = load(DATA / "test_random_final.csv")
    pert = load(DATA / "test_perturbed_final.csv")

    Xtr, ytr = matrix(train), np.array([int(r["label"]) for r in train])
    Xva, yva = matrix(val), np.array([int(r["label"]) for r in val])
    Xr, yr = matrix(rand), np.array([int(r["label"]) for r in rand])
    Xp, yp = matrix(pert), np.array([int(r["label"]) for r in pert])

    scaler = StandardScaler().fit(Xtr)
    clf = LogisticRegression(max_iter=2000, C=1.0, class_weight="balanced")
    clf.fit(scaler.transform(Xtr), ytr)

    def evaluate(X, y):
        p = clf.predict_proba(scaler.transform(X))[:, 1]
        best = (0.0, 0.5)
        for t in np.linspace(0.05, 0.95, 181):
            acc = float(((p >= t).astype(int) == y).mean())
            if acc > best[0]:
                best = (acc, float(t))
        return p, best

    pva, (acc_va, thr) = evaluate(Xva, yva)
    pr_, (acc_r, _) = evaluate(Xr, yr)
    pp_, (acc_p, _) = evaluate(Xp, yp)

    def at(p, y, t):
        return float(((p >= t).astype(int) == y).mean())

    by_type = {}
    types = np.array([r["type"] for r in pert])
    for typ in sorted(set(types)):
        m = types == typ
        by_type[typ] = {"n": int(m.sum()), "accuracy": at(pp_[m], yp[m], thr),
                        "auroc": float(roc_auc_score(yp[m], pp_[m]))}

    # rule baseline: <= in formal but not in informal -> negative
    rule = np.array([1 if ("\u2264" in r["formal"] and "\u2264" not in r["informal"]) else 0
                     for r in pert])
    rule_acc = float((rule == (1 - yp)).mean())

    res = {
        "model": "logistic regression on surface features",
        "threshold": thr,
        "val_accuracy": acc_va,
        "test_random": {"accuracy": at(pr_, yr, thr), "auroc": float(roc_auc_score(yr, pr_))},
        "test_perturbed": {"accuracy": at(pp_, yp, thr), "auroc": float(roc_auc_score(yp, pp_)),
                           "by_type": by_type},
        "rule_leq": {"accuracy_on_perturbed": rule_acc},
        "feature_importance": dict(sorted(zip(NAMES, clf.coef_[0].tolist()),
                                          key=lambda kv: -abs(kv[1]))),
    }
    (OUT / "lexical_baseline.json").write_text(json.dumps(res, indent=1), encoding="utf-8")
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()

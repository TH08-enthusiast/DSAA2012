# -*- coding: utf-8 -*-
"""Build the E-phase slide decks (English and Chinese) with python-pptx.

Run with the bundled DSH Python (python-pptx), then export PDF with PowerPoint COM.
"""
import os
import sys

try:
    from pptx import Presentation
    from pptx.dml.color import RGBColor
    from pptx.enum.shapes import MSO_SHAPE
    from pptx.enum.text import MSO_ANCHOR, PP_ALIGN
    from pptx.util import Emu, Inches, Pt
except ImportError:  # content() is importable without python-pptx (used by the PDF builder)
    class RGBColor(tuple):
        def __new__(cls, r, g, b):
            return tuple.__new__(cls, (r, g, b))

    class PP_ALIGN:
        LEFT = CENTER = RIGHT = 0

    class MSO_ANCHOR:
        TOP = 0

    MSO_SHAPE = None

HERE = os.path.dirname(os.path.abspath(__file__))
W, H = 13.333, 7.5

INK = RGBColor(0x1B, 0x2A, 0x41)
ACCENT = RGBColor(0x2F, 0x6F, 0x9F)
ACCENT2 = RGBColor(0xC0, 0x39, 0x2B)
GRAY = RGBColor(0x5B, 0x64, 0x72)
LIGHT = RGBColor(0xF1, 0xF5, 0xF9)
WHITE = RGBColor(0xFF, 0xFF, 0xFF)

TITLES = {
    "en": "Easy Random Mismatches, Hard Semantic Perturbations",
    "zh": "随机错配容易，语义扰动很难",
}
SUBTITLES = {
    "en": "Probing a lightweight aligner for 1.73M Lean&#8211;informal theorem pairs",
    "zh": "面向 173 万条 Lean–非形式定理配对的轻量级判别器实证研究",
}


def content(lang):
    F = "Microsoft YaHei" if lang == "zh" else "Arial"
    if lang == "en":
        slides = [
            dict(type="title"),
            dict(type="bullets", title="A 1.7M-pair corpus used as ground truth", bullets=[
                "Lean 4 + Mathlib turned formal mathematics into a data problem",
                "Goedel-Pset-v1: 1,732,594 informal&#8211;formal pairs, autoformalized from Numina",
                "Used to train formalizers, retrieve premises, and filter corpora",
                "The only automatic filter is type-checking: it proves the statement parses",
                "It does not prove the statement says what the problem says",
                "A wrong pair is worse than a missing pair: it looks like supervision",
            ]),
            dict(type="stat", title="The pairs are wrong more often than not", stat=("61.0%", "strict error\n95% CI 54.1\u201367.5"),
                 img="slide_taxonomy_en.png", bullets=[
                "200-example manual audit, frozen codebook, blind re-check (\u03ba \u2248 0.50)",
                "39.0% fully aligned; 40.0% error even under a lenient rule",
                "Whole-corpus pool of 1,400: 51.4% aligned \u2014 49% unusable positives",
                "Largest class: Lean encoding bugs (29), mostly Nat division",
                "Then false claims (26), conclusion mismatches (20), vacuous (17)",
                "a/b = 0 when a &lt; b; (k\u22121)/3 truncates \u2014 answers change silently",
            ]),
            dict(type="compare", title="Two ways to build a negative", bullets=[
                "Random negative: pair the informal statement with another problem\u2019s formal statement",
                "Easy: different topic, different vocabulary, separable by topic alone",
                "Controlled negative: edit one mathematical feature of the correct formal statement",
                "Hard: same topic, same notation, almost every token unchanged",
                "Question: does a detector trained on the first recognise the second?",
            ]),
            dict(type="bullets", title="Research question and hypotheses", bullets=[
                "RQ: can a classifier trained on random mismatches detect controlled semantic perturbations?",
                "H1: the MLP beats cosine similarity on random mismatches",
                "H2: the MLP drops sharply on controlled perturbations",
                "H3: the two perturbation types differ in difficulty",
                "Design: 405 shared anchors (two waves), paired positives, no test-set tuning",
            ]),
            dict(type="bullets", title="Data: theorem-level splits and Lean-checked edits", bullets=[
                "Split by problem_id: 188 train / 47 validation / 130 test anchors",
                "Two edit types: answer_shift (numeric constant) and equality_weaken (= \u2192 \u2264)",
                "326 and 307 candidate anchors; two other edit types had &lt;50 and were dropped",
                "Lean 4.36 + Mathlib elaboration of original and perturbed: 244 / 260 pass",
                "Manual review removed 2 vacuous anchors: 405 anchors remain",
                "810 positives and 810 negatives; test_random reuses the same positives",
            ]),
            dict(type="bullets", title="Model: a frozen encoder and a tiny pair head", bullets=[
                "Frozen UniXcoder-base; mean-pooled 768-d sentence vectors",
                "Pair feature [h_I; h_L; |h_I \u2212 h_L|; h_I \u00d7 h_L] \u2014 3072-d",
                "MLP 3072 \u2192 128 \u2192 1, dropout 0.5, BCE, AdamW",
                "Early stopping on validation AUROC; threshold on validation accuracy only",
                "Five seeds, probabilities averaged; cosine similarity as an untrained baseline",
                "188 clean training positives; every experiment on a single CPU",
            ]),
            dict(type="img", title="Result: 0.90 on random, 0.50 on perturbations", img="slide_main_en.png",
                 bullets=[
                "Random: MLP 0.900 (AUROC 0.968) vs cosine 0.888 (0.943)",
                "Perturbed: MLP 0.499 (AUROC 0.504) vs cosine 0.502 (0.498)",
                "Gap 0.401, 95% CI [0.370, 0.433]; paired gap 0.407 [0.385, 0.426]",
                "Paired bootstrap and permutation tests both p &lt; 0.001",
                "MLP vs cosine on random: McNemar p = 0.332 \u2014 H1 direction only",
            ]),
            dict(type="img", title="The edit is almost invisible to the encoder", img="slide_embed_en.png",
                 bullets=[
                "Original vs perturbed formal statement: 0.981 cosine",
                "Original formal vs mismatched formal: 0.449",
                "Informal vs matched formal: 0.524",
                "A one-token edit moves the vector ~0.02; a mismatch moves it ~0.55",
                "Per-anchor score difference +0.043; positive scores higher in 52.1% of 810",
            ]),
            dict(type="img", title="Both perturbation types fail identically", img="slide_scores_en.png",
                 bullets=[
                "answer_shift: 0.500 accuracy, AUROC 0.511",
                "equality_weaken: 0.497 accuracy, AUROC 0.497",
                "Perturbed confusion: 222 TP / 221 FP / 19 TN / 18 FN",
                "A one-line \u2264 rule solves equality_weaken (0.98); answer_shift stays 0.500",
                "H3: not supported for the MLP, but the types are not equally hard in general",
            ]),
            dict(type="table", title="Labels and data are not the bottleneck", bullets=[
                "Noisy positives (~52% aligned): 0.907 / 0.501, gap 0.406",
                "Clean positives: 0.895 / 0.500, gap 0.395",
                "Learning curve 47 \u2192 188: random 0.837 \u2192 0.898, perturbed 0.500 \u2192 0.502",
                "Adding 77 human-audited positives: 0.904 / 0.501, gap 0.403",
                "More data and cleaner labels only improve the easy condition",
            ], table=[["Training set", "Random", "Perturbed", "Gap"],
                     ["Clean positives (188)", "0.895", "0.500", "+0.395"],
                     ["Noisy positives (~52%)", "0.907", "0.501", "+0.406"],
                     ["+ audited positives (265)", "0.904", "0.501", "+0.403"]]),
            dict(type="error", title="What the errors look like", bullets=[
                "24 errors on random pairs \u2014 many are label noise",
                "239 errors on perturbed pairs, of which 221 are false positives",
                "Perturbed precision 0.50, recall 0.93: the model says aligned",
                "Every failure is a one-token edit that left the topic intact",
                "The model is most confident exactly where the mathematics changed",
            ], examples=[
                ("answer_shift", "Janet makes 50 of 200 snowballs; 1/4 becomes 2/4", "+19.96"),
                ("equality_weaken", "sin(\u221231\u03c0/6) = 1/2 becomes \u2264 1/2", "+16.75"),
            ]),
            dict(type="bullets", title="Discussion: a representation bottleneck", bullets=[
                "The gap survives every training-side intervention we tried",
                "Mean pooling averages a one-token edit away",
                "Standard sentence embeddings are the wrong interface for this task",
                "Fixes: token-level comparison, numeric extraction, contrastive hard negatives",
                "Corpus curation should target statements, not corpus size",
            ]),
            dict(type="bullets", title="Limitations", bullets=[
                "719 aligned labels are model-generated (94% / 88% agreement on 50 hidden rows per wave)",
                "Anchors are conditionally sampled: numeric answers and equality conclusions",
                "Lean verifies well-formedness, not machine-proven non-equivalence",
                "405 anchors and 810 pairs per condition \u2014 intervals are narrower",
                "One frozen encoder, one dataset, CPU-scale training",
            ]),
            dict(type="bullets", title="Takeaways", bullets=[
                "Audit first: 61% strict error in a corpus used as ground truth",
                "Random mismatches are easy and can mislead: 0.90 accuracy",
                "Controlled perturbations collapse the detector to chance: 0.50",
                "The bottleneck is the frozen representation, not the labels",
                "Alignment detectors need token-level mathematical detail",
            ]),
            dict(type="refs", title="References"),
        ]
    else:
        F = "Microsoft YaHei"
        slides = [
            dict(type="title"),
            dict(type="bullets", title="一个被当作标准答案的 173 万条配对语料库", bullets=[
                "Lean 4 + Mathlib 让形式数学变成了数据问题",
                "Goedel-Pset-v1：1,732,594 条非形式–形式配对，由 Numina 自动形式化而来",
                "被用于训练形式化器、检索前提、过滤语料",
                "唯一的自动过滤是类型检查：它只能证明陈述能通过 elaboration",
                "它不能证明陈述说的是题目本身",
                "错误的配对比缺失的配对更糟：它看起来像监督信号",
            ]),
            dict(type="stat", title="配对的错误率远高于预期", stat=("61.0%", "严格错误率\n95% CI 54.1–67.5"),
                 img="slide_taxonomy_zh.png", bullets=[
                "200 条人工审计，冻结码本，盲复核（κ ≈ 0.50）",
                "39.0% 完全对齐；即使按宽松口径也有 40.0% 错误",
                "全库 1,400 条池子：51.4% 对齐，即 49% 的正例不可用",
                "最大一类是 Lean 编码缺陷（29 条），主要是自然数除法",
                "其次是虚假命题（26）、结论不符（20）、空转（17）",
                "a&lt;b 时 a/b=0；(k-1)/3 截断——答案被悄悄改变",
            ]),
            dict(type="compare", title="构造负例的两种方式", bullets=[
                "随机负例：把非形式陈述与另一道题的形式陈述配对",
                "容易：主题不同、用词不同，只靠主题就能分开",
                "受控负例：修改正确形式陈述中的某一个数学特征",
                "困难：主题相同、记号相同，几乎所有 token 不变",
                "问题：在第一种负例上训练的判别器，能识别第二种吗？",
            ]),
            dict(type="bullets", title="研究问题与假设", bullets=[
                "RQ：在随机错配上训练的分类器，能否识别受控语义扰动？",
                "H1：MLP 在随机错配上优于余弦相似度",
                "H2：MLP 在受控扰动上显著下降",
                "H3：两类扰动的难度不同",
                "设计：405 个共享锚点（两波）、配对正例、测试集不参与任何选择",
            ]),
            dict(type="bullets", title="数据：按定理切分 + Lean 校验的扰动", bullets=[
                "按 problem_id 切分：188 训练 / 47 验证 / 130 测试锚点",
                "两类扰动：answer_shift（改数值）与 equality_weaken（= 改为 ≤）",
                "候选锚点 326 与 307；另外两类不足 50 个，放弃",
                "Lean 4.36 + Mathlib 校验原始与扰动句：260 对中 244 对通过",
                "人工复核剔除 2 个空转锚点，最终 405 个锚点",
                "810 条正例与 810 条负例；test_random 复用同一批正例",
            ]),
            dict(type="bullets", title="模型：冻结编码器 + 极小的配对头", bullets=[
                "冻结的 UniXcoder-base；均值池化得到 768 维句向量",
                "配对特征 [h_I; h_L; |h_I - h_L|; h_I × h_L]——3072 维",
                "MLP 3072 → 128 → 1，dropout 0.5，BCE，AdamW",
                "按验证集 AUROC 早停；阈值只在验证集准确率上选",
                "5 个种子取概率平均；余弦相似度作为未训练基线",
                "188 条干净训练正例；全部实验在单 CPU 上完成",
            ]),
            dict(type="img", title="结果：随机错配 0.90，受控扰动 0.50", img="slide_main_zh.png",
                 bullets=[
                "随机：MLP 0.900（AUROC 0.968）vs 余弦 0.888（0.943）",
                "扰动：MLP 0.499（AUROC 0.504）vs 余弦 0.502（0.498）",
                "差距 0.401，95% CI [0.370, 0.433]；配对差距 0.407 [0.385, 0.426]",
                "配对 bootstrap 与置换检验均 p &lt; 0.001",
                "随机条件 MLP vs 余弦：McNemar p = 0.332——H1 仅方向一致",
            ]),
            dict(type="img", title="扰动对编码器几乎不可见", img="slide_embed_zh.png",
                 bullets=[
                "原始 vs 扰动形式陈述：余弦 0.981",
                "原始形式 vs 随机错配形式：余弦 0.449",
                "非形式 vs 匹配形式：余弦 0.524",
                "单 token 改动只移动约 0.02；随机错配移动约 0.55",
                "每个锚点的分数差 +0.043；810 次比较中 52.1% 正例更高",
            ]),
            dict(type="img", title="两类扰动同样失败", img="slide_scores_zh.png",
                 bullets=[
                "answer_shift：准确率 0.500，AUROC 0.511",
                "equality_weaken：准确率 0.497，AUROC 0.497",
                "扰动混淆矩阵：222 TP / 221 FP / 19 TN / 18 FN",
                "一条 ≤ 规则在 equality_weaken 上达到 0.98，answer_shift 仍为 0.500",
                "H3 对 MLP 不成立，但两类扰动并非同样困难",
            ]),
            dict(type="table", title="标签与数据量都不是瓶颈", bullets=[
                "噪声正例（约 52% 对齐）：0.907 / 0.501，差距 0.406",
                "干净正例：0.895 / 0.500，差距 0.395",
                "学习曲线 47 → 188：随机 0.837 → 0.898，扰动 0.500 → 0.502",
                "并入 77 条人工审计正例：0.904 / 0.501，差距 0.403",
                "更多数据与更干净的标签只改善容易的条件",
            ], table=[["训练集", "随机", "扰动", "差距"],
                     ["干净正例（188）", "0.895", "0.500", "+0.395"],
                     ["噪声正例（约 52%）", "0.907", "0.501", "+0.406"],
                     ["+ 人工审计正例（265）", "0.904", "0.501", "+0.403"]]),
            dict(type="error", title="错误长什么样", bullets=[
                "随机条件 24 个错误——很多是标签噪声",
                "扰动条件 239 个错误，其中 221 个是假阳性",
                "扰动条件精确率 0.50、召回率 0.93：模型几乎全判 aligned",
                "每个失败都对应一个 token 级改动，主题完全没变",
                "模型恰恰在数学内容被改动的地方最自信",
            ], examples=[
                ("answer_shift", "Janet 做了 200 个雪球中的 50 个；1/4 改成 2/4", "+19.96"),
                ("equality_weaken", "sin(-31π/6) = 1/2 改成 ≤ 1/2", "+16.75"),
            ]),
            dict(type="bullets", title="讨论：表示瓶颈", bullets=[
                "所有训练侧干预都无法缩小差距",
                "均值池化把一个 token 的改动平均掉了",
                "标准句向量是这个任务错误的接口",
                "改进方向：token 级比较、数值抽取、以受控改动为困难负例的对比训练",
                "语料治理应针对陈述质量，而不是数据量",
            ]),
            dict(type="bullets", title="局限", bullets=[
                "719 条 aligned 标签是模型生成的（每波 50 条隐藏行 binary 一致率 94% / 88%）",
                "锚点是条件采样：偏向有数值答案或等式结论的题目",
                "Lean 只校验良构性，不做机器证明的不等价",
                "405 个锚点、每条件 810 对——置信区间更窄",
                "一个冻结编码器、一个数据集、CPU 规模训练",
            ]),
            dict(type="bullets", title="结论与要点", bullets=[
                "先审计：被当作标准答案的语料库有 61% 严格错误",
                "随机错配容易，而且会误导：准确率 0.90",
                "受控扰动让判别器跌回随机水平：0.50",
                "瓶颈是冻结表示，不是标签",
                "面向形式数学的对齐检测器需要 token 级数学细节",
            ]),
            dict(type="refs", title="参考文献"),
        ]
    merged = dict(
        type="img",
        title=("Why the gap: the edit is invisible" if lang == "en"
               else "差距的来源：改动不可见"),
        img=("slide_embed_en.png" if lang == "en" else "slide_embed_zh.png"),
        bullets=([
            "Original vs perturbed formal statement: 0.981 cosine",
            "Original vs mismatched formal: 0.449; informal vs formal: 0.524",
            "One-token edit moves the vector ~0.02; a mismatch ~0.55",
            "Per-anchor score difference +0.043; positive wins in 52.1% of 810",
            "Both types at chance: answer_shift 0.500, equality_weaken 0.497",
            "A one-line \u2264 rule solves equality_weaken (0.98); H3 holds only for the rule",
        ] if lang == "en" else [
            "原始 vs 扰动形式陈述：余弦 0.981",
            "原始 vs 随机错配：0.449；非形式 vs 匹配形式：0.524",
            "单 token 改动只移动约 0.02；随机错配约 0.55",
            "每锚点分数差 +0.043；810 次比较中 52.1% 正例更高",
            "两类扰动都在随机水平：answer_shift 0.500，equality_weaken 0.497",
            "一条 \u2264 规则解掉 equality_weaken（0.98）；H3 只对规则成立",
        ]),
    )
    out, merged_done = [], False
    for sl in slides:
        t = str(sl.get("title", ""))
        img = str(sl.get("img", ""))
        if t.startswith("Research question") or t.startswith("研究问题"):
            continue
        if img.startswith("slide_scores"):
            continue
        if img.startswith("slide_embed"):
            out.append(merged)
            merged_done = True
            continue
        out.append(sl)
    for sl in out:
        t = str(sl.get("title", ""))
        if t.startswith("Two ways") or t.startswith("构造负例"):
            sl["bullets"].append(
                "H1: MLP > cosine on random; H2: drop on perturbed; H3: types differ"
                if lang == "en" else
                "H1：MLP 在随机上优于余弦；H2：扰动上下降；H3：两类难度不同")
    slides = out
    return F, slides


REFS = [
    "Y. Lin et al. Goedel-Prover: A frontier model for open-source automated theorem proving. arXiv:2502.07640, 2025.",
    "L. de Moura and S. Ullrich. The Lean 4 theorem prover and programming language. CADE-28, 2021.",
    "The mathlib Community. The Lean mathematical library. CPP, 2020.",
    "D. Guo et al. UniXcoder: Unified cross-modal pre-training for code representation. ACL, 2022.",
    "K. Zheng, J. M. Han, and S. Polu. miniF2F: a cross-system benchmark for formal Olympiad-level mathematics. ICLR, 2022.",
    "Z. Azerbayev et al. ProofNet: Autoformalizing and formally proving undergraduate-level mathematics. arXiv:2302.12433, 2023.",
    "K. Yang et al. LeanDojo: Theorem proving with retrieval-augmented language models. NeurIPS, 2023.",
    "N. Reimers and I. Gurevych. Sentence-BERT: Sentence embeddings using Siamese BERT-networks. EMNLP, 2019.",
    "T. Gao, X. Yao, and D. Chen. SimCSE: Simple contrastive learning of sentence embeddings. EMNLP, 2021.",
    "R. Geirhos et al. Shortcut learning in deep neural networks. Nature Machine Intelligence, 2:665\u2013673, 2020.",
    "P. W. Koh et al. WILDS: A benchmark of in-the-wild distribution shifts. ICML, 2021.",
]


def add_text(slide, x, y, w, h, s, size, font, bold=False, color=INK, align=PP_ALIGN.LEFT,
             anchor=MSO_ANCHOR.TOP, spacing=1.0, space_after=0):
    tb = slide.shapes.add_textbox(Inches(x), Inches(y), Inches(w), Inches(h))
    tf = tb.text_frame
    tf.word_wrap = True
    tf.vertical_anchor = anchor
    tf.margin_left = 0
    tf.margin_right = 0
    tf.margin_top = 0
    tf.margin_bottom = 0
    lines = s.split("\n")
    for i, line in enumerate(lines):
        p = tf.paragraphs[0] if i == 0 else tf.add_paragraph()
        p.alignment = align
        p.line_spacing = spacing
        p.space_after = Pt(space_after)
        r = p.add_run()
        r.text = line
        r.font.name = font
        r.font.size = Pt(size)
        r.font.bold = bold
        r.font.color.rgb = color
    return tb


def add_bullets(slide, items, x, y, w, h, size, font, color=INK, gap=11):
    tb = slide.shapes.add_textbox(Inches(x), Inches(y), Inches(w), Inches(h))
    tf = tb.text_frame
    tf.word_wrap = True
    tf.margin_left = 0
    tf.margin_right = 0
    tf.margin_top = 0
    tf.margin_bottom = 0
    for i, item in enumerate(items):
        p = tf.paragraphs[0] if i == 0 else tf.add_paragraph()
        p.line_spacing = 1.1
        p.space_after = Pt(gap)
        r1 = p.add_run()
        r1.text = "\u25aa  "
        r1.font.name = font
        r1.font.size = Pt(size)
        r1.font.bold = True
        r1.font.color.rgb = ACCENT
        r2 = p.add_run()
        r2.text = item
        r2.font.name = font
        r2.font.size = Pt(size)
        r2.font.color.rgb = color
    return tb


def footer(slide, idx, total, font, lang):
    add_text(slide, 0.7, 7.08, 8.0, 0.3, "DSAA 2012 Deep Learning  \u00b7  Lean\u2013informal theorem alignment",
             9, font, color=GRAY)
    add_text(slide, 11.9, 7.08, 0.8, 0.3, f"{idx} / {total}", 9, font, color=GRAY, align=PP_ALIGN.RIGHT)


def draw_title_slide(prs, font, lang):
    s = prs.slides.add_slide(prs.slide_layouts[6])
    s.background.fill.solid()
    s.background.fill.fore_color.rgb = INK
    bar = s.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(0.9), Inches(1.55), Inches(1.1), Inches(0.07))
    bar.fill.solid(); bar.fill.fore_color.rgb = ACCENT; bar.line.fill.background()
    add_text(s, 0.9, 1.0, 11.5, 0.4, "DSAA 2012  \u00b7  DEEP LEARNING  \u00b7  COURSE PROJECT", 13, font, bold=True,
             color=RGBColor(0x9F, 0xC3, 0xDC))
    add_text(s, 0.9, 1.85, 11.5, 1.6, TITLES[lang], 36, font, bold=True, color=WHITE, spacing=1.02)
    add_text(s, 0.9, 3.5, 11.2, 0.7, SUBTITLES[lang], 17, font, color=RGBColor(0xC9, 0xD6, 0xE2))
    line = s.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(0.9), Inches(4.55), Inches(11.5), Inches(0.02))
    line.fill.solid(); line.fill.fore_color.rgb = RGBColor(0x3A, 0x4A, 0x5E); line.line.fill.background()
    add_text(s, 0.9, 4.8, 11.0, 0.4, "[[AUTHOR_NAME]]  \u00b7  Student ID [[STUDENT_ID]]  \u00b7  [[EMAIL]]", 14, font,
             color=WHITE)
    add_text(s, 0.9, 5.25, 11.0, 0.4, "[[AFFILIATION]]", 12, font, color=RGBColor(0x9F, 0xB0, 0xC2))
    add_text(s, 0.9, 6.55, 11.5, 0.4, "Report and video due 11 December 2026  \u00b7  [[DATE]]", 11, font,
             color=RGBColor(0x8B, 0x9A, 0xAB))
    return s


def draw_slide(prs, cfg, idx, total, font, lang):
    s = prs.slides.add_slide(prs.slide_layouts[6])
    kind = cfg["type"]
    add_text(s, 0.7, 0.5, 12.0, 0.9, cfg["title"], 27, font, bold=True, color=INK, spacing=1.0)
    bar = s.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(0.7), Inches(1.3), Inches(1.0), Inches(0.055))
    bar.fill.solid(); bar.fill.fore_color.rgb = ACCENT; bar.line.fill.background()

    if kind == "bullets":
        add_bullets(s, cfg["bullets"], 0.7, 1.72, 11.9, 5.0, 18, font)
    elif kind == "img":
        add_bullets(s, cfg["bullets"], 0.7, 1.72, 5.85, 5.2, 15.5, font)
        p = os.path.join(HERE, cfg["img"])
        pic = s.shapes.add_picture(p, Inches(6.85), Inches(1.65), width=Inches(5.9))
    elif kind == "stat":
        add_bullets(s, cfg["bullets"], 0.7, 1.72, 6.1, 5.2, 14.5, font)
        card = s.shapes.add_shape(MSO_SHAPE.ROUNDED_RECTANGLE, Inches(7.05), Inches(1.6), Inches(5.55), Inches(1.55))
        card.fill.solid(); card.fill.fore_color.rgb = LIGHT; card.line.fill.background()
        add_text(s, 7.3, 1.72, 2.4, 1.1, cfg["stat"][0], 44, font, bold=True, color=ACCENT2)
        add_text(s, 9.6, 1.85, 2.9, 1.1, cfg["stat"][1], 13, font, color=GRAY, spacing=1.1)
        p = os.path.join(HERE, cfg["img"])
        s.shapes.add_picture(p, Inches(7.05), Inches(3.45), width=Inches(5.55))
    elif kind == "compare":
        add_bullets(s, cfg["bullets"], 0.7, 1.72, 6.0, 5.2, 15.5, font)
        for i, (head, body, col) in enumerate([
            ("RANDOM NEGATIVE", "another problem\u2019s formal statement", GRAY),
            ("CONTROLLED NEGATIVE", "one mathematical feature edited", ACCENT2),
        ]):
            y = 1.8 + i * 2.3
            card = s.shapes.add_shape(MSO_SHAPE.ROUNDED_RECTANGLE, Inches(7.0), Inches(y), Inches(5.6), Inches(1.85))
            card.fill.solid(); card.fill.fore_color.rgb = LIGHT; card.line.fill.background()
            add_text(s, 7.3, y + 0.22, 5.0, 0.35, head, 12, font, bold=True, color=col)
            add_text(s, 7.3, y + 0.7, 4.9, 0.9, body, 16, font, color=INK, spacing=1.15)
    elif kind == "table":
        add_bullets(s, cfg["bullets"], 0.7, 1.72, 6.3, 5.2, 15.5, font)
        rows = cfg["table"]
        shape = s.shapes.add_table(len(rows), len(rows[0]), Inches(7.15), Inches(2.0), Inches(5.35),
                                   Inches(0.45 * len(rows)))
        table = shape.table
        for r_i, row in enumerate(rows):
            for c_i, val in enumerate(row):
                cell = table.cell(r_i, c_i)
                cell.text = val
                for p in cell.text_frame.paragraphs:
                    p.alignment = PP_ALIGN.LEFT if c_i == 0 else PP_ALIGN.CENTER
                    for run in p.runs:
                        run.font.name = font
                        run.font.size = Pt(13)
                        run.font.bold = r_i == 0
                        run.font.color.rgb = WHITE if r_i == 0 else INK
                cell.fill.solid()
                cell.fill.fore_color.rgb = INK if r_i == 0 else (LIGHT if r_i % 2 else WHITE)
                cell.margin_left = Inches(0.08); cell.margin_right = Inches(0.08)
                cell.margin_top = Inches(0.03); cell.margin_bottom = Inches(0.03)
    elif kind == "error":
        add_bullets(s, cfg["bullets"], 0.7, 1.72, 11.9, 2.2, 17, font)
        for i, (tag, text, logit) in enumerate(cfg["examples"]):
            y = 4.15 + i * 1.2
            card = s.shapes.add_shape(MSO_SHAPE.ROUNDED_RECTANGLE, Inches(0.7), Inches(y), Inches(11.9), Inches(1.0))
            card.fill.solid(); card.fill.fore_color.rgb = LIGHT; card.line.fill.background()
            add_text(s, 0.95, y + 0.12, 2.0, 0.3, tag, 12, font, bold=True, color=ACCENT2)
            add_text(s, 0.95, y + 0.48, 9.4, 0.4, text, 15, font, color=INK)
            add_text(s, 10.6, y + 0.2, 1.8, 0.5, logit, 20, font, bold=True, color=ACCENT2, align=PP_ALIGN.RIGHT)
    elif kind == "refs":
        add_text(s, 0.7, 1.7, 12.0, 0.4, "Full references are in the report. Selected sources:", 14, font, color=GRAY)
        add_text(s, 0.7, 2.3, 12.0, 4.4, "\n".join(f"[{i+1}] {r}" for i, r in enumerate(REFS)), 10.5, font,
                 color=INK, spacing=1.28)

    footer(s, idx, total, font, lang)
    return s


def build(lang, out):
    font, slides = content(lang)
    prs = Presentation()
    prs.slide_width = Inches(W)
    prs.slide_height = Inches(H)
    total = len(slides)
    for i, cfg in enumerate(slides, 1):
        if cfg["type"] == "title":
            draw_title_slide(prs, font, lang)
        else:
            draw_slide(prs, cfg, i, total, font, lang)
    prs.save(out)
    print("wrote", out, "slides:", total)


if __name__ == "__main__":
    lang = sys.argv[1] if len(sys.argv) > 1 else "en"
    out = sys.argv[2] if len(sys.argv) > 2 else os.path.join(HERE, f"slides_{lang}.pptx")
    build(lang, out)

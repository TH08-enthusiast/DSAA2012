# -*- coding: utf-8 -*-
"""Typeset the E-phase report (NeurIPS-like, two columns) with ReportLab Platypus.

Usage:  python build_report.py en        -> E/report/report_en.pdf
        python build_report.py zh        -> E/report/report_zh.pdf
"""
import importlib
import json
import os
import sys

from PIL import Image as PILImage
from reportlab.lib import colors
from reportlab.lib.enums import TA_CENTER, TA_JUSTIFY, TA_LEFT
from reportlab.lib.pagesizes import letter
from reportlab.lib.styles import ParagraphStyle, StyleSheet1
from reportlab.lib.units import inch
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import (BaseDocTemplate, Frame, FrameBreak, Image, KeepTogether,
                                NextPageTemplate, PageBreak, PageTemplate, Paragraph, Spacer,
                                Table, TableStyle)

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", ".."))
FIGS = os.path.join(ROOT, "E", "figs")
FONTS = r"C:\Windows\Fonts"

PAGE_W, PAGE_H = letter
LM = RM = 1.0 * inch
TM = 0.82 * inch
BM = 0.85 * inch
COL_GAP = 0.22 * inch
CONTENT_W = PAGE_W - LM - RM
COL_W = (CONTENT_W - COL_GAP) / 2.0


def register_fonts(lang):
    if lang == "zh":
        pdfmetrics.registerFont(TTFont("Body", os.path.join(FONTS, "simsun.ttc"), subfontIndex=0))
        pdfmetrics.registerFont(TTFont("Body-Bold", os.path.join(FONTS, "simhei.ttf")))
        pdfmetrics.registerFont(TTFont("Body-Italic", os.path.join(FONTS, "simsun.ttc"), subfontIndex=0))
        pdfmetrics.registerFont(TTFont("Body-BoldItalic", os.path.join(FONTS, "simhei.ttf")))
    else:
        pdfmetrics.registerFont(TTFont("Body", os.path.join(FONTS, "times.ttf")))
        pdfmetrics.registerFont(TTFont("Body-Bold", os.path.join(FONTS, "timesbd.ttf")))
        pdfmetrics.registerFont(TTFont("Body-Italic", os.path.join(FONTS, "timesi.ttf")))
        pdfmetrics.registerFont(TTFont("Body-BoldItalic", os.path.join(FONTS, "timesbi.ttf")))
    pdfmetrics.registerFontFamily("Body", normal="Body", bold="Body-Bold",
                                  italic="Body-Italic", boldItalic="Body-BoldItalic")


def styles(lang):
    body_size, body_lead = (9.5, 11.7) if lang == "en" else (9.4, 13.8)
    ss = StyleSheet1()
    ss.add(ParagraphStyle("body", fontName="Body", fontSize=body_size, leading=body_lead,
                          alignment=TA_JUSTIFY, firstLineIndent=(body_size*2 if lang == "zh" else body_size),
                          spaceBefore=0, spaceAfter=0,
                          wordWrap="CJK" if lang == "zh" else None))
    ss.add(ParagraphStyle("abstract", parent=ss["body"], fontSize=body_size - 0.5,
                          leading=body_lead - 0.9, leftIndent=24, rightIndent=24,
                          firstLineIndent=0))
    ss.add(ParagraphStyle("title", fontName="Body-Bold", fontSize=16.5, leading=19.5,
                          alignment=TA_CENTER, spaceAfter=7))
    ss.add(ParagraphStyle("authors", fontName="Body", fontSize=9.2, leading=11.8,
                          alignment=TA_CENTER))
    ss.add(ParagraphStyle("h1", fontName="Body-Bold", fontSize=11.0, leading=13.2,
                          spaceBefore=4.5, spaceAfter=3, alignment=TA_LEFT))
    ss.add(ParagraphStyle("h2", fontName="Body-Bold", fontSize=9.8, leading=12,
                          spaceBefore=5, spaceAfter=2, alignment=TA_LEFT))
    ss.add(ParagraphStyle("abshead", fontName="Body-Bold", fontSize=9.2, leading=11,
                          alignment=TA_CENTER, spaceBefore=2, spaceAfter=3))
    ss.add(ParagraphStyle("caption", fontName="Body", fontSize=7.8, leading=9.4,
                          alignment=TA_JUSTIFY, spaceBefore=3, spaceAfter=6))
    ss.add(ParagraphStyle("tablecap", parent=ss["caption"], spaceBefore=5, spaceAfter=2.5))
    ss.add(ParagraphStyle("cell", fontName="Body", fontSize=(6.9 if lang == "zh" else 7.0), leading=8.4,
                          alignment=TA_LEFT, wordWrap="CJK" if lang == "zh" else None))
    ss.add(ParagraphStyle("cellc", parent=ss["cell"], alignment=TA_CENTER))
    ss.add(ParagraphStyle("cellh", parent=ss["cell"], fontName="Body-Bold", textColor=colors.white))
    ss.add(ParagraphStyle("cellhc", parent=ss["cell"], fontName="Body-Bold", alignment=TA_CENTER, textColor=colors.white))
    ss.add(ParagraphStyle("ref", fontName="Body", fontSize=8.0, leading=9.8,
                          alignment=TA_JUSTIFY, leftIndent=13, firstLineIndent=-13,
                          spaceAfter=2.0))
    return ss


def image_size(path, width_in):
    with PILImage.open(path) as im:
        w, h = im.size
    return width_in * inch, width_in * inch * h / w


def figure_flowable(path, width_in, caption, st):
    wpt, hpt = image_size(os.path.join(FIGS, path), width_in)
    img = Image(os.path.join(FIGS, path), width=wpt, height=hpt)
    img.hAlign = "CENTER"
    return [img, Paragraph(caption, st["caption"])]


def make_table(rows, col_w, st, center_from=1):
    data = []
    for r_i, row in enumerate(rows):
        out = []
        for c_i, cell in enumerate(row):
            if r_i == 0:
                style = st["cellhc"] if c_i >= center_from else st["cellh"]
            else:
                style = st["cellc"] if c_i >= center_from else st["cell"]
            out.append(Paragraph(str(cell), style))
        data.append(out)
    t = Table(data, colWidths=col_w, hAlign="CENTER")
    cmds = [
        ("VALIGN", (0, 0), (-1, -1), "TOP"),
        ("BACKGROUND", (0, 0), (-1, 0), colors.HexColor("#1B2A41")),
        ("LEFTPADDING", (0, 0), (-1, -1), 2.0),
        ("RIGHTPADDING", (0, 0), (-1, -1), 2.0),
        ("TOPPADDING", (0, 0), (-1, -1), 2.0),
        ("BOTTOMPADDING", (0, 0), (-1, -1), 2.0),
        ("LINEABOVE", (0, 0), (-1, 0), 1.0, colors.black),
        ("LINEBELOW", (0, 0), (-1, 0), 0.5, colors.black),
        ("LINEBELOW", (0, -1), (-1, -1), 1.0, colors.black),
    ]
    t.setStyle(TableStyle(cmds))
    return t


def load_stats():
    with open(os.path.join(ROOT, "C", "results", "c_results.json"), encoding="utf-8") as f:
        c = json.load(f)
    with open(os.path.join(ROOT, "C", "results", "ablations.json"), encoding="utf-8") as f:
        ab = json.load(f)
    return c, ab


def make_tables(st, lang="en"):
    c, ab = load_stats()
    per_seed = c["mlp"]["per_seed"]
    zh = lang == "zh"

    t1_rows = [
        ["条件" if zh else "Condition", "准确率" if zh else "Acc.",
         "95% CI", "AUROC", "TP/FP/TN/FN"],
        ["余弦 / 随机" if zh else "Cosine / random", "0.888", "0.865&#8211;0.909", "0.943", "341/27/378/64"],
        ["余弦 / 扰动" if zh else "Cosine / perturbed", "0.502", "0.478&#8211;0.525", "0.498", "682/679/131/128"],
        ["MLP / 随机" if zh else "MLP / random", "<b>0.900</b>", "0.879&#8211;0.920", "<b>0.968</b>", "375/51/354/30"],
        ["MLP / 扰动" if zh else "MLP / perturbed", "<b>0.499</b>", "0.475&#8211;0.524", "<b>0.504</b>", "750/752/58/60"],
        ["MLP 差距" if zh else "MLP gap", "+0.401", "0.370&#8211;0.433", "&#8212;", "&#8212;"],
    ]
    t1 = make_table(t1_rows, [0.86 * inch, 0.44 * inch, 0.66 * inch, 0.42 * inch, 0.74 * inch], st)

    t2_rows = [
        ["设置" if zh else "Setting", "随机" if zh else "Random",
         "扰动" if zh else "Perturbed", "差距" if zh else "Gap"],
        ["<i>answer_shift</i>", "0.900", "0.500", "+0.400"],
        ["<i>equality_weaken</i>", "0.900", "0.497", "+0.403"],
        ["干净正例，5 种子" if zh else "Clean positives, 5 seeds", "0.895&#177;.009", "0.500&#177;.003", "+0.395"],
        ["噪声正例（约 52% 对齐）" if zh else "Noisy positives (~52% aligned)", "0.907", "0.501", "+0.406"],
        ["+ 人工审计正例（265）" if zh else "+ audited positives (265)", "0.904", "0.501", "+0.403"],
        ["学习曲线 47&#8594;188" if zh else "Learning curve 47&#8594;188", "0.837&#8594;.898", "0.500&#8594;.502", "+0.337&#8594;.396"],
    ]
    t2 = make_table(t2_rows, [1.24 * inch, 0.62 * inch, 0.68 * inch, 0.56 * inch], st)

    t2w_rows = [
        ["设置" if zh else "Setting", "随机" if zh else "Random",
         "扰动" if zh else "Perturbed", "差距" if zh else "Gap"],
        ["<i>answer_shift</i>", "0.900", "0.500", "+0.400"],
        ["<i>equality_weaken</i>", "0.900", "0.497", "+0.403"],
        ["干净正例（188），五个种子" if zh else "Clean positives (188), five seeds",
         "0.895&#177;0.009", "0.500&#177;0.003", "+0.395&#177;0.006"],
        ["噪声正例（188，约 52% 对齐）" if zh else "Noisy positives (188, ~52% aligned)", "0.907", "0.501", "+0.406"],
        ["+ 人工审计正例（265）" if zh else "+ human-audited positives (265)", "0.904", "0.501", "+0.403"],
        ["学习曲线，47&#8594;188 条正例" if zh else "Learning curve, 47&#8594;188 positives",
         "0.837&#8594;0.898", "0.500&#8594;0.502", "+0.337&#8594;+0.396"],
    ]
    t2w = make_table(t2w_rows, [2.05 * inch, 1.15 * inch, 1.2 * inch, 1.05 * inch], st)

    ta = make_table([
        ["类型" if zh else "Type", "定义（简）" if zh else "Definition (short)", "n"],
        ["编码缺陷" if zh else "encoding bug",
         "Lean 陈述错误编码了问题（如自然数除法）" if zh else "Lean statement mis-encodes the problem (e.g. &#8469; division)", "29"],
        ["虚假命题" if zh else "false claim",
         "所断言命题为假" if zh else "The asserted proposition is false", "26"],
        ["结论不符" if zh else "conclusion mismatch",
         "定理为真，但不是所问结论" if zh else "True theorem, but not the asked conclusion", "20"],
        ["部分形式化" if zh else "partial formalization",
         "只给必要条件或子问题" if zh else "Only a necessary condition or a sub-problem", "18"],
        ["空转" if zh else "vacuous",
         "真但空：退化实例或前提不可满足" if zh else "True but empty: degenerate instantiation or unsatisfiable premise", "17"],
        ["条件丢失" if zh else "condition loss",
         "丢掉假设或定义域限制" if zh else "Dropped hypothesis or domain restriction", "8"],
        ["语义漂移" if zh else "semantic drift",
         "陈述漂移到相关但不同的命题" if zh else "Statement drifted to a related but different claim", "8"],
        ["弱断言" if zh else "weak claim",
         "弱化断言（不等式代替等式）" if zh else "Weakened assertion (inequality instead of equality)", "4"],
        ["缺步骤" if zh else "missing step",
         "省略了关键步骤或单位换算" if zh else "An essential step or conversion is omitted", "1"],
    ], [1.35 * inch, 4.35 * inch, 0.35 * inch], st, center_from=2)

    t3 = make_table([
        ["检测器" if zh else "Detector", "随机准确率" if zh else "Random acc.",
         "扰动准确率" if zh else "Perturbed acc.", "扰动 AUROC" if zh else "Perturbed AUROC"],
        ["余弦" if zh else "Cosine", "0.888", "0.502", "0.498"],
        ["MLP（5 个种子）" if zh else "MLP (5 seeds)", "0.900", "0.499", "0.504"],
        ["表面 LR" if zh else "Surface LR", "0.920", "0.498", "0.500"],
        ["&#8804; 规则" if zh else "&#8804; rule", "&#8212;", "0.740", "&#8212;"],
    ], [1.00 * inch, 0.72 * inch, 0.78 * inch, 0.62 * inch], st)

    tb = make_table([["种子" if zh else "Seed", "随机准确率" if zh else "Random acc.",
                      "扰动准确率" if zh else "Perturbed acc.", "差距" if zh else "Gap"]] +
                    [[f"{s['seed']}", f"{s['test_random']['accuracy']:.3f}",
                      f"{s['test_perturbed']['accuracy']:.3f}", f"+{s['gap']['gap_mean']:.3f}"]
                     for s in per_seed],
                    [0.6 * inch, 1.1 * inch, 1.2 * inch, 0.9 * inch], st)

    minus = "-" if zh else "&#8722;"
    tc = make_table([
        ["类型" if zh else "Type", "非形式题目（节选）" if zh else "Informal problem (abridged)",
         "原始 &#8594; 扰动结论" if zh else "Original &#8594; perturbed conclusion", "Logit"],
        ["<i>answer_shift</i>", "Janet makes 50 snowballs and her brother makes 150. "
         "What percentage did Janet make?", "1/4 &#8594; 2/4", "+19.96"],
        ["<i>equality_weaken</i>", f"Determine sin({minus}31&#960;/6).",
         f"sin({minus}31&#960;/6) = 1/2 &#8594; &#8804; 1/2", "+16.75"],
    ], [0.85 * inch, 2.45 * inch, 2.45 * inch, 0.5 * inch], st)
    return {"t1": t1, "t2": t2, "t2w": t2w, "t3": t3, "tA": ta, "tB": tb, "tC": tc}


def build(lang):
    content = importlib.import_module(f"content_{lang}")
    register_fonts(lang)
    st = styles(lang)
    tables = make_tables(st, lang)

    title_block = [
        Paragraph(content.TITLE, st["title"]),
        Paragraph(content.AUTHORS, st["authors"]),
        Spacer(1, 7),
        Paragraph("Abstract" if lang == "en" else "摘要", st["abshead"]),
        Paragraph(content.ABSTRACT, st["abstract"]),
    ]
    title_h = 6
    for fl in title_block:
        title_h += fl.wrap(CONTENT_W, PAGE_H)[1]
    title_h += 16

    y_top = PAGE_H - TM
    col_top = y_top - title_h - 3
    col_h = col_top - BM

    # Pre-compute wide-figure bridge templates
    wide = {}
    for block in content.BLOCKS:
        if block[0] == "fig" and block[2] > 3.2:
            wpt, hpt = image_size(os.path.join(FIGS, block[1]), block[2])
            cap = Paragraph(block[3], st["caption"])
            cap_h = cap.wrap(CONTENT_W, PAGE_H)[1]
            wide[block[1]] = hpt + cap_h + 8

    def footer(canvas, doc):
        canvas.saveState()
        canvas.setFont("Body", 9)
        canvas.drawCentredString(PAGE_W / 2.0, 0.55 * inch, str(canvas.getPageNumber()))
        canvas.restoreState()

    title_frame = Frame(LM, y_top - title_h, CONTENT_W, title_h, id="title",
                        leftPadding=0, rightPadding=0, topPadding=0, bottomPadding=0)
    c1 = Frame(LM, BM, COL_W, col_h, id="c1", leftPadding=0, rightPadding=0,
               topPadding=0, bottomPadding=0)
    c2 = Frame(LM + COL_W + COL_GAP, BM, COL_W, col_h, id="c2", leftPadding=0, rightPadding=0,
               topPadding=0, bottomPadding=0)
    rc1 = Frame(LM, BM, COL_W, y_top - BM, id="rc1", leftPadding=0, rightPadding=0,
                topPadding=0, bottomPadding=0)
    rc2 = Frame(LM + COL_W + COL_GAP, BM, COL_W, y_top - BM, id="rc2", leftPadding=0,
                rightPadding=0, topPadding=0, bottomPadding=0)
    full = Frame(LM, BM, CONTENT_W, y_top - BM, id="full", leftPadding=0, rightPadding=0,
                 topPadding=0, bottomPadding=0)

    templates = [
        PageTemplate(id="first", frames=[title_frame, c1, c2], onPage=footer),
        PageTemplate(id="rest", frames=[rc1, rc2], onPage=footer),
        PageTemplate(id="app", frames=[full], onPage=footer),
    ]
    for i, (name, h) in enumerate(wide.items()):
        top = y_top - h - 4
        ch = top - BM
        bf = Frame(LM, top, CONTENT_W, h, id=f"br{i}", leftPadding=0, rightPadding=0,
                   topPadding=0, bottomPadding=0)
        bc1 = Frame(LM, BM, COL_W, ch, id=f"bc{i}a", leftPadding=0, rightPadding=0,
                    topPadding=0, bottomPadding=0)
        bc2 = Frame(LM + COL_W + COL_GAP, BM, COL_W, ch, id=f"bc{i}b", leftPadding=0,
                    rightPadding=0, topPadding=0, bottomPadding=0)
        templates.append(PageTemplate(id=f"bridge_{name}", frames=[bf, bc1, bc2], onPage=footer))

    doc = BaseDocTemplate(os.path.join(HERE, f"report_{lang}.pdf"), pagesize=letter,
                          leftMargin=LM, rightMargin=RM, topMargin=TM, bottomMargin=BM,
                          title=content.TITLE.replace("&#8211;", "-"), author="DSAA 2012")
    doc.addPageTemplates(templates)

    story = [NextPageTemplate("rest")]
    story += title_block
    story.append(FrameBreak())
    for block in content.BLOCKS:
        kind = block[0]
        if kind == "h1":
            story.append(Paragraph(block[1], st["h1"]))
        elif kind == "h2":
            story.append(Paragraph(block[1], st["h2"]))
        elif kind == "p":
            story.append(Paragraph(block[1], st["body"]))
        elif kind == "fig":
            path, width_in, caption = block[1], block[2], block[3]
            if path in wide:
                story.append(NextPageTemplate(f"bridge_{path}"))
                story.append(PageBreak())
                story += figure_flowable(path, width_in, caption, st)
                story.append(FrameBreak())
                story.append(NextPageTemplate("rest"))
            else:
                story.append(KeepTogether(figure_flowable(path, width_in, caption, st)))
        elif kind == "table":
            story.append(KeepTogether([Paragraph(block[2], st["tablecap"]), tables[block[1]]]))
    story.append(PageBreak())
    story.append(Paragraph("References" if lang == "en" else "参考文献", st["h1"]))
    for i, ref in enumerate(content.REFS, 1):
        story.append(Paragraph(f"[{i}]&nbsp;&nbsp;{ref}", st["ref"]))
    story.append(NextPageTemplate("app"))
    story.append(PageBreak())
    for block in content.APPENDIX:
        kind = block[0]
        if kind == "h1":
            story.append(Paragraph(block[1], st["h1"]))
        elif kind == "p":
            story.append(Paragraph(block[1], st["body"]))
        elif kind == "fig":
            story.append(KeepTogether(figure_flowable(block[1], block[2], block[3], st)))
        elif kind == "table":
            story.append(KeepTogether([Paragraph(block[2], st["tablecap"]), tables[block[1]]]))
    doc.build(story)
    print("wrote", os.path.join(HERE, f"report_{lang}.pdf"))


if __name__ == "__main__":
    lang = sys.argv[1] if len(sys.argv) > 1 else "en"
    build(lang)

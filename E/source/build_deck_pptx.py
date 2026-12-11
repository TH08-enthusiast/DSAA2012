# -*- coding: utf-8 -*-
"""Build presenter decks (.pptx) with speaker notes merged from the video scripts.

The deck uses native shapes/tables (no embedded pictures) so PowerPoint opens it
reliably on this machine; the visual language mirrors slides_*.pdf.

Run with the bundled DSH Python (python-pptx):
  python build_deck_pptx.py en
  python build_deck_pptx.py zh
"""
import html
import os
import re
import sys

from pptx import Presentation
from pptx.dml.color import RGBColor
from pptx.enum.shapes import MSO_SHAPE
from pptx.enum.text import MSO_ANCHOR, PP_ALIGN
from pptx.util import Inches, Pt

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import build_deck as bd  # noqa: E402

INK = RGBColor(0x1B, 0x2A, 0x41)
ACCENT = RGBColor(0x2F, 0x6F, 0x9F)
ACCENT2 = RGBColor(0xC0, 0x39, 0x2B)
GRAY = RGBColor(0x5B, 0x64, 0x72)
LIGHT = RGBColor(0xF1, 0xF5, 0xF9)
WHITE = RGBColor(0xFF, 0xFF, 0xFF)


def clean(s):
    s = html.unescape(str(s))
    s = s.replace("&nbsp;", " ")
    s = re.sub(r"</?(i|b|sub|super)>", "", s)
    return s


def notes_from_script(lang):
    name = "video_script_en.md" if lang == "en" else "video_script_zh.md"
    path = os.path.join(HERE, "..", name)
    if not os.path.exists(path):
        return {}
    lines = open(path, encoding="utf-8").read().splitlines()
    notes, cur, buf = {}, None, []
    head_re = re.compile(r"^##\s+.*?(?:Slides?|第)\s*(\d+)\s*(?:[–-]\s*(\d+))?")
    for line in lines:
        m = head_re.match(line)
        if m:
            if cur is not None:
                notes[cur] = buf
            start = int(m.group(1)); end = int(m.group(2) or start)
            cur = (start, end)
            buf = []
        elif cur and line.startswith(">"):
            text = line.lstrip(">").strip()
            if text:
                buf.append(text)
        elif line.startswith("## ") and cur:
            notes[cur] = buf
            cur = None
    if cur:
        notes[cur] = buf
    out = {}
    for (a, b), paras in notes.items():
        body = "\n".join(paras)
        if a == b:
            out[a] = body
        else:
            pages = list(range(a, b + 1))
            for i, page in enumerate(pages):
                out[page] = body if i == 0 else "（接上页）" if lang == "zh" else "(continued)"
    return out


def add_text(slide, x, y, w, h, s, size, font, bold=False, color=INK, align=PP_ALIGN.LEFT,
             anchor=MSO_ANCHOR.TOP, spacing=1.0, space_after=0):
    tb = slide.shapes.add_textbox(Inches(x), Inches(y), Inches(w), Inches(h))
    tf = tb.text_frame
    tf.word_wrap = True
    tf.vertical_anchor = anchor
    tf.margin_left = tf.margin_right = tf.margin_top = tf.margin_bottom = 0
    for i, line in enumerate(s.split("\n")):
        p = tf.paragraphs[0] if i == 0 else tf.add_paragraph()
        p.alignment = align
        p.line_spacing = spacing
        p.space_after = Pt(space_after)
        r = p.add_run(); r.text = line
        r.font.name = font; r.font.size = Pt(size); r.font.bold = bold
        r.font.color.rgb = color
    return tb


def add_bullets(slide, items, x, y, w, h, size, font, gap=10):
    tb = slide.shapes.add_textbox(Inches(x), Inches(y), Inches(w), Inches(h))
    tf = tb.text_frame; tf.word_wrap = True
    tf.margin_left = tf.margin_right = tf.margin_top = tf.margin_bottom = 0
    for i, item in enumerate(items):
        p = tf.paragraphs[0] if i == 0 else tf.add_paragraph()
        p.line_spacing = 1.08; p.space_after = Pt(gap)
        r1 = p.add_run(); r1.text = "\u25aa  "
        r1.font.name = font; r1.font.size = Pt(size); r1.font.bold = True; r1.font.color.rgb = ACCENT
        r2 = p.add_run(); r2.text = clean(item)
        r2.font.name = font; r2.font.size = Pt(size); r2.font.color.rgb = INK
    return tb


def bar(slide, x, y, w, h, color):
    sh = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(x), Inches(y), Inches(w), Inches(h))
    sh.fill.solid(); sh.fill.fore_color.rgb = color
    sh.line.fill.background()
    sh.shadow.inherit = False
    return sh


def card(slide, x, y, w, h, fill=LIGHT):
    sh = slide.shapes.add_shape(MSO_SHAPE.ROUNDED_RECTANGLE, Inches(x), Inches(y), Inches(w), Inches(h))
    sh.fill.solid(); sh.fill.fore_color.rgb = fill
    sh.line.fill.background()
    sh.shadow.inherit = False
    sh.adjustments[0] = 0.08
    return sh


def title_slide(prs, font, lang):
    s = prs.slides.add_slide(prs.slide_layouts[6])
    bar(s, 0, 0, 13.333, 7.5, INK)
    bar(s, 0.9, 1.5, 1.1, 0.07, ACCENT)
    add_text(s, 0.9, 1.0, 11.5, 0.4, "DSAA 2012   \u00b7   DEEP LEARNING   \u00b7   COURSE PROJECT", 12, font, True,
             RGBColor(0x9F, 0xC3, 0xDC))
    add_text(s, 0.9, 1.85, 11.6, 1.6, clean(bd.TITLES[lang]), 34, font, True, WHITE, spacing=1.02)
    add_text(s, 0.9, 3.55, 11.4, 0.8, clean(bd.SUBTITLES[lang]), 16, font, False, RGBColor(0xC9, 0xD6, 0xE2))
    bar(s, 0.9, 4.6, 11.5, 0.02, RGBColor(0x3A, 0x4A, 0x5E))
    add_text(s, 0.9, 4.85, 11.2, 0.4, "[[AUTHOR_NAME]]   \u00b7   Student ID [[STUDENT_ID]]   \u00b7   [[EMAIL]]",
             13, font, False, WHITE)
    add_text(s, 0.9, 5.3, 11.2, 0.4, "[[AFFILIATION]]", 11, font, False, RGBColor(0x9F, 0xB0, 0xC2))
    add_text(s, 0.9, 6.6, 11.2, 0.4, "Report and video due 11 December 2026   \u00b7   [[DATE]]", 10, font,
             False, RGBColor(0x8B, 0x9A, 0xAB))
    return s


def accuracy_bars(slide, font):
    rows = [("MLP / random", 0.900, INK), ("Cosine / random", 0.888, RGBColor(0x9A, 0xA0, 0xA6)),
            ("MLP / perturbed", 0.499, INK), ("Cosine / perturbed", 0.502, RGBColor(0x9A, 0xA0, 0xA6))]
    x0, maxw, base = 7.0, 4.3, 0.40
    for i, (label, v, col) in enumerate(rows):
        y = 1.85 + i * 0.95
        add_text(slide, 5.7, y + 0.05, 1.25, 0.3, label, 9, font, False, GRAY, PP_ALIGN.RIGHT)
        w = (v - base) / 0.60 * maxw
        bar(slide, x0, y, w, 0.42, col)
        add_text(slide, x0 + w + 0.08, y + 0.04, 0.8, 0.3, f"{v:.3f}", 10, font, True, INK)
    bar(slide, x0 + (0.5 - base) / 0.60 * maxw, 1.55, 0.012, 4.65, RGBColor(0x88, 0x88, 0x88))
    add_text(slide, 5.7, 6.35, 7.0, 0.3, "chance = 0.500", 9, font, False, GRAY)


def embed_rows(slide, font):
    rows = [("mismatched pair", 0.449, ACCENT2),
            ("informal vs formal", 0.523, RGBColor(0x6B, 0x72, 0x80)),
            ("perturbed (same anchor)", 0.981, ACCENT)]
    x0, w = 6.9, 5.0
    for i, (label, v, col) in enumerate(rows):
        y = 1.9 + i * 1.35
        bar(slide, x0, y + 0.30, w, 0.02, RGBColor(0xD0, 0xD6, 0xDE))
        bar(slide, x0 + (v - 0.2) / 0.82 * w, y + 0.17, 0.06, 0.3, col)
        add_text(slide, x0, y + 0.36, 3.2, 0.28, label, 9, font, False, GRAY)
        add_text(slide, x0 + (v - 0.2) / 0.82 * w - 0.2, y + 0.02, 0.7, 0.28, f"{v:.3f}", 10, font, True, col)


def compare_cards(slide, font, lang):
    heads = [("RANDOM NEGATIVE", "another problem's formal statement", GRAY),
             ("CONTROLLED NEGATIVE", "one mathematical feature edited", ACCENT2)]
    for i, (h, body, col) in enumerate(heads):
        y = 1.85 + i * 2.35
        card(slide, 7.0, y, 5.6, 1.9)
        add_text(slide, 7.3, y + 0.22, 5.0, 0.3, h, 10, font, True, col)
        add_text(slide, 7.3, y + 0.72, 4.9, 0.9, body, 14, font, False, INK, spacing=1.1)


def taxonomy_bars(slide, font):
    rows = [("encoding bug", 29), ("false claim", 26), ("conclusion mismatch", 20),
            ("partial formalization", 18), ("vacuous", 17)]
    for i, (label, v) in enumerate(rows):
        y = 2.95 + i * 0.62
        add_text(slide, 5.4, y, 1.5, 0.3, label, 8.5, font, False, GRAY, PP_ALIGN.RIGHT)
        bar(slide, 7.0, y, v / 30 * 3.6, 0.34, ACCENT2)
        add_text(slide, 7.05 + v / 30 * 3.6, y + 0.02, 0.5, 0.3, str(v), 9.5, font, True, INK)


def table_slide(slide, rows, font):
    shape = slide.shapes.add_table(len(rows), len(rows[0]), Inches(6.9), Inches(2.0), Inches(5.7),
                                   Inches(0.5 * len(rows)))
    t = shape.table
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            cell = t.cell(r, c)
            cell.text = clean(val)
            cell.fill.solid()
            cell.fill.fore_color.rgb = INK if r == 0 else (LIGHT if r % 2 else WHITE)
            for p in cell.text_frame.paragraphs:
                p.alignment = PP_ALIGN.LEFT if c == 0 else PP_ALIGN.CENTER
                for run in p.runs:
                    run.font.name = font
                    run.font.size = Pt(11)
                    run.font.bold = r == 0
                    run.font.color.rgb = WHITE if r == 0 else INK
            cell.margin_left = cell.margin_right = Inches(0.06)


def error_cards(slide, examples, font):
    for i, (tag, text, logit) in enumerate(examples):
        y = 3.9 + i * 1.35
        card(slide, 0.7, y, 11.9, 1.1)
        add_text(slide, 0.95, y + 0.14, 2.0, 0.3, tag, 9.5, font, True, ACCENT2)
        add_text(slide, 0.95, y + 0.52, 9.2, 0.4, clean(text), 12.5, font, False, INK)
        add_text(slide, 10.4, y + 0.22, 2.0, 0.5, logit, 18, font, True, ACCENT2, PP_ALIGN.RIGHT)


def content_slide(prs, cfg, idx, total, font, lang):
    s = prs.slides.add_slide(prs.slide_layouts[6])
    add_text(s, 0.7, 0.45, 12.0, 0.9, clean(cfg["title"]), 26, font, True, INK)
    bar(s, 0.7, 1.28, 1.0, 0.055, ACCENT)
    kind = cfg["type"]

    if kind == "bullets":
        add_bullets(s, cfg["bullets"], 0.7, 1.75, 11.9, 4.9, 17, font, 11)
    elif kind == "stat":
        add_bullets(s, cfg["bullets"], 0.7, 1.75, 4.4, 4.9, 12.5, font, 8)
        card(s, 5.4, 1.75, 7.2, 0.95)
        add_text(s, 5.65, 1.85, 2.0, 0.7, clean(cfg["stat"][0]), 36, font, True, ACCENT2)
        add_text(s, 7.75, 2.0, 4.5, 0.5, clean(cfg["stat"][1]).replace("\n", "  "), 10, font, False, GRAY)
        taxonomy_bars(s, font)
    elif kind == "compare":
        add_bullets(s, cfg["bullets"], 0.7, 1.75, 5.8, 4.9, 13.5, font, 9)
        compare_cards(s, font, lang)
    elif kind == "img":
        add_bullets(s, cfg["bullets"], 0.7, 1.75, 5.0, 4.9, 12.5, font, 9)
        if "main" in cfg["img"]:
            accuracy_bars(s, font)
        elif "embed" in cfg["img"]:
            embed_rows(s, font)
        else:
            for i, (big, lab, col) in enumerate([("0.90", "random mismatches", ACCENT),
                                                ("0.50", "controlled perturbations", ACCENT2)]):
                card(s, 5.8, 1.9 + i * 2.2, 6.7, 1.7)
                add_text(s, 6.1, 2.1 + i * 2.2, 1.8, 0.8, big, 34, font, True, col)
                add_text(s, 8.0, 2.35 + i * 2.2, 4.2, 0.5, lab, 12, font, False, GRAY)
    elif kind == "table":
        add_bullets(s, cfg["bullets"], 0.7, 1.75, 5.6, 4.9, 12.5, font, 9)
        table_slide(s, cfg["table"], font)
    elif kind == "error":
        add_bullets(s, cfg["bullets"], 0.7, 1.7, 11.9, 2.0, 14, font, 7)
        error_cards(s, cfg["examples"], font)
    elif kind == "refs":
        add_text(s, 0.7, 1.65, 12.0, 0.4, "Full references are in the report. Selected sources:", 11, font,
                 False, GRAY)
        refs = [f"[{i+1}] {r}" for i, r in enumerate(bd.REFS)]
        add_text(s, 0.7, 2.15, 5.9, 4.6, "\n".join(refs[:6]), 8, font, False, INK, spacing=1.25)
        add_text(s, 6.7, 2.15, 5.9, 4.6, "\n".join(refs[6:]), 8, font, False, INK, spacing=1.25)

    bar(s, 0, 7.18, 13.333, 0.005, RGBColor(0xD8, 0xDE, 0xE6))
    add_text(s, 0.7, 7.22, 8.0, 0.25, "DSAA 2012 Deep Learning  \u00b7  Lean\u2013informal theorem alignment",
             8, font, False, GRAY)
    add_text(s, 11.9, 7.22, 0.8, 0.25, f"{idx} / {total}", 8, font, False, GRAY, PP_ALIGN.RIGHT)
    return s


def build(lang, out):
    font = "Microsoft YaHei" if lang == "zh" else "Arial"
    _, slides = bd.content(lang)
    notes = notes_from_script(lang)
    notes.setdefault(14, "References slide. Full citations are in the report." if lang == "en" else "参考文献页，完整引用见报告。")
    prs = Presentation()
    prs.slide_width = Inches(13.333)
    prs.slide_height = Inches(7.5)
    total = len(slides)
    for i, cfg in enumerate(slides, 1):
        if cfg["type"] == "title":
            s = title_slide(prs, font, lang)
        else:
            s = content_slide(prs, cfg, i, total, font, lang)
        if i in notes:
            s.notes_slide.notes_text_frame.text = notes[i]
    prs.save(out)
    print("wrote", out, total, "slides;", len(notes), "slides with notes")


if __name__ == "__main__":
    lang = sys.argv[1] if len(sys.argv) > 1 else "en"
    out = sys.argv[2] if len(sys.argv) > 2 else os.path.join(HERE, f"slides_{lang}_notes.pptx")
    build(lang, out)

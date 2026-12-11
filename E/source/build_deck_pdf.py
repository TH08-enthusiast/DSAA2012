# -*- coding: utf-8 -*-
"""Render the slide decks to PDF with ReportLab (no PowerPoint dependency)."""
import os
import sys

from PIL import Image as PILImage
from reportlab.lib import colors
from reportlab.lib.enums import TA_LEFT, TA_RIGHT
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.units import inch
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import Paragraph, Table, TableStyle

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import build_deck as deck  # noqa: E402  (content only)

W, H = 960.0, 540.0
INK = colors.HexColor("#1B2A41")
ACCENT = colors.HexColor("#2F6F9F")
ACCENT2 = colors.HexColor("#C0392B")
GRAY = colors.HexColor("#5B6472")
LIGHT = colors.HexColor("#F1F5F9")
WHITE = colors.white
FONT = "Helvetica"
FONTB = "Helvetica-Bold"
FONT_A = FONT
FONTB_A = FONTB


def register_zh():
    pdfmetrics.registerFont(TTFont("Sans", r"C:\Windows\Fonts\simhei.ttf"))
    pdfmetrics.registerFontFamily("Sans", normal="Sans", bold="Sans", italic="Sans", boldItalic="Sans")


def styles(lang):
    body = 16.4 if lang == "en" else 15.6
    lead = 20.8 if lang == "en" else 22.2
    return {
        "title": ParagraphStyle("title", fontName=FONTB, fontSize=26, leading=31, textColor=INK),
        "bullet": ParagraphStyle("bullet", fontName=FONT, fontSize=body, leading=lead, textColor=INK,
                                 leftIndent=15, bulletIndent=2, spaceBefore=0, spaceAfter=0),
        "small": ParagraphStyle("small", fontName=FONT, fontSize=11.5, leading=14.5, textColor=GRAY),
        "cell": ParagraphStyle("cell", fontName=FONT, fontSize=10.5, leading=12.5, textColor=INK),
        "ref": ParagraphStyle("ref", fontName=FONT, fontSize=8.6, leading=11.0, textColor=INK),
        "cellh": ParagraphStyle("cellh", fontName=FONTB, fontSize=10.5, leading=12.5, textColor=WHITE),
        "cardhead": ParagraphStyle("ch", fontName=FONTB, fontSize=10, leading=12, textColor=ACCENT2),
        "cardbody": ParagraphStyle("cb", fontName=FONT, fontSize=13, leading=16, textColor=INK),
    }


def wrap(c, text, x, top, width, style, bullet=None):
    p = Paragraph(text, style, bulletText=bullet)
    w, h = p.wrapOn(c, width, 2000)
    p.drawOn(c, x, top - h)
    return h


def bullets_height(c, items, width, style, gap):
    total = 0.0
    for item in items:
        p = Paragraph(item, style, bulletText="\u25aa")
        w, h = p.wrapOn(c, width, 2000)
        total += h + gap
    return total - gap


def draw_bullets(c, items, x, top, width, style, gap=10):
    y = top
    for item in items:
        p = Paragraph(item, style, bulletText="\u25aa")
        w, h = p.wrapOn(c, width, 2000)
        p.drawOn(c, x, y - h)
        y -= h + gap
    return y


def draw_image(c, path, x, top, width, max_h=None):
    with PILImage.open(path) as im:
        iw, ih = im.size
    h = width * ih / iw
    if max_h and h > max_h:
        h = max_h
        width = h * iw / ih
    c.drawImage(path, x, top - h, width=width, height=h, mask="auto")
    return h


def round_card(c, x, top, w, h, fill=LIGHT):
    c.setFillColor(fill)
    c.setStrokeColor(fill)
    c.roundRect(x, top - h, w, h, 6, stroke=0, fill=1)


def footer(c, idx, total, lang):
    c.setStrokeColor(colors.HexColor("#D8DEE6"))
    c.setLineWidth(0.6)
    c.line(44, 30, W - 44, 30)
    c.setFillColor(GRAY)
    c.setFont(FONT_A, 8.5)
    c.drawString(44, 18, "DSAA 2012 Deep Learning  \u00b7  Lean\u2013informal theorem alignment")
    c.drawRightString(W - 44, 18, f"{idx} / {total}")


def title_slide(c, lang, font):
    c.setFillColor(INK)
    c.rect(0, 0, W, H, stroke=0, fill=1)
    c.setFillColor(ACCENT)
    c.rect(64, 402, 78, 4, stroke=0, fill=1)
    c.setFillColor(colors.HexColor("#9FC3DC"))
    c.setFont(font, 10.5)
    c.drawString(64, 430, "DSAA 2012   \u00b7   DEEP LEARNING   \u00b7   COURSE PROJECT")
    c.setFillColor(WHITE)
    c.setFont(font, 33)
    title = deck.TITLES[lang]
    if lang == "en":
        c.drawString(64, 340, "Easy Random Mismatches,")
        c.drawString(64, 298, "Hard Semantic Perturbations")
        c.setFont(font, 15)
        c.setFillColor(colors.HexColor("#C9D6E2"))
        c.drawString(64, 250, "Probing a lightweight aligner for 1.73M Lean\u2013informal theorem pairs")
    else:
        c.drawString(64, 340, deck.TITLES["zh"])
        c.setFont(font, 15)
        c.setFillColor(colors.HexColor("#C9D6E2"))
        c.drawString(64, 250, "面向 173 万条 Lean\u2013非形式定理配对的轻量级判别器实证研究")
    c.setStrokeColor(colors.HexColor("#3A4A5E"))
    c.setLineWidth(1)
    c.line(64, 215, W - 64, 215)
    c.setFillColor(WHITE)
    c.setFont(font, 12.5)
    c.drawString(64, 185, "[[AUTHOR_NAME]]   \u00b7   Student ID [[STUDENT_ID]]   \u00b7   [[EMAIL]]")
    c.setFillColor(colors.HexColor("#9FB0C2"))
    c.setFont(font, 10.5)
    c.drawString(64, 160, "[[AFFILIATION]]")
    c.setFillColor(colors.HexColor("#8B9AAB"))
    c.drawString(64, 62, "Report and video due 11 December 2026   \u00b7   [[DATE]]")


def draw_slide(c, cfg, idx, total, lang, st, font):
    kind = cfg["type"]
    ty = H - 44
    p = Paragraph(cfg["title"], st["title"])
    w, th = p.wrapOn(c, 872, 200)
    p.drawOn(c, 44, ty - th)
    bar_y = ty - th - 10
    c.setFillColor(ACCENT)
    c.rect(44, bar_y, 64, 3, stroke=0, fill=1)
    top = bar_y - 24

    bottom_lim = 56

    def centered_start(block_h):
        free = top - bottom_lim - block_h
        return top - max(0.0, free * 0.5)

    if kind == "bullets":
        bh = bullets_height(c, cfg["bullets"], 872, st["bullet"], 15)
        draw_bullets(c, cfg["bullets"], 44, centered_start(bh), 872, st["bullet"], gap=15)
    elif kind == "img":
        bh = bullets_height(c, cfg["bullets"], 445, st["bullet"], 14)
        with PILImage.open(os.path.join(HERE, cfg["img"])) as im:
            iw, ih = im.size
        img_h = min(400 * ih / iw, 340)
        start = centered_start(max(bh, img_h))
        draw_bullets(c, cfg["bullets"], 44, start, 445, st["bullet"], gap=14)
        draw_image(c, os.path.join(HERE, cfg["img"]), 515, start, 425, max_h=340)
    elif kind == "stat":
        bh = bullets_height(c, cfg["bullets"], 470, st["bullet"], 13)
        block = max(bh, 330)
        start = centered_start(block)
        draw_bullets(c, cfg["bullets"], 44, start, 470, st["bullet"], gap=13)
        y = start
        round_card(c, 540, y, 380, 84)
        c.setFillColor(ACCENT2)
        c.setFont(FONTB_A, 36)
        c.drawString(556, y - 54, cfg["stat"][0])
        c.setFillColor(GRAY)
        c.setFont(FONT_A, 10.5)
        lines = cfg["stat"][1].split("\n")
        for i, line in enumerate(lines):
            c.drawString(716, y - 34 - i * 14, line)
        draw_image(c, os.path.join(HERE, cfg["img"]), 540, y - 104, 380, max_h=230)
    elif kind == "compare":
        bh = bullets_height(c, cfg["bullets"], 470, st["bullet"], 13)
        start = centered_start(max(bh, 226))
        draw_bullets(c, cfg["bullets"], 44, start, 470, st["bullet"], gap=13)
        cards = [("RANDOM NEGATIVE", "another problem\u2019s formal statement", GRAY),
                 ("CONTROLLED NEGATIVE", "one mathematical feature edited", ACCENT2)]
        y = start
        for head, body, col in cards:
            round_card(c, 540, y, 380, 96)
            c.setFillColor(col)
            c.setFont(FONTB_A, 9.5)
            c.drawString(556, y - 24, head)
            c.setFillColor(INK)
            c.setFont(FONT_A, 12.5)
            c.drawString(556, y - 52, body)
            y -= 116
    elif kind == "table":
        bh = bullets_height(c, cfg["bullets"], 470, st["bullet"], 13)
        start = centered_start(max(bh, 200))
        draw_bullets(c, cfg["bullets"], 44, start, 470, st["bullet"], gap=13)
        rows = cfg["table"]
        data = [[Paragraph(str(v), st["cellh"] if ri == 0 else st["cell"]) for v in row] for ri, row in enumerate(rows)]
        t = Table(data, colWidths=[165, 70, 80, 62], hAlign="LEFT")
        t.setStyle(TableStyle([
            ("BACKGROUND", (0, 0), (-1, 0), INK),
            ("TEXTCOLOR", (0, 0), (-1, 0), WHITE),
            ("FONTNAME", (0, 0), (-1, 0), FONTB),
            ("BACKGROUND", (0, 1), (-1, -1), LIGHT),
            ("GRID", (0, 0), (-1, -1), 0, WHITE),
            ("VALIGN", (0, 0), (-1, -1), "MIDDLE"),
            ("TOPPADDING", (0, 0), (-1, -1), 6),
            ("BOTTOMPADDING", (0, 0), (-1, -1), 6),
            ("LEFTPADDING", (0, 0), (-1, -1), 6),
        ]))
        tw, tht = t.wrapOn(c, 400, 400)
        t.drawOn(c, 540, start - tht)
    elif kind == "error":
        bh = bullets_height(c, cfg["bullets"], 872, st["bullet"], 12)
        draw_bullets(c, cfg["bullets"], 44, top, 872, st["bullet"], gap=12)
        y = top - bh - 34
        for tag, text, logit in cfg["examples"]:
            round_card(c, 44, y, 872, 78)
            c.setFillColor(ACCENT2)
            c.setFont(FONTB_A, 10)
            c.drawString(60, y - 24, tag)
            c.setFillColor(INK)
            c.setFont(FONT_A, 13.5)
            c.drawString(60, y - 52, text)
            c.setFillColor(ACCENT2)
            c.setFont(FONTB_A, 18)
            c.drawRightString(896, y - 44, logit)
            y -= 94
    elif kind == "refs":
        c.setFillColor(GRAY)
        c.setFont(FONT_A, 10.5)
        c.drawString(44, top - 4, "Full references are in the report. Selected sources:")
        items = [f"[{i+1}] {r}" for i, r in enumerate(deck.REFS)]
        left, right = items[:6], items[6:]
        draw_bullets(c, left, 44, top - 26, 420, st["ref"], gap=5)
        draw_bullets(c, right, 496, top - 26, 420, st["ref"], gap=5)

    footer(c, idx, total, lang)


def build(lang, out):
    from reportlab.pdfgen import canvas

    global FONT_A, FONTB_A
    if lang == "zh":
        register_zh()
        font = "Sans"
        FONT_A = FONTB_A = "Sans"
    else:
        font = FONT
        FONT_A = FONT
        FONTB_A = FONTB
    st = styles(lang)
    if lang == "zh":
        for key, s in st.items():
            s.fontName = "Sans"
    _, slides = deck.content(lang)
    total = len(slides)
    c = canvas.Canvas(out, pagesize=(W, H))
    c.setTitle("DSAA 2012 — Lean–informal theorem alignment")
    for i, cfg in enumerate(slides, 1):
        if cfg["type"] == "title":
            title_slide(c, lang, font)
        else:
            draw_slide(c, cfg, i, total, lang, st, font)
        c.showPage()
    c.save()
    print("wrote", out, total, "slides")


if __name__ == "__main__":
    lang = sys.argv[1] if len(sys.argv) > 1 else "en"
    out = sys.argv[2] if len(sys.argv) > 2 else os.path.join(HERE, f"slides_{lang}.pdf")
    build(lang, out)

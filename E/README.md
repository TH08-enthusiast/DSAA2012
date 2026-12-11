# E — Report and slides (finished products)

This folder ships the finished deliverables only. The generators, figures and intermediate files live
in the working copy and are not part of this repository; the analysis code that produces every number
in the report is in `scripts/`.

| File | Pages | Description |
|---|---|---|
| `report/report_en.pdf` | 6 | English report, official NeurIPS 2025 LaTeX template: 4 pages of main text + references + appendices A–E (the submission version) |
| `report/report_zh.pdf` | 7 | Chinese report, two-column ReportLab build: 4 pages of main text + references + appendices A–D |
| `slides/slides_en.pdf` | 14 | English slides: 13 content pages + 1 references page (limit: 15 excluding references) |
| `slides/slides_zh.pdf` | 14 | Chinese slides, same structure |
| `slides/slides_en_notes.pptx` | 14 | English slides as an editable deck, with the narration for each page in the speaker-notes pane |
| `slides/slides_zh_notes.pptx` | 14 | Chinese slides as an editable deck, same speaker-notes setup |

## Notes

- The PPTX decks redraw the charts with native shapes and tables (editable); `slides_*.pdf` is the
  design reference.
- The video scripts (`video_script_en.md`, `video_script_zh.md`) are recording aids and stay in the
  working copy, not here.
- The report and slide sources (`content_en.py`, `build_report_tex.py`, `build_deck*.py`, …) are kept
  in the working copy so the PDFs can be regenerated after an edit.

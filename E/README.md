# E — Report and slides (English, finished products)

This folder ships the finished English deliverables only. The generators, figures, intermediate files
and the Chinese originals live in the working copy and are not part of this repository; the analysis
code that produces every number in the report is in `scripts/`.

| File | Pages | Description |
|---|---|---|
| `report/report_en.pdf` | 6 | Report, official NeurIPS 2025 LaTeX template: 4 pages of main text + references + appendices A–E (the submission version) |
| `slides/slides_en.pdf` | 14 | Slides: 13 content pages + 1 references page (limit: 15 excluding references) |
| `slides/slides_en_notes.pptx` | 14 | The same deck as an editable PPTX, with the narration for each page in the speaker-notes pane |

## Notes

- The PPTX deck redraws the charts with native shapes and tables (editable); `slides_en.pdf` is the
  design reference.
- The video script (`video_script_en.md`) is a recording aid and stays in the working copy, not here.
- The report and slide sources (`content_en.py`, `build_report_tex.py`, `build_deck*.py`, …) are kept
  in the working copy so the PDFs can be regenerated after an edit.

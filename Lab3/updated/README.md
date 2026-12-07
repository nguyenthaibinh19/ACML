# Lab 3: updated version

Ege's pass over the Lab 3 submission. Nothing outside this folder was changed.

| File | What it is |
|---|---|
| `ACML_A3_Report.pdf` | Updated Part 3 report, 2 pages, same layout and style as our A1/A2 reports |
| `ACML_A3_Report_fallback.pdf` | Same report, but the Limitations paragraph only uses numbers already printed in the notebook (see below) |
| `ACML_A3_Report_editable.docx` | Word version of the main report, for quick wording changes |
| `lab3_f_reviewed.ipynb` | `lab3_f.ipynb` with the changes listed below; all original outputs are unchanged |
| `VIDEO-EGE-HALF.md` | Ege's lines for the 2:15 to 4:30 part of the video, matched to the report |
| `source/` | Markdown source, figure and stylesheets for the report |

## What changed

**Report**
- Descriptive title, with the assignment name as the subtitle; numbered sections, Table 1 / Figure 1 captions, same stylesheet as A2.
- Interpretation now gives a clear verdict on the hypothesis, explains why accuracy levels off (fixed 3-hop receptive field, lecture 4.2), discusses cost (16.6x the parameters for 2.1x the training time), limitations and a conclusion.
- New Figure 1: test accuracy against parameter count (log scale) with ±1 SD over the three seeds. Every value comes from the summary table printed in the notebook.

**Notebook**
- New cell right after the width sweep that prints the per-seed results and the 256 vs 128 gap per seed. The main report quotes these gaps (0.06 to 0.56 pp), so this cell has to be run before submitting. If it can't be run without re-running everything, submit the fallback PDF instead.
- Stronger reflection answers in Worked Example 1 (cost of GCN vs MLP, real datasets with low homophily) and Worked Example 2 (mean vs sum pooling, GIN).
- A comment in `train_node` explaining the CSR conversion.

## Rebuilding the report after edits

Edit `source/report/ACML_A3_Report.md`, then from `source/` run `./build.sh` (needs pandoc and Google Chrome). Run `python3 make_fallback.py` first if the fallback should pick up the same edits, then `./build.sh report/ACML_A3_Report_fallback.md`. Output goes to `source/build/`.

## Upload checklist

Notebook (`.ipynb`), one report PDF and the video, as three separate files. Don't upload `lab3_presenter.ipynb` or `Lab3_Report_Presenter.pdf`.

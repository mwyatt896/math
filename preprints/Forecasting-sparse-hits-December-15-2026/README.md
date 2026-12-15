# Forecasting Sparse Hits in Polynomial Lookup Tables

Matt Wyatt · Research draft · December 15, 2026 · 11 pages

[Read the paper](paper.pdf) · [Edit the LaTeX source](main.tex) · [Check the examples](code/check.py) · [Inspect the Lean companion](../../lean/December-15-2026/Lookup.lean)

Use the four-element field illustration to compare the loss of four descriptions of the same mask.

The lower bounds concern clipped sums of fixed, nonnegative contributions from previous hits. The interaction degree and the adaptive budget restrict the probability rule. The scheduler may do arbitrary computation. No lower bound for unrestricted prediction or computation is inferred.

## Reproduction

From this folder, run `python3 -B code/check.py` using Python 3.10 or later with assertions enabled.

The exact integer transform uses all 1,048,576 inputs of the four-element example. It checks every signed Walsh coefficient, 256 nonzero frequencies, entropy 8 and influence 6. Additional tests examine 69,696 polynomial addresses and 228 choices of parameters and budget. Logarithms in the budget tests use floating point.

Run `pdflatex -no-shell-escape -halt-on-error main.tex` three times from this folder to build a working copy called `main.pdf` with cross-references and contents. The vector figures are included. To redraw them in place, run `python3 draw.py` with ReportLab 4 installed.

## Review priorities

Check which coordinates may enter a forecast, the order of disclosure, the effect of clipping, the fixed-order comparison and where fixed degree is required in the asymptotic notation.

This manuscript was prepared with AI assistance. The [Lean scope notes](../../lean/December-15-2026/README.md) identify the statements proved formally. The remaining mathematics requires human review. Priority has not been established.

# Four-flows and Petersen minors from two zeros modulo three

Matt Wyatt · Research draft · December 15, 2026 · 15 pages

[Read the paper](paper.pdf) · [Edit the LaTeX source](main.tex) · [Check the examples](code/check.py) · [Inspect the Lean companion](../../lean/December-15-2026/Flows.lean)

Follow the four failed cuts to the labeled eight-cycle and compare it with the two-pentagon drawing of the Petersen graph.

The classification applies to bridgeless graphs with a modulo-three flow having at most two zero edges. At three zeros the manuscript gives reductions and a sufficient condition. A general three-zero result and Tutte’s unrestricted conjecture remain open here.

## Reproduction

From this folder, run `python3 -B code/check.py` using Python 3.10 or later with assertions enabled.

The finite tests include 13,999 eligible labeled simple graphs on two through six vertices, the six Petersen perfect matchings, the 27 conserved four-tip words, ring and attachment signatures, and the 16,807 labeled trees on seven vertices. The tree enumeration is a diagnostic for the equality case.

Run `pdflatex -no-shell-escape -halt-on-error main.tex` three times from this folder to build a working copy called `main.pdf` with cross-references and contents. The vector figures are included. To redraw them in place, run `python3 draw.py` with ReportLab 4 installed.

## Review priorities

Check the preservation of the zero bound under each minor operation, the two reconstructions of the terminal assignments and the exceptional tree analysis in the final sufficient condition.

This manuscript was prepared with AI assistance. The [Lean scope notes](../../lean/December-15-2026/README.md) identify the statements proved formally. The remaining mathematics requires human review. Priority has not been established.

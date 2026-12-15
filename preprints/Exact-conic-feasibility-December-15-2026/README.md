# Exact Conic Feasibility from Few Linear Measurements

Matt Wyatt · Research draft · December 15, 2026 · 13 pages

[Read the paper](paper.pdf) · [Edit the LaTeX source](main.tex) · [Check the examples](code/check.py) · [Inspect the Lean companion](../../lean/December-15-2026/Cones.lean)

Start with the trace-constrained two-by-two matrix and the attainable and unattainable optima. The proof uses candidate values to control the precision for a decision algorithm.

The complexity statements depend on the number of measurements, the designated coordinates and the structure of the nonlinear tests. They concern exact decision and optimal values, including attainment. The manuscript does not provide a general polynomial-time SDP solver.

## Reproduction

From this folder, run `python3 -B code/check.py` using Python 3.10 or later with assertions enabled.

The examples check 1,200 dual inequalities, 256 barrier derivatives, 24 hidden-direction systems and 210 bordered systems, along with Schur identities and algebraic values. The rational tests illustrate ingredients of the proof. They do not implement quantifier elimination or a general solver.

Run `pdflatex -no-shell-escape -halt-on-error main.tex` three times from this folder to build a working copy called `main.pdf` with cross-references and contents. The vector figures are included. To redraw them in place, run `python3 draw.py` with ReportLab 4 installed.

## Review priorities

Check the one-sided bound for candidates with unrealizable measurements, the number of retained variables, the specialization at vanishing perturbation, and the dependence of the coefficient bound on input length.

This manuscript was prepared with AI assistance. The [Lean scope notes](../../lean/December-15-2026/README.md) identify the statements proved formally. The remaining mathematics requires human review. Priority has not been established.

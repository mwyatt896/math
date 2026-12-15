# Fourier Entropy of Wide DNFs and Constant-Error Concentration

Matt Wyatt · Research draft · December 15, 2026 · 13 pages

[Read the paper](paper.pdf) · [Edit the LaTeX source](main.tex) · [Check the examples](code/check.py) · [Inspect the Lean companion](../../lean/December-15-2026/Entropy.lean)

Compare the two width thresholds. The product construction shows why a list capturing even a small fraction would have strong consequences.

The sufficient width contains an iterated logarithm. Removing it uniformly is one of the equivalent open assertions. The paper distinguishes that problem from the stronger small-error conjecture and from general Fourier entropy–influence.

## Reproduction

From this folder, run `python3 -B code/check.py` using Python 3.10 or later with assertions enabled.

The tests include all 256 truth tables on three bits, 96 signed DNF presentations, 25,434 restrictions and 42 product decompositions. Exact Walsh calculations also verify 13 Tribes layers and 100 weighted subcube examples. Entropy and logarithmic estimates use floating point. These small cases test proof identities. They do not reach the large sufficient width in the theorem.

Run `pdflatex -no-shell-escape -halt-on-error main.tex` three times from this folder to build a working copy called `main.pdf` with cross-references and contents.

## Review priorities

Check the distribution conditioned on failure, how influence weights pass to components, and the size and mass quantifiers when the product construction is repeated. Keep the arbitrary-DNF statements conditional.

This manuscript was prepared with AI assistance. The [Lean scope notes](../../lean/December-15-2026/README.md) identify the statements proved formally. The remaining mathematics requires human review. Priority has not been established.

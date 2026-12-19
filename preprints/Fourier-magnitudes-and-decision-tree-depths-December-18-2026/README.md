# Identical Fourier Magnitudes, Different Decision-Tree Depths

Matt Wyatt · Preprint 020 · 18 December 2026

[Read the PDF](paper.pdf) · [LaTeX](main.tex) · [Citation](CITATION.bib) · [Executable check](code/check.py) · [Manuscript map](../../CONTENTS.md#family-020)

Two balanced functions on 21 bits have identical absolute Fourier coefficients at every labeled subset. Their exact query depths are five and six. Disjoint composition raises both depths to the same arbitrary power.

The construction uses two perfect matchings of the five-bit cube. Each data sign belongs to one edge. Matching the free directions fixes the magnitudes, while the highest-degree monomials decide which first queries are possible.

[Theorem 1](paper.pdf#page=1) · [Root test](paper.pdf#page=2) · [Composition](paper.pdf#page=3)

## Scope and open question

The comparison fixes coordinate labels and uses exact deterministic queries. It leaves the largest possible ratio on a given number of inputs open.

**How far apart can deterministic depths be at fixed Fourier magnitudes?**

## Reproduce

From this directory with Python 3.10 or later and a LaTeX installation, run

```sh
python3 -E -s -B code/check.py | diff -u code/expected.txt -
cd build
pdflatex -halt-on-error main.tex
pdflatex -halt-on-error main.tex
```

The program checks the two perfect matchings, computes the labeled spectra exactly, verifies the five-query strategy and tests the obstruction to a five-query tree for the second function. The proof on page 3 handles every composition depth.

[Expected output](code/expected.txt) · [Build entry point](build/main.tex)

Adapted from Chapter 9 of *A Mathematical Theory of Puzzles and Intelligence*, Draft 18. Prepared with assistance from ChatGPT and Codex. Independent preprint awaiting review. No priority claim is made.

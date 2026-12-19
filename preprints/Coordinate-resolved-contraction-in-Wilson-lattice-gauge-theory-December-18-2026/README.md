# Coordinate-resolved contraction in Wilson lattice gauge theory

Matthew Wyatt · Research preprint 030 · 18 December 2026 · Draft for review

[Paper](paper.pdf) · [LaTeX](main.tex) · [Citation](CITATION.bib) · [Family 030](../../CONTENTS.md#family-030)

## When can local contraction certify a spectral gap uniformly in the spatial volume?

A coordinate test preserves the weakest one-factor margin under products. A separate comparison gives a volume-uniform energy gap for SU(2) Wilson transfer at fixed spatial spacing.

The Wilson bound assumes the stated coupling range and small time steps. Spatial continuum control remains open.

[Theorem 1](paper.pdf#page=1) · [Fourteen factors](paper.pdf#page=7) · [Wilson estimates](paper.pdf#page=11)

## Reproduction

The portable checks cover the product example and Wilson inequalities. The full run adds a numerical projection diagnostic.

From this directory, use Python 3.12 with assertions enabled. The first command runs the standard-library checks used in continuous integration. The remaining commands run the full suite in a Python environment of your choice.

```sh
python3 code/check.py
python3 -m pip install -r code/requirements.txt
python3 code/check.py --full
```

For the PDF, run `pdflatex -no-shell-escape -halt-on-error main.tex` twice with TeX Live. The output is `main.pdf`.

The author used AI assistance in preparing the draft and checks. The programs test specific calculations. Independent mathematical review remains pending.

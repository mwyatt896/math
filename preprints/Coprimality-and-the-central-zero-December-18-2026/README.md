# Coprimality and the central zero

Matthew Wyatt · Research preprint 028 · 18 December 2026 · Draft for review

[Paper](paper.pdf) · [LaTeX](main.tex) · [Citation](CITATION.bib) · [Family 028](../../CONTENTS.md#family-028)

## Does the second central derivative vanish for the elliptic curve 234446.a1?

A fourth moment on split primes grows like (27/16) log n for central order two and tends to 115/32 for order four.

The application to 234446.a1 still requires an independent bound on that moment.

[Theorem 1](paper.pdf#page=2) · [Two logarithmic terms](paper.pdf#page=5) · [Curve application](paper.pdf#page=6)

## Reproduction

The portable tests cover the positive weights and the limiting profile. The full run adds a point count and interval estimate for the twist.

From this directory, use Python 3.12 with assertions enabled. The first command runs the standard-library checks used in continuous integration. The remaining commands run the full suite in a Python environment of your choice.

```sh
python3 code/check.py
python3 -m pip install -r code/requirements.txt
python3 code/check.py --full
```

For the PDF, run `pdflatex -no-shell-escape -halt-on-error main.tex` twice with TeX Live. The output is `main.pdf`.

The author used AI assistance in preparing the draft and checks. The programs test specific calculations. Independent mathematical review remains pending.

# A certified cluster of four zeros near the center of an elliptic curve L-function

Matthew Wyatt · Research preprint 032 · 18 December 2026 · Draft for review

[Paper](paper.pdf) · [LaTeX](main.tex) · [Citation](CITATION.bib) · [Family 032](../../CONTENTS.md#family-032)

## Does the second central derivative vanish for the elliptic curve 234446.a1?

For 234446.a1, the completed L-function has four zeros counted with multiplicity within radius 10⁻⁵⁰⁰ of the center.

The enclosure allows both a double and a quadruple central zero.

[Theorem 1](paper.pdf#page=1) · [Disk certificate](paper.pdf#page=4) · [Central resolution](paper.pdf#page=5)

## Reproduction

The portable test checks primality and rational margins only. Run the full calculation for point counts, interval enclosures of 81 Taylor coefficients and the polynomial certificate. This can take several minutes.

From this directory, use Python 3.12 with assertions enabled. The first command runs the standard-library checks used in continuous integration. The remaining commands run the full suite in a Python environment of your choice.

```sh
python3 code/check.py
python3 -m pip install -r code/requirements.txt
python3 code/check.py --full
```

For the PDF, run `pdflatex -no-shell-escape -halt-on-error main.tex` twice with TeX Live. The output is `main.pdf`.

The author used AI assistance in preparing the draft and checks. The programs test specific calculations. Independent mathematical review remains pending.

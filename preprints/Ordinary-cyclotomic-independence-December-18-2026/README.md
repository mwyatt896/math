# Algebraic Independence of Ordinary Cyclotomic p-Adic L-Functions of Elliptic Curves

Matt Wyatt · Preprint 023 · 18 December 2026

[Read the PDF](paper.pdf) · [LaTeX](main.tex) · [Citation](CITATION.bib) · [Executable check](code/check.py) · [Manuscript map](../../CONTENTS.md#family-023)

At a common good ordinary prime at least five, the proposed criterion for algebraic independence of two cyclotomic p-adic L-functions on the trivial tame branch is that the curves be nonisogenous over the rationals.

The finite-level argument separates a fixed finite list of translates using characters at one sufficiently high conductor. For two curves, the proposed proof uses an irreducibility theorem of Dvornicich and Zannier and simultaneous conjugation of the ordinary roots.

[Theorem 1](paper.pdf#page=1) · [Theorem 2](paper.pdf#page=1) · [Shift separation](paper.pdf#page=4) · [Algebraic quotients](paper.pdf#page=5) · [Root exchange](paper.pdf#page=6) · [Scope](paper.pdf#page=7)

## Scope and further question

The pair criterion is over the rational function field in the Iwasawa variable with coefficients in the completed algebraic closure of the p-adics. For larger families the result concerns linear independence of translates. The scope of the preprint listed by Sun, Min and Cho remains to be compared.

**When are three or more ordinary cyclotomic series jointly algebraically independent?**

## Reproduce

From this directory with Python 3.10 or later and a LaTeX installation, run

```sh
python3 -E -s -B code/check.py | diff -u code/expected.txt -
cd build
pdflatex -halt-on-error main.tex
pdflatex -halt-on-error main.tex
```

The script checks Fricke matrix identities, Gauss-sum orthogonality for selected arguments and stationary phase calculations for 956 units over five prime powers. It also counts the points in an example over the field of eleven elements. The asymptotic estimates require the argument in the paper.

[Expected output](code/expected.txt) · [Build entry point](build/main.tex)

Prepared with assistance from ChatGPT and Codex. Independent preprint awaiting review. No priority claim is made.

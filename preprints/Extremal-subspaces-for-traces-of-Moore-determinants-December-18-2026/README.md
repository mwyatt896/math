# Extremal Subspaces for Traces of Moore Determinants

Matt Wyatt · Preprint 025 · 18 December 2026

[Read the PDF](paper.pdf) · [LaTeX](main.tex) · [Citation](CITATION.bib) · [Executable check](code/check.py) · [Manuscript map](../../CONTENTS.md#family-025)

In a binary field of degree twice h, suppose the products of nonzero elements of all c-dimensional subspaces of a space lie in one linear hyperplane. For c at least three and h at least four times c minus one, the space has dimension at most h. Equality characterizes scaled copies of the subfield of degree h.

The product is a Moore determinant. Expressing its trace as a cyclic sum of alternating forms gives constraints on consecutive Frobenius powers. The equality case recovers the subfield up to scaling.

[Theorem 1](paper.pdf#page=1) · [Cyclic relation](paper.pdf#page=2) · [Cut argument](paper.pdf#page=3) · [Frobenius](paper.pdf#page=4)

## Scope and further question

The hyperplane is common to all test subspaces of a given space. It may vary with that space. The lower range of h is outside the classification.

**Which extremal subspaces occur below the stated dimension range?**

## Reproduce

From this directory with Python 3.10 or later and a LaTeX installation, run

```sh
python3 -E -s -B code/check.py | diff -u code/expected.txt -
cd build
pdflatex -halt-on-error main.tex
pdflatex -halt-on-error main.tex
```

The script constructs the degree-22 field, tests all 165 basis triples of a scaled degree-11 subfield and checks one extension by a twelfth vector. It also tests the index endpoints for 180 parameter pairs.

[Expected output](code/expected.txt) · [Build entry point](build/main.tex)

Prepared with assistance from ChatGPT and Codex. Independent preprint awaiting review. No priority claim is made.

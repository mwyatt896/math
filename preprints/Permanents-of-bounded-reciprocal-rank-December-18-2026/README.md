# A Sharp Complexity Threshold for Permanents of Bounded Reciprocal Rank

Matt Wyatt · Preprint 024 · 18 December 2026

[Read the PDF](paper.pdf) · [LaTeX](main.tex) · [Citation](CITATION.bib) · [Executable check](code/check.py) · [Manuscript map](../../CONTENTS.md#family-024)

Entrywise inversion gives a rank parameter for a rational matrix with no zero entries. At rank at most two the permanent is computable in polynomial time. At rank at most three exact evaluation is #P-hard even for nonsingular positive integer matrices with exponentially small relative spread.

The proof combines the classical Carlitz–Levine determinant identity with a reduction from counting perfect matchings. A point-line incidence construction controls the rank of the entrywise reciprocal. A modular calculation recovers the matching count.

[Theorem 1](paper.pdf#page=1) · [Determinant identity](paper.pdf#page=2) · [Incidence construction](paper.pdf#page=3) · [Exact decoding](paper.pdf#page=4)

## Scope and further question

The hardness result is #P-hardness under a polynomial-time single-query reduction with exact output. It leaves approximation and unconditional complexity class separations open.

**How does reciprocal rank affect finite-precision evaluation of a permanent?**

## Reproduce

From this directory with Python 3.10 or later and a LaTeX installation, run

```sh
python3 -E -s -B code/check.py | diff -u code/expected.txt -
cd build
pdflatex -halt-on-error main.tex
pdflatex -halt-on-error main.tex
```

The script tests the reduction on all 530 binary square matrices of orders one to three, including singular inputs. It checks subdivision, rank, positivity, spread and recovery against direct enumeration.

[Expected output](code/expected.txt) · [Build entry point](build/main.tex)

Prepared with assistance from ChatGPT and Codex. Independent preprint awaiting review. No priority claim is made.

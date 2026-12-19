# When Every Pairwise Audit Agrees

Matt Wyatt · Preprint 021 · 18 December 2026

[Read the PDF](paper.pdf) · [LaTeX](main.tex) · [Citation](CITATION.bib) · [Executable check](code/check.py) · [Manuscript map](../../CONTENTS.md#family-021)

Two teams make one error per copy and agree on every conditional pair distribution. With 42 facts their optimal expected inspection costs differ by a factor of 451/63. The ratio grows linearly with document length.

Unanimity can be costly. One team never makes a common error. The other does so rarely, but on those cases the reader must locate a single wrong bit in a unanimous document. The final page gives the exact testing error for linked triple audits.

[Theorem 1](paper.pdf#page=1) · [Optimal inspections](paper.pdf#page=2) · [Corollary 2](paper.pdf#page=3)

## Scope and open question

The theorem charges for single true-coordinate inspections under a one-error promise. The extremal calculation assumes uniformity within each equality pattern.

**How much can exact recovery cost vary at fixed pair laws?**

## Reproduce

From this directory with Python 3.10 or later and a LaTeX installation, run

```sh
python3 -E -s -B code/check.py | diff -u code/expected.txt -
cd build
pdflatex -halt-on-error main.tex
pdflatex -halt-on-error main.tex
```

The program enumerates the pair distributions at four through seven facts and at 42. At four through seven facts it also minimizes the uniform-prior inspection cost over adaptive trees using exact fractions. The proof supplies the matching worst-case upper bound.

[Expected output](code/expected.txt) · [Build entry point](build/main.tex)

Adapted from Study D.11, Theorem 4 of *A Mathematical Theory of Puzzles and Intelligence*, Draft 18. Prepared with assistance from ChatGPT and Codex. Independent preprint awaiting review. No priority claim is made.

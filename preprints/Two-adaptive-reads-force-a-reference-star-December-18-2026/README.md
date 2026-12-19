# Two Adaptive Reads Force a Reference Star

Matt Wyatt · Preprint 022 · 18 December 2026

[Read the PDF](paper.pdf) · [LaTeX](main.tex) · [Citation](CITATION.bib) · [Executable check](code/check.py) · [Manuscript map](../../CONTENTS.md#family-022)

With five or more binary objects, every minimum record supporting all pair comparisons in two adaptive reads stores differences to one reference, up to reordering and bit complements. Four objects admit a nonlinear exception.

The two-read limit gives two orthonormal bases of the same function space. Equality of their projection kernels forces the record to preserve folded-cube distance. The paper derives the classification and prices the choice of reference for a known workload.

[Theorem 1](paper.pdf#page=1) · [Isometry](paper.pdf#page=2) · [Theorem 2](paper.pdf#page=3) · [Batch costs](paper.pdf#page=4)

## Scope and open question

The result allows nonlinear encoders and requires exact answers without other input-dependent memory. The conversion price uses two-input gates and uncached reads.

**What layouts become possible with one extra bit and two adaptive reads?**

## Reproduce

From this directory with Python 3.10 or later and a LaTeX installation, run

```sh
python3 -E -s -B code/check.py | diff -u code/expected.txt -
cd build
pdflatex -halt-on-error main.tex
pdflatex -halt-on-error main.tex
```

The program enumerates the admissible inverse maps for three through six objects. It tests balance of each nonempty XOR and membership in the depth-two truth tables. Counts are normalized by permuting and complementing the recovered input columns. The proof covers all larger sizes.

[Expected output](code/expected.txt) · [Build entry point](build/main.tex)

Adapted from Study D.4 of *A Mathematical Theory of Puzzles and Intelligence*, Draft 18. Prepared with assistance from ChatGPT and Codex. Independent preprint awaiting review. No priority claim is made.

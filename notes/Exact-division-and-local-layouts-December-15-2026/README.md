# [Exact division and local layouts in tensor trees](paper.pdf)

**005A** · [Manuscript map](../../CONTENTS.md#family-005) · [Citation](CITATION.bib)

*Supplement to [Family 005](../../preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/) · Matt Wyatt · 15 December 2026*

Two lookup tables agree modulo two. How can a developer tell whether they disagree at higher precision, and which address exposes the difference? The answer depends on the structure of the supplied arithmetic programs.

- **Theorem 2.1** extends Theorem 3.1 of the [parent paper](../../preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/paper.pdf). For one fixed tree, divide out a common power of two at full remaining precision. All cut dimensions can be minimized together, and division preserves the minima.
- **Theorem 3.1** gives a sufficient condition for the comparison problem in §10.1(i) of the parent paper. A fixed bound on distinct local layouts at each common cluster suffices for deterministic polynomial-time comparison, even with an unbounded number of global layouts.

The construction assumes explicit trees with known gates and leaf labels. The general problem of deterministic identity testing remains open. AI-assisted preprint awaiting independent review of proofs and priority.

## Check the examples

With Python 3.10 or later and assertions enabled, run the [driver](code/check.py) and compare the output with [the recorded results](code/expected.txt).

```sh
python3 -E -s -B code/check.py
```

[Layout tests](code/layouts.py) check 1,013 quotient trees against every address on four bits. The driver also reconstructs 320 three-bit tables, checks all five node dimensions against enumerated column modules before and after division, and verifies annihilator separation for 256 matrices. The small-table reconstruction uses every complementary assignment. [Cluster tests](code/clusters.py) exercise the bounded-branching algorithm, including the character sum for 64 layouts on 192 bits. The package tests the ingredients of the unbounded-branching algorithm separately.

## Build and cite

The [source](build/main.tex) includes its references. Run these commands from the supplement directory with TeX Live. The [BibTeX entry](CITATION.bib) cites this supplement separately.

```sh
cd build
pdflatex -no-shell-escape -halt-on-error main.tex
pdflatex -no-shell-escape -halt-on-error main.tex
pdflatex -no-shell-escape -halt-on-error main.tex
cp main.pdf ../paper.pdf
```

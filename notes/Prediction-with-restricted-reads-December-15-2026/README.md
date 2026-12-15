# [Prediction with restricted reads](paper.pdf)

**006A** · [Manuscript map](../../CONTENTS.md#family-006) · [Citation](CITATION.bib)

*Addendum to [Family 006](../../preprints/Exact-information-access-geometry-December-14-2026/) · Matt Wyatt · 15 December 2026*

Can a memory controller save space by reading any pair of bits? On a four-bit record, storing the overall XOR lets a client answer any parity with two arbitrary reads. If the bits occupy two banks of two, and each bank permits one read, even an adaptive client needs two stored bits. A nonlinear summary cannot improve that minimum.

- **Theorem 1** bounds average prediction for an arbitrary summary and a downward-closed family of allowed read sets. The mask and record are independent and uniform.
- **Proposition 2** gives a syndrome construction that attains the storage bound in some layouts.
- **Proposition 3** proves the two-bank separation. It leaves the optimum for general bank sizes open.

The addendum extends Theorem 1.1(2) of the [parent paper](../../preprints/Exact-information-access-geometry-December-14-2026/paper.pdf). It concerns a single request to a fixed record, with computation free. It provides no privacy guarantee. Prepared with AI assistance. Independent review and priority assessment remain open.

## Check the finite examples

Run the [test program](code/check.py) with Python 3.10 or later and compare its output with [the recorded results](code/expected.txt).

```sh
python3 -B code/check.py
```

The program optimizes predictions for all 256 one-bit summaries and all 19 nonempty downward-closed families on three bits. It rules out each of the 12,870 eight-point fibers in the four-bit example, checks both upper bounds on all records and masks, and verifies syndrome coverage for banks of three and seven bits.

## Build and cite

Run these commands from the addendum directory with TeX Live. The [source](build/main.tex) includes its references. The [BibTeX entry](CITATION.bib) cites the addendum separately.

```sh
cd build
pdflatex -no-shell-escape -halt-on-error main.tex
pdflatex -no-shell-escape -halt-on-error main.tex
pdflatex -no-shell-escape -halt-on-error main.tex
cp main.pdf ../paper.pdf
```

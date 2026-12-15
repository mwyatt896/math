# Read costs at capacity for square erasures

[Paper](paper.pdf) · [Build source](build/main.tex) · [Checks](code/check.py) · [BibTeX](CITATION.bib) · [Manuscript map](../../CONTENTS.md#family-016)

Matt Wyatt · Paper 016 · December 15, 2026

For an erased square of side L and a clean surrounding ring of width w, put b = L + w. Theorem 1.1 concerns codes of maximum size on an N × N torus with b dividing N and N ≥ 2b. Every deterministic exact decoder needs at least b² − L² distinct reads on every codeword and at every start. A code attaining this everywhere exists exactly when L divides w. Otherwise, with h = L − gcd(L,w), the mean excess on every row and column of starts is at least h/(w + 1 + h) on each codeword.

Theorem 3.2 bounds the fraction of starts attaining the minimum on a single word by ((w + 1)/(w + 1 + h))². The bound is sharp for coprime L and w. For L = 2 and w = 1 it is 4/9, so the best possible mean lies between 50/9 and 64/9.

Theorem 1.2 gives capacity on the plane, on compatible tori and on finite squares where only erasures with complete rings require repair. Proposition 4.1 computes the exact read cost for a binary block code with w = 1. Corollary 8.1 extends the storage formulas to boxes. The best possible mean cost across codes in the nondivisible case remains open here.

The paper credits the cyclic bases of Hollmann and Tolhuizen and the tensor checks of Wolf. AI assistance contributed to the derivations, writing and tests.

## Build

Run these commands beside `main.tex` with TeX Live, Latin Modern and the packages listed in the preamble. The vector illustration `regions.pdf` is included.

```sh
pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error main.tex
pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error main.tex
pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error main.tex
```

## Reproduce the checks

Use Python 3.10 or later with assertions enabled. Only `square.py` needs NumPy. Regenerating the optional figure with `figure.py` requires ReportLab.

```sh
cd code
python3 -B finite.py
python3 -B square.py
python3 -B square_check.py
python3 -B tight.py
```

- [Tight starts](code/tight.py) checks 262,140 planar expansions and 128 optimal repairs in one block.
- `finite.py` verifies 136 integral band matrices and 666 choices of finite axis parameters. It performs all 128 binary repairs across 32 messages in a small case and 1,908 seeded rectangular repairs for six alphabet sizes.
- `square.py` verifies 32,361 repairs on seeded arrays of four binary blocks, testing every offset for 149 choices of L and w. It regenerates `square-results.json`. Each row gives L, w, free bits per block, block area, minimum reads and maximum reads for this decoder.
- `square_check.py` uses an independent binary span search for w = 1 and 1 ≤ L ≤ 5. For L = 2 the nine offsets have costs 5, 8 and 12 with multiplicities 4, 4 and 1. It also verifies 1,595 offsets for the divisible construction and checks cyclic patterns for N = 2b with 3 ≤ b ≤ 8. These tests cover examples of the mathematical arguments.

## Related open problems

- [Constant-Query Locally Decodable Codes with Polynomial Blocklength](../../README.md#open-problems-and-related-work) · Related model

## Repository checks

From this directory run `python3 -B code/check.py` with Python 3.10 or later. Compare the results with the [recorded output](code/expected.txt). Run the separate NumPy example with `(cd code && python3 -B square.py)` and compare with [its output](code/square-expected.txt). The tested NumPy version is 2.3.5. These finite checks leave the general proofs and priority for independent review.

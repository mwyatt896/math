# Ramification and Disjoint Zeros of Two Hypergeometric Series

Matt Wyatt · Preprint 026 · 18 December 2026

[Read the PDF](paper.pdf) · [LaTeX](main.tex) · [Citation](CITATION.bib) · [Executable check](code/check.py) · [Manuscript map](../../CONTENTS.md#family-026)

At primes congruent to one modulo six, two hypergeometric series have zeros at identical valuations in the open unit disk. Their local degrees differ by a factor of two, so their zero sets are disjoint.

The first residual polynomial has a repeated root for the second series. The next correction separates the roots at primes at least thirteen. A separate calculation at seven propagates two finite block identities to all higher levels.

[Theorem 1](paper.pdf#page=1) · [Root counts](paper.pdf#page=2) · [First correction](paper.pdf#page=4) · [Finite certificate](paper.pdf#page=5) · [Block reduction](paper.pdf#page=6) · [Residue degree](paper.pdf#page=7)

## Scope and further question

The result concerns the two series defined on page one. At seven the extra factor comes from the residue degree. At the larger primes covered here it comes from ramification.

**How do the two zero sets compare at primes congruent to five modulo six?**

## Reproduce

From this directory with Python 3.10 or later and a LaTeX installation, run

```sh
python3 -E -s -B code/check.py | diff -u code/expected.txt -
cd build
pdflatex -halt-on-error main.tex
pdflatex -halt-on-error main.tex
```

The driver checks 44 primes from thirteen through 499 and the base annulus at seven. It runs [the two rational block calculations](code/blocks.py) used in the proof and [a direct check](code/direct.py) of levels one through five. The block reduction on page six supplies the all-level argument.

[Expected output](code/expected.txt) · [Build entry point](build/main.tex)

Prepared with assistance from ChatGPT and Codex. Independent preprint awaiting review. No priority claim is made.

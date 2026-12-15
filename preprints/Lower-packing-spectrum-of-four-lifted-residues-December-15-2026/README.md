# The lower packing spectrum of four lifted residues

[Paper](paper.pdf) · [Build source](build/main.tex) · [Checks](code/check.py) · [BibTeX](CITATION.bib) · [Manuscript map](../../CONTENTS.md#family-018)

Matt Wyatt · Paper 018 · Independent research draft · December 15, 2026

For each prime `r ≥ 5`, four original residues in an interval of length `6r` receive one additional representative apiece. Four specified holes balance the histogram. Theorem 1.1 classifies all signed lifts whose optimal covered fraction falls below 4/9. The only values are 3/7, 28/65, 44/101 and 52/119. Across all primes in this family, the least accumulation point is 4/9. The covered fraction equals the center density multiplied by `6r`.

Corollary 5.2 gives the sharp limiting coverage for a prescribed frequency of gaps different from `14r` in the minimizing family. Section 7 gives two earliest-start schedules with the same phase counts and different performance.

## Reproduce

From this directory, use Python 3.10 or later without the optimization flag.

```sh
python3 -B code/check.py --repairs
pdflatex -no-shell-escape -halt-on-error main.tex
pdflatex -no-shell-escape -halt-on-error main.tex
pdflatex -no-shell-escape -halt-on-error main.tex
```

The verifier uses only the Python standard library. Expected results include 24 normalized patterns, 2,280 quotient schedules at six small scales, 24 residual tuples, 528 checks of affine formulas with 39 replacement schedules, and the line “All finite checks passed.” The script tests each positive construction by exact modular cardinalities. The option `--repairs` prints each replacement period and center list. The counts by prime are 15 at 5, 10 at 7, 8 at 11, 3 at 13 and one each at 17, 19 and 23. For upper bounds at small primes the script enumerates all admissible short gap pairs.

The included vector figure `torus.pdf` suffices for compilation. To regenerate it, install ReportLab and run `python3 -B code/figure.py` before compiling. The TeX source uses pdfLaTeX, Latin Modern, AMS packages, geometry, microtype, booktabs, graphicx, xcolor, fancyhdr and hyperref.

## Dependencies and scope

The reduction for arbitrary layers uses Corollary 1.3(ii)–(iii) of [Yi, Gill, Kim and Bu](https://arxiv.org/abs/2610.40694v3), who credit Chen for the two tight primitive quadruples. Restricting to signed permutations of the consecutive speeds with arbitrary common scale gives the same lower spectrum independently of that theorem. The finite checks supplement the proofs for unbounded primes and scales. All conclusions use the precise family in equation (1).

Prepared with AI assistance.

## Related open problems

- [Coven–Meyerowitz Tiling Conjecture for Finite Sets of Integers](../../README.md#open-problems-and-related-work) · Related method
- [Lonely Runner Conjecture](../../README.md#open-problems-and-related-work) · Uses an existing result

## Repository checks

From this directory run `python3 -B code/check.py` with Python 3.10 or later. Compare the results with the [recorded output](code/expected.txt). These finite checks leave the general proofs and priority for independent review.

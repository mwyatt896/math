# Which Wilson correlations must survive projection?

Yang–Mills research notes CCCXCVII–CDV, 18 December 2026, 40 pages. Working draft for review. This continues CCCLXXXVIII–CCCXCVI, *From short Wilson bridges to physical fields*. The field construction inputs are listed on page 3. The numerical targets on page 37 are sufficient hypotheses. The general interacting estimates and a proof of the continuum mass gap remain open.

## Reproduce the paper

In the extracted directory run the following commands with a standard TeX Live installation including Latin Modern, AMS fonts and math, geometry, xcolor, booktabs, tabularx, fancyhdr, microtype and hyperref.

```sh
pdflatex -halt-on-error forces.tex
pdflatex -halt-on-error forces.tex
```

The main source is `forces.tex`. It reads `style.tex` and creates `forces.pdf`. The sources need no external figure files.

## Reproduce the finite checks

Run with assertions enabled. The reference run used Python 3.12.16, NumPy 2.3.5 and SciPy 1.17.0.

```sh
python3 -B check.py
```

The runner uses one BLAS thread and stops if any suite fails. The reference transcript is in `results.txt`. Last digits of floating-point diagnostics can vary across systems. Exact inequalities use rational bounds or the analytic proofs in the note. Quadrature, sampled comparisons and numerical spectral tests provide consistency checks only.

| Suite | Pages | Scope |
| --- | --- | --- |
| elliptic.py | 4–5, 19–21 | Circle derivative obstruction and 18 sign-chain posterior comparisons |
| nonlinear.py | 5–10 | SU(2) fusion and rational tail calculation through order 96, two interacting plaquettes over the cyclic group of order 29, 477 prediction and 1,908 clipping checks |
| gauge.py | 11–13 | Center seam weighting and winding-mode quadratures |
| local.py | 14–18 | Three-state rational variance comparisons, Perron mixture bounds, direct enumeration and numerical tensor products |
| short.py | 22–27 | Two-pin Hilbert shifts, mixed differences, high-frequency filters and arc tests |
| wilson.py | 28–31 | Rational character envelopes and quadrature for the coupled stack through degree four |
| spatial.py | 32–34 | Chebyshev identities, 2,400 prefix comparisons and long-stride calibration |
| compress.py | 35 | 348 comparisons of full and compressed prediction forms |
| pins.py | 36–37 | Rational margins and 600 variations of the two endpoints, using compress.py |

The star estimate applies at the specified finite SU(2) cutoff. The coupled stack has a different spatial action. The three-state example tests the variance rule itself. None of these checks evaluates the retained correlation matrices uniformly over four-dimensional Wilson lattices. The arguments have not been formalized in Lean.


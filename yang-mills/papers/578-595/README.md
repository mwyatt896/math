# Periodic Wilson Time XXIV — What survives a change of Wilson scale?

Private research draft, 18 December 2026. Steps DLXXVIII–DXCV. The main analytical comparisons use the earlier local Wilson estimates. Those estimates remain under review. A physical gap and nontrivial continuum existence remain unproved here.

## Guide

| PDF pages | Subject |
|---|---|
| 1–3 | Scope, normalization and cylinder |
| 4–10 | Projection, geometric charge and face identity |
| 11–42 | Two-boundary prediction, volume and diagonal tests |
| 43–66 | Local response and the truncated third cumulant |
| 67–80 | Local Gaussian controls and the conditional continuum threshold diagnostic |
| 81–86 | Patch and Ward bounds. Page 86 corrects XXIII, DLXXII.15 |
| 87–95 | Doubling the grid on the same Wilson paths |
| 96–105 | Rectangle moments and perimeter estimate |
| 106–111 | Growing grids and the proof of (C12) |
| 112–115 | Spatial inversion, first variation, weight and direction (C13)–(C17) |
| 116–117 | Fixed-ratio question, sources and verification boundaries |

The root TeX files build this volume. The input-XV through input-XXIII directories contain earlier TeX arguments referenced here, for audit only. Their notation is local to each volume. They have not been rewritten to include the correction on page 86.

## Reproduction

Use a standard TeX Live installation with Latin Modern, microtype and the packages in style.tex. Build at the archive root. Run the Python checks without optimization. The supplied results use Python 3.12, NumPy 2.3.5 and SymPy 1.14.0.

```sh
pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
OPENBLAS_NUM_THREADS=1 python -B check.py > reproduced.txt
diff -u results.txt reproduced.txt
```

Small differences in the last digits of floating point diagnostics can occur with different libraries.

- blocking.py checks the endpoint and filter formulas on an exact three-state example, selected exponent inequalities, and Taylor coefficients for (C16)–(C17) in the limiting measure.
- odd.py checks finite conditional projections and a coefficient.
- upgrade.py and response.py check exponent accounting.
- model.py compares direct inversions of a Gaussian precision with its transfer expression at finite momenta.
- cuts.py checks a derivative and a spectral quadrature example.

No script certifies the uniform analytic estimates, the physical scaling limit, or a Yang–Mills gap. The tests of Taylor coefficients assume the comparison hypotheses. They do not independently establish those hypotheses.

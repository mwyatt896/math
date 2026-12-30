# Periodic Wilson Time XXI

Boundary records and the uniform spatial mode. DXLIV–DLI. Private working draft, 18 December 2026.

## Start with the scale change

Pages 26–44 give the argument for (M7). The mixed-root estimates use XIX only at smaller scales. They use the finite face moments, tree variations and Green estimates in XVII, the reflection argument of XVIII and the common-frame formulas of XIX–XX. Treat this as a candidate proof under those inputs. No formal proof, claim of priority or external specialist verification is supplied.

- Pages 1–4 set the physical observable, order of limits and weighted error budget.
- Pages 5–11 use finite records of loop holonomies under the actual Wilson law. The contraction in (F6) is a sufficient hypothesis. The signed pair test is an alternative.
- Pages 12–20 construct a transfer test and remove the local cube exactly. An upper bound for the remaining measured quantity is open.
- Pages 21–25 give local identities and a covariance counterexample. The counterexample does not construct a Wilson ensemble.
- Pages 26–33 use different roots for reading and differentiation. The derivative of the frame rotation is retained.
- Pages 34–39 close the estimates at a single scale and remove inner polynomials by conditional centering.
- Pages 40–44 compare two separated faces, pass through the spatial Fourier sum and recover bounded spectral intervals. The endpoint is in lattice units.
- Pages 45–50 return to the earlier scale and give a mixed susceptibility comparison.
- Pages 51–55 assume additional diagonal reflection positivity. This route concerns packet limits in a different order of limits. Page 56 gives the review record.

No chapter proves a four-dimensional continuum limit or a positive physical mass gap. The branches on pressure and on the additional reflection assumption are independent of (M7).

## Rebuild and check

The root TeX files compile independently of the historical inputs. Run twice under current TeX Live with Latin Modern, microtype, hyperref and the standard packages listed in style.tex.

    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex

Use Python 3 with NumPy and assertions enabled.

    python -B check.py > reproduced.txt
    diff -u results.txt reproduced.txt

The printed floating point maximum in lagtest.py may vary by BLAS implementation. The test checks its threshold directly. The remaining diagnostics use synthetic finite models, exact arithmetic, finite Fourier sums, group calculations and numerical quadrature. They test selected steps and cannot certify the analytic estimates. The input-XVI through input-XX directories contain the preceding TeX sources for checking dependencies, each with its own root wilson.tex.

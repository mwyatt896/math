# From short Wilson bridges to physical fields

Yang–Mills notes CCCLXXXVIII–CCCXCVI, 18 December 2026. This installment continues the weighted-bridge note through CCCLXXXVII. The document stands on its own for the finite calculations. The passage to physical fields is conditional on the identified construction inputs, including the common family of separated readings. No uniform estimate on the interacting continuum trajectory or resolution of the Clay problem is claimed.

## Guide to the 38 pages

- Pages 3–7 prove the uniform two-test recursion and return to the periodic Wilson ring.
- Pages 8–11 pass a common rate for bounded slabs to separated field readings, conditional on the specified native results. Hold every smearing, grid, separation and accuracy fixed in the indicated limits.
- Pages 12–15 use a weaker averaged bounded variance defect. The bridge has length N−h. Keep the complementary arc h fixed during both lattice limits. Pages 16–18 explain why conditioning on the ends of a short interior and permuting the limits can fail.
- Pages 19–29 give an alternative weighted route, a higher trace moment estimate and a strict comparison on disjoint SU(2) Wilson tubes. The latter are anisotropic and decoupled.
- Pages 30–36 reduce the averaged test to the actual conditional law of the force. Equations (24) and (28) are the starting points for the next calculation. Pages 37–38 summarize the implications and sources.

## Build

Run pdfLaTeX twice from the extracted directory with Latin Modern, AMS, geometry, xcolor, booktabs, tabularx, fancyhdr, microtype and hyperref installed.

    pdflatex -halt-on-error bands.tex
    pdflatex -halt-on-error bands.tex

## Check

Use Python with NumPy and SciPy. The reference build used Python 3.12.16, NumPy 2.3.5 and SciPy 1.17.0. No network calls or external data are required for the checks. Leave assertions enabled.

    python3 -B check.py

Compare with results.txt. Matrix residuals and low-order digits can vary by platform. The 12 scripts are independent of the manuscript build.

- angle.py uses rational arithmetic on reversible binary laws for the stable-branch comparisons and the 128-factor charge.
- periodic.py computes canonical correlations and variance quotients in finite nonbinary laws. It checks the martingale and three-window steps, the two-neighbor comparison and complex reflected-insertion interpolation.
- shift.py optimizes real capped quadratic defects over faces in three dimensions. It independently checks the shift allocation, signed complex readings and variance comparisons on two ternary transfers.
- defect.py tests the frozen-plus-live product example, including its exact bounded defect and second differences.
- mixed.py tests the mixed derivative estimates on a non-product torus using quadrature and checks the normalization on Gaussian modes.
- tubes.py verifies Bessel coefficient identities and rational bounds and computes the disjoint tube table by spectral truncation and quadrature. The analytic comparison does not depend on the truncation.
- smoothing.py tests the two-sided conditional score projection and performs exploratory Gaussian spatial and parity comparisons.
- rough.py tests a non-Wilson gauge-invariant kernel on disjoint squares to exhibit the difference between raw derivative size and the slice cost.
- fisher.py checks the auxiliary reversible spectral and information estimates with two exact sectors. Its circle experiment illustrates the cost of a low-density transition region.
- trace.py contains secondary exploratory tests of opposite-slice entropy, conditional variance matrices on all nonempty subsets of the finite laws, and rare crossings. These checks are independent of the direct proof and furnish no continuum hypothesis.
- return_check.py checks conditional generators, Bochner's identity and weighting on a circle and compares a true product with a substituted two-point mixture.
- response.py checks the response decomposition with dependent features, the precision and covariance calculations for rotated Gaussian pairs and the limiting rate on pinned Gaussian chains.

The accompanying proofs are analytical. These finite checks do not constitute a formal proof or a tuned four-dimensional simulation. The construction references point to exact source revision 3456e5e75cf8d4cd558955a5c7638fba2d68f464. That project was inspected without running a Lean build.


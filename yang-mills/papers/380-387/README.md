# Weighted Wilson bridges and the thermal trace

Yang–Mills research notes CCCLXXX–CCCLXXXVII, 18 December 2026.

## Reading guide

The 30-page note starts from the gauge-averaged Wilson transfer. Equations (3) and (6) are tests on short intervals, uniform in exterior data after a conditional average. Equation (5) gives the stationary rate. Equations (8) and (12) control the excited thermal fraction using one additional spatial price. A limsup strictly below one suffices for the component argument. A price tending to zero after multiplication by the two propagation constants gives the mixed comparison.

The main numerical example is on p. 8. The interacting strong-coupling argument on pp. 14–15 has a different bare-coupling regime from the physical continuum problem. Pages 16–18 separate temporal loss from spatial multiplicity. Pages 19–22 give limitations, including an incorrect averaging shortcut that would certify a family with vanishing gap. Pages 23–28 compare the actual native field construction, lift representatives, and give an analytical consequence of the uniform OPE. Page 29 lists the missing Wilson estimates. These include the slice variance bound required in (12). No continuum Yang–Mills gap, formal verification or priority is claimed.

## Build

Use pdfLaTeX with Latin Modern, AMS, geometry, xcolor, booktabs, tabularx, fancyhdr, microtype and hyperref. Run in the extracted directory.

    pdflatex -halt-on-error cycles.tex
    pdflatex -halt-on-error cycles.tex

## Verification

Use Python 3 with NumPy, SciPy and mpmath. Reference versions were 3.12.16, 2.3.5, 1.17.0 and 1.3.0 respectively. Leave assertions enabled. Run

    python3 -B check.py

Compare the output with results.txt. Roundoff in matrix residuals may differ across platforms. All inputs are constructed locally. There are no remote dependencies for the calculations.

- schur_check.py encloses the three-state angles with rational intervals and checks all boundary averages. It propagates both outward-rounded bounds through repeated application of the positive map. For the stated parameters, the first strict success from the constant input is step 36. Separate dense checks test the path matrices and the factor two in (8).
- thermal_check.py checks score differentiation and trace identities on finite Fourier grids. For rational functions of kernels these grid averages are quadrature checks of the circle model. It also tests the sharp Gaussian coefficients and sign products.
- spatial.py independently enumerates the force-prediction identity, inverts finite Gaussian precisions, counts modes for two spectra, tests the covariant trace comparison, and checks adjoint lifting and separated-word algebra on matrices.
- nonlinear.py checks (22) and the small-parameter counterexample. Its signed column also retains the cross term of the two nonlinear residuals in place of Cauchy–Schwarz.
- controls.py checks the fixed-margin moment examples via high-precision local inversion, a rare binary exterior, Gaussian bridges and sign products. Its extra rare-sector column uses the fixed additive predictor (2f(a)+f(c))/3 and the sum of the weighted conditional variance and squared conditional mean of the residual divided by its mean square. This is distinct from the optimized additive projection of (22).
- previous.py is the unchanged CCCLXXII–CCCLXXIX control script. Its output is included for regression comparison, including the gapless mixture and rare-transition fold.

The finite tests check the calculations in the examples. The analytic proofs in cycles.tex are separate. The source comparison uses revision 3456e5e75cf8d4cd558955a5c7638fba2d68f464 of yang-mills-group/OpenAI-YM-20261028. The external Lean source was inspected and was not rebuilt.

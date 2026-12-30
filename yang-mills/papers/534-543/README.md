# Periodic Wilson Time XX

Local fluctuations and collective response, DXXXIV–DXLIII. Private draft of 18 December 2026. This volume continues XIX. The draft works in lattice units and uses estimates from the preceding volumes. It does not resolve continuum existence or a physical gap.

## Reading the result

Start on pages 63–66 with (M1)–(M5) for the spatial Fourier sum of centered Wilson cells. The conditions on b, the spatial momenta and the volume are part of the claim. Page 67 compares the coefficient to the scalar spectral function in Meyer. Page 68 records the remaining obstruction and the next target.

- Pages 1–3 define the physical transfer, local inputs, pressure and conventions.
- Pages 4–11 derive the covariance and third cumulant in a growing box. The derivative at the end of page 11 is local.
- Pages 12–17 split the action into a locally centered term and a small residual. The correlation of two residuals may have long range.
- Pages 18–22 derive a normal approximation with a residual of arbitrary spatial extent. Pages 23–27 move separated face tests to disjoint shells and calculate their joint moments.
- Pages 28–38 give momentum bounds and the initial single-site estimate. Pages 39–41 use the shell estimate to enlarge its range and calculate the spatial packet band.
- Pages 42–47 use a trial state for the fourth derivative. Pages 48–53 construct separate marked-spin examples. These do not disprove an assertion about pure Wilson links.
- Pages 54–57 derive an averaged normal law and pass scalar bounds to selected infinite lattices at fixed spacing. Pages 58–62 use the time-frequency difference and a flat window to control inverse moments.
- The key internal dependencies of (M2) are (U1), (A2), (S3), the Fourier integral on page 36 and the moment argument on page 37. The pressure conditions (R3) and (F7) play no role in (M2).

## Build

Use a recent TeX Live installation with Latin Modern, microtype, hyperref and the standard packages in style.tex. From the directory containing this file run

    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex

The result is wilson.pdf with 68 numbered pages and one bookmark per page. Directories input-XVI through input-XIX contain the preceding TeX sources for inspection. Build each separately from its own directory. No earlier file is used by the XX build.

## Verification

Use Python 3 with NumPy and assertions enabled.

    OPENBLAS_NUM_THREADS=1 python3 -B check.py > reproduced.txt
    diff -u results.txt reproduced.txt

No network access or external data are required. The scripts test exact rational constants, projection algebra, derivative identities, finite transfers, examples and numerical integrals. Outputs report diagnostic counts and comparison thresholds. The calculations include correlated test cases. They do not establish analytic error estimates, give a formal proof, or simulate a continuum field theory. The review here was internal.

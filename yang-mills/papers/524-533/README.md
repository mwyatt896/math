# Periodic Wilson Time XIX

Wilson response and action fluctuations, DXXIV–DXXXIII. Private working paper dated 18 December 2026. The arguments are on finite spatial cylinders with explicit parameters. No continuum construction or physical gap is claimed.

## Guide

- Pages 1–3 define the instrument, projections and inputs.
- Pages 4–14 derive the radius estimate. Pages 8–12 contain the signed product estimate and the induction. The column estimate before (B8) is intentionally weaker than the row estimate.
- Pages 15–17 cover fixed families of readings. The higher derivatives use a separate parameter.
- Pages 18–22 compare the ordinary cutoff to the fine action.
- Pages 23–31 prove the local variance, pressure and spectral bounds. Read (P2), (P5), (P8) and (P9) together. The upper result averages over couplings. It is uniform over the admissible spatial sizes, with the average taken separately in each size.
- Pages 32–41 treat one anisotropically perturbed orientation and the isotropic combination of all six orientations.
- Pages 42–45 and 49–55 are comparison models. Pages 46–48 apply to the physical Wilson grid.
- Pages 56–59 give the audit, limitations and next question.

## Build

Use a recent TeX Live installation with Latin Modern, microtype, hyperref and the standard packages listed in style.tex. From the directory containing this README run

    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex

The result is wilson.pdf with 59 numbered pages and one bookmark per page. The ZIP includes the TeX inputs from volumes XVI, XVII and XVIII in separate subdirectories for checking earlier steps. Each predecessor has its own main file wilson.tex. Only the files in this directory are used in building XIX.

## Finite verification

Use Python 3 with NumPy and assertions enabled. No online services or data are needed.

    OPENBLAS_NUM_THREADS=1 python3 -B check.py > reproduced.txt
    diff -u results.txt reproduced.txt

The checks cover the reflection split, power counting, noncommuting products, curl projections, pressure curvature, second integration by parts, three-axis frequency averaging, time weights, conditional variances, sign cancellations and Gaussian examples. Exact rational checks and floating-point tests are distinguished in the scripts. The finite-torus curl calculation removes the zero frequency. Counts in results.txt are individual diagnostics and include correlated tests.

The package contains no numerical simulation of the interacting Yang–Mills continuum, no proof assistant certificate and no claim of independent external review.

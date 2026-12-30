# Periodic Wilson Time XVIII

## Moments of Wilson arrays

Working proof for review, 18 December 2026. DXIV–DXXIII. The primary result concerns bounded functions of separated square Wilson loops on a stationary cylinder at fixed cutoff and finite spatial size. The growing-grid estimates have explicit hypotheses. No continuum mass-gap claim is made.

## Reading order

- Pages 1–3 give the conclusions, scope and the common exterior projection.
- Pages 4–9 use spatial reflection and identify the exact inverse moment.
- Pages 10–13 test two candidate reductions and give the one-bit criterion.
- Pages 14–16 show that the short-distance covariance exponent is attained by actual Wilson squares.
- Pages 17–26 prove the enlarged-radius estimate and combine pairs. The two time-slice projections do not require disjoint enlarged interiors.
- Pages 27–34 recurse on the scalar response and give the finite-family spectral bound.
- Pages 35–36 are a solvable shared-Gaussian comparison model. Page 37 applies to smooth physical readings.
- Pages 38–42 distinguish the transformed classes from the original ones.
- Pages 43–45 summarize dependencies, proof status and remaining work.

## Build and reproduce

In this directory run the following with TeX Live including Latin Modern, AMS, geometry, xcolor, booktabs, tabularx, fancyhdr, microtype and hyperref.

```sh
pdflatex -interaction=nonstopmode -halt-on-error wilson.tex
pdflatex -interaction=nonstopmode -halt-on-error wilson.tex
python3 -B check.py >reproduced.txt
diff -u results.txt reproduced.txt
```

The tests require Python 3 and NumPy. They exercise algebra and parameter calculations. They cannot certify uniform field estimates. The folder input-XVII includes the prior article's TeX sources for the cited local inputs. Compile it separately from inside its directory.

## Verification scope

- parity.py compares exact transfer-matrix formulas and Fourier bounds on synthetic finite rings.
- stress.py tests comparison models, sources and related replica identities.
- scalar.py uses rational arithmetic for moment recursions and explicit filters.
- verify.py checks reflected coefficients, power counts, spatial moments, one-bit bounds, SU(2) rotations, and posterior reweighting.
- common.py compares the determinant and response expansion for Gaussian arrays, then evaluates finite generalized eigenvalues. The generated data are analytic comparisons and finite random examples. They are not Monte Carlo measurements of the Wilson measure.

The underlying inputs, in particular the local estimates of XVII, have not been formally certified. The accompanying work is an independent derivation within this project, without external refereeing.

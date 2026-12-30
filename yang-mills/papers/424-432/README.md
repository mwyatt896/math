# What survives a Wilson block update?

Periodic Wilson Time X, CDXXIV–CDXXXII. Research draft of 18 December 2026.

## Read the proofs

The main file is wilson.tex. Compile twice with pdflatex from a TeX Live installation with Latin Modern, microtype, amsmath, fancyhdr and hyperref. Keep all .tex files together. The resulting PDF has 40 pages including the source and scope notes.

- Pages 2–7 cover the smooth obstruction, conditional update and sensitivity price.
- Pages 8–14 cover nonlinear path networks, selection and small cycles.
- Pages 15–24 cover the SU(2) scalar amplitude, calibration and message costs. The observation model is specified separately for each result.
- Pages 25–27 cover the original pinned transfer comparison and the first-offset correction.
- Pages 28–36 cover prediction histories, boundary derivatives and the physical rate test. Pages 35–36 calibrate it on a two-state chain.
- Pages 37–40 give the subset input, verification scope, second proof of the message lower bound and sources.

## Reproduce the finite checks

Run `python3 -B check.py` with Python 3.10 or later, NumPy and SciPy, with assertions enabled. The driver runs all nine suites locally, without network access. Compare against results.txt. Last-digit variations in floating-point output may depend on libraries. Integers and rational identities should match exactly.

| File | Scope |
| --- | --- |
| preflight.py | Smooth orbits, conditional spherical moments, entropy and cluster examples |
| perimeter.py | Separated square geometry, conditional score bounds and mixtures |
| fisher.py | Additional irreducible coefficient checks and coarse skeletons |
| strands.py | Character multipliers, conditional products, total variation and shared paths |
| amplitude.py | Tilted spherical identities, companion geometry and loss allocations |
| messages.py | Mixed differences, antichain bounds and finite code examples |
| pin.py | Periodic finite-state conditional identities and telescoping errors |
| shells.py | Nested predictions, conditional gradients and Hessians |
| rate.py | Exact shared-boundary substitution, band losses and numerical rate convergence |

## Reuse conditions

This is a standalone supplement to the research branch. No earlier files are overwritten. The checks use finite calculations and diagnostics. The mathematical arguments for continuous groups and asymptotic rates are in the text. The physical conclusion in CDXXXII depends on an unproved uniform estimate (R) for a total family and on the field reconstruction assumptions. The archive includes no formal proof of the Yang–Mills mass gap.

The natural next test is a growing inward band on a nonconstant field replacement, with a certified separated covariance, retaining the periodic return. Use CDXXXII, parts 1–3 to charge its loss. A vanished unnormalized signal cannot serve as that test.


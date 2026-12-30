# What does a Wilson boundary forget?

Periodic Wilson Time XI, CDXXXIII–CDXLI, 18 December 2026. Standalone working supplement to the Yang–Mills branch.

## Read the results

For the four-dimensional result, start with pages 49–53. Equation (P4) uses a separate pair of cuts for each offset. Equation (P5) bounds the part predictable from the distant slice alone. Equations (P6)–(P7) leave an explicit sum of overlaps with low eigenvalues of conditional operators. There is no proof here that this sum has the required decay.

| Pages | Contents |
| --- | --- |
| 1–3 | Physical measure, prediction loss and the conditional spectral implication |
| 4–7 | Conditional overlap and an abstract transfer that defeats short bands |
| 8–18 | Ordered link tests, cylinder calibration and four-dimensional local exchange |
| 19–26 | A coordinate failure and a width condition for certain pooled readings |
| 27–30 | Three trial functions, conditioning and range of local corrections |
| 31–41 | Moving neighboring slices, conditional recursion, spatial curvature and strip width |
| 42–48 | Optimized information bound and the loss of a character exponent |
| 49–54 | Opposite cuts, distant-slice estimate, the open term and the aspect ratio calculation |
| 55–58 | Inputs from previous notes, checks and references |

## Reproduce the document

Keep the TeX inputs together. With a TeX Live installation containing Latin Modern, microtype, geometry, fancyhdr and the standard AMS, color, table and hyperref packages, run the following twice.

    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex

The result is wilson.pdf with 58 bookmarked pages using the reference installation.

## Reproduce the checks

The reference run used Python 3.12.16, NumPy 2.3.5 and SciPy 1.17.0. No downloads or other branch files are needed after installing dependencies. Keep assertions enabled.

    python3 -B check.py > reproduced.txt
    diff -u results.txt reproduced.txt

Different numerical libraries may change the last printed digits. All scripts halt on a failed check. The driver fixes the thread count for common linear algebra libraries. The code assumes real or complex standard double precision where it does numerical linear algebra.

| Suite | Coverage |
| --- | --- |
| band.py | Exact overlap, finite signed transfers and growth estimates |
| scores.py | Triangular score identity, cyclic failure and incidence counts |
| physical.py | Product-preserving exchange and numerical SU(2) characters |
| swap.py | Noncommuting local moves and paired conditional tests |
| counter.py | Heat-kernel quadrature, variance and coordinate shear |
| coarse.py | Width, density, shape and heat-time calculations |
| dual.py | Dual squares, inverse error, propagation and interpolation |
| curvature.py | Direct lattice identities, Hessian bounds and temporal transport |
| lift.py | Adaptive velocities, curvature cost, backward minimization, Fisher projection, opposite cuts, return terms and character rates |

## Verification limits

The probability, operator and limiting arguments are mathematical derivations in the note. Numerical and exact finite checks are separate. The initial third-character comparison at N = 160 gave a slope near 13.35. It is retained in the scan. The comparison with the long-period target uses N = 480. The proof of (P8) explains why the aspect ratio matters. A two-offset slope at fixed period is distinct from the joint limit in (P8).

No machine-checked proof of the four-dimensional field theory or mass gap is supplied. The conditional Wilson estimates assume the unprojected ring. The character calculation uses a two-dimensional cylinder. The abstract graph and angle examples do not refute a four-dimensional gap.


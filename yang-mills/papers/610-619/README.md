# Periodic Wilson Time XXVI — Recovering Wilson charge as the grid grows

Private mathematical working note of 18 December 2026, DCX–DCXIX (610–619).

## Start here

All files needed to compile the current volume are at the root. See pages 1–6 of the PDF for the problem and assumptions. The Fourier, interpolation and geometric cell definitions referenced from the preceding volume are included as source. This is a candidate argument, subject to review. The estimates concern one projected observable and a weak-coupling window. There is no continuum construction, positive physical gap proof, formal verification or novelty certification.

| Pages | Section | Source | What to check |
|---|---|---|---|
| 1–2 | Overview | open.tex | Scope and proof dependencies |
| 3–6 | DCX | setup.tex | Wilson transfer, charge and model |
| 7–11 | DCXI | support.tex | Lower bound on spatial support and constructive upper bound |
| 12–18 | DCXII | smooth.tex | Two-pass estimate for frame changes |
| 19–24 | DCXIII | lifts.tex | Exterior estimates and finite expansion |
| 25–30 | DCXIV | moment.tex | Uniform separated calculation (WM) |
| 31–37 | DCXV | filter.tex | Signed error and sample counts |
| 38–40 | DCXVI | growth.tex | Simultaneous growth, coupling and an energy upper bound |
| 41–53 | DCXVII and B | center.tex | Alternative measurements and the 48-pair argument |
| 54–58 | DCXVII.C | contact.tex | Tangent bands and shrinking energy buffers |
| 59–63 | DCXVIII | twotime.tex | Two adjacent samples, analytic approximation and converse |
| 64–67 | DCXIX | end.tex | Limits, test evidence and sources |

## Compile and reproduce

Run from the extracted root with a standard TeX Live installation. Two runs create the bookmarks.

```sh
pdflatex -interaction=nonstopmode -halt-on-error wilson.tex
pdflatex -interaction=nonstopmode -halt-on-error wilson.tex
OPENBLAS_NUM_THREADS=1 python -B check.py > reproduced.txt
diff -u results.txt reproduced.txt
```

Tested with Python 3.12.16 and NumPy 2.3.5. Enable assertions. Rounding in the printed singular values and Fourier diagnostics can differ between numerical libraries.

- test_filter.py checks the polynomial construction with rational arithmetic, tests signed cancellation at three atoms and checks the powers in the relaxed scaling statement.
- test_geometry.py checks transverse ranks and cancellation in the centered family, the lengths after origin averaging and three contact geometries.
- pairs.py checks all 1,792 choices of five character rows and signs at one eightfold overlap, plus the constructive cancellation. Analytic necessity uses independence in XXV, DCVII.1.
- radial.py checks the analytic inverse, kernel coefficients and one axial error example. It does not sample a three-dimensional Wilson field.

## Earlier arguments

The input-XXV directory contains the preceding volume and its own earlier input folders. These are for auditing dependencies, and have their original numbering. Its check script is separate and requires the dependencies in its README. The input-XIV directory includes the earlier face-moment argument.

The alternate directory contains a separate, more restrictive derivation of the positive-time comparison. It uses much larger coupling parameter and volume. Its local numbering DCXIV belongs to that alternate derivation only. It can be compiled separately from that directory. No part of the main proof requires its stronger assumptions. The two arguments share elementary input estimates.

The checks verify finite identities and selected examples. Review of the analytic inequalities, limiting procedure and observation classes is still essential.

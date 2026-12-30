# Periodic Wilson Time XXV — Recovering charge at a fixed grid ratio

Private research draft, 18 December 2026. Sections DXCVI–DCIX (596–609).

## Scope

The time counts and coefficient bounds concern linear recovery of one projected charge in a specified limiting model. The comparison to Wilson fields uses local estimates from earlier working notes that remain under review. Every fixed measurement list is treated before accuracy is increased. No uniform estimate for a growing schedule, continuum construction, or physical mass gap is claimed. Verification consists of mathematical review and reproducible checks of selected identities. There is no formal proof certificate.

## Reproduce

Run from the extracted directory. The root contains all TeX sources for XXV. With a standard TeX Live installation run

```sh
pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
```

To rerun the checks with assertions enabled use

```sh
OPENBLAS_NUM_THREADS=1 python -B check.py > reproduced.txt
diff -u results.txt reproduced.txt
```

Tested with Python 3.12.16, NumPy 2.3.5, SymPy 1.14 and mpmath 1.3. Printed floating point results may vary slightly across systems. The input-XV through input-XXIV directories contain earlier working TeX sources for auditing dependencies. They are unnecessary for the build.

## Reading guide

| Pages | Section | Source |
|---|---|---|
| 1–2 | Overview | open.tex |
| 3–6 | DXCVI | setup.tex |
| 7–14 | DXCVII | shape.tex |
| 15–22 | DXCVIII | wick.tex |
| 23–31 | DXCIX | lift.tex |
| 32–35 | DC | sum.tex |
| 36–46 | DCI | spectral.tex |
| 47–54 | DCII | series.tex |
| 55–64 | DCIII | extrap.tex |
| 65–66 | DCIV | iterate.tex |
| 67–70 | DCV | price.tex |
| 71–74 | DCVI | time.tex |
| 75–83 | DCVII | checkcost.tex |
| 84–88 | DCVIII | budget.tex |
| 89–91 | DCIX | close.tex |

## Checks

- shape.py tests the geometric quadratic symbol.
- wick.py checks centering and pairings for separated stencils.
- spectral.py tests folded momentum matrices, translations and threshold integration.
- series.py checks angular coefficients in exact arithmetic.
- extrap.py tests angular Gram matrices and Richardson extrapolation.
- schedule.py checks composition, alias counts, late-time exponents, collisions and finite cap examples.

These checks do not simulate an interacting continuum theory or prove the uniformity required on page 89.

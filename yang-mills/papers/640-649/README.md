# Which fluctuation crosses the boundary?

Periodic Wilson Time XXIX, DCXL–DCXLIX. Private research draft for review, 18 December 2026.

## Reading guide

| Source | Pages | Argument |
|---|---|---|
| open.tex | 1–4 | Raw and physical kernels, the recursive test, and the ring argument |
| product.tex | 5–9 | Obstruction at every depth in independent copies |
| depth.tex | 10–16 | Fixed-volume convergence and strict examples at arbitrary depth |
| wil.tex | 17–23 | Adaptive time intervals for interacting Wilson columns |
| messages.tex | 24–27 | Finite certificates with neighboring pairs |
| sector.tex and sectorstride.tex | 28–35 | Relative gauge variables on high-degree complexes and on the cubic lattice |
| block.tex | 36–41 | Link updates, projection sweeps, and transfer energy |
| label.tex | 42–45 | A labeled whole-slice inequality with exact product behavior |
| su.tex | 46–55 | SU(2) rates, lower bounds on the influence matrix, simultaneous flux construction |
| orbit.tex | 56–63 | Gauge-orbit endpoints, spatial comparison and strict test |
| close.tex | 64–68 | Limits, scope, checks and bibliography |

The candidate lattice results use a fixed spatial spacing. They do not prove the continuum conjecture. The failures of scalar averaging and of certain one-step contractions concern proof methods.

## Reproduce

Use a standard TeX Live environment including Latin Modern, AMS packages, microtype, hyperref and the other packages in style.tex. From the root of the extracted archive run

```sh
pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
OPENBLAS_NUM_THREADS=1 python -B check.py > reproduced.txt
diff -u results.txt reproduced.txt
```

The checks require Python 3.10 or later and NumPy. They use exact rational comparisons, directed bounds and finite numerical examples. The symbolic arguments in the text are not formally verified. The most important statements for independent review are (L1)–(L4), (S1), (S6)–(S9) and (O1)–(O6).

The input-XXVIII folder contains the preceding volume's source package, including its historical proof inputs. The top-level build uses only top-level files.

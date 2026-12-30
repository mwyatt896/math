# Periodic Wilson Time XXIII

Measuring narrow bands in Wilson theory. DLXV–DLXXVII. Private research draft, 18 December 2026.

## How to read the claims

The shortest argument for the quantitative count runs from the odd probes and the local estimates in XXII through (U4) and (M1) to (M5). It applies on the original Wilson cylinder, with no upper volume bound. The moment argument after (M1) is independent of the Yang–Mills inputs. The application to the physical transfer inherits the earlier local estimates. In particular those estimates still warrant independent mathematical review. The 21-probe extension and the selected Gibbs law are separate arguments. Neither is needed for (M5).

| Pages | Step | Review target |
| --- | --- | --- |
| 1–3 | DLXV | Scale conventions, probes and proof routes |
| 4–9 | DLXVI | Remove the moving cut, retaining the signed response in (J5) |
| 10–21 | DLXVII–DLXVIII | Recurrence, conditional full support, entropy comparison, two successive limits |
| 22–35 | DLXIX | Smooth translations, reindexing untouched terminal slots, growing order and the filter in (Z7) |
| 36–43 | DLXX | Inverse weights, positive-time Hankel operators, physical normalization |
| 44–50 | DLXXI | Two cutoff errors, leading Gaussian term, all positive lags in (U4) |
| 51–65 | DLXXII | Pressure matching at power 3.80, particularly (V3), (V5), first contraction and the response in (V6) |
| 66–69 | DLXXIII | Uniform cell moments and coupling selection with signed levels before the perturbation is removed |
| 70–79 | DLXXIV | Measure comparison, continuity away from zero and exact packet limits |
| 80–85 | DLXXV | Failure of a stronger unfiltered condition in an auxiliary local Gaussian model |
| 86–94 | DLXXVI | Polynomial tests, counting, moving interval comparison and limits of inversion |
| 95–98 | DLXXVII | Spatial filters, averaging over reflections of a residual, endpoint improvements |
| 99–100 | DLXXVII | Two distinct physical thresholds at the same accuracy, proof obligations |

The PDF uses a local page number within each Roman-numbered entry and an absolute page number at the foot. Each page has a bookmark. In DLXXVII.2 sign averaging is essential because an asymmetric tree can break coordinate evenness. For (M8) only the explicitly removable filters in DLXXVI.1–2 may be used. The scaling law of DLXX.5 requires a hypothesis on the physical spacing and survival of the observable. Page 99 gives positive spectral models and makes no claim of Wilson locality.

## Build

Run from the extracted root in an installation of TeX Live with Latin Modern and the packages in style.tex.

    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex

The input-XV through input-XXII folders contain the previous TeX for reference. They are not used by the root build. The new text does not supersede the originals. The file check.md records a separate agent's mathematical audit of selected arguments. The review and all calculations were internal.

## Reproduce the checks

With Python 3, NumPy and SymPy and assertions enabled, run

    OPENBLAS_NUM_THREADS=1 python -B check.py > reproduced.txt
    diff -u results.txt reproduced.txt

Small floating-point differences may arise with different NumPy or BLAS versions. The exact computations should agree.

- filter.py checks interpolation and coefficient sums in rational arithmetic through order 40.
- pressurecheck.py checks the margin of the contraction and power estimates.
- moments.py tests signed transfer identities, the polynomial test, moment cancellation, interpolation signs and the two threshold examples.
- scalecheck.py tests the constants, geometric series, inverse weights and Hankel decompositions.
- cut.py computes the conditional projection on the Gaussian cylinder.
- helix.py tests a positive kernel and the two-cut response identities.

These checks test finite statements. None verifies the entire interacting measure, the analytic bounds of prior volumes, a continuum theory or a physical gap.

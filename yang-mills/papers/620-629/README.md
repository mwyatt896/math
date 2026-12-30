# Periodic Wilson Time XXVII

Private working draft of 18 December 2026. The root document is wilson.tex. Results are analytic arguments for review. The comparison and its extension depend on the prior Wilson inputs. No formal verification, resolution of the Clay problem, or claim of priority is asserted.

| Pages | Files | Topic |
|---|---|---|
| 1–3 | open.tex | Setup, hypotheses and use of a single cylinder |
| 4–8 | heat.tex | Unprojected recovery with price and spatial constraints |
| 9–16 | mellin.tex, joint.tex | Dyadic prediction and relative error for a whole list |
| 17–25 | edge.tex, limits.tex | Analytic propagation, edge and examples |
| 26–32 | local.tex, finite.tex | Local spectral mass and minimum atom count |
| 33–43 | bridge.tex, reach.tex | Bridge response, averaged variance, products, failures |
| 44–53 | boot.tex | Same-color derivatives and the fixed-extra-power extension |
| 54–60 | strips.tex | Endpoint via grouped strips and bounded integration |
| 61–64 | end.tex | Consequences, next physical test, checks and sources |

## Reproduce from this directory

Use pdfLaTeX from a standard TeX Live installation with Latin Modern, microtype, hyperref and AMS support. The checks require Python 3, NumPy and mpmath. Run twice for bookmarks.

```sh
pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
OPENBLAS_NUM_THREADS=1 python -B check.py > reproduced.txt
diff -u results.txt reproduced.txt
```

The floating diagnostics can differ slightly between platforms. Assertions are enabled by default. The scripts test finite instances and identities. They do not certify the analytic bounds in the infinite-time limit.

The folder input-XXVI preserves the previous volume and its earlier sources as supplied. Consult its setup.tex, smooth.tex, lifts.tex, moment.tex, growth.tex, center.tex and twotime.tex for the prior arguments. The earlier qualitative scaling assumptions can be found in input-XXVI/input-XXV/setup.tex. The historical alternate comparison is separate. The optional input-CDLVII folder contains the analogous strong-coupling calculation from an earlier volume. The current note gives its own proof.

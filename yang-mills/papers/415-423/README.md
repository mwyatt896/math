# Which Wilson boundaries matter?

Yang–Mills, Periodic Wilson time IX, CDXV–CDXXIII, 18 December 2026. Working draft for review, 51 pages. This continues *What a bounded Wilson reading can detect* (VIII). The build and all eight verification suites use the contents of this directory.

## Reading guide

- Pages 2–5 specify the signed prediction problem and the reflection correction. Equation (2) is a mean under one physical ring.
- Pages 6–15 test signed controls on finite transfers. Pages 16–20 give a four-dimensional inhomogeneous SU(2) family where an exterior can recover too much. Pages 21–26 calibrate the boundary average on independent Wilson cylinders.
- Pages 27–32 treat local polynomial controls. Pages 33–37 prove plaquette cluster bounds on the original periodic action.
- Pages 38–46 give the all-distance pinned comparison for four-dimensional fundamental SU(2) at 0 ≤ β ≤ 1/4, in the convention exp(β Tr U_p / 2). Page 46 explains why the uniform pair argument fails at large β.
- Pages 47–50 give a conditional route to the physical estimate and its open hypotheses. The probability of a rough cluster and the effect it has on a reading are distinct quantities. The field construction and uniform physical gap remain unverified.

## Reproduce the paper

Use a standard TeX Live installation including Latin Modern, AMS fonts and math, geometry, xcolor, booktabs, tabularx, fancyhdr, microtype and hyperref. Run in the extracted directory.

```sh
pdflatex -halt-on-error boundary.tex
pdflatex -halt-on-error boundary.tex
```

The main source is boundary.tex. It loads style.tex, shell.tex, chess.tex, tail.tex, cylinder.tex, local.tex, gauge.tex and sphere.tex. The compiled paper is boundary.pdf. No external figures are required.

## Reproduce the checks

Run with Python assertions enabled. The reference run used Python 3.12.16, NumPy 2.3.5 and SciPy 1.17.0.

```sh
python3 -B check.py
```

The runner sets single-thread numerical library variables and stops on failure. The reference transcript is results.txt. Floating-point output may vary in the last digits.

| Check | Scope |
| --- | --- |
| sign.py | Rational reflection comparisons on two rings, block identities under dependent joint laws and inverse residual comparisons |
| shell.py | Rational endpoint forms, shorter closed ring and explicit commutator and dissipative controls |
| chess.py | Rational two-copy cost, variance, adverse event mass and reflected products |
| tail.py | Rational margins for the positive inhomogeneous model and numerical character comparisons |
| cylinder.py | Rational constants and numerical character, increment and multiplier checks |
| local.py | Haar moment tail bounds, two-link geometry, 32 divergence identities and large-field iteration |
| gauge.py | Finite transfer inequalities, link rotations, four-dimensional adjacency and Fourier diagnostics |
| sphere.py | Exact rational enclosures of all tilted sphere moments used in the pair proof. All 2,048 closed intervals are checked, together with the cross-layer arithmetic. This script requires only the Python standard library. |

Computations test specified steps. The general arguments are mathematical proofs submitted for review. They have not been formalized in a proof assistant.

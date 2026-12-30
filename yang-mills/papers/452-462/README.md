# What survives a change of boundary?

Periodic Wilson Time XIII, CDLII–CDLXII (452–462), 18 December 2026. Working supplement for review.

## Reading guide

- Pages 1–4 state the physical problem and the three main conclusions. The pairings, ordered limits and binary comparison (B3) are inherited from Periodic Wilson Time XII, pages 2–4 and 40–46. The local input (G1) is included on page 69.
- Pages 5–19 show what can be removed by gauge averaging and what a persistent answer must withstand under exchanges and conditional resampling.
- Pages 20–28 replace an independent global proposal by a sequential proposal with the two answer weights exchanged. The oracle count assumes exact conditional draws.
- Pages 29–37 reduce the field question to signed flips of an event translated rigidly in space and time.
- Pages 38–50 compare physical transfer kernels with every spatial plaquette included. Pages 42–43 justify the continuous-time conversion at fixed spatial spacing.
- Pages 51–59 prove the whole-path bound (W2), control the gauge rotation on a finite arc (W5), and give the explicit Hamiltonian range (W6) and comparison limit (W7).
- Pages 60–68 give a separate large-beta obstruction to independent proposals via a pair of local gauge-invariant probes. Their separation stays fixed in lattice units. The constants in the proof can depend on that separation.
- Pages 69–71 contain the rough-face bound, verification and references.

The fixed-spacing Hamiltonian estimate does not establish a four-dimensional continuum theory. The affinity estimate limits a matching procedure and is not a bound on the mass gap. No priority claim or formal certification is made.

## Rebuild

From this extracted directory run the following twice with a standard TeX Live installation providing Latin Modern, microtype, geometry, fancyhdr, booktabs, tabularx, xcolor, hyperref and the usual AMS packages.

    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex

The file wilson.pdf has 71 pages. Draft references to VII–XII denote earlier notes in the same research series.

## Reproduce the checks

Use Python with NumPy and SciPy installed. The recorded run used Python 3.12.16, NumPy 2.3.5 and SciPy 1.17.0. Leave assertions enabled.

    python3 -B check.py > reproduced.txt
    diff -u results.txt reproduced.txt

Floating point display can vary across platforms. The runner uses one linear algebra thread per subprocess and requires no downloads. Each script may also be run separately.

| Suite | Main checks |
| --- | --- |
| forest.py | Gauge coordinates on a torus and the reduced proposal |
| replica.py | Exchange components, disjoint images and conditional paths |
| channel.py | Conditional odds, survival and angular mixtures |
| coins.py | Binomial sampling rule and expected conditional calls |
| bridge.py | Signed translation, momentum choices and trace moments |
| group.py | Single-link convolution, site counts and gauge averaging |
| ring.py | Bridge comparisons and finite pinned rings |
| path.py | Explicit rational margins, endpoint influences and mixed differences |
| local.py | Fourier projections, separated probes and optimized affinity |

Finite examples using a two-element group use directly evaluated kinetic oscillation bounds. They check the comparison and do not test Lie-group continuum convergence. Numerical optimization of (W7) is illustrative. Its extremum formula is analytical.


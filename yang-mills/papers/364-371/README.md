# Wilson time and local resampling

Yang–Mills research notes CCCLXIV–CCCLXXI, 17 December 2026. Working proofs for review.

## Guide to the results

Pages 3–6 derive a finite propagation estimate for spatial gradient dynamics and conditional jumps. Pages 7–9 give the limiting wave argument and a conditional implication for physical energies. Pages 10–12 address local erasure and the norm of a renormalized field. Pages 13–18 give two SU(128) examples, with different representations, norm assumptions and explicit logarithmic slopes. Pages 19–21 check the former SU(2) curvature probe with axial paths. Pages 22–23 give an alternative late overlap criterion. Pages 24–25 improve the old block comparison. Pages 26–27 give the research assessment and references.

No gap estimate has been established on a total physical family along the selected interacting sequence. The auxiliary generator can be changed without modifying the Wilson probability measure. Its spectral gap and the physical transfer gap are different questions.

## Reproduce the note

Use a standard TeX installation with pdfLaTeX, Latin Modern, AMS, geometry, microtype, fancyhdr, booktabs, tabularx, xcolor and hyperref. In the extracted folder run

    pdflatex -halt-on-error wave.tex
    pdflatex -halt-on-error wave.tex

The expected length is 27 pages.

## Reproduce the checks

The reference run uses Python 3.12 with NumPy 2.3.5 and SciPy 1.17.0. In the extracted folder run

    OPENBLAS_NUM_THREADS=1 python3 check.py

Compare the output with results.txt. The tests cover the temporal gauge shift, mixed conditional derivatives on one plaquette, finite parity and propagation identities, an integrated dissipation formula, a Gaussian resolvent control, Fejer polynomials, positive kernels, exact rational threshold checks using classical bounds on pi, a shared-path rotation calculation and midpoint overlap on equal and rounded grids. The checks do not certify the analytic limits or simulate the continuum Yang–Mills theory. No formal proof or external peer review is claimed.


# A local Wilson probe after repeated sweeps

Research notes CCCLVII–CCCLXIII, 17 December 2026. Working proofs for review.

The note continues Periodic Wilson time and the mass-gap test (CCCLI–CCCLVI). Pages 2–6 give a sufficient criterion using a single late sweep depth per volume and approximation at one reflected separation. Pages 7–18 develop a counterexample argument to a coupling-independent estimate on periodic SU(2). Pages 19–21 compare block loss with a gradient diffusion at the actual finite Wilson coupling. Pages 22–24 give additional tests. Page 25 states the remaining target. Page 26 records dependencies and verification.

The example permits the bare coupling to become weak arbitrarily quickly at each fixed lattice size. It does not test the prescribed interacting sequence. Equation (18) needs proof there for suitable representatives of the fields. This work leaves the Clay existence and mass gap problem open.

## Build the research note

Use pdfLaTeX with Latin Modern, AMS, geometry, microtype, fancyhdr, booktabs, tabularx, xcolor and hyperref. Extract into one folder and run twice in that folder.

    pdflatex -halt-on-error slice.tex
    pdflatex -halt-on-error slice.tex

The expected length is 26 pages with the supplied style.

## Reproduce the finite checks

The reference run used Python 3.12, NumPy 2.3.5, SciPy 1.17.0 and SymPy 1.14.0.

    OPENBLAS_NUM_THREADS=1 python3 check.py
    python3 earlier_geometry.py

Compare the output with results.txt and earlier_results.txt. Last digits of floating-point values may vary with the numerical libraries. The first script covers quaternions, midpoint weights, periodic Green kernels, selected Fourier modes, a finite Maxwell matrix, spectral moment inequalities, mixed derivatives in a one-plaquette model and thermal estimates. The second script is the older exact geometry certificate. Its signed comparison rates belong to that earlier argument. The conditional physical rate used in this note is on pages 4 and 6.

The geometric dependencies for equation (2) are the two estimates from CCCXLII and CCCXLIV in Wilson windows and the spectrum seen by local observables. The scripts test identities and finite examples. They do not verify the limiting arguments, prove the continuum estimate or serve as independent external review.

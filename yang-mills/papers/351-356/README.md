# Periodic Wilson time and the mass-gap test

Research notes CCCLI–CCCLVI, 17 December 2026.

The conditional theorem and its assumptions are on pages 2–6 and 12–15. The finite-state field control on page 16 explains why the conditional norm assumption in F matters. The stationary Wilson calculation on pages 21–24 is a candidate argument for review. It is separate from the periodic theorem. The checks below do not prove a physical continuum estimate or the Clay problem.

## Reproduce the note

Use pdfLaTeX with Latin Modern, AMS, geometry, microtype, fancyhdr, booktabs, tabularx, xcolor and hyperref. Run twice inside the extracted folder.

    pdflatex -halt-on-error periodic.tex
    pdflatex -halt-on-error periodic.tex

The style file is included. The expected length is 28 pages.

## Reproduce the finite checks

Use Python 3.10 or later with NumPy and SymPy. The first script includes deterministic small matrix calculations, a seeded finite sampling of models, grid checks and rational inequalities. The second is the earlier geometric certificate and includes the older signed comparison rate for a different argument. Use the rate in the current note for this periodic result.

    python3 check.py
    python3 earlier_geometry.py

Compare with results.txt and earlier_results.txt. Minor changes to the last displayed floating-point digit are possible across systems.

## Scope

The reference on the quadratic inequality is CCCXLII in Wilson windows and the spectrum seen by local observables, pages 5–6. The random-time supplement uses CCCXLVI in Wilson bridges and the zero mode. The current note does not change either file. It supplies no external peer review, formal proof, or numerical simulation of an interacting four-dimensional continuum limit.

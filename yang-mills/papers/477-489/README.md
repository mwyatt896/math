# Periodic Wilson Time XV

An exact sparse representation of Wilson time. Research draft for review, 18 December 2026. The numbered sections are CDLXXVII–CDLXXXIX. The note continues XIII *What survives a change of boundary?* and XIV *Which Wilson modes survive a growing scale?* Earlier notes are not needed to compile. The direct operator route includes the proof of (G1). Comparisons using the earlier (S) and (P) series should be read with XIV.

## Build

In this directory run the following twice with a standard TeX Live installation including Latin Modern, AMS, microtype, geometry, booktabs, tabularx, fancyhdr, xcolor and hyperref.

    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex

The output is wilson.pdf with 114 pages and a bookmark for each page. The order of the component files is set in wilson.tex.

## Run the checks

Run offline with Python, NumPy and SciPy. Keep assertions enabled.

    python3 -B check.py

The preparation run used Python 3.12.16, NumPy 2.3.5 and SciPy 1.17.0. Its output is in results.txt. Last digits may vary across numerical libraries. The driver sets the BLAS thread count to one for the checks. All eleven suites are included. The last suite loads latent.py from this same directory.

## Routes through the note

- Pages 1–4 give the conventions and the rough-face estimate.
- Pages 5–16 treat the original wall law, 17–28 the adaptive records, 29–65 observable classes, and 66–73 the conditional obstruction.
- Pages 74–76 extend the anchor grid to time. Pages 77–90 give costs, normalized trace and spectral counts.
- Pages 91–102 construct the exact record and compare open, stationary and periodic laws.
- Pages 103–110 restrict the record budget. In (F1) the estimate controls the operator between two caps. In (F6) the error applies to normalized powers, in absolute value. Equation (F7) is an exact elimination with an energy-dependent kernel.
- Pages 111–114 cover limitations, verification, prior work and a next target.

For the main claim read pages 3–4, 17–27, 74–76 and 91–110. The checks exercise geometry and finite identities. They do not certify uniform analytic estimates or supply a continuum limit. The proof is a working argument for review, without formal verification or a priority claim.


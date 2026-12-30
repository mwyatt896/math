# Periodic Wilson Time XVII

Collective observations of the Wilson field. Investigation DIV–DXIII. Working mathematical draft for review, 18 December 2026.

The theorem and parameter ranges are on PDF page 3. Pages 5–17 give the single-patch estimate including the root gauge argument on pages 14–16. Pages 18–22 treat adaptive composition and normalized readings. Pages 23–26 address full mesh cells. Pages 27–29 address Fourier sums. A variance-channel counterexample, open question and verification notes follow. The application to full record recovery uses H1 from Periodic Wilson Time XVI and the flag rules from XV.

## Build

Use a standard TeX Live installation with Latin Modern, AMS, geometry, xcolor, booktabs, tabularx, fancyhdr, microtype and hyperref. In the extracted directory run

    pdflatex -interaction=nonstopmode -halt-on-error wilson.tex
    pdflatex -interaction=nonstopmode -halt-on-error wilson.tex

The result is wilson.pdf, 33 pages and 33 section bookmarks. No earlier paper is required to compile.

## Checks

Use Python 3.10+ and NumPy. Run with assertions enabled.

    python3 -B check.py

The original run is included in results.txt. Four scripts independently exercise finite reflection identities, Gaussian score and power estimates, adaptive probability computations, and transfer algebra. The scripts do not simulate a continuum field or formally verify the proof. The note claims no priority and no resolution of the continuum Yang–Mills problem.

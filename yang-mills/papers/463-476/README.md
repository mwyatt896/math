# Periodic Wilson Time XIV

Working draft for review, dated 18 December 2026. This self-contained source package builds the supplement CDLXIII–CDLXXVI. It continues the Yang–Mills investigation after *Periodic Wilson Time XIII*, CDLII–CDLXII (Wilson Paths). The references to XII and XIII in the comparison chapters are references to earlier research notes. Their files are not required to compile.

## Rebuild

Run the following commands from this directory with a standard TeX Live installation containing pdfLaTeX, Latin Modern, AMS, microtype, geometry, booktabs, tabularx, fancyhdr, xcolor and hyperref.

    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex

The output is wilson.pdf. The preparation build has 100 pages and one outline entry per page. The master file sets the reading order. The source uses UTF-8.

## Verification

Run the offline checks with Python, NumPy and SciPy.

    python3 -B check.py

The preparation run used Python 3.12.16, NumPy 2.3.5 and SciPy 1.17.0. Recorded output is in results.txt. Some last digits may depend on the numerical libraries. Assertions are required.

## Proof map

- Pages 2–4 give the setting. Page 96 proves the energy estimate (G1).
- Pages 5–56 develop conditional comparisons and a separate fixed-spacing Hamiltonian argument.
- Pages 57–65 treat spectral moments, axial limits and momentum sectors.
- Pages 66–82 contain the growing probes and the full lattice gap upper bound (P14) and count (P16).
- Pages 83–86 cover the moving window (P19).
- Pages 87–91 turn noisy observations into trace and rank bounds (P22)–(P23).
- Pages 92–95 give the real plaquette rate (P26).
- Pages 97–100 record proof checks, references and scope.

The scripts test identities and benchmark examples. They do not certify analytical bounds. No external peer review, formal proof, continuum construction or positive physical mass gap is claimed.


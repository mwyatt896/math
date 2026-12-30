# Yang–Mills research notes CCCXXXIX and CCCXL

Working drafts for review, 17 December 2026.

- fixed.tex develops a candidate upper bound on low neutral transfer energies at fixed spatial lattice size.
- synthesis.tex records results for the sixteen assignments, including a conditional finite-window criterion and a separate continuum diagnostic. Pages 3–5 and 12 of CCCXL specify the window estimate that is still needed.
- style.tex is shared by both notes.
- verify.py checks formulas and sample cases using Python 3 and NumPy.
- certificate.py uses only Python 3 integers to check the geometric interval and conditional margin on page 12.
- results.txt records the combined console output in the order below. Last digits from NumPy may vary across machines.

## Build and check

From this directory, with a standard TeX Live installation including Latin Modern and the packages in style.tex, run

```sh
pdflatex -halt-on-error fixed.tex
pdflatex -halt-on-error synthesis.tex
python3 verify.py
python3 certificate.py
```

The two PDFs are distributed separately as Yang-Mills-CCCXXXIX-Fixed-Torus.pdf and Yang-Mills-CCCXL-Swarm-Report.pdf. The compilation commands produce fixed.pdf and synthesis.pdf.

## Scope

The good-window bound, any boundary repair needed to obtain it along a physical scaling trajectory, and the construction of nontrivial continuum Yang–Mills fields remain open. A check of the geometric threshold does not compute the Wilson conditional gap. The finite-volume result has undergone internal review only. Neither script is a formal proof of the analytic estimates.

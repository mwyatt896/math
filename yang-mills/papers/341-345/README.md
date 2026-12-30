# Wilson windows and the spectrum seen by local observables

Research notes CCCXLI through CCCXLV. Working draft of 17 December 2026.

The accompanying report is Yang-Mills-CCCXLI-CCCXLV-Wilson-Windows.pdf. The source package contains advances.tex, style.tex, check.py, results.txt and this guide.

## Reproduce

Use Python 3 with SymPy (checked on 1.14.0) and a standard TeX Live distribution with Latin Modern. From this directory run

~~~sh
python3 check.py
pdflatex -halt-on-error advances.tex
~~~

The first command checks exact polynomial coefficient signs for the positive semidefinite correction at integral m >= 16, compares a second finite-vector implementation for five sizes, calculates the margins, and verifies a 16-color matrix bound. Decimal printing rounds the displayed numbers. The second command builds advances.pdf.

## Reading the report

- Pages 2–4 concern the finite-lattice Wilson transfer operator. The explicit bound is for strong coupling.
- Pages 5–9 concern conditional criteria. See page 6 for the exact algebra and page 7 for the updated thresholds.
- Pages 10–13 concern limits tested on bounded local probes. Each step states additional assumptions. In particular, the possible atom at zero cannot be ignored.
- Pages 14–16 explain the scope of the geometric improvement, two next tests, and the literature context.

The script verifies identities used in the proofs. It does not estimate the weak-coupling Wilson law. No formal verification, priority claim, or constructive solution of the continuum problem is supplied.

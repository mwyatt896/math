# Wilson bridges and the zero mode

Yang–Mills research notes CCCXLVI through CCCL | 17 December 2026

This package accompanies the 16-page working draft. It does not overwrite the main manuscript. The proof uses the local geometric comparison in CCCXLII, pages 5–6 of Yang-Mills-CCCXLI-CCCXLV-Wilson-Windows.pdf.

## Reading order

- Page 3 states W, S and T, the three hypotheses of the conditional spectral theorem. Check the fixed-volume order of limits on page 2.
- Pages 4–5 explain the binary correction criterion and the geometry of the cover. Pages 6–8 give the two-slice comparison, conditional product construction and prediction inequality.
- Pages 9–10 exclude the remaining zero atom for time differences and recover the stronger transfer rate. No uniform lower bound for every finite-cutoff eigenvalue is inferred from weak convergence.
- Pages 11–13 give an independent obstruction at fixed block size for all m >= 16. This concerns a particular product of conditional angle bounds.
- Page 14 addresses totality and unbounded fields. Page 15 isolates the role of S by an artificial copy model. Page 16 gives a partition-function test and a free Gaussian check.
- The open inputs include the three Wilson estimates on a common scaling trajectory, existence of the required local continuum theory, control of its states and verification of the physical axioms.

## Reproduce

Use Python 3 with SymPy and a TeX Live installation with Latin Modern. The internal run used Python 3.12.16 and SymPy 1.14.0. From the extracted directory run

~~~sh
python3 check.py
python3 earlier_geometry.py
pdflatex -halt-on-error next.tex
~~~

The first command prints the checks reported in results.txt. The second reruns the prior algebraic comparison from CCCXLII, with output in earlier_results.txt. The TeX source uses style.tex and produces next.pdf.

The all-size margin comparison uses exact rational polynomial coefficients. The rate displays and six one-dimensional sine stencil evaluations use floating point. The time Green function tests, finite-state bridge and conditional product calculations, binary correction identities and copy-channel spectrum use exact arithmetic. The checks do not sample the physical Wilson continuum trajectory. The analytic arguments are working proofs, not formal proof certificates.

# Periodic Wilson Time XXII

Reflection and the multiplicity of Wilson states. DLII–DLXIV. Private research draft, 18 December 2026.

## Reading and independent checks

The 21-dimensional calculation is independent of the estimates for the Wilson model once the kernel in DLX.2 is specified. The physical applications inherit the earlier estimates, including the single-face moment and tree estimates. No formal proof or external review is claimed. The main bound is an upper bound on lattice energies, with no determination of the physical scale.

- Pages 1–3 define the transfer, measurements and scale conventions.
- Pages 4–11 separate two boundary effects on an actual cylinder. The final estimate on their aggregate remains a hypothesis.
- Pages 12–16 extend the scalar measurement using temporal differences. The assertion at the lower endpoint has additional coupling conditions.
- Pages 17–32 give the mixed-root argument at the proposed power 3.80. Check the path grouping in (Y3), the exponent arithmetic of (Y5), the absorption in DLVI.1, and both terms of the second integration in (Y9).
- Pages 33–42 give the odd measurements, first under XXI at power 3.99. There is no upper bound on any spatial period. The first paragraph on page 43 explains the extension to 3.80.
- Pages 43–48 prove the rank calculation and identify its four-dimensional kernel. Pages 49–50 give quantitative estimates near rest. Pages 51–54 count states, with a separate proof for the zero mode. The observation on page 53 distinguishes the consequence of XXI already implicit at power 3.99.
- Pages 55–59 change the infinite-volume Gibbs law and identify the unresolved step for diagonal cuts.
- Pages 60–65 give an alternative positive temporal model that redistributes mass at a single spatial mode. It is not a Wilson model.
- Pages 66–68 give the remaining scalar obstruction and the review record.

## Rebuild

Run the following in the extracted root with TeX Live, Latin Modern and the packages listed in style.tex.

    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex

The input-XVI through input-XXI folders contain the prior TeX for auditing dependencies. The new volume compiles from the root on its own.

## Reproduce the diagnostics

Use Python 3 with NumPy and SymPy, assertions enabled.

    OPENBLAS_NUM_THREADS=1 python -B check.py > reproduced.txt
    diff -u results.txt reproduced.txt

The final floating-point digits and NumPy scalar display of bridge.py can vary by version. The script checks tolerances. The output is stored in results.txt.

- parity.py checks 20 synthetic SU(2) cubes, coordinate reflections, orientation signs, two-form identities and angular factors.
- rank.py builds the density from the quartic numerator in a separate coordinate basis using exact SymPy arithmetic. It checks the integrated ranks, rest sum of squares and boost congruences. It uses time first and a unitary rephasing of the odd basis.
- conecheck.py checks the moving three-component polynomial, signed principal minors and the counts by reflection type.
- mixedcheck.py checks the powers by rational arithmetic. Estimates on random fields still require the analytic proofs.
- atomic.py and bridge.py test the discrete perturbation and finite diagonal geometry in auxiliary systems.

The diagnostics are neither a numerical simulation of the interacting Wilson measure nor a proof of the continuum assertions.

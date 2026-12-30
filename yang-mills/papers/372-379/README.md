# Three Wilson intervals and the periodic vacuum

Yang–Mills research notes CCCLXXII–CCCLXXIX, 18 December 2026. Working proofs for review.

## Read the results

The main finite implication is (6). The new periodic comparison combines (8) with (9) and (10) to obtain (11) under the stated field and limit hypotheses. Pages 8–9 prove a weaker selection statement in place of a gap for the whole mixture. Pages 10–12 are two abstract counterexamples. Page 13 checks an interacting strong-coupling regime. Pages 14–17 are independent alternatives to the uniform angle test, including an application of the previous wave result. Pages 18–20 discuss the continuum reading, reduction of the angle to cycle integrals, and unresolved tasks.

The finite spectral bound on p. 5 was derived in two ways. One proof uses localized dissipation. The second uses the heat-bath spectral inequality and a sum of stationary eigenfunctions. The thermal comparison and the hidden-sector counterexample were checked independently. The atom statement is a new synthesis in this working note. It requires simultaneous convergence of the indicated family, bounded component readings for each fixed word, and component clustering. It need not identify a previously named phase. There is no claim of mathematical priority.

## Rebuild

Use a current TeX distribution with pdfLaTeX, Latin Modern, geometry, AMS, xcolor, hyperref, booktabs, tabularx, fancyhdr and microtype. In the extracted folder run

    pdflatex -halt-on-error bridge.tex
    pdflatex -halt-on-error bridge.tex

The source produces 20 pages. The result on pp. 16–17 uses the wave identity of the preceding note CCCLXIV–CCCLXXI. It is not a prerequisite of (6) or (11).

## Verify

Reference environment used Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0 and mpmath 1.3.0. Leave assertions enabled.

    OPENBLAS_NUM_THREADS=1 python3 check.py

Compare against results.txt. The script checks five sign rings, ninety finite positive transfers, the trace-ratio and angle formulas, harmonic measures, a product counterexample and a rare-transition example at six path sizes. For the thermal example the script sums the geometric series at the first mesh limit. The logarithm series is truncated after nine terms for N at least 10. Its error is at most n exp(-10N)/10 where n is the number of pairs. The path example uses high precision spectral powers with direct powering at the two smallest sizes. It uses H=4, p=j=1 and mu=0.4. At size 10 the ratio of folded to unfolded readings is still about 13 percent. A trial numerical threshold of 1 percent at that size was too aggressive. The same 1 percent check passes at size 24. The analytic argument is asymptotic.

These numerical checks are controls on finite computations. They do not certify the continuum or formalize the arguments. There is no weak-coupling proof of (3) with a strict uniform margin, no bound of the required strength on (9) on the physical sequence, and no proof that the whole chosen lattice dictionary satisfies the insertion hypotheses.


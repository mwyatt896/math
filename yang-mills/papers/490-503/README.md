# Periodic Wilson Time XVI

Finite records and persistent Wilson modes. Working proof for review, 18 December 2026. This note continues *Periodic Wilson Time XIV* (CDLXIII–CDLXXVI, Wilson Scales) and *XV* (CDLXXVII–CDLXXXIX, Wilson Records). The earlier files are not needed to build this PDF. The earlier analytic lemmas identified on pages 3–6 are dependencies of the arguments.

## Reproduction

Run the following commands from the extracted directory with a standard TeX Live installation including Latin Modern, AMS, microtype, geometry, booktabs, tabularx, fancyhdr, xcolor and hyperref.

    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex

The output is wilson.pdf with 90 pages and one bookmark per page. The master file sets the chapter order. The source uses UTF-8.

Run the ten offline check suites with assertions enabled.

    python3 -B check.py

The preparation run used Python 3.12.16, NumPy 2.3.5 and SciPy 1.17.0. Its output is recorded in results.txt. Last digits may vary across numerical libraries. Single-copy failures in digits.py are expected counterexamples to an incorrect factorization, checked by assertions. No test reads external data.

## Reading paths

- Pages 3–9, 55–68 give the physical assumptions, localized proposal, positive finite approximation, symmetric representative and repeated use of a short slab.
- Pages 11–13, 69–72, 84–86 compare small spectral deficits by a second construction, using first returns. The finite input horizon in this construction can be exponentially long.
- Pages 21–28, 73–83 address arbitrary normalized readings from a bounded number of separated patches, including adaptive choices.
- Pages 14–20 give a failure case for sparse marks, 32–39 a comparison to a specified Gaussian model, 40–46 a moment estimator and obstruction, and 47–54 a deterministic observation window.
- Pages 87–90 contain checks, literature and scope.

The scripts test finite identities and examples. They do not verify the analytic estimates uniformly, construct continuum Yang–Mills theory or establish a mass gap. No formal verification, external review or priority claim is implied.


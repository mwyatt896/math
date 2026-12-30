# What a bounded Wilson reading can detect

Periodic Wilson time VIII, CDVI–CDXIV, 18 December 2026. Working draft, 54 pages. The series continues *Which Wilson correlations must survive projection?* (VII, CCCXCVII–CDV). References to earlier parts are explicit in the paper. The build and finite checks run from this archive alone.

## Read the results

Pages 8–12 give the signed criterion and the conditional transfer to physical fields. Pages 16–17 separate two tests on an interacting strip. Pages 28–34 bound a pinned prediction for the full four-dimensional action at sufficiently strong coupling. Pages 35–48 test the role of the observation class in anisotropic models. Pages 49–53 give the two-region test, its all-separations proof on a two-square strip and the open estimate under the original Wilson boundary law.

The common inequality under physical refinement is open. The finite comparisons leave the continuum field construction and gap unverified.

## Rebuild

Use TeX Live with Latin Modern, AMS math and fonts, geometry, xcolor, booktabs, tabularx, fancyhdr, microtype and hyperref. Run these commands from the extracted directory.

```sh
pdflatex -halt-on-error returned.tex
pdflatex -halt-on-error returned.tex
```

The main file loads style.tex and the six sections remote.tex, signed.tex, propagate.tex, flux.tex, stress.tex and allowance.tex. The output is returned.pdf.

## Reproduce the comparisons

The reference run used Python 3.12.16, NumPy 2.3.5 and SciPy 1.17.0. Run with assertions enabled.

```sh
python3 -B check.py
```

The runner sets single-thread BLAS variables in the subprocesses. The transcript is in results.txt. Last digits of floating-point calculations may vary by system.

| Suite | Pages | Evidence |
| --- | --- | --- |
| endpoint.py | 3–7, 16–17, 51–52 | Exact matrix pivots, diagonal tests, boundary ratios and all-separation margin estimates |
| signed.py | 18–21 | Rational two- and three-square comparisons and return bound, numerical cyclic order 29 check |
| propagate.py | 22–27 | Rational three-state bounds and floating-point matrix diagnostics |
| flux.py | 28–34 | Exact constant inequalities, cycle counts and connector contractions |
| stress.py | 35–40 | Adjoint energy and bridge diagnostics, Gaussian integral and asymptotic checks |
| allowance.py | 41–48 | Exact sign reversal margins, numerical cylinder identities and a finite sign model |

The scripts test stated subclaims. Uniform and limiting results rely on the analytical arguments. There is no formal certification of the paper.

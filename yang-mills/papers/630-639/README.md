# What the second Wilson boundary reveals

Volume XXVIII of Periodic Wilson Time, DCXXX–DCXXXIX. Private research draft for review, 18 December 2026.

Read pp. 38–48 for the candidate gap estimate on the infinite spatial lattice with continuous time. Spatial spacing stays fixed. The argument uses small magnetic coupling. Pages 49–57 develop a different sufficient criterion and a strict example. The required uniform estimate on a spatial continuum trajectory and a nontrivial continuum construction remain open.

| Source | Pages | Subject |
|---|---|---|
| open.tex | 1–2 | Transfer normalization and the two-boundary test |
| scale.tex | 3–8 | Nonlinear errors across consecutive intervals |
| gauss.tex | 9–14 | Gaussian reference calculation |
| fail.tex | 15–20 | Counterexample to necessity |
| compare.tex | 21–25 | Restricted readings and comparison bounds |
| mart.tex | 26–31 | Conditional increments |
| wil.tex | 32–37 | Interacting Wilson columns |
| infinite.tex | 38–48 | Infinite spatial lattice, fixed spacing, scope of the comparison |
| weighted.tex | 49–52 | Weighted resampling and the physical transfer |
| repair.tex | 53–57 | Averaging through neighboring slices |
| close.tex | 58–60 | Conclusions, checks and sources |

## Reproduction

From the archive root, use a full TeX Live installation with Latin Modern and the packages listed in style.tex and wilson.tex. Run the following commands in order.

```sh
pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
pdflatex -halt-on-error -interaction=nonstopmode wilson.tex
OPENBLAS_NUM_THREADS=1 python -B check.py > reproduced.txt
diff -u results.txt reproduced.txt
```

The eight check programs use Python 3 and NumPy. They include exact rational checks and floating-point examples. They do not formally verify the proofs. The expected output is in results.txt.

For comparison, input-XXVII contains the previous source package including its own inputs. The directories input-XVI and input-XII supply earlier TeX sources for the Gaussian and electric-link calculations. The current volume builds independently of those directories.

# A computational threshold for deterministic inference in stochastic Boolean circuits

Matthew Wyatt · Research preprint 033 · 26 December 2026 · Draft for review

[Paper](paper.pdf) · [LaTeX](main.tex) · [Citation](CITATION.bib) · [Family 033](../../CONTENTS.md#family-033)

## When can we decide a stochastic circuit’s output without sampling?

Each gate reads at most two earlier bits and uses a private random draw. Its activity is the range of the probability of output one across the rows of its table. The circuit may reuse any gate output.

For stochastic Boolean circuits with at most two inputs per gate, the 1/3 versus 2/3 decision is in PromiseP at activity caps through 3/5 and PromiseBPP-complete at every larger fixed cap.

The algorithm enumerates short backward explorations. Missing or repeated requests supply a strict margin at 3/5. Above that cap, two lists per wire let a circuit restore a weak signal. Completeness leaves PromiseP versus PromiseBPP open.

[Theorem 1](paper.pdf#page=1) · [Endpoint proof](paper.pdf#page=6) · [Signal restoration](paper.pdf#page=7) · [Shrinking caps](paper.pdf#page=9) · [Correlated inputs](paper.pdf#page=11) · [Scope](paper.pdf#page=12)

## Reproduction

From this directory, use Python 3.10 or later with assertions enabled. The first command uses only the standard library. The second also checks the generated SMT-LIB file and runs eleven implications with the Z3 executable on PATH or the system libz3 library.

```sh
python3 code/check.py
python3 code/check.py --full
```

[Expected output](code/expected.txt) covers the first command. The full run adds an arithmetic report. The standalone [SMT-LIB input](code/inequalities.smt2) should yield eleven alternating pairs of `sat` and `unsat` when run with Z3.

- [Exploration](code/explore.py) compares interval bounds with exact forward enumeration and checks the transcript likelihood ratio. The small test set includes rational tables as well as dyadic examples.
- [Restoration](code/restoration.py) tests local gates and a separate fixed example at 5/8. [Uniform parameters](code/uniform.py) checks the construction in Section 4 for 108 values of the precision parameter. Large circuits are counted symbolically.
- [Quadratic signs](code/quadratic.py) and [shared inputs](code/compose.py) check the rank cutoff and joint-source calculation against exhaustive examples.

For the PDF, run `pdflatex -no-shell-escape -halt-on-error main.tex` twice with TeX Live. The output is `main.pdf`.

The author used AI assistance in preparing the paper and checks. The tests cover finite cases and arithmetic. The proofs in the text await independent mathematical review.

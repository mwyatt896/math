# Strong shift equivalence for two families of positive two-by-two matrices

Matt Wyatt · Research draft · December 15, 2026 · 14 pages

[Read the paper](paper.pdf) · [Edit the LaTeX source](main.tex) · [Check the examples](code/check.py) · [Inspect the Lean companion](../../lean/December-15-2026/Shifts.lean)

Apply the orbit test to the two opening matrices, then check why agreement on periodic points can be extended to an automorphism with the prescribed residue.

The paper gives an arithmetic criterion for the stated two-by-two families and a further signed case. It uses the Brix–Bruce extension lemma and the periodic action results of Kim, Roush and Wagoner. The test leaves general matrices outside its scope.

## Arithmetic demo

Run the opening example with `python3 code/compare.py 4 15 13 6 2 17 11 8`. It returns labels 13 and 11, modulus 28 and multiplier 3. For the positive-spectrum example, run `python3 code/compare.py 10 16 1 16 11 7 3 15`. The program expects strictly positive entries. It rejects inputs outside its domain with a usage error. The words ACCEPT and REJECT report the outcome of the manuscript's criterion. No explicit SSE chain is computed.

## Reproduction

From this folder, run `python3 -B code/check.py` using Python 3.10 or later with assertions enabled.

The tests cover 904 normalizations of strictly positive matrices with entries from 1 through 9, 11,457 reversals of guarded exchanges, 18,816 signed volume identities and 12,180 periodic completions. They also test the factor swaps and the fringe counts. The word tests use finite windows. They cannot certify the existence of an extending automorphism.

Run `pdflatex -no-shell-escape -halt-on-error main.tex` three times from this folder to build a working copy called `main.pdf` with cross-references and contents.

## Review priorities

Review the lift on reset-free tails, simultaneous occurrences of the guarded words, and the hypotheses of the two extension results. Check the Laurent polynomial cancellation before reducing the signed residue modulo an even integer.

This manuscript was prepared with AI assistance. The [Lean scope notes](../../lean/December-15-2026/README.md) identify the statements proved formally. The remaining mathematics requires human review. Priority has not been established.

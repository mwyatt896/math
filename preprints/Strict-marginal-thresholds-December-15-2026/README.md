# Strict marginal thresholds in bipartite graphs and cubic exact-one systems

[Paper](paper.pdf) · [Build source](build/main.tex) · [Checks](code/check.py) · [BibTeX](CITATION.bib) · [Manuscript map](../../CONTENTS.md#family-017)

Matt Wyatt · Paper 017 · Independent research draft · December 15, 2026

Theorem 1.1 asks whether a single marked vertex belongs to a uniformly sampled independent set with probability above a fixed rational cutoff. Section 4 gives a polynomial-time many-one reduction for every cutoff strictly between zero and one half. For cutoffs at least one half, deletion of the marked vertex proves that the answer is always negative.

In the cubic exact-one model, three supplied solutions partition the variables. Theorem 1.2 extends the hardness of strict comparison to every fixed rational cutoff strictly between zero and one. For systems promised to arise from the graph construction, §5 recovers the graph from the rows and permits optimization without a supplied construction record. The joint feasibility and coarse estimation results concern the broader covered family. Theorem 1.3 is an equivalence and leaves P versus NP open.

Sections 6–7 distinguish three tasks. A 1% versus 99% promise still captures decision complexity for the covered family. A vanishing-polynomial check verifies a proposed identity. Exact counting by a trellis is efficient when the intermediate state space stays small.

## Build and checks

Use pdfLaTeX with Latin Modern, the AMS packages, booktabs, microtype, graphicx, xcolor, fancyhdr and hyperref. From this directory, run

```sh
pdflatex -no-shell-escape -halt-on-error main.tex
pdflatex -no-shell-escape -halt-on-error main.tex
pdflatex -no-shell-escape -halt-on-error main.tex
sh code/check.sh
```

The build produces `main.pdf`. The shell script includes the full repository Lean build. It requires the Lean dependencies and Python 3.10 or newer with assertions enabled. The toolchain is pinned in the [Lean project](../../lean/README.md#recovery-and-counting). See the [check inventory](code/README.md) and [reference output](code/expected.txt). Lean verifies selected lemmas. The complexity and running-time arguments are given in the paper.

Prepared with assistance from ChatGPT and Codex.

## Related open problems

- [P versus NP](../../README.md#open-problems-and-related-work) · Equivalence

## Repository checks

From this directory run `python3 -B code/check.py` with Python 3.10 or later. Compare the results with the [recorded output](code/expected.txt). These finite checks leave the general proofs and priority for independent review.

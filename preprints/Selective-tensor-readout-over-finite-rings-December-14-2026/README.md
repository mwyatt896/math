# [Selective Tensor Readout over Finite Rings and Cancellation across Different Layouts](paper.pdf)

[Family 005](../../CONTENTS.md#family-005) · [14 December 2026](../../history.md#december-14-2026) · AI-assisted research preprint

*Algebraic complexity · Identity testing · Tensor representations*

Cryptographic lookup systems motivate the distinction between verification and discovery of an address. For supplied arithmetic representations over Z/(2^h), the manuscript studies first-layer readout, exact testing of a fixed number of differing tree layouts, and selective-support lower bounds. It does not construct a universal SAT compiler.

## What to check

Sections 2–5: finite-ring interpolation, valuation layers, deterministic and randomized readout. Sections 6–8: support density, representative sets and weighted derivative observations. Sections 9–10: scope, reproducibility and open directions.

Weighted automata, read-once branching-program identity testing, multilinear formula testing and tensor restructuring have established antecedents. The proposed contributions concern the stated finite-ring and differing-tree models, and restricted selective-support bounds.

See the [targeted novelty and proof review](../../reviews/Computational-information-geometry-December-14-2026.md). This is not independent human peer review, a formal proof certificate, or a definitive claim of priority. No new Lean verification is claimed. The cryptographic applications motivate the models; they are not security guarantees. None of these papers resolves P versus NP.

## Reproduce the examples

Reference code and recorded results are in [experiments](experiments/), organized by CIG versions 0.12, 0.17, 0.18 and 0.19. Run the scripts from their respective subdirectories; the historical JSON files may be overwritten by a new run.

## Build the paper

The [LaTeX source](build/main.tex), [bibliography](build/references.bib) and compiled bibliography are included. With TeX Live and latexmk:

```sh
cd build
latexmk -pdf -halt-on-error -interaction=nonstopmode main.tex
cp main.pdf ../paper.pdf
```

If the bibliography requires bibtex8, use `latexmk -pdf -e '$bibtex = "bibtex8 %O %B";' -halt-on-error -interaction=nonstopmode main.tex`.

## Citation

```bibtex
@misc{wyatt:selective-tensor-readout-2026,
  author = {Matt Wyatt},
  title  = {Selective Tensor Readout over Finite Rings and Cancellation across Different Layouts},
  year   = {2026},
  note   = {AI-assisted research preprint, 14 December 2026},
  url    = {https://github.com/mwyatt896/math/tree/main/preprints/Selective-tensor-readout-over-finite-rings-December-14-2026}
}
```

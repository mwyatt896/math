# Mathematics

[Overview](overview.pdf) · [Manuscript map](CONTENTS.md) · [History](history.md) · [Lean proofs](lean/README.md)

How much information can a computation discard and still find a solution? This collection studies that question through finite geometry, search algorithms and Boolean constraints.

## [December 14, 2026](history.md#december-14-2026)

### [Deterministic Search for MaxLin2 Above Average](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/paper.pdf)

If a good assignment exists, some small set of parity measurements certifies it through an average. The paper builds a deterministic search that works without knowing which measurements they are.

[Manuscript and citation](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/) · [Four-bit example](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/spectrum.md) · [Code](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/code/) · [Lean](lean/README.md#parity-search)

### [When Partial SAT Solutions Agree](preprints/When-partial-SAT-solutions-agree-December-14-2026/paper.pdf)

Suppose we have a satisfying assignment for every formula obtained by deleting one clause. With at most three bits of disagreement between any two assignments, the full problem is polynomial-time solvable. Allow four, and the decision problem is NP-complete.

[Manuscript and citation](preprints/When-partial-SAT-solutions-agree-December-14-2026/) · [Code](preprints/When-partial-SAT-solutions-agree-December-14-2026/code/) · [Lean](lean/README.md#partial-solutions)

## Reproducibility

Run the examples and regression tests from the repository root with Python 3.10 or newer. All tests use the standard library.

```sh
python3 scripts/check.py
```

Each manuscript directory contains a PDF, its LaTeX source, build instructions and a BibTeX entry. The [Lean catalogue](lean/README.md) identifies the lemmas checked by the kernel and the hypotheses each check assumes.

## Status

These are independent research drafts prepared with ChatGPT and Codex. Both need external review. The computational tests cover finite examples and the Lean proofs cover selected lemmas. The general P versus NP question remains open.

Corrections are welcome through [issues](https://github.com/mwyatt896/math/issues). Please include the manuscript date and the first claim or step in question. [History](history.md) records editions and corrections.

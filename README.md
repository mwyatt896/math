# Mathematics

[Overview](overview.pdf) · [Manuscript map](CONTENTS.md) · [History](history.md) · [Lean proofs](lean/README.md)

How much information can a solver discard and still find a solution? The same question arises in cryptography when an observer gets to choose what to remember before learning which data matter.

## [December 14, 2026](history.md#december-14-2026)

### [Deterministic Search for MaxLin2 Above Average](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/paper.pdf)

If a good assignment exists, some small set of parity measurements certifies it through an average. The paper builds a deterministic search that works without knowing which measurements they are.

[Manuscript and citation](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/) · [Four-bit example](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/spectrum.md) · [Code](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/code/) · [Lean](lean/README.md#parity-search)

### [When Partial SAT Solutions Agree](preprints/When-partial-SAT-solutions-agree-December-14-2026/paper.pdf)

Suppose we have a satisfying assignment for every formula obtained by deleting one clause. With at most three bits of disagreement between any two assignments, the full problem is polynomial-time solvable. Allow four, and the decision problem is NP-complete.

[Manuscript and citation](preprints/When-partial-SAT-solutions-agree-December-14-2026/) · [Code](preprints/When-partial-SAT-solutions-agree-December-14-2026/code/) · [Lean](lean/README.md#partial-solutions)

### [Bounded Storage for Ethereum Wallets](preprints/Bounded-storage-for-Ethereum-wallets-December-14-2026/paper.pdf)

Can two wallets keep a payment memo private if an observer later learns their shared seed and has unlimited computing power? This research note shows how a relay’s early knowledge changes the value of one saved bit and proposes a test for Ethereum wallets.

[Research note and citation](preprints/Bounded-storage-for-Ethereum-wallets-December-14-2026/) · [Three-bit example](preprints/Bounded-storage-for-Ethereum-wallets-December-14-2026/code/one_bit.py) · [History](history.md#bounded-storage-for-ethereum-wallets)

### Computational Information Geometry — three preprints

These application-motivated research drafts examine the difference between representing information, accessing it and discovering useful computational coordinates. Read the [targeted novelty and proof review](reviews/Computational-information-geometry-December-14-2026.md) for antecedents, limitations and outstanding independent review.

#### [Reading One Coefficient: Representation Width and Selective Access](preprints/Reading-one-coefficient-December-14-2026/paper.pdf)

Private wallet note discovery motivates a precise question: when can a compact archive be indexed for efficient selective queries? Matched matrix families separate polynomial-time exact coefficient access from NP-complete coefficient positivity despite matching structural statistics. A symmetric-core reader and exact trellis-width analysis isolate the limits of restricted representations.

[Manuscript and citation](preprints/Reading-one-coefficient-December-14-2026/) · [LaTeX](preprints/Reading-one-coefficient-December-14-2026/build/main.tex) · [Experiments](preprints/Reading-one-coefficient-December-14-2026/experiments/)

#### [Selective Tensor Readout over Finite Rings and Cancellation across Different Layouts](preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/paper.pdf)

Cryptographic lookup systems motivate the distinction between verification and discovery of an address. For supplied arithmetic representations over Z/(2^h), the manuscript studies first-layer readout, exact testing of a fixed number of differing tree layouts, and selective-support lower bounds. It does not construct a universal SAT compiler.

[Manuscript and citation](preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/) · [LaTeX](preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/build/main.tex) · [Experiments](preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/experiments/)

#### [Exact Information-Access Geometry for Linear and Quadratic Boolean Observations](preprints/Exact-information-access-geometry-December-14-2026/paper.pdf)

Lightweight private clients motivate separating retained data, source acquisition and computation. The paper gives exact linear and quadratic access frontiers, isotropic coordinate discovery and an affine transport rank identity. The acquisition models do not by themselves imply a private retrieval protocol or efficient general SAT.

[Manuscript and citation](preprints/Exact-information-access-geometry-December-14-2026/) · [LaTeX](preprints/Exact-information-access-geometry-December-14-2026/build/main.tex) · [Experiments](preprints/Exact-information-access-geometry-December-14-2026/experiments/)

## Reproducibility

Run the examples and regression tests from the repository root with Python 3.10 or newer. All tests use the standard library.

```sh
python3 scripts/check.py
```

For the computational information geometry preprints, use the per-manuscript experiment instructions; the older repository-wide check script does not cover every new example.

Each manuscript directory contains a PDF, its LaTeX source, build instructions and a BibTeX entry. The [Lean catalogue](lean/README.md) identifies the lemmas checked by the kernel and the hypotheses each check assumes.

## Status

These are independent research drafts prepared with ChatGPT and Codex. All need external review. The computational tests cover finite examples and the Lean proofs cover selected lemmas. The general P versus NP question remains open.

Corrections are welcome through [issues](https://github.com/mwyatt896/math/issues). Please include the manuscript date and the first claim or step in question. [History](history.md) records editions and corrections.

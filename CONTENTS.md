# Manuscript map

[Overview](overview.pdf) · [History](history.md) · [Proof catalogue](lean/README.md)

## Family 001

### [Deterministic Search for MaxLin2 Above Average](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/paper.pdf)

*Parameterized algorithms · Boolean Fourier analysis · 14 December 2026*

The input consists of parity equations with positive integer weights. The target is a satisfied weight at least $k$ above half the total. The paper studies how to preserve a high conditional mean under a small linear projection.

| Where to start | Question |
| --- | --- |
| Sections 1–2 | Why do at most $2k$ parity conditions suffice, and how can a search exploit them without discovering them? |
| Sections 3 and 6 | How many variables can preprocessing remove? When does the target parameter change? |
| Sections 4–5 | How does rank preservation improve the search bound? |
| Section 7 | What prevents the same estimate from giving a polynomial bound for general SAT? |

[Edition, source and citation](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/) · [Worked spectral example](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/spectrum.md) · [Formalized lemmas](lean/README.md#parity-search)

## Family 002

### [When Partial SAT Solutions Agree](preprints/When-partial-SAT-solutions-agree-December-14-2026/paper.pdf)

*Computational complexity · Satisfiability · 14 December 2026*

The input includes a table of solutions to one-clause deletions of a Boolean formula. The paper measures how the geometry of this table changes the cost of solving the full formula.

| Where to start | Question |
| --- | --- |
| Sections 1–2 | Why does a change from three to four bits of pairwise disagreement suffice to encode general SAT? |
| Sections 3–4 | For clauses of width three, how tightly can the supplied assignments cluster around a center? |
| Sections 5–6 | How does repeated progress under growing time budgets differ from a uniform decrease in the time exponent? |

[Edition, source and citation](preprints/When-partial-SAT-solutions-agree-December-14-2026/) · [Implementations](preprints/When-partial-SAT-solutions-agree-December-14-2026/code/) · [Formalized lemmas](lean/README.md#partial-solutions)

## Family 003

### [Bounded Storage for Ethereum Wallets](preprints/Bounded-storage-for-Ethereum-wallets-December-14-2026/paper.pdf)

*Research note · Information-theoretic cryptography · 14 December 2026*

A relay sees a stream and may learn something about a wallet’s request. What can it recover later from the information it keeps?

| Where to start | Question |
| --- | --- |
| Page 1 | What could remain private after the original seed is disclosed? |
| Page 2 | How does a partial hint change the best one-bit summary of three random bits? |
| Page 3 | What proof and measurements would justify a wallet privacy claim? |

[Edition, source and citation](preprints/Bounded-storage-for-Ethereum-wallets-December-14-2026/) · [Exact finite calculation](preprints/Bounded-storage-for-Ethereum-wallets-December-14-2026/code/one_bit.py) · [Expected output](preprints/Bounded-storage-for-Ethereum-wallets-December-14-2026/code/expected.txt)

## Family 004

### [Reading One Coefficient: Representation Width and Selective Access](preprints/Reading-one-coefficient-December-14-2026/paper.pdf)

*Coding theory · Exact counting · Knowledge compilation · 14 December 2026*

Private wallet note discovery motivates a precise question: when can a compact archive be indexed for efficient selective queries? Matched matrix families separate polynomial-time exact coefficient access from NP-complete coefficient positivity despite matching structural statistics. A symmetric-core reader and exact trellis-width analysis isolate the limits of restricted representations.

Sections 2–3: symmetric coefficient queries and signed local edits. Sections 4–6: fixed-matrix hardness, exact trellis width and read-once tree lower bounds. Sections 7–8: alternative readers, limitations and open directions.

[Edition, source and citation](preprints/Reading-one-coefficient-December-14-2026/) · [Experiments](preprints/Reading-one-coefficient-December-14-2026/experiments/) · [Targeted review](reviews/Computational-information-geometry-December-14-2026.md)

## Family 005

### [Selective Tensor Readout over Finite Rings and Cancellation across Different Layouts](preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/paper.pdf)

*Algebraic complexity · Identity testing · Tensor representations · 14 December 2026*

Cryptographic lookup systems motivate the distinction between verification and discovery of an address. For supplied arithmetic representations over Z/(2^h), the manuscript studies first-layer readout, exact testing of a fixed number of differing tree layouts, and selective-support lower bounds. It does not construct a universal SAT compiler.

Sections 2–5: finite-ring interpolation, valuation layers, deterministic and randomized readout. Sections 6–8: support density, representative sets and weighted derivative observations. Sections 9–10: scope, reproducibility and open directions.

[Edition, source and citation](preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/) · [Experiments](preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/experiments/) · [Targeted review](reviews/Computational-information-geometry-December-14-2026.md)

## Family 006

### [Exact Information-Access Geometry for Linear and Quadratic Boolean Observations](preprints/Exact-information-access-geometry-December-14-2026/paper.pdf)

*Query complexity · Coding theory · Computational algebra · 14 December 2026*

Lightweight private clients motivate separating retained data, source acquisition and computation. The paper gives exact linear and quadratic access frontiers, isotropic coordinate discovery and an affine transport rank identity. The acquisition models do not by themselves imply a private retrieval protocol or efficient general SAT.

Sections 2–3: weighted coordinate access and quadratic parity-query frontiers. Sections 4–6: isotropic fibers, intrinsic charts and affine transport. Sections 7–8: scope, reproducibility and open directions.

[Edition, source and citation](preprints/Exact-information-access-geometry-December-14-2026/) · [Experiments](preprints/Exact-information-access-geometry-December-14-2026/experiments/) · [Targeted review](reviews/Computational-information-geometry-December-14-2026.md)

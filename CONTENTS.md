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

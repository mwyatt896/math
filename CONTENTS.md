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

## Family 007

### [Strong Shift Equivalence for Two Families of Positive Two-by-Two Matrices](preprints/Strong-shift-equivalence-December-15-2026/paper.pdf)

*Symbolic dynamics · Matrix theory · 15 December 2026*

For two families of positive two-by-two integer matrices, a finite arithmetic test decides strong shift equivalence. The result uses the extension lemma of Brix and Bruce. The general conjugacy problem remains open.

Sections 2–3 derive the congruence. Sections 4–9 construct the equivalences. Section 10 works through the examples.

[Edition and build instructions](preprints/Strong-shift-equivalence-December-15-2026/) · [Source](preprints/Strong-shift-equivalence-December-15-2026/main.tex) · [Citation](preprints/Strong-shift-equivalence-December-15-2026/CITATION.bib) · [Checks](preprints/Strong-shift-equivalence-December-15-2026/code/check.py) · [Lean lemmas](lean/December-15-2026/Shifts.lean)

## Family 008

### [Fourier Entropy of Wide DNFs and Constant-Error Concentration](preprints/Fourier-entropy-of-wide-DNFs-December-15-2026/paper.pdf)

*Boolean Fourier analysis · Learning theory · 15 December 2026*

When each variable occurs in at most $d$ terms, $d\ge 2$, a minimum term width of $C\log d\cdot\log(2+\log d)$ gives a universal entropy–influence bound. Removing the iterated logarithm would establish weak Mansour. That step remains open.

Sections 2–4 analyze restrictions and influence. Sections 5–6 connect fixed positive mass to approximation at smaller error.

[Edition and build instructions](preprints/Fourier-entropy-of-wide-DNFs-December-15-2026/) · [Source](preprints/Fourier-entropy-of-wide-DNFs-December-15-2026/main.tex) · [Citation](preprints/Fourier-entropy-of-wide-DNFs-December-15-2026/CITATION.bib) · [Checks](preprints/Fourier-entropy-of-wide-DNFs-December-15-2026/code/check.py) · [Lean lemmas](lean/December-15-2026/Entropy.lean)

## Family 009

### [Four-Flows and Petersen Minors from Two Zeros Modulo Three](preprints/Four-flows-and-Petersen-minors-December-15-2026/paper.pdf)

*Graph theory · Flows and minors · 15 December 2026*

If a bridgeless graph admits a flow modulo three with at most two zero edges, failure of a nowhere-zero four-flow forces a Petersen minor. The extensions to three zero edges require additional hypotheses.

Sections 2–5 give the circulation and cut arguments. Sections 6–8 study additional terminals and three zero edges.

[Edition and build instructions](preprints/Four-flows-and-Petersen-minors-December-15-2026/) · [Source](preprints/Four-flows-and-Petersen-minors-December-15-2026/main.tex) · [Citation](preprints/Four-flows-and-Petersen-minors-December-15-2026/CITATION.bib) · [Checks](preprints/Four-flows-and-Petersen-minors-December-15-2026/code/check.py) · [Lean lemmas](lean/December-15-2026/Flows.lean)

## Family 010

### [Exact Conic Feasibility from Few Linear Measurements](preprints/Exact-conic-feasibility-December-15-2026/paper.pdf)

*Optimization · Real algebraic geometry · 15 December 2026*

The algorithm decides exact feasibility and attainment for conic systems with nonlinear tests confined to a few linear measurements and designated coordinates. For bounded positive semidefinite block orders, the principal bound is polynomial in the input length when the number of such coordinates is logarithmic.

Section 2 states the bounds. Sections 3–5 derive the precision guarantee. Sections 6–7 address attainment and the variable split.

[Edition and build instructions](preprints/Exact-conic-feasibility-December-15-2026/) · [Source](preprints/Exact-conic-feasibility-December-15-2026/main.tex) · [Citation](preprints/Exact-conic-feasibility-December-15-2026/CITATION.bib) · [Checks](preprints/Exact-conic-feasibility-December-15-2026/code/check.py) · [Lean lemmas](lean/December-15-2026/Cones.lean)

## Family 011

### [Forecasting Sparse Hits in Polynomial Lookup Tables](preprints/Forecasting-sparse-hits-December-15-2026/paper.pdf)

*Information theory · Boolean Fourier analysis · 15 December 2026*

For hits on a random polynomial of degree at most $r$, increasing the interaction limit from $r$ to $r+1$ changes optimal expected log loss from quadratic to linear in the row count. The separation assumes fixed $r$, clipped nonnegative updates and a unit budget.

Sections 2–3 give the source and adaptive bounds. Section 4 works through a four-row example. Sections 5–6 examine fixed orders and more general patterns.

[Edition and build instructions](preprints/Forecasting-sparse-hits-December-15-2026/) · [Source](preprints/Forecasting-sparse-hits-December-15-2026/main.tex) · [Citation](preprints/Forecasting-sparse-hits-December-15-2026/CITATION.bib) · [Checks](preprints/Forecasting-sparse-hits-December-15-2026/code/check.py) · [Lean lemmas](lean/December-15-2026/Lookup.lean)

## Family 012

### [Agent Disagreement Under Review Constraints](preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf)

*Multi-agent governance · Resource allocation · Sequential prediction · 15 December 2026*

Agents can agree on how often to review a case and still ask for entirely different checks. The paper gives a sharp bound on how much probability each request can retain and computes an optimal policy on a known decision tree.

[Section 1](preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf#page=2) compares two ways to divide a 1% review budget. [Theorem 4.1](preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf#page=7) gives the recursion. [Sections 7–8](preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf#page=9) distinguish protecting a proposal from resolving more cases and propose a test using failures with known causes.

[Edition and build instructions](preprints/Agent-disagreement-under-review-constraints-December-15-2026/) · [Source](preprints/Agent-disagreement-under-review-constraints-December-15-2026/main.tex) · [Citation](preprints/Agent-disagreement-under-review-constraints-December-15-2026/CITATION.bib) · [Checks](preprints/Agent-disagreement-under-review-constraints-December-15-2026/code/check.py) · [Lean lemmas](lean/December-15-2026/Routing.lean)

## Companion notes

### [How much probability survives a disagreement?](notes/agent-disagreement.md)

*Multi-agent decisions · Information theory · 15 December 2026*

How does the number of distinct actions affect the probability lost when a router combines several agents' proposals? The note gives a sharp bound from pairwise total variation, derives the exact factor under optional review limits and shows what changes over repeated decisions.

[Full paper](#family-012) · [Benchmark and instructions](experiments/agent-disagreement/) · [Matched review rates](experiments/agent-disagreement/split-review.csv) · [Repeated decisions](experiments/agent-disagreement/results.csv)

# History

[Manuscript map](CONTENTS.md) · [Overview](overview.pdf) · [Verification](lean/README.md)

Each date identifies an edition. A revision receives its own directory and links back to the earlier version. If a claim is withdrawn, the entry for the affected edition will identify the gap.

## December 15, 2026

Six new research drafts cover symbolic dynamics, Boolean Fourier analysis, graph flows, conic optimization, prediction and multi-agent governance. The [open-problems table](README.md#open-problems-and-related-work) and [searchable index](OPEN_PROBLEMS.json) connect papers 001–011 to the December 13 ProofAtlas ranking and to Mansour’s conjecture.

- [Strong Shift Equivalence for Two Families of Positive Two-by-Two Matrices](preprints/Strong-shift-equivalence-December-15-2026/paper.pdf) · [Family 007](CONTENTS.md#family-007) · [Source and checks](preprints/Strong-shift-equivalence-December-15-2026/)
- [Fourier Entropy of Wide DNFs and Constant-Error Concentration](preprints/Fourier-entropy-of-wide-DNFs-December-15-2026/paper.pdf) · [Family 008](CONTENTS.md#family-008) · [Source and checks](preprints/Fourier-entropy-of-wide-DNFs-December-15-2026/)
- [Four-Flows and Petersen Minors from Two Zeros Modulo Three](preprints/Four-flows-and-Petersen-minors-December-15-2026/paper.pdf) · [Family 009](CONTENTS.md#family-009) · [Source and checks](preprints/Four-flows-and-Petersen-minors-December-15-2026/)
- [Exact Conic Feasibility from Few Linear Measurements](preprints/Exact-conic-feasibility-December-15-2026/paper.pdf) · [Family 010](CONTENTS.md#family-010) · [Source and checks](preprints/Exact-conic-feasibility-December-15-2026/)
- [Forecasting Sparse Hits in Polynomial Lookup Tables](preprints/Forecasting-sparse-hits-December-15-2026/paper.pdf) · [Family 011](CONTENTS.md#family-011) · [Source and checks](preprints/Forecasting-sparse-hits-December-15-2026/)
- [Agent Disagreement Under Review Constraints](preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf) · [Family 012](CONTENTS.md#family-012) · [Source and checks](preprints/Agent-disagreement-under-review-constraints-December-15-2026/)

Family 012 extends the [earlier note](notes/agent-disagreement.md) and [synthetic benchmark](experiments/agent-disagreement/) with a rank-dependent bound, an optimal allocation on a known decision tree and a proposed experiment on dissent. Its governance question has no assigned ProofAtlas rank here.

The [Lean notes](lean/December-15-2026/README.md) identify the lemmas checked formally. The Python programs check finite examples and identities. The full arguments await independent review. The drafts claim no solution to any unrestricted problem in the table.

## December 14, 2026

### Two papers on search

*Parity search* ([family 001](CONTENTS.md#family-001)). Can we replace random sampling with a deterministic search for a solution that beats the average? We give a construction using finite-field evaluation and a refinement that preserves rank. These address questions raised by [Datta, De and Sanyal, Section 7](https://doi.org/10.4230/LIPIcs.FSTTCS.2026.25).

- [Deterministic Search for MaxLin2 Above Average](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/paper.pdf) · [Source and checks](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/)
- [A four-bit example](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/spectrum.md) shows how a projection can preserve rank while losing the desired answer.

*Solutions of neighboring formulas* ([family 002](CONTENTS.md#family-002)). Given assignments for all single-clause deletions, a bound on their pairwise Hamming distance makes the full search tractable at diameter three. Diameter four permits an encoding of arbitrary SAT. For width-three clauses, we give separate bounds in terms of the radius about a supplied center.

- [When Partial SAT Solutions Agree](preprints/When-partial-SAT-solutions-agree-December-14-2026/paper.pdf) · [Source and checks](preprints/When-partial-SAT-solutions-agree-December-14-2026/)

The first parity edition clarifies the small-instance return in Theorem 5, so preprocessing avoids allocating a matrix whose size would depend on a large binary-encoded parameter.

Both editions include executable examples and [partial Lean formalizations](lean/README.md). The uniform speedup hypothesis in the second manuscript is open.

### Bounded storage for Ethereum wallets

*Research note* ([family 003](CONTENTS.md#family-003)). **If P = NP were proved tomorrow, what could a wallet still keep private?**

I came to this question from private payment scanning. I wanted a wallet to find its own payments without giving a server its viewing key. When I revisited my work on multilinear maps and encrypted computation with AI, I started wondering whether the same mathematical shortcuts that help us build cryptography could undermine the assumptions we rely on.

That led me to the bounded-storage model. Suppose an observer can run any algorithm after a payment. What did they need to save while it was happening? A phone asking for just a few pieces of a stream might tell a relay exactly which pieces to keep.

Take three random bits. A relay can save a one-bit summary before it learns which bit the wallet wants. Its best chance of recovering that bit is 75%. If the relay learns just one thing in advance, whether the wallet picked the first position, its chances rise to 83⅓%. The note then asks how to test this tradeoff with two phones, a temporary source of randomness and a synthetic payment memo. The wallet experiment remains open.

- [Bounded Storage for Ethereum Wallets](preprints/Bounded-storage-for-Ethereum-wallets-December-14-2026/paper.pdf) · [Read on GitHub](preprints/Bounded-storage-for-Ethereum-wallets-December-14-2026/) · [Run the example](preprints/Bounded-storage-for-Ethereum-wallets-December-14-2026/code/one_bit.py)

### Computational information geometry — three application-motivated preprints

The three manuscripts develop selective coefficient access, finite-ring tensor readout and exact access frontiers. This edition connects the mathematics to private wallet note discovery, structured cryptographic lookups and resource-constrained clients, includes the table of contents before each introduction, and credits additional prior work identified in a targeted AI-assisted novelty review.

- [Reading One Coefficient: Representation Width and Selective Access](preprints/Reading-one-coefficient-December-14-2026/paper.pdf) · [Family 004](CONTENTS.md#family-004) · [Source and checks](preprints/Reading-one-coefficient-December-14-2026/)
- [Selective Tensor Readout over Finite Rings and Cancellation across Different Layouts](preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/paper.pdf) · [Family 005](CONTENTS.md#family-005) · [Source and checks](preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/)
- [Exact Information-Access Geometry for Linear and Quadratic Boolean Observations](preprints/Exact-information-access-geometry-December-14-2026/paper.pdf) · [Family 006](CONTENTS.md#family-006) · [Source and checks](preprints/Exact-information-access-geometry-December-14-2026/)

The [review record](reviews/Computational-information-geometry-December-14-2026.md) distinguishes established antecedents from potential contributions. External peer review and publication-priority checks remain open. The examples do not prove cryptographic security or settle P versus NP. No new Lean formalization is claimed.

# History

[Manuscript map](CONTENTS.md) · [Overview](overview.pdf) · [Verification](lean/README.md)

Each date identifies an edition. A revision receives its own directory and links back to the earlier version. If a claim is withdrawn, the entry for the affected edition will identify the gap.

## December 14, 2026

**Two research drafts**

*Parity search* ([family 001](CONTENTS.md#family-001)). Can we replace random sampling with a deterministic search for a solution that beats the average? We give a construction using finite-field evaluation and a refinement that preserves rank. These address questions raised by [Datta, De and Sanyal, Section 7](https://doi.org/10.4230/LIPIcs.FSTTCS.2026.25).

- [Deterministic Search for MaxLin2 Above Average](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/paper.pdf) · [Source and checks](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/)
- [A four-bit example](preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/spectrum.md) shows how a projection can preserve rank while losing the desired answer.

*Solutions of neighboring formulas* ([family 002](CONTENTS.md#family-002)). Given assignments for all single-clause deletions, a bound on their pairwise Hamming distance makes the full search tractable at diameter three. Diameter four permits an encoding of arbitrary SAT. For width-three clauses, we give separate bounds in terms of the radius about a supplied center.

- [When Partial SAT Solutions Agree](preprints/When-partial-SAT-solutions-agree-December-14-2026/paper.pdf) · [Source and checks](preprints/When-partial-SAT-solutions-agree-December-14-2026/)

The first parity edition clarifies the small-instance return in Theorem 5, so preprocessing avoids allocating a matrix whose size would depend on a large binary-encoded parameter.

Both editions include executable examples and [partial Lean formalizations](lean/README.md). The uniform speedup hypothesis in the second manuscript is open.

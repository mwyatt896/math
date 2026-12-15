# Mathematics

[Open problems](#open-problems-and-related-work) · [Overview](https://github.com/mwyatt896/math/blob/main/overview.pdf) · [Manuscript map](https://github.com/mwyatt896/math/blob/main/CONTENTS.md) · [History](https://github.com/mwyatt896/math/blob/main/history.md) · [Lean proofs](https://github.com/mwyatt896/math/blob/main/lean/README.md) · [Agent disagreement](preprints/Agent-disagreement-under-review-constraints-December-15-2026/)

Some fun weekend vibe proving with AI in areas of mathematics I've become interested in over the past several years working across cryptography, distributed consensus, post-quantum and AI security, zero-knowledge proofs, wallet software, information theory, computational complexity, query intelligence, etc., etc., etc.

Some of this builds on questions I encountered while co-founding and building **ZKPuzzle**.

### The rabbit hole

**How close can proving an answer get to the speed of verifying an answer?**

**How close can discovering an answer get to the speed of proving an answer has been found?**

And how much of computational difficulty follows from how we represent, store, organize, access, and manipulate information?

If changing the representation of a problem can dramatically change the cost of solving it, can we efficiently discover that representation? Can we apply the same idea recursively?

<details>
<summary>Where these questions came from · ZKPuzzle, Aleo and earlier work</summary>

Over the course of building ZKPuzzle, we reached several milestones.

- **1M+ consumer accounts** in our ZKPuzzle wallet.
- **The most popular application on Aleo**, ZKPuzzle Arcade.
- **100+ business customers** through zkPuzzle for Business.
- **$250M in assets managed** on Aleo through zkPuzzle for Business.

Getting there required us to innovate across pretty much every layer of the stack.

**Some of that work**

- [FROST threshold signatures on Aleo](https://github.com/puzzlehq/aleo-frost) and [custody design](https://github.com/aleo-labs-protocol/ARCs/discussions/124)
- [`snark.verify` and recursive proof verification](https://github.com/aleo-labs-protocol/ARCs/discussions/102)
- [Validator activation](https://github.com/aleo-labs-protocol/ARCs/discussions/72), [staking and redelegation](https://github.com/aleo-labs-protocol/ARCs/discussions/127), and [network costs](https://github.com/aleo-labs-protocol/ARCs/discussions/92)
- [Puzzle Wallet SDK](https://github.com/puzzlehq/puzzle-sdk) and [developer documentation](https://docs.puzzle.online/)
- [Where’s Alex?](https://github.com/puzzlehq/wheres_alex), an experiment in multi-party computation
- [Recorded talk](https://www.youtube.com/watch?v=5PELenxPPO0) and [Game of Proofs](https://luma.com/zktalkistan)

That’s taken me into a few areas of mathematics.

- Computational complexity and proof complexity
- Information theory and bounded-storage cryptography
- Tensor geometry and algebraic complexity
- Aperiodic tilings, substitution systems, and automata
- Coding theory and combinatorial optimization
- Arithmetic circuits and polynomial identity testing
- Relationships between geometry, arithmetic, and computation

</details>

## Open problems and related work

**12 papers · 10 ranked problems · 2 unranked questions** · [Searchable index](OPEN_PROBLEMS.json)

Start with the problem you care about. Select a paper for the PDF or a result for its theorem or worked example. All 12 papers appear below, sorted by ProofAtlas rank and then by paper number. A dash marks a question without a rank in this edition.

Ranks come from the [December 13, 2026 edition][snapshot] of the [ProofAtlas Top 500][atlas]. The ranking measures the importance ProofAtlas assigns to each question. The final two rows cover Mansour’s conjecture and the limited-lookahead question posed in Paper 012.

These are independent, AI-assisted drafts awaiting review. The unrestricted problems remain open in this work. **DNF** means *disjunctive normal form*, an OR of ANDs. Each AND is a term, and its width counts the variables it tests.

| Rank | Open problem | Research paper | Relevance | Finding and why it matters | Relevant contributions |
| --- | --- | --- | --- | --- | --- |
| **#1** | [P versus NP][q1] | [002 · Partial SAT solutions][p2] | **Sharp threshold** | Given one solution per single-clause deletion, we can decide SAT in polynomial time if the supplied solutions differ pairwise in at most three bits. Allowing four makes the problem NP-complete. | [Three-bit algorithm][s1] and [four-bit hardness proof][sat4]. [Burjons et al.][burjons] study the case without an agreement bound. |
| **#1** | [P versus NP][q1] | [004 · Reading one coefficient][p4] | **Equivalence** | Matrix size, rank and column weights alone cannot predict lookup cost. Two families match on all three, yet one permits fast exact counting and the other makes even deciding whether a match exists NP-complete. | [Theorem 1.1][s3] compares the families. For the hard [fixed-weight XOR query][fixed], polynomial [build and query times][s2] are possible exactly if P = NP. |
| **#1** | [P versus NP][q1] | [006 · Information access][p6] | **Restricted case** | When logarithmically many parity tests can turn the paper’s 3-SAT encoding into linear systems, the algorithm finds them and solves the instance in polynomial time. It needs no advance list of tests. | [Theorems 4.1][s5] and [4.2][algs] cover discovery and search. See [Bei et al.][bei] on the underlying subspace problem. |
| **#6** | [Existence of one-way functions][q6] | [003 · Wallet storage][p3] | **Motivation only** | With one bit of storage, an early hint about which of three bits will be requested raises the best recovery rate from 3/4 to 5/6. Security estimates must account for when hints arrive. | [Optimal recovery][hint] with [unlimited computation][s8] in a [random access code][ambainis]. The calculation gives no one-wayness guarantee. |
| **#8** | [NP versus P/poly][q8] | [004 · Reading one coefficient][p4] | **Equivalence** | With unlimited preparation time, a small, fast index for fixed-weight XOR queries exists exactly if NP ⊆ P/poly. This separates the cost of using an index from the cost of building it. | [Section 4.2][s2] requires polynomial storage and query time for every target of a given size. See [Bruck and Naor][bruck] on preprocessing. |
| **#19** | [P versus BPP][q19] | [001 · MaxLin2 above average][p1] | **Related technique** | The algorithm finds an assignment that beats the average score on parity equations by at least k whenever one exists. It removes randomness from both preprocessing and search. | [Search][s6] takes $4^{k+o(k)}$ times a polynomial in input size. [Preprocessing][s13] leaves $O(k^2)$ variables. See [Datta, De and Sanyal, §7][dds]. |
| **#52** | [Polynomial identity testing][q52] | [005 · Tensor readout][p5] | **Restricted case** | The test detects when differently arranged tensor trees cancel. If they don’t, it finds a nonzero coefficient without expanding a table that could be exponentially large. | [Theorem 1.1][s4] gives a deterministic polynomial-time test for a fixed number of explicit trees modulo $2^h$, adapting [Gurjar et al.][gurjar]. |
| **#110** | [Log-rank conjecture][q110] | [006 · Information access][p6] | **Related model** | For quadratic Boolean functions, the paper calculates the fewest parity questions needed after storing some parity answers in advance. It pinpoints when extra storage saves a later query. | [Theorem 1.1(3)][price] gives the tradeoff. [Mande and Sanyal][mande] relate parity queries to communication on XOR inputs. [Section 8][s7] explains the limits. |
| **#183** | [Exact semidefinite feasibility][q183] | [010 · Exact conic feasibility][p10] | **Restricted case** | The algorithm distinguishes an exact solution from points that come arbitrarily close and checks whether a finite optimum is reached. Numerical tolerances can hide both distinctions. | [Feasibility][t10] and [attainment][v10] take polynomial time for rational inputs of $N$ bits, bounded matrix orders and $O(\log N)$ measured or designated coordinates carrying the nonlinear tests. See [Grigoriev and Pasechnik][gp]. |
| **#305** | [Fourier entropy–influence][q305] | [008 · Wide DNFs][p8] | **Restricted case** | For DNFs with sufficiently wide terms, the average number of input bits that can flip the answer limits how widely the Fourier mass spreads. This bounds how many coefficients suffice for an approximation. | [Theorem 1.1][t8] bounds Fourier entropy by a universal constant times total influence for minimum width $C\log d\cdot\log(2+\log d)$, where $d\ge 2$ bounds occurrences per variable. Compare [Shmalo][shmalo]. |
| **#305** | [Fourier entropy–influence][q305] | [011 · Polynomial lookup][p11] | **Related model** | In this lookup model, combining one more past hit cuts optimal expected log loss from quadratic to linear in the row count. Even a known pattern can be costly to encode under restrictive prediction rules. | For [this Fourier distribution][law11], [Corollary 5.4][jump11] compares $r$ and $r+1$ hits at fixed $r$ with clipped nonnegative updates and unit budget. See [Wan, Wright and Wu][www]. |
| **#386** | [Conjugacy for shifts of finite type][q386] | [007 · Shift equivalence][p7] | **Restricted case** | A finite arithmetic test decides whether two graphs in the studied families describe the same dynamics up to a reversible change of coding. It avoids a search through arbitrarily long chains of graph transformations. | [Theorem 1.1][t7] covers positive 2 × 2 integer matrices with positive determinant and rational eigenvalues, or negative determinant and constant row sums. [Corollary 9.2][c7] covers second eigenvalue −1. See [Brix and Bruce][bb]. |
| **#400** | [Tutte’s four-flow conjecture][q400] | [009 · Petersen minors][p9] | **Restricted case** | Tutte’s conjecture holds for bridgeless graphs admitting a flow modulo three with at most two zero edges. This narrows the search for counterexamples to graphs where every such flow has at least three zeros. | [Theorem 1.1][t9] forces a Petersen minor if a nowhere-zero four-flow fails in this class. Compare [Pintér][pinter] on a different excluded minor. |
| — | [Mansour’s conjecture for DNFs][qx] | [008 · Wide DNFs][p8] | **Equivalence for the weak form** | Capturing a fixed positive share of every DNF’s Fourier mass with polynomially many coefficients would imply weak Mansour. A single uniform guarantee would then cover every fixed error tolerance. | [Theorem 1.2][eq8] also shows equivalence to lowering the width threshold to $C\log d$. See [Mansour][man] and [Lecomte and Tan][lt]. |
| — | [How much lookahead do agents need to allocate reviews?][q12] | [012 · Agent disagreement][p12] | **Optimal policy on a known tree** | In a two-stage example with a 60% review cap, planning for later disagreement raises the guaranteed share of each path’s maximum probability from 50% to 60%. The full-tree optimum gives a benchmark for teams that can see only a few decisions ahead. | [Theorem 4.1][t12] computes the optimal policy on a known tree. [Example 4.2][ex12] compares it with a rule that optimizes one step at a time. [§8.1][q12] asks how close limited lookahead can get. |

## Examples and open questions

<a name="multi-agent-decisions"></a>
<details>
<summary>When should a team investigate a dissenting report?</summary>

Seven agents want to rerun a failed test. An eighth notices that the build identifiers disagree. With a 1% chance of optional review, how often should the team compare the builds?

In [Figure 1][fig12], averaging gives the build comparison one eighth of reviews. The guarantee in [Theorem 1.1](preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf#page=3) gives each check at least half of its requested probability in this example. Each extra comparison displaces a rerun. [Equation (9)][out12] shows that the switch helps precisely when more cases can be resolved by the comparison alone than by the rerun alone. The proposed live-agent test remains open.

[Paper 012][p12] · [Source and checks](preprints/Agent-disagreement-under-review-constraints-December-15-2026/) · [Lean proofs](lean/December-15-2026/Routing.lean) · [Original note](notes/agent-disagreement.md) · [Synthetic benchmark](experiments/agent-disagreement/)

</details>

<details>
<summary>Why does the same lookup connect P versus NP and NP versus P/poly?</summary>

**Can a small, fast index exist even if building it takes enormous effort?** Imagine preparing a service before any customers arrive. You know the database and the kind of question customers will ask. You do not know which particular question will come first.

For each size, [Paper 004][p4] fixes a binary matrix and a number *k*. A customer sends a target bit string *b*. The service must answer one question.

> Can I select exactly *k* distinct columns whose bitwise XOR is *b*?

A proposed selection is easy to verify. The service can XOR the selected columns and compare the result with *b*. The challenge is deciding whether **any** such selection exists.

**Why could a lookup be NP-complete?** The [construction in §4][encoding] encodes a three-dimensional matching instance entirely in the target. The matrix has a place for every possible triple. The target specifies which triples are allowed. A valid selection of columns corresponds to a matching that uses every item exactly once.

For example, suppose each of three groups has two members, labeled 0 and 1. A triple such as `011` chooses one member from each group. A perfect matching needs two triples that differ in all three positions.

| Allowed triples encoded in the target | Perfect matchings | Lookup |
| --- | --- | --- |
| `000`, `001`, `110`, `111` | Two pairs work, `000` with `111` and `001` with `110`. | Yes |
| `000`, `011`, `101`, `110` | No triple has its complement in the list. | No |

Both examples use the same 144-row matrix with 10,295 columns and the same requirement to select exactly 28 columns. The targets are 144-bit strings encoding the two lists. The [finite check][check] compares the matching counts with the corresponding exact covers for all 256 possible sets of allowed triples at this size. The complexity results concern the growing family.

**What can we do before a target arrives?** One index must serve every target of its size. If both build time and storage are unlimited, the service can tabulate every possible target. The table requires exponentially many entries. Now require polynomial storage and polynomial query time in both models, and vary only the time allowed to build the index.

| Question about the hard family | Equivalent statement | Why |
| --- | --- | --- |
| Can one algorithm build the index in polynomial time and then answer any query in polynomial time? | **#1 · P = NP** | Combining the two steps solves an NP-complete decision problem in polynomial time. Conversely, if P = NP, the query can be solved directly without a special index. |
| Does a polynomial-size index exist for each size if we allow unlimited time to build it? | **#8 · NP ⊆ P/poly** | The index acts as advice shared by every query of that size. It can be built into a circuit. Conversely, a polynomial-size circuit description can itself serve as the index. |

If the first answer is yes, the second must also be yes. If only the second is established, **can we efficiently discover the small representation we know exists?** A no to the second would rule out both.

The equivalences in [§4.2][s2] concern the yes/no test. Exact counting is a separate question. [Bruck and Naor][bruck] already studied the connection between preprocessing and circuit size. The draft’s contribution is the [matched pair of matrix families][s3] and the way it fixes the selection size before the target arrives. It leaves both ranked questions open.

</details>

<details>
<summary>Three ways to read the P versus NP connection</summary>

- **Can incremental speedups add up?** Paper 002 gives a specific [uniform speedup condition][s9] equivalent to P = NP. The paper leaves that condition open.
- **Can a fast reader find the right representation?** Paper 005 can read supplied trees. A [polynomial-time compiler][s10] that always produces small trees of this kind, with nonzero coefficients only at satisfying assignments and at least one whenever a solution exists, would itself yield a polynomial-time SAT algorithm.
- **When does a small search space exist?** Paper 001 gives [a family of simple clauses][s11] where its averaging method needs many parity constraints. Paper 006 gives [examples requiring linearly many tests][s12] to make a quadratic system linear. Both limits concern the method used.

</details>

<details>
<summary>Which MaxLin2 questions did Datta, De and Sanyal ask?</summary>

In [§7 of their paper][dds], Datta, De and Sanyal ask whether randomness can be removed from two algorithms and whether the number of variables can drop below a quadratic bound. Here *k* is the desired gain above half the total weight of the parity equations.

| Question | Proposed result in [Paper 001][p1] |
| --- | --- |
| Can deterministic search keep a single-exponential dependence on *k*? | [Theorem 3][s14] gives $16^k$. [Theorem 7][s6] improves this to $4^{k+o(k)}$. Both running times include a polynomial factor in input size. |
| Can deterministic preprocessing preserve the quadratic variable bound? | [Theorem 4][s13] reduces the instance to $O(k^2)$ variables. |
| Can the variable count be subquadratic? | [Theorem 5][random] gives at most $3k+2$ variables with one-sided error. [Theorem 8][varlin] gives $O(k)$ deterministically, allowing an exponential increase in the target parameter and number of equations. |

These bounds count variables. The number of bits in the reduced instance can still grow exponentially in *k*. The draft addresses this particular search problem. P versus BPP asks about every bounded-error randomized polynomial-time decision algorithm.

</details>

<details>
<summary>What would settle weak Mansour’s conjecture?</summary>

A disjunctive normal form (DNF) accepts an input when at least one of its terms matches. Suppose a DNF has $m$ terms, and no variable appears in more than $d$ of them. A term's width counts the distinct variables it tests.

[Theorem 1.1][t8] proves a Fourier entropy–influence bound for a minimum width of $C\log d\cdot\log(2+\log d)$. [Theorem 1.2][eq8] asks what would follow if we could remove the factor $\log(2+\log d)$ while keeping universal constants.

| Statement | Scope |
| --- | --- |
| The entropy–influence bound holds from width $C\log d$ onward. | DNFs of read at most $d$, for every $d\ge2$ |
| Fourier entropy is $O(\log(m+1))$. | All DNFs |
| For some fixed $\gamma>0$, polynomially many coefficients capture at least $\gamma$ of the squared Fourier mass. | All DNFs |
| For every $0<\eta<1$, at most $(m+1)^{O(1/\eta)}$ coefficients capture at least $1-\eta$ of the mass. | All DNFs, weak Mansour |

Theorem 1.2 establishes the equivalence of these four statements. Establishing any one of them remains open here. The stronger small-error conjecture asks for an exponent of order $\log(1/\eta)$ instead of $1/\eta$.

</details>

<details>
<summary>What does it cost to describe a hit you can already predict?</summary>

In [Example 4.2][ex11], a four-row table has one hit per row. The hits lie on a line over the four-element field. Two rows determine that line, so a decoder that sees those rows knows the other two positions exactly. How much does it cost to communicate the whole mask if each binary forecast can use only a limited combination of earlier hits?

| Description of the same example | Bits |
| --- | ---: |
| Use probability 1/4 at every data position | 16.98 |
| Allow single-hit updates, adaptive ordering and budget four | 14.98 |
| Combine pairs of hits at unit budget in a fixed order | 12.49 |
| Send the line and four independent address bits directly | 8.00 |

These values are for one mask. The asymptotic separation in the table above compares both interaction degrees at unit budget. The lower bounds apply to the stated probability rules. The model allows the scheduler to interpolate the line exactly.

</details>

## A note on the research

These are independent, AI-assisted research drafts. I've tried to include the underlying mathematical arguments, executable experiments, reproducible examples, and Lean formalizations wherever possible.

Some results may be interesting. Some may already be known under completely different terminology in fields I'm unfamiliar with. Some may be wrong.

That’s part of the fun.

## Reproducibility and corrections

The [manuscript map](https://github.com/mwyatt896/math/blob/main/CONTENTS.md) and [history](https://github.com/mwyatt896/math/blob/main/history.md) track dated editions. The [searchable index](OPEN_PROBLEMS.json) includes full titles, summaries, aliases, result locations, source links and the scope of each connection.

Run `python3 scripts/check.py` from the repository root for the original checks. For the [computational information geometry papers][cig], follow each paper’s experiment instructions. The December 15 papers include a `code/check.py` script in each directory. Run it with Python 3.10 or later and assertions enabled.

The Python programs check examples and finite cases. The [Lean catalogue](https://github.com/mwyatt896/math/blob/main/lean/README.md) and [December 15 proof notes](lean/December-15-2026/README.md) describe which lemmas have been formalized.

Corrections and pointers to prior work are welcome through [issues](https://github.com/mwyatt896/math/issues). Please include the manuscript date and the first claim or step in question.

[p1]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/paper.pdf
[p2]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/When-partial-SAT-solutions-agree-December-14-2026/paper.pdf
[p3]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Bounded-storage-for-Ethereum-wallets-December-14-2026/paper.pdf
[p4]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Reading-one-coefficient-December-14-2026/paper.pdf
[p5]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/paper.pdf
[p6]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Exact-information-access-geometry-December-14-2026/paper.pdf
[s1]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/When-partial-SAT-solutions-agree-December-14-2026/build/main.tex#L114
[s2]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Reading-one-coefficient-December-14-2026/build/main.tex#L197
[s3]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Reading-one-coefficient-December-14-2026/build/main.tex#L41
[s4]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/build/main.tex#L36
[s5]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Exact-information-access-geometry-December-14-2026/build/main.tex#L158
[s6]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/build/main.tex#L363
[s7]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Exact-information-access-geometry-December-14-2026/build/main.tex#L325
[s8]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Bounded-storage-for-Ethereum-wallets-December-14-2026/build/main.tex#L103
[s9]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/When-partial-SAT-solutions-agree-December-14-2026/build/main.tex#L440
[s10]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/build/main.tex#L312
[s11]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/build/main.tex#L525
[s12]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Exact-information-access-geometry-December-14-2026/build/main.tex#L187
[s13]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/build/main.tex#L252
[s14]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/build/main.tex#L199
[sat4]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/When-partial-SAT-solutions-agree-December-14-2026/build/main.tex#L165
[algs]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Exact-information-access-geometry-December-14-2026/build/main.tex#L175
[price]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Exact-information-access-geometry-December-14-2026/build/main.tex#L36
[hint]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Bounded-storage-for-Ethereum-wallets-December-14-2026/build/main.tex#L116
[varlin]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/build/main.tex#L440
[random]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/build/main.tex#L273
[fixed]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Reading-one-coefficient-December-14-2026/build/main.tex#L184
[encoding]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Reading-one-coefficient-December-14-2026/build/main.tex#L147
[check]: https://github.com/mwyatt896/math/blob/46db33e93413858458b9eabc470682b373ee860f/preprints/Reading-one-coefficient-December-14-2026/experiments/check_archives.py
[dds]: https://drops.dagstuhl.de/storage/00lipics/lipics-vol400-fsttcs2026/LIPIcs.FSTTCS.2026.25/LIPIcs.FSTTCS.2026.25.pdf#page=12
[burjons]: https://arxiv.org/pdf/1906.10078#page=5
[gurjar]: https://arxiv.org/pdf/1411.7341#page=11
[ambainis]: https://arxiv.org/pdf/0810.2937#page=8
[bruck]: https://www.wisdom.weizmann.ac.il/~naor/PAPERS/hardness_of_decoding_with_preproc.pdf#page=1
[bei]: https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ITCS.2020.8
[mande]: https://arxiv.org/abs/2008.00266
[p7]: preprints/Strong-shift-equivalence-December-15-2026/paper.pdf
[p8]: preprints/Fourier-entropy-of-wide-DNFs-December-15-2026/paper.pdf
[p9]: preprints/Four-flows-and-Petersen-minors-December-15-2026/paper.pdf
[p10]: preprints/Exact-conic-feasibility-December-15-2026/paper.pdf
[p11]: preprints/Forecasting-sparse-hits-December-15-2026/paper.pdf
[p12]: preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf
[t7]: preprints/Strong-shift-equivalence-December-15-2026/paper.pdf#page=2
[c7]: preprints/Strong-shift-equivalence-December-15-2026/paper.pdf#page=12
[t8]: preprints/Fourier-entropy-of-wide-DNFs-December-15-2026/paper.pdf#page=2
[eq8]: preprints/Fourier-entropy-of-wide-DNFs-December-15-2026/paper.pdf#page=2
[t9]: preprints/Four-flows-and-Petersen-minors-December-15-2026/paper.pdf#page=2
[t10]: preprints/Exact-conic-feasibility-December-15-2026/paper.pdf#page=3
[v10]: preprints/Exact-conic-feasibility-December-15-2026/paper.pdf#page=3
[law11]: preprints/Forecasting-sparse-hits-December-15-2026/paper.pdf#page=3
[jump11]: preprints/Forecasting-sparse-hits-December-15-2026/paper.pdf#page=8
[ex11]: preprints/Forecasting-sparse-hits-December-15-2026/paper.pdf#page=6
[fig12]: preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf#page=2
[t12]: preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf#page=7
[ex12]: preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf#page=7
[out12]: preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf#page=9
[q12]: preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf#page=11
[bb]: https://arxiv.org/abs/2611.30772
[man]: https://doi.org/10.1006/jcss.1995.1043
[lt]: https://arxiv.org/abs/2109.04525
[gp]: https://doi.org/10.1007/s00037-005-0189-7
[shmalo]: https://arxiv.org/abs/2610.16069
[www]: https://arxiv.org/abs/1312.3003
[pinter]: https://arxiv.org/abs/2607.22267
[q1]: https://www.proofatlas.ai/open-problems/#:~:text=P%20versus%20NP
[q6]: https://www.proofatlas.ai/open-problems/#:~:text=Existence%20of%20One%2DWay%20Functions
[q8]: https://www.proofatlas.ai/open-problems/#:~:text=NP%20versus%20P%2Fpoly
[q19]: https://www.proofatlas.ai/open-problems/#:~:text=P%20versus%20BPP%20%28Does%20BPP%20%3D%20P%3F%29
[q52]: https://www.proofatlas.ai/open-problems/#:~:text=Derandomization%20of%20Polynomial%20Identity%20Testing
[q110]: https://www.proofatlas.ai/open-problems/#:~:text=Log%2DRank%20Conjecture%20in%20Communication%20Complexity
[q183]: https://www.proofatlas.ai/open-problems/#:~:text=Polynomial%2DTime%20Decidability%20of%20Semidefinite%20Programming%20Feasibility
[q305]: https://www.proofatlas.ai/open-problems/#:~:text=Fourier%20Entropy%2DInfluence%20Conjecture
[q386]: https://www.proofatlas.ai/open-problems/#:~:text=Decidability%20of%20conjugacy%20for%20shifts%20of%20finite%20type
[q400]: https://www.proofatlas.ai/open-problems/#:~:text=Tutte%27s%204%2DFlow%20Conjecture%20for%20Petersen%2DMinor%2DFree%20Graphs
[qx]: https://arxiv.org/abs/2109.04525
[atlas]: https://www.proofatlas.ai/open-problems/
[snapshot]: https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json
[cig]: https://github.com/mwyatt896/math/blob/main/reviews/Computational-information-geometry-December-14-2026.md

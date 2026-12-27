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

**New preprint · December 26**

[033 · Inference in stochastic Boolean circuits][doc033] · [Source, citation and checks](preprints/Deterministic-inference-in-stochastic-Boolean-circuits-December-26-2026/)

**Preprints · December 18**

[020 · Fourier magnitudes][doc020] · [021 · Pairwise audits][doc021] · [022 · Two adaptive reads][doc022]

[023 · Cyclotomic independence][doc023] · [024 · Reciprocal rank][doc024] · [025 · Moore determinants][doc025] · [026 · Hypergeometric zeros][doc026] · [027 · Conductor 25][doc027]

[028 · Common primes][doc028] · [029 · Dwork conics][doc029] · [030 · Wilson contraction][doc030] · [031 · Two-variable towers][doc031] · [032 · Four nearby zeros][doc032]

## Open problems and related work

**33 papers · 4 supplements · 13 ranked problems · 17 unranked questions** · [Searchable index](OPEN_PROBLEMS.json)

Start with the problem you care about. Select a paper for the PDF or a result for its theorem or worked example. All 33 papers and four supplements appear below, sorted by ProofAtlas rank and then by paper number. A dash marks a question without a rank in this edition.

Ranks come from the [December 13, 2026 edition][snapshot] of the [ProofAtlas Top 500][atlas]. The ranking measures the importance ProofAtlas assigns to each question. The seventeen unranked questions include conjectures and questions raised in the manuscripts. A letter after a paper number links to a supplement in that family.

These are independent, AI-assisted drafts awaiting review. The ranked problems remain open in this work. Paper 013 proposes a proof of an unranked Hat tiling conjecture under the stated geometric hypotheses. **DNF** means *disjunctive normal form*, an OR of ANDs. Each AND is a term, and its width counts the variables it tests.

| Rank | Open problem | Research paper | Relevance | Finding and why it matters | Relevant contributions |
| --- | --- | --- | --- | --- | --- |
| **#1** | [P versus NP][q1] | [002 · Partial SAT solutions][p2] | **Sharp threshold** | Given one solution per single-clause deletion, we can decide SAT in polynomial time if the supplied solutions differ pairwise in at most three bits. Allowing four makes the problem NP-complete. | [Three-bit algorithm][s1] and [four-bit hardness proof][sat4]. [Burjons et al.][burjons] study the case without an agreement bound. |
| **#1** | [P versus NP][q1] | [004 · Reading one coefficient][p4] | **Equivalence** | Matrix size, rank and column weights alone cannot predict lookup cost. Two families match on all three, yet one permits fast exact counting and the other makes even deciding whether a match exists NP-complete. | [Theorem 1.1][s3] compares the families. For the hard [fixed-weight XOR query][fixed], polynomial [build and query times][s2] are possible exactly if P = NP. |
| **#1** | [P versus NP][q1] | [004A · Retrieving witnesses][doc004A] | **Restricted search** | A client can retrieve a match by its rank without listing earlier matches. Deciding insertions first and then retiring one vertex at a time adds at most two to the auxiliary width. | [Theorem 2.1][doc004Ar1] assumes an ordered decomposition. [Corollary 3.1][doc004Ar2] explains why unrestricted counting can still be hard. |
| **#1** | [P versus NP][q1] | [006 · Information access][p6] | **Restricted case** | When logarithmically many parity tests can turn the paper’s 3-SAT encoding into linear systems, the algorithm finds them and solves the instance in polynomial time. It needs no advance list of tests. | [Theorems 4.1][s5] and [4.2][algs] cover discovery and search. See [Bei et al.][bei] on the underlying subspace problem. |
| **#1** | [P versus NP][q1] | [017 · Marginal thresholds][doc017] | **Equivalence** | For covered cubic exact-one systems, a deterministic polynomial-time test for whether a variable occurs in under 1% or over 99% of solutions would be equivalent to P = NP. The test is efficient on one graph-derived subclass. | [Corollary 6.4][doc017r3] proves the gap even with a unique cover up to permutation. [Proposition 7.1][doc017r4] identifies what a random check can verify. |
| **#6** | [Existence of one-way functions][q6] | [003 · Wallet storage][p3] | **Motivation only** | With one bit of storage, an early hint about which of three bits will be requested raises the best recovery rate from 3/4 to 5/6. Security estimates must account for when hints arrive. | [Optimal recovery][hint] with [unlimited computation][s8] in a [random access code][ambainis]. The calculation gives no one-wayness guarantee. |
| **#6** | [Existence of one-way functions][q6] | [003A · Parity requests][doc003A] | **Motivation only** | A relay that knows the sum of two request masks can save one parity and recover the sum of the two outputs. Each request mask can still look uniform on its own. | [Theorem 3.1][doc003Ar1] groups repeated masks. [Corollary 4.1][doc003Ar2] bounds the effect of hints in a classical storage model. Neither establishes one-wayness. |
| **#8** | [NP versus P/poly][q8] | [004 · Reading one coefficient][p4] | **Equivalence** | With unlimited preparation time, a small, fast index for fixed-weight XOR queries exists exactly if NP ⊆ P/poly. This separates the cost of using an index from the cost of building it. | [Section 4.2][s2] requires polynomial storage and query time for every target of a given size. See [Bruck and Naor][bruck] on preprocessing. |
| **#19** | [P versus BPP][q19] | [001 · MaxLin2 above average][p1] | **Related technique** | The algorithm finds an assignment that beats the average score on parity equations by at least k whenever one exists. It removes randomness from both preprocessing and search. | [Search][s6] takes $4^{k+o(k)}$ times a polynomial in input size. [Preprocessing][s13] leaves $O(k^2)$ variables. See [Datta, De and Sanyal, §7][dds]. |
| **#19** | [P versus BPP][q19] | [033 · Stochastic circuits][doc033] | **Restricted derandomization** | For stochastic Boolean circuits with at most two inputs per gate, the 1/3 versus 2/3 decision is in PromiseP at activity caps through 3/5 and PromiseBPP-complete at every larger fixed cap. | [Endpoint proof][doc033r1] gives a strict decision margin. [Signal restoration][doc033r2] proves completeness. [Scope][doc033r5] explains what remains open. |
| **#52** | [Polynomial identity testing][q52] | [005 · Tensor readout][p5] | **Restricted case** | The test detects when differently arranged tensor trees cancel. If they don’t, it finds a nonzero coefficient without expanding a table that could be exponentially large. | [Theorem 1.1][s4] gives a deterministic polynomial-time test for a fixed number of explicit trees modulo $2^h$, adapting [Gurjar et al.][gurjar]. |
| **#52** | [Polynomial identity testing][q52] | [005A · Local tree layouts][doc005A] | **Restricted case** | A deterministic test finds a discrepancy even when the number of different whole trees grows. It suffices to bound the number of local layouts within each shared cluster. | [Theorem 3.1][doc005Ar1] tests sums on a common hierarchy modulo a power of two. [Theorem 2.1][doc005Ar0] handles exact division on one tree. |
| **#110** | [Log-rank conjecture][q110] | [006 · Information access][p6] | **Related model** | For quadratic Boolean functions, the paper calculates the fewest parity questions needed after storing some parity answers in advance. It pinpoints when extra storage saves a later query. | [Theorem 1.1(3)][price] gives the tradeoff. [Mande and Sanyal][mande] relate parity queries to communication on XOR inputs. [Section 8][s7] explains the limits. |
| **#183** | [Exact semidefinite feasibility][q183] | [010 · Exact conic feasibility][p10] | **Restricted case** | The algorithm distinguishes an exact solution from points that come arbitrarily close and checks whether a finite optimum is reached. Numerical tolerances can hide both distinctions. | [Feasibility][t10] and [attainment][v10] take polynomial time for rational inputs of $N$ bits, bounded matrix orders and $O(\log N)$ measured or designated coordinates carrying the nonlinear tests. See [Grigoriev and Pasechnik][gp]. |
| **#186** | [Constant-query locally decodable codes][q186] | [013 · Hat recovery][doc013] | **Related model** | One exterior layer determines every missing symbol in a finite hole on a registered Hat tiling. In the example, 48 observed sites determine 169 erased ones. | [Theorem 1.1][doc013r0] assumes a registered grid. [Theorem 6.1][doc013r3] gives local tests. The number of boundary reads grows with the hole. |
| **#186** | [Constant-query locally decodable codes][q186] | [015 · Cubic tree repair][doc015] | **Related model** | On the cubic tree, recovery from a two-layer boundary tolerates one faulty helper. For all finite windows the optimal rate lies between 7/10 and 11/15. | [Theorem 1.1][doc015r0] distinguishes arbitrary windows from balls. [Proposition 4.3][doc015r2] gives a separate rate-2/3 decoder. The model allows one faulty helper. |
| **#186** | [Constant-query locally decodable codes][q186] | [016 · Square erasures][doc016] | **Related model** | At maximum storage rate, a code can attain the minimum number of reads at every square erasure exactly when the side divides the ring width. For side two and width one, at most 4/9 of starts cost five reads. | [Theorem 1.1][doc016r0] bounds exact reads on a clean ring. [Theorem 3.2][doc016r1] proves the frequency bound. The model assumes a compatible torus. |
| **#305** | [Fourier entropy–influence][q305] | [008 · Wide DNFs][p8] | **Restricted case** | For DNFs with sufficiently wide terms, the average number of input bits that can flip the answer limits how widely the Fourier mass spreads. This bounds how many coefficients suffice for an approximation. | [Theorem 1.1][t8] bounds Fourier entropy by a universal constant times total influence for minimum width $C\log d\cdot\log(2+\log d)$, where $d\ge 2$ bounds occurrences per variable. Compare [Shmalo][shmalo]. |
| **#305** | [Fourier entropy–influence][q305] | [011 · Polynomial lookup][p11] | **Related model** | In this lookup model, combining one more past hit cuts optimal expected log loss from quadratic to linear in the row count. Even a known pattern can be costly to encode under restrictive prediction rules. | For [this Fourier distribution][law11], [Corollary 5.4][jump11] compares $r$ and $r+1$ hits at fixed $r$ with clipped nonnegative updates and unit budget. See [Wan, Wright and Wu][www]. |
| **#386** | [Conjugacy for shifts of finite type][q386] | [007 · Shift equivalence][p7] | **Restricted case** | A finite arithmetic test decides whether two graphs in the studied families describe the same dynamics up to a reversible change of coding. It avoids a search through arbitrarily long chains of graph transformations. | [Theorem 1.1][t7] covers positive 2 × 2 integer matrices with positive determinant and rational eigenvalues, or negative determinant and constant row sums. [Corollary 9.2][c7] covers second eigenvalue −1. See [Brix and Bruce][bb]. |
| **#400** | [Tutte’s four-flow conjecture][q400] | [009 · Petersen minors][p9] | **Restricted case** | Tutte’s conjecture holds for bridgeless graphs admitting a flow modulo three with at most two zero edges. This narrows the search for counterexamples to graphs where every such flow has at least three zeros. | [Theorem 1.1][t9] forces a Petersen minor if a nowhere-zero four-flow fails in this class. Compare [Pintér][pinter] on a different excluded minor. |
| **#404** | [Coven–Meyerowitz tiling conjecture][q404] | [018 · Four lifted residues][doc018] | **Related method** | Moving representatives without changing the residue histogram can alter how densely a pattern packs. Only four optimal covered fractions in this family fall below 4/9. | [Theorem 1.1][doc018r0] classifies the low values. [§7][doc018r3] compares schedules. Packing disjoint copies leaves the tiling conjecture open. |
| **#409** | [Lonely Runner conjecture][q409] | [018 · Four lifted residues][doc018] | **Uses a known case** | A known theorem on four speeds rules out whole families of sparse packings. The argument leaves arbitrary numbers of speeds open. | [§2][doc018r1] applies a four-speed bound. [Theorem 1.1][doc018r0] gives the resulting classification for the stated lift family. |
| — | [How much storage do memory banks require?][question006A] | [006A · Restricted reads][doc006A] | **Exact example** | With two reads, one saved bit suffices to recover every parity of a four-bit record. Requiring one read from each of two equal banks raises the minimum to two saved bits. | [Theorem 1][doc006Ar0] gives a prediction bound. [Proposition 3][doc006Ar2] proves the two-bank minimum even with adaptive reads. General bank sizes remain open. |
| — | [Mansour’s conjecture for DNFs][qx] | [008 · Wide DNFs][p8] | **Equivalence for the weak form** | Capturing a fixed positive share of every DNF’s Fourier mass with polynomially many coefficients would imply weak Mansour. A single uniform guarantee would then cover every fixed error tolerance. | [Theorem 1.2][eq8] also shows equivalence to lowering the width threshold to $C\log d$. See [Mansour][man] and [Lecomte and Tan][lt]. |
| — | [How much lookahead do agents need to allocate reviews?][q12] | [012 · Agent disagreement][p12] | **Optimal policy on a known tree** | In a two-stage example with a 60% review cap, planning for later disagreement raises the guaranteed share of each path’s maximum probability from 50% to 60%. The full-tree optimum gives a benchmark for teams that can see only a few decisions ahead. | [Theorem 4.1][t12] computes the optimal policy on a known tree. [Example 4.2][ex12] compares it with a rule that optimizes one step at a time. [§8.1][q12] asks how close limited lookahead can get. |
| — | [Can two Hat tilings differ only in a bounded region?][question013] | [013 · Hat recovery][doc013] | **Proposed proof** | Under the stated tiling-space hypotheses, two Hat tilings agreeing outside a bounded set coincide. This rules out a source of ambiguity when a patch is erased. | [Theorem 1.2][doc013r1] uses the full-space inputs in §3. [§9][doc013r4] explains the application to quantum codes and the remaining assumptions. |
| — | [What is the query cost with a fixed number of adaptive rounds?][question014] | [014 · Submodule queries][doc014] | **Exact endpoints** | To recover a hidden submodule in two coordinates modulo 256, ten adaptive queries suffice. Choosing every query in advance costs 384, even if only the size is wanted. | [Theorem 1.1][doc014r0] gives the worst-case optima over finite chain rings. [§8][doc014r3] asks about intermediate round limits. |
| — | [Which singular CAP phases admit a finite local description?][question019] | [019 · CAP tiling][doc019] | **Central phase** | At the central phase of the CAP tiling, twelve configurations admit just 24 ordered limits under golden-ratio scaling. Each configuration has two possible partners. | [Theorem 1.1][doc019r0] gives the central classification. [§8][doc019r3] specifies the digit convention and asks about other phases. |
| — | [How far apart can deterministic depths be at fixed Fourier magnitudes?][question020] | [020 · Fourier magnitudes][doc020] | **Explicit separation** | Two balanced functions on 21 bits have identical absolute Fourier coefficients at every labeled subset. Their exact query depths are five and six. Disjoint composition raises both depths to the same arbitrary power. | [Theorem 1][doc020r0] gives the family. [Composition][doc020r2] amplifies the depth ratio. |
| — | [How much can exact recovery cost vary at fixed pair laws?][question021] | [021 · Pairwise audits][doc021] | **Minimax comparison** | Two teams make one error per copy and agree on every conditional pair distribution. With 42 facts their optimal expected inspection costs differ by a factor of 451/63. The ratio grows linearly with document length. | [Theorem 1][doc021r0] gives the two prices. [Corollary 2][doc021r2] gives the error of a linked audit. |
| — | [What layouts become possible with one extra bit and two adaptive reads?][question022] | [022 · Two adaptive reads][doc022] | **Minimum storage** | With five or more binary objects, every minimum record supporting all pair comparisons in two adaptive reads stores differences to one reference, up to reordering and bit complements. Four objects admit a nonlinear exception. | [Theorem 1][doc022r0] classifies minimum layouts. [Theorem 2][doc022r2] prices conversion and reads. |
| — | [When are three or more ordinary cyclotomic series jointly algebraically independent?][question023] | [023 · Cyclotomic independence][doc023] | **Two curves** | At a common good ordinary prime at least five, the proposed criterion for algebraic independence of two cyclotomic p-adic L-functions on the trivial tame branch is that the curves be nonisogenous over the rationals. | [Theorem 1][doc023r0] gives the pair criterion. [Theorem 2][doc023r1] treats finite families of translates. |
| — | [How does reciprocal rank affect finite-precision evaluation of a permanent?][question024] | [024 · Reciprocal rank][doc024] | **Exact evaluation** | Entrywise inversion gives a rank parameter for a rational matrix with no zero entries. At rank at most two the permanent is computable in polynomial time. At rank at most three exact evaluation is #P-hard even for nonsingular positive integer matrices with exponentially small relative spread. | [Theorem 1][doc024r0] gives the threshold. [Exact decoding][doc024r3] recovers the matching count. |
| — | [Which extremal subspaces occur below the stated dimension range?][question025] | [025 · Moore determinants][doc025] | **Equality cases** | In a binary field of degree twice h, suppose the products of nonzero elements of all c-dimensional subspaces of a space lie in one linear hyperplane. For c at least three and h at least four times c minus one, the space has dimension at most h. Equality characterizes scaled copies of the subfield of degree h. | [Theorem 1][doc025r0] classifies equality. [Cut argument][doc025r2] restricts the possible dimensions. |
| — | [How do the two zero sets compare at primes congruent to five modulo six?][question026] | [026 · Hypergeometric zeros][doc026] | **Local degrees** | At primes congruent to one modulo six, two hypergeometric series have zeros at identical valuations in the open unit disk. Their local degrees differ by a factor of two, so their zero sets are disjoint. | [Theorem 1][doc026r0] gives the orbit degrees. [Block reduction][doc026r4] treats the exceptional prime. |
| — | [Does the second central derivative vanish for the elliptic curve 234446.a1?][question027] | [027 · Conductor 25][doc027] | **Cyclotomic tower** | For the rank-four elliptic curve 234446.a1, a character of conductor 25 and four rational points give a certificate for every finite layer of the cyclotomic tower at five. The proposed proof gives unchanged points and trivial five-primary Tate–Shafarevich groups. | [Theorem 1][doc027r0] gives the arithmetic consequences. [Sign bounds][doc027r4] explain the two remaining orders. |
| — | [Does the second central derivative vanish for the elliptic curve 234446.a1?][question028] | [028 · Common primes][doc028] | **Moment criterion** | A fourth moment on split primes grows like (27/16) log n for central order two and tends to 115/32 for order four. | [Theorem 1][doc028r0] separates the orders. [Curve application][doc028r2] identifies the missing estimate. |
| — | [Which cycles on the Dwork fourfold can have nonzero primitive diagonal-invariant projection?][question029] | [029 · Dwork conics][doc029] | **Descent obstruction** | Every plane conic satisfying the stated cyclic descent condition has an odd monomial symmetry. The resulting surface has zero primitive diagonal-invariant projection. | [Theorem 1][doc029r0] gives the symmetry. [Corollary 2][doc029r1] translates it into vanishing. |
| — | [When can local contraction certify a spectral gap uniformly in the spatial volume?][question030] | [030 · Wilson contraction][doc030] | **Transfer estimates** | A coordinate test preserves the weakest one-factor margin under products. A separate comparison gives a volume-uniform energy gap for SU(2) Wilson transfer at fixed spatial spacing. | [Fourteen factors][doc030r1] defeat the scalar criterion. [Wilson estimates][doc030r2] use a separate column comparison. |
| — | [Which two-variable Selmer modules admit an integral description at every finite layer?][question031] | [031 · Two-variable towers][doc031] | **Elementary divisors** | For a specified quadratic matrix presentation, an adapted basis gives all elementary divisors of the coinvariants for every open subgroup. | [Theorem 1][doc031r0] computes the integral groups. [Arithmetic hypotheses][doc031r1] specify when the formula applies to a curve. |
| — | [Does the second central derivative vanish for the elliptic curve 234446.a1?][question032] | [032 · Four nearby zeros][doc032] | **Zero enclosure** | For 234446.a1, the completed L-function has four zeros counted with multiplicity within radius 10⁻⁵⁰⁰ of the center. | [Disk certificate][doc032r1] counts zeros with multiplicity. [Central resolution][doc032r2] explains why proximity leaves the order open. |

## Examples and open questions

<details>
<summary>Why doesn’t checking a polynomial at a random point already solve the 1% versus 99% problem?</summary>

Pick a solution uniformly at random. In one example with 69 variables, the first marked bit is one with probability 128/129. The second is one with probability 1/258. Three supplied solutions already show that each bit can take either value. The question is how many completions each choice has.

[Corollary 6.4][doc017r3] connects this promise problem to P versus NP. [Proposition 7.1][doc017r4] encodes counts in a polynomial remainder. Random evaluation can expose an incorrect identity once the prover has fixed the degree-bounded polynomials. Constructing them efficiently on every instance is a separate problem. The [example and checks](preprints/Strict-marginal-thresholds-December-15-2026/code/vanishing.py) compute the counts using a small set of intermediate states.

</details>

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

Run `python3 scripts/check.py` from the repository root for the standard-library checks. For the [computational information geometry papers][cig], follow each paper’s experiment instructions. For the additional NumPy simulation see [Paper 016](preprints/Read-costs-at-capacity-for-square-erasures-December-15-2026/README.md). Each December 15 paper includes a Python test driver. Run it with Python 3.10 or later and assertions enabled.

For papers 028–032, each directory explains how to run the full calculations with `python3 code/check.py --full`. Papers 028, 030, 031 and 032 include dependency lists for these calculations.

For [paper 033](preprints/Deterministic-inference-in-stochastic-Boolean-circuits-December-26-2026/), run `python3 code/check.py` from its directory. Add `--full` to include the Z3 arithmetic checks.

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

[doc004A]: notes/Witnesses-in-binary-archives-December-15-2026/paper.pdf
[doc004Ar1]: notes/Witnesses-in-binary-archives-December-15-2026/paper.pdf#page=2
[doc004Ar2]: notes/Witnesses-in-binary-archives-December-15-2026/paper.pdf#page=3
[doc017]: preprints/Strict-marginal-thresholds-December-15-2026/paper.pdf
[doc017r3]: preprints/Strict-marginal-thresholds-December-15-2026/paper.pdf#page=12
[doc017r4]: preprints/Strict-marginal-thresholds-December-15-2026/paper.pdf#page=13
[doc003A]: notes/Early-disclosure-of-parity-requests-December-15-2026/paper.pdf
[doc003Ar1]: notes/Early-disclosure-of-parity-requests-December-15-2026/paper.pdf#page=3
[doc003Ar2]: notes/Early-disclosure-of-parity-requests-December-15-2026/paper.pdf#page=4
[doc005A]: notes/Exact-division-and-local-layouts-December-15-2026/paper.pdf
[doc005Ar0]: notes/Exact-division-and-local-layouts-December-15-2026/paper.pdf#page=2
[doc005Ar1]: notes/Exact-division-and-local-layouts-December-15-2026/paper.pdf#page=3
[q186]: https://www.proofatlas.ai/open-problems/#:~:text=Constant%2DQuery%20Locally%20Decodable%20Codes%20with%20Polynomial%20Blocklength
[doc013]: preprints/One-layer-recovery-for-registered-Hat-tilings-December-15-2026/paper.pdf
[doc013r0]: preprints/One-layer-recovery-for-registered-Hat-tilings-December-15-2026/paper.pdf#page=2
[doc013r3]: preprints/One-layer-recovery-for-registered-Hat-tilings-December-15-2026/paper.pdf#page=8
[doc015]: preprints/Robust-local-repair-on-the-cubic-tree-December-15-2026/paper.pdf
[doc015r0]: preprints/Robust-local-repair-on-the-cubic-tree-December-15-2026/paper.pdf#page=2
[doc015r2]: preprints/Robust-local-repair-on-the-cubic-tree-December-15-2026/paper.pdf#page=7
[doc016]: preprints/Read-costs-at-capacity-for-square-erasures-December-15-2026/paper.pdf
[doc016r0]: preprints/Read-costs-at-capacity-for-square-erasures-December-15-2026/paper.pdf#page=2
[doc016r1]: preprints/Read-costs-at-capacity-for-square-erasures-December-15-2026/paper.pdf#page=5
[q404]: https://www.proofatlas.ai/open-problems/#:~:text=Coven%E2%80%93Meyerowitz%20Tiling%20Conjecture%20for%20Finite%20Sets%20of%20Integers
[doc018]: preprints/Lower-packing-spectrum-of-four-lifted-residues-December-15-2026/paper.pdf
[doc018r0]: preprints/Lower-packing-spectrum-of-four-lifted-residues-December-15-2026/paper.pdf#page=2
[doc018r3]: preprints/Lower-packing-spectrum-of-four-lifted-residues-December-15-2026/paper.pdf#page=10
[q409]: https://www.proofatlas.ai/open-problems/#:~:text=Lonely%20Runner%20Conjecture
[doc018r1]: preprints/Lower-packing-spectrum-of-four-lifted-residues-December-15-2026/paper.pdf#page=3
[question006A]: notes/Prediction-with-restricted-reads-December-15-2026/paper.pdf#page=3
[doc006A]: notes/Prediction-with-restricted-reads-December-15-2026/paper.pdf
[doc006Ar0]: notes/Prediction-with-restricted-reads-December-15-2026/paper.pdf#page=1
[doc006Ar2]: notes/Prediction-with-restricted-reads-December-15-2026/paper.pdf#page=3
[question013]: https://arxiv.org/pdf/2607.15326v2#page=8
[doc013r1]: preprints/One-layer-recovery-for-registered-Hat-tilings-December-15-2026/paper.pdf#page=2
[doc013r4]: preprints/One-layer-recovery-for-registered-Hat-tilings-December-15-2026/paper.pdf#page=13
[question014]: preprints/Recovering-submodules-from-linear-image-sizes-December-15-2026/paper.pdf#page=11
[doc014]: preprints/Recovering-submodules-from-linear-image-sizes-December-15-2026/paper.pdf
[doc014r0]: preprints/Recovering-submodules-from-linear-image-sizes-December-15-2026/paper.pdf#page=2
[doc014r3]: preprints/Recovering-submodules-from-linear-image-sizes-December-15-2026/paper.pdf#page=11
[question019]: preprints/Central-fiber-and-golden-ratio-scaling-of-the-CAP-tiling-December-15-2026/paper.pdf#page=10
[doc019]: preprints/Central-fiber-and-golden-ratio-scaling-of-the-CAP-tiling-December-15-2026/paper.pdf
[doc019r0]: preprints/Central-fiber-and-golden-ratio-scaling-of-the-CAP-tiling-December-15-2026/paper.pdf#page=2
[doc019r3]: preprints/Central-fiber-and-golden-ratio-scaling-of-the-CAP-tiling-December-15-2026/paper.pdf#page=10
[doc020r0]: preprints/Fourier-magnitudes-and-decision-tree-depths-December-18-2026/paper.pdf#page=1
[doc020r2]: preprints/Fourier-magnitudes-and-decision-tree-depths-December-18-2026/paper.pdf#page=3
[question020]: preprints/Fourier-magnitudes-and-decision-tree-depths-December-18-2026/paper.pdf#page=3
[doc020]: preprints/Fourier-magnitudes-and-decision-tree-depths-December-18-2026/paper.pdf
[doc021r0]: preprints/When-every-pairwise-audit-agrees-December-18-2026/paper.pdf#page=1
[doc021r2]: preprints/When-every-pairwise-audit-agrees-December-18-2026/paper.pdf#page=3
[question021]: preprints/When-every-pairwise-audit-agrees-December-18-2026/paper.pdf#page=3
[doc021]: preprints/When-every-pairwise-audit-agrees-December-18-2026/paper.pdf
[doc022r0]: preprints/Two-adaptive-reads-force-a-reference-star-December-18-2026/paper.pdf#page=1
[doc022r2]: preprints/Two-adaptive-reads-force-a-reference-star-December-18-2026/paper.pdf#page=3
[question022]: preprints/Two-adaptive-reads-force-a-reference-star-December-18-2026/paper.pdf#page=4
[doc022]: preprints/Two-adaptive-reads-force-a-reference-star-December-18-2026/paper.pdf
[doc023r0]: preprints/Ordinary-cyclotomic-independence-December-18-2026/paper.pdf#page=1
[doc023r1]: preprints/Ordinary-cyclotomic-independence-December-18-2026/paper.pdf#page=1
[question023]: preprints/Ordinary-cyclotomic-independence-December-18-2026/paper.pdf#page=7
[doc023]: preprints/Ordinary-cyclotomic-independence-December-18-2026/paper.pdf
[doc024r0]: preprints/Permanents-of-bounded-reciprocal-rank-December-18-2026/paper.pdf#page=1
[doc024r3]: preprints/Permanents-of-bounded-reciprocal-rank-December-18-2026/paper.pdf#page=4
[question024]: preprints/Permanents-of-bounded-reciprocal-rank-December-18-2026/paper.pdf#page=4
[doc024]: preprints/Permanents-of-bounded-reciprocal-rank-December-18-2026/paper.pdf
[doc025r0]: preprints/Extremal-subspaces-for-traces-of-Moore-determinants-December-18-2026/paper.pdf#page=1
[doc025r2]: preprints/Extremal-subspaces-for-traces-of-Moore-determinants-December-18-2026/paper.pdf#page=3
[question025]: preprints/Extremal-subspaces-for-traces-of-Moore-determinants-December-18-2026/paper.pdf#page=4
[doc025]: preprints/Extremal-subspaces-for-traces-of-Moore-determinants-December-18-2026/paper.pdf
[doc026r0]: preprints/Ramification-of-two-hypergeometric-series-December-18-2026/paper.pdf#page=1
[doc026r4]: preprints/Ramification-of-two-hypergeometric-series-December-18-2026/paper.pdf#page=6
[question026]: preprints/Ramification-of-two-hypergeometric-series-December-18-2026/paper.pdf#page=7
[doc026]: preprints/Ramification-of-two-hypergeometric-series-December-18-2026/paper.pdf
[doc027r0]: preprints/Conductor-25-certificate-for-a-rank-four-curve-December-18-2026/paper.pdf#page=1
[doc027r4]: preprints/Conductor-25-certificate-for-a-rank-four-curve-December-18-2026/paper.pdf#page=8
[question027]: preprints/Conductor-25-certificate-for-a-rank-four-curve-December-18-2026/paper.pdf#page=9
[doc027]: preprints/Conductor-25-certificate-for-a-rank-four-curve-December-18-2026/paper.pdf
[doc028r0]: preprints/Coprimality-and-the-central-zero-December-18-2026/paper.pdf#page=2
[doc028r1]: preprints/Coprimality-and-the-central-zero-December-18-2026/paper.pdf#page=5
[doc028r2]: preprints/Coprimality-and-the-central-zero-December-18-2026/paper.pdf#page=6
[question028]: preprints/Coprimality-and-the-central-zero-December-18-2026/paper.pdf#page=6
[doc028]: preprints/Coprimality-and-the-central-zero-December-18-2026/paper.pdf
[doc029r0]: preprints/Conic-exclusion-on-an-exceptional-Dwork-fourfold-December-18-2026/paper.pdf#page=1
[doc029r1]: preprints/Conic-exclusion-on-an-exceptional-Dwork-fourfold-December-18-2026/paper.pdf#page=2
[doc029r2]: preprints/Conic-exclusion-on-an-exceptional-Dwork-fourfold-December-18-2026/paper.pdf#page=8
[question029]: preprints/Conic-exclusion-on-an-exceptional-Dwork-fourfold-December-18-2026/paper.pdf#page=1
[doc029]: preprints/Conic-exclusion-on-an-exceptional-Dwork-fourfold-December-18-2026/paper.pdf
[doc030r0]: preprints/Coordinate-resolved-contraction-in-Wilson-lattice-gauge-theory-December-18-2026/paper.pdf#page=1
[doc030r1]: preprints/Coordinate-resolved-contraction-in-Wilson-lattice-gauge-theory-December-18-2026/paper.pdf#page=7
[doc030r2]: preprints/Coordinate-resolved-contraction-in-Wilson-lattice-gauge-theory-December-18-2026/paper.pdf#page=11
[question030]: preprints/Coordinate-resolved-contraction-in-Wilson-lattice-gauge-theory-December-18-2026/paper.pdf#page=1
[doc030]: preprints/Coordinate-resolved-contraction-in-Wilson-lattice-gauge-theory-December-18-2026/paper.pdf
[doc031r0]: preprints/Elementary-divisors-in-two-variable-towers-December-18-2026/paper.pdf#page=1
[doc031r1]: preprints/Elementary-divisors-in-two-variable-towers-December-18-2026/paper.pdf#page=3
[doc031r2]: preprints/Elementary-divisors-in-two-variable-towers-December-18-2026/paper.pdf#page=4
[question031]: preprints/Elementary-divisors-in-two-variable-towers-December-18-2026/paper.pdf#page=1
[doc031]: preprints/Elementary-divisors-in-two-variable-towers-December-18-2026/paper.pdf
[doc032r0]: preprints/Four-zeros-near-the-center-December-18-2026/paper.pdf#page=1
[doc032r1]: preprints/Four-zeros-near-the-center-December-18-2026/paper.pdf#page=4
[doc032r2]: preprints/Four-zeros-near-the-center-December-18-2026/paper.pdf#page=5
[question032]: preprints/Four-zeros-near-the-center-December-18-2026/paper.pdf#page=5
[doc032]: preprints/Four-zeros-near-the-center-December-18-2026/paper.pdf
[doc033r0]: preprints/Deterministic-inference-in-stochastic-Boolean-circuits-December-26-2026/paper.pdf#page=1
[doc033r1]: preprints/Deterministic-inference-in-stochastic-Boolean-circuits-December-26-2026/paper.pdf#page=6
[doc033r2]: preprints/Deterministic-inference-in-stochastic-Boolean-circuits-December-26-2026/paper.pdf#page=7
[doc033r3]: preprints/Deterministic-inference-in-stochastic-Boolean-circuits-December-26-2026/paper.pdf#page=9
[doc033r4]: preprints/Deterministic-inference-in-stochastic-Boolean-circuits-December-26-2026/paper.pdf#page=11
[doc033r5]: preprints/Deterministic-inference-in-stochastic-Boolean-circuits-December-26-2026/paper.pdf#page=12
[doc033]: preprints/Deterministic-inference-in-stochastic-Boolean-circuits-December-26-2026/paper.pdf

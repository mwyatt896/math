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

### [003A · Early disclosure of parity requests in a bounded-storage wallet](notes/Early-disclosure-of-parity-requests-December-15-2026/paper.pdf)

*Bounded storage · 15 December 2026*

A relay that knows the sum of two request masks can save one parity and recover the sum of the two outputs. Each request mask can still look uniform on its own.

The source is uniform and independent of the masks and early hint. This classical model gives no assessment of a deployed wallet.

[Proposition 2.1](notes/Early-disclosure-of-parity-requests-December-15-2026/paper.pdf#page=2) · [Theorem 3.1](notes/Early-disclosure-of-parity-requests-December-15-2026/paper.pdf#page=3) · [Corollary 4.1](notes/Early-disclosure-of-parity-requests-December-15-2026/paper.pdf#page=4) · [§5](notes/Early-disclosure-of-parity-requests-December-15-2026/paper.pdf#page=5)

[Source, citation and checks](notes/Early-disclosure-of-parity-requests-December-15-2026/)

## Family 004

### [Reading One Coefficient: Representation Width and Selective Access](preprints/Reading-one-coefficient-December-14-2026/paper.pdf)

*Coding theory · Exact counting · Knowledge compilation · 14 December 2026*

Private wallet note discovery motivates a precise question: when can a compact archive be indexed for efficient selective queries? Matched matrix families separate polynomial-time exact coefficient access from NP-complete coefficient positivity despite matching structural statistics. A symmetric-core reader and exact trellis-width analysis isolate the limits of restricted representations.

Sections 2–3: symmetric coefficient queries and signed local edits. Sections 4–6: fixed-matrix hardness, exact trellis width and read-once tree lower bounds. Sections 7–8: alternative readers, limitations and open directions.

[Edition, source and citation](preprints/Reading-one-coefficient-December-14-2026/) · [Experiments](preprints/Reading-one-coefficient-December-14-2026/experiments/) · [Targeted review](reviews/Computational-information-geometry-December-14-2026.md)

### [004A · Witnesses in binary archives with signed edits](notes/Witnesses-in-binary-archives-December-15-2026/paper.pdf)

*Selective access · 15 December 2026*

A client can retrieve a match by its rank without listing earlier matches. Deciding insertions first and then retiring one vertex at a time adds at most two to the auxiliary width.

The algorithm needs a supplied signed decomposition and order, or the specific path promise in 004. Its cost is exponential in the supplied width.

[Proposition 1.1](notes/Witnesses-in-binary-archives-December-15-2026/paper.pdf#page=1) · [Theorem 2.1](notes/Witnesses-in-binary-archives-December-15-2026/paper.pdf#page=2) · [Corollary 3.1](notes/Witnesses-in-binary-archives-December-15-2026/paper.pdf#page=3)

[Source, citation and checks](notes/Witnesses-in-binary-archives-December-15-2026/)

## Family 005

### [Selective Tensor Readout over Finite Rings and Cancellation across Different Layouts](preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/paper.pdf)

*Algebraic complexity · Identity testing · Tensor representations · 14 December 2026*

Cryptographic lookup systems motivate the distinction between verification and discovery of an address. For supplied arithmetic representations over Z/(2^h), the manuscript studies first-layer readout, exact testing of a fixed number of differing tree layouts, and selective-support lower bounds. It does not construct a universal SAT compiler.

Sections 2–5: finite-ring interpolation, valuation layers, deterministic and randomized readout. Sections 6–8: support density, representative sets and weighted derivative observations. Sections 9–10: scope, reproducibility and open directions.

[Edition, source and citation](preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/) · [Experiments](preprints/Selective-tensor-readout-over-finite-rings-December-14-2026/experiments/) · [Targeted review](reviews/Computational-information-geometry-December-14-2026.md)

### [005A · Exact division and local layouts in tensor trees](notes/Exact-division-and-local-layouts-December-15-2026/paper.pdf)

*Tensor algorithms · 15 December 2026*

A deterministic test finds a discrepancy even when the number of different whole trees grows. It suffices to bound the number of local layouts within each shared cluster.

The input supplies explicit tensor programs and common clusters over integers modulo a power of two. Arbitrary arithmetic circuits remain outside the result.

[Theorem 2.1](notes/Exact-division-and-local-layouts-December-15-2026/paper.pdf#page=2) · [Theorem 3.1](notes/Exact-division-and-local-layouts-December-15-2026/paper.pdf#page=3) · [§4](notes/Exact-division-and-local-layouts-December-15-2026/paper.pdf#page=4)

[Source, citation and checks](notes/Exact-division-and-local-layouts-December-15-2026/)

## Family 006

### [Exact Information-Access Geometry for Linear and Quadratic Boolean Observations](preprints/Exact-information-access-geometry-December-14-2026/paper.pdf)

*Query complexity · Coding theory · Computational algebra · 14 December 2026*

Lightweight private clients motivate separating retained data, source acquisition and computation. The paper gives exact linear and quadratic access frontiers, isotropic coordinate discovery and an affine transport rank identity. The acquisition models do not by themselves imply a private retrieval protocol or efficient general SAT.

Sections 2–3: weighted coordinate access and quadratic parity-query frontiers. Sections 4–6: isotropic fibers, intrinsic charts and affine transport. Sections 7–8: scope, reproducibility and open directions.

[Edition, source and citation](preprints/Exact-information-access-geometry-December-14-2026/) · [Experiments](preprints/Exact-information-access-geometry-December-14-2026/experiments/) · [Targeted review](reviews/Computational-information-geometry-December-14-2026.md)

### [006A · Prediction with restricted reads](notes/Prediction-with-restricted-reads-December-15-2026/paper.pdf)

*Query complexity · 15 December 2026*

With two reads, one saved bit suffices to recover every parity of a four-bit record. Requiring one read from each of two equal banks raises the minimum to two saved bits.

The separation allows adaptive reads and nonlinear summaries. The optimum for general bank sizes remains open.

[Theorem 1](notes/Prediction-with-restricted-reads-December-15-2026/paper.pdf#page=1) · [Proposition 2](notes/Prediction-with-restricted-reads-December-15-2026/paper.pdf#page=2) · [Proposition 3](notes/Prediction-with-restricted-reads-December-15-2026/paper.pdf#page=3)

[Source, citation and checks](notes/Prediction-with-restricted-reads-December-15-2026/)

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

## Family 013

### [One-layer recovery for registered Hat tilings](preprints/One-layer-recovery-for-registered-Hat-tilings-December-15-2026/paper.pdf)

*Aperiodic tilings · 15 December 2026*

One exterior layer determines every missing symbol in a finite hole on a registered Hat tiling. In the example, 48 observed sites determine 169 erased ones.

The decoder uses a known grid. For arbitrary holes the search can be exponential. The Spectre statement assumes a classification of the full tiling space.

[Theorem 1.1](preprints/One-layer-recovery-for-registered-Hat-tilings-December-15-2026/paper.pdf#page=2) · [Theorem 1.2](preprints/One-layer-recovery-for-registered-Hat-tilings-December-15-2026/paper.pdf#page=2) · [Corollary 5.2](preprints/One-layer-recovery-for-registered-Hat-tilings-December-15-2026/paper.pdf#page=7) · [Theorem 6.1](preprints/One-layer-recovery-for-registered-Hat-tilings-December-15-2026/paper.pdf#page=8) · [§9](preprints/One-layer-recovery-for-registered-Hat-tilings-December-15-2026/paper.pdf#page=13)

[Source, citation and checks](preprints/One-layer-recovery-for-registered-Hat-tilings-December-15-2026/) · [Lean scope](lean/README.md#recovery-and-counting)

## Family 014

### [Recovering submodules from linear image sizes](preprints/Recovering-submodules-from-linear-image-sizes-December-15-2026/paper.pdf)

*Finite rings · 15 December 2026*

To recover a hidden submodule in two coordinates modulo 256, ten adaptive queries suffice. Choosing every query in advance costs 384, even if only the size is wanted.

The oracle reports the size of an entire linear image. Intermediate round budgets remain open.

[Theorem 1.1](preprints/Recovering-submodules-from-linear-image-sizes-December-15-2026/paper.pdf#page=2) · [Lemma 3.2](preprints/Recovering-submodules-from-linear-image-sizes-December-15-2026/paper.pdf#page=4) · [Theorem 6.1](preprints/Recovering-submodules-from-linear-image-sizes-December-15-2026/paper.pdf#page=7) · [§8](preprints/Recovering-submodules-from-linear-image-sizes-December-15-2026/paper.pdf#page=11)

[Source, citation and checks](preprints/Recovering-submodules-from-linear-image-sizes-December-15-2026/) · [Lean scope](lean/README.md#recovery-and-counting)

## Family 015

### [Robust local repair on the cubic tree](preprints/Robust-local-repair-on-the-cubic-tree-December-15-2026/paper.pdf)

*Codes on graphs · 15 December 2026*

On the cubic tree, recovery from a two-layer boundary tolerates one faulty helper. For all finite windows the optimal rate lies between 7/10 and 11/15.

The lower bound permits growing alphabets. The fast fixed decoder has rate 2/3. Restricting the scored windows changes the optimum.

[Theorem 1.1](preprints/Robust-local-repair-on-the-cubic-tree-December-15-2026/paper.pdf#page=2) · [Proposition 2.1](preprints/Robust-local-repair-on-the-cubic-tree-December-15-2026/paper.pdf#page=3) · [Proposition 4.3](preprints/Robust-local-repair-on-the-cubic-tree-December-15-2026/paper.pdf#page=7) · [Lemma 7.1](preprints/Robust-local-repair-on-the-cubic-tree-December-15-2026/paper.pdf#page=12)

[Source, citation and checks](preprints/Robust-local-repair-on-the-cubic-tree-December-15-2026/)

## Family 016

### [Read costs at capacity for square erasures](preprints/Read-costs-at-capacity-for-square-erasures-December-15-2026/paper.pdf)

*Array codes · 15 December 2026*

At maximum storage rate, a code can attain the minimum number of reads at every square erasure exactly when the side divides the ring width. For side two and width one, at most 4/9 of starts cost five reads.

The read bound assumes a compatible torus, a clean ring and deterministic exact recovery. The mean optimum in the nondivisible case remains open.

[Theorem 1.1](preprints/Read-costs-at-capacity-for-square-erasures-December-15-2026/paper.pdf#page=2) · [Theorem 3.2](preprints/Read-costs-at-capacity-for-square-erasures-December-15-2026/paper.pdf#page=5) · [Proposition 4.1](preprints/Read-costs-at-capacity-for-square-erasures-December-15-2026/paper.pdf#page=6) · [§7](preprints/Read-costs-at-capacity-for-square-erasures-December-15-2026/paper.pdf#page=9)

[Source, citation and checks](preprints/Read-costs-at-capacity-for-square-erasures-December-15-2026/)

## Family 017

### [Strict marginal thresholds in bipartite graphs and cubic exact-one systems](preprints/Strict-marginal-thresholds-December-15-2026/paper.pdf)

*Computational complexity · 15 December 2026*

Can a variable occur in fewer than 1% or more than 99% of solutions? Distinguishing the promised cases in deterministic polynomial time for all covered cubic exact-one systems is equivalent to P = NP.

The graph-derived subclass has an efficient test. The general equivalence assumes a supplied cover. A random evaluation checks a proposed identity and leaves discovery of the prover data open.

[Theorem 1.1](preprints/Strict-marginal-thresholds-December-15-2026/paper.pdf#page=1) · [Theorem 1.3](preprints/Strict-marginal-thresholds-December-15-2026/paper.pdf#page=3) · [Corollary 5.1](preprints/Strict-marginal-thresholds-December-15-2026/paper.pdf#page=9) · [Corollary 6.4](preprints/Strict-marginal-thresholds-December-15-2026/paper.pdf#page=12) · [Proposition 7.1](preprints/Strict-marginal-thresholds-December-15-2026/paper.pdf#page=13)

[Source, citation and checks](preprints/Strict-marginal-thresholds-December-15-2026/) · [Lean scope](lean/README.md#recovery-and-counting)

## Family 018

### [The lower packing spectrum of four lifted residues](preprints/Lower-packing-spectrum-of-four-lifted-residues-December-15-2026/paper.pdf)

*Discrete packing · 15 December 2026*

Moving representatives without changing the residue histogram can alter how densely a pattern packs. Only four optimal covered fractions in this family fall below 4/9.

The classification is for four specified lifts at prime scales. It uses a known result on four speeds. Tiling all integers and the general Lonely Runner conjecture are separate problems.

[Theorem 1.1](preprints/Lower-packing-spectrum-of-four-lifted-residues-December-15-2026/paper.pdf#page=2) · [§2](preprints/Lower-packing-spectrum-of-four-lifted-residues-December-15-2026/paper.pdf#page=3) · [Corollary 5.2](preprints/Lower-packing-spectrum-of-four-lifted-residues-December-15-2026/paper.pdf#page=8) · [§7](preprints/Lower-packing-spectrum-of-four-lifted-residues-December-15-2026/paper.pdf#page=10)

[Source, citation and checks](preprints/Lower-packing-spectrum-of-four-lifted-residues-December-15-2026/)

## Family 019

### [The central fiber and golden-ratio scaling of the CAP tiling](preprints/Central-fiber-and-golden-ratio-scaling-of-the-CAP-tiling-December-15-2026/paper.pdf)

*Aperiodic dynamics · 15 December 2026*

At the central phase of the CAP tiling, twelve configurations admit just 24 ordered limits under golden-ratio scaling. Each configuration has two possible partners.

The classification uses the stated rotation-generated digits and the model-set hypotheses of §2. Other singular phase orbits remain to be analyzed.

[Theorem 1.1](preprints/Central-fiber-and-golden-ratio-scaling-of-the-CAP-tiling-December-15-2026/paper.pdf#page=2) · [Corollary 1.2](preprints/Central-fiber-and-golden-ratio-scaling-of-the-CAP-tiling-December-15-2026/paper.pdf#page=2) · [§5](preprints/Central-fiber-and-golden-ratio-scaling-of-the-CAP-tiling-December-15-2026/paper.pdf#page=6) · [§8](preprints/Central-fiber-and-golden-ratio-scaling-of-the-CAP-tiling-December-15-2026/paper.pdf#page=10)

[Source, citation and checks](preprints/Central-fiber-and-golden-ratio-scaling-of-the-CAP-tiling-December-15-2026/)

## Family 020

### [Identical Fourier Magnitudes, Different Decision-Tree Depths](preprints/Fourier-magnitudes-and-decision-tree-depths-December-18-2026/paper.pdf)

*Boolean Fourier analysis · 18 December 2026*

Two balanced functions on 21 bits have identical absolute Fourier coefficients at every labeled subset. Their exact query depths are five and six. Disjoint composition raises both depths to the same arbitrary power.

The comparison fixes coordinate labels and uses exact deterministic queries. It leaves the largest possible ratio on a given number of inputs open.

[Theorem 1](preprints/Fourier-magnitudes-and-decision-tree-depths-December-18-2026/paper.pdf#page=1) · [Root test](preprints/Fourier-magnitudes-and-decision-tree-depths-December-18-2026/paper.pdf#page=2) · [Composition](preprints/Fourier-magnitudes-and-decision-tree-depths-December-18-2026/paper.pdf#page=3)

[Source, citation and checks](preprints/Fourier-magnitudes-and-decision-tree-depths-December-18-2026/)

## Family 021

### [When Every Pairwise Audit Agrees](preprints/When-every-pairwise-audit-agrees-December-18-2026/paper.pdf)

*Information theory · 18 December 2026*

Two teams make one error per copy and agree on every conditional pair distribution. With 42 facts their optimal expected inspection costs differ by a factor of 451/63. The ratio grows linearly with document length.

The theorem charges for single true-coordinate inspections under a one-error promise. The extremal calculation assumes uniformity within each equality pattern.

[Theorem 1](preprints/When-every-pairwise-audit-agrees-December-18-2026/paper.pdf#page=1) · [Optimal inspections](preprints/When-every-pairwise-audit-agrees-December-18-2026/paper.pdf#page=2) · [Corollary 2](preprints/When-every-pairwise-audit-agrees-December-18-2026/paper.pdf#page=3)

[Source, citation and checks](preprints/When-every-pairwise-audit-agrees-December-18-2026/)

## Family 022

### [Two Adaptive Reads Force a Reference Star](preprints/Two-adaptive-reads-force-a-reference-star-December-18-2026/paper.pdf)

*Data structures · 18 December 2026*

With five or more binary objects, every minimum record supporting all pair comparisons in two adaptive reads stores differences to one reference, up to reordering and bit complements. Four objects admit a nonlinear exception.

The result allows nonlinear encoders and requires exact answers without other input-dependent memory. The conversion price uses two-input gates and uncached reads.

[Theorem 1](preprints/Two-adaptive-reads-force-a-reference-star-December-18-2026/paper.pdf#page=1) · [Isometry](preprints/Two-adaptive-reads-force-a-reference-star-December-18-2026/paper.pdf#page=2) · [Theorem 2](preprints/Two-adaptive-reads-force-a-reference-star-December-18-2026/paper.pdf#page=3) · [Batch costs](preprints/Two-adaptive-reads-force-a-reference-star-December-18-2026/paper.pdf#page=4)

[Source, citation and checks](preprints/Two-adaptive-reads-force-a-reference-star-December-18-2026/)

## Family 023

### [Algebraic Independence of Ordinary Cyclotomic p-Adic L-Functions of Elliptic Curves](preprints/Ordinary-cyclotomic-independence-December-18-2026/paper.pdf)

*Iwasawa theory · 18 December 2026*

At a common good ordinary prime at least five, the proposed criterion for algebraic independence of two cyclotomic p-adic L-functions on the trivial tame branch is that the curves be nonisogenous over the rationals.

The pair criterion is over the rational function field in the Iwasawa variable with coefficients in the completed algebraic closure of the p-adics. For larger families the result concerns linear independence of translates. The scope of the preprint listed by Sun, Min and Cho remains to be compared.

[Theorem 1](preprints/Ordinary-cyclotomic-independence-December-18-2026/paper.pdf#page=1) · [Theorem 2](preprints/Ordinary-cyclotomic-independence-December-18-2026/paper.pdf#page=1) · [Shift separation](preprints/Ordinary-cyclotomic-independence-December-18-2026/paper.pdf#page=4) · [Algebraic quotients](preprints/Ordinary-cyclotomic-independence-December-18-2026/paper.pdf#page=5) · [Root exchange](preprints/Ordinary-cyclotomic-independence-December-18-2026/paper.pdf#page=6) · [Scope](preprints/Ordinary-cyclotomic-independence-December-18-2026/paper.pdf#page=7)

[Source, citation and checks](preprints/Ordinary-cyclotomic-independence-December-18-2026/)

## Family 024

### [A Sharp Complexity Threshold for Permanents of Bounded Reciprocal Rank](preprints/Permanents-of-bounded-reciprocal-rank-December-18-2026/paper.pdf)

*Exact counting · 18 December 2026*

Entrywise inversion gives a rank parameter for a rational matrix with no zero entries. At rank at most two the permanent is computable in polynomial time. At rank at most three exact evaluation is #P-hard even for nonsingular positive integer matrices with exponentially small relative spread.

The hardness result is #P-hardness under a polynomial-time single-query reduction with exact output. It leaves approximation and unconditional complexity class separations open.

[Theorem 1](preprints/Permanents-of-bounded-reciprocal-rank-December-18-2026/paper.pdf#page=1) · [Determinant identity](preprints/Permanents-of-bounded-reciprocal-rank-December-18-2026/paper.pdf#page=2) · [Incidence construction](preprints/Permanents-of-bounded-reciprocal-rank-December-18-2026/paper.pdf#page=3) · [Exact decoding](preprints/Permanents-of-bounded-reciprocal-rank-December-18-2026/paper.pdf#page=4)

[Source, citation and checks](preprints/Permanents-of-bounded-reciprocal-rank-December-18-2026/)

## Family 025

### [Extremal Subspaces for Traces of Moore Determinants](preprints/Extremal-subspaces-for-traces-of-Moore-determinants-December-18-2026/paper.pdf)

*Finite fields · 18 December 2026*

In a binary field of degree twice h, suppose the products of nonzero elements of all c-dimensional subspaces of a space lie in one linear hyperplane. For c at least three and h at least four times c minus one, the space has dimension at most h. Equality characterizes scaled copies of the subfield of degree h.

The hyperplane is common to all test subspaces of a given space. It may vary with that space. The lower range of h is outside the classification.

[Theorem 1](preprints/Extremal-subspaces-for-traces-of-Moore-determinants-December-18-2026/paper.pdf#page=1) · [Cyclic relation](preprints/Extremal-subspaces-for-traces-of-Moore-determinants-December-18-2026/paper.pdf#page=2) · [Cut argument](preprints/Extremal-subspaces-for-traces-of-Moore-determinants-December-18-2026/paper.pdf#page=3) · [Frobenius](preprints/Extremal-subspaces-for-traces-of-Moore-determinants-December-18-2026/paper.pdf#page=4)

[Source, citation and checks](preprints/Extremal-subspaces-for-traces-of-Moore-determinants-December-18-2026/)

## Family 026

### [Ramification and Disjoint Zeros of Two Hypergeometric Series](preprints/Ramification-of-two-hypergeometric-series-December-18-2026/paper.pdf)

*p-adic analysis · 18 December 2026*

At primes congruent to one modulo six, two hypergeometric series have zeros at identical valuations in the open unit disk. Their local degrees differ by a factor of two, so their zero sets are disjoint.

The result concerns the two series defined on page one. At seven the extra factor comes from the residue degree. At the larger primes covered here it comes from ramification.

[Theorem 1](preprints/Ramification-of-two-hypergeometric-series-December-18-2026/paper.pdf#page=1) · [Root counts](preprints/Ramification-of-two-hypergeometric-series-December-18-2026/paper.pdf#page=2) · [First correction](preprints/Ramification-of-two-hypergeometric-series-December-18-2026/paper.pdf#page=4) · [Finite certificate](preprints/Ramification-of-two-hypergeometric-series-December-18-2026/paper.pdf#page=5) · [Block reduction](preprints/Ramification-of-two-hypergeometric-series-December-18-2026/paper.pdf#page=6) · [Residue degree](preprints/Ramification-of-two-hypergeometric-series-December-18-2026/paper.pdf#page=7)

[Source, citation and checks](preprints/Ramification-of-two-hypergeometric-series-December-18-2026/)

## Family 027

### [A Conductor-25 Certificate for a Rank-Four Elliptic Curve](preprints/Conductor-25-certificate-for-a-rank-four-curve-December-18-2026/paper.pdf)

*Elliptic curves · 18 December 2026*

For the rank-four elliptic curve 234446.a1, a character of conductor 25 and four rational points give a certificate for every finite layer of the cyclotomic tower at five. The proposed proof gives unchanged points and trivial five-primary Tate–Shafarevich groups.

The conductor 25 belongs to the character. The curve has conductor 234446. The complex order of vanishing is constant through the tower and is either two or four. The certificate leaves that choice unresolved.

[Theorem 1](preprints/Conductor-25-certificate-for-a-rank-four-curve-December-18-2026/paper.pdf#page=1) · [One-sample criterion](preprints/Conductor-25-certificate-for-a-rank-four-curve-December-18-2026/paper.pdf#page=2) · [Twist certificate](preprints/Conductor-25-certificate-for-a-rank-four-curve-December-18-2026/paper.pdf#page=5) · [Tower argument](preprints/Conductor-25-certificate-for-a-rank-four-curve-December-18-2026/paper.pdf#page=6) · [Sign bounds](preprints/Conductor-25-certificate-for-a-rank-four-curve-December-18-2026/paper.pdf#page=8) · [References](preprints/Conductor-25-certificate-for-a-rank-four-curve-December-18-2026/paper.pdf#page=9)

[Source, citation and checks](preprints/Conductor-25-certificate-for-a-rank-four-curve-December-18-2026/)

## Family 028

### [Coprimality and the central zero](preprints/Coprimality-and-the-central-zero-December-18-2026/paper.pdf)

*Analytic number theory · 18 December 2026*

A fourth moment on split primes grows like (27/16) log n for central order two and tends to 115/32 for order four.

The application to 234446.a1 still requires an independent bound on that moment.

[Theorem 1](preprints/Coprimality-and-the-central-zero-December-18-2026/paper.pdf#page=2) · [Two logarithmic terms](preprints/Coprimality-and-the-central-zero-December-18-2026/paper.pdf#page=5) · [Curve application](preprints/Coprimality-and-the-central-zero-December-18-2026/paper.pdf#page=6)

[Source, citation and checks](preprints/Coprimality-and-the-central-zero-December-18-2026/)

## Family 029

### [Conic exclusion on an exceptional Dwork fourfold](preprints/Conic-exclusion-on-an-exceptional-Dwork-fourfold-December-18-2026/paper.pdf)

*Algebraic geometry · 18 December 2026*

Every plane conic satisfying the stated cyclic descent condition has an odd monomial symmetry. The resulting surface has zero primitive diagonal-invariant projection.

The argument leaves open higher degrees and other covers.

[Theorem 1](preprints/Conic-exclusion-on-an-exceptional-Dwork-fourfold-December-18-2026/paper.pdf#page=1) · [Corollary 2](preprints/Conic-exclusion-on-an-exceptional-Dwork-fourfold-December-18-2026/paper.pdf#page=2) · [Scope of descent](preprints/Conic-exclusion-on-an-exceptional-Dwork-fourfold-December-18-2026/paper.pdf#page=8)

[Source, citation and checks](preprints/Conic-exclusion-on-an-exceptional-Dwork-fourfold-December-18-2026/)

## Family 030

### [Coordinate-resolved contraction in Wilson lattice gauge theory](preprints/Coordinate-resolved-contraction-in-Wilson-lattice-gauge-theory-December-18-2026/paper.pdf)

*Lattice gauge theory · 18 December 2026*

A coordinate test preserves the weakest one-factor margin under products. A separate comparison gives a volume-uniform energy gap for SU(2) Wilson transfer at fixed spatial spacing.

The Wilson bound assumes the stated coupling range and small time steps. Spatial continuum control remains open.

[Theorem 1](preprints/Coordinate-resolved-contraction-in-Wilson-lattice-gauge-theory-December-18-2026/paper.pdf#page=1) · [Fourteen factors](preprints/Coordinate-resolved-contraction-in-Wilson-lattice-gauge-theory-December-18-2026/paper.pdf#page=7) · [Wilson estimates](preprints/Coordinate-resolved-contraction-in-Wilson-lattice-gauge-theory-December-18-2026/paper.pdf#page=11)

[Source, citation and checks](preprints/Coordinate-resolved-contraction-in-Wilson-lattice-gauge-theory-December-18-2026/)

## Family 031

### [Elementary divisors and rank stability in two-variable towers](preprints/Elementary-divisors-in-two-variable-towers-December-18-2026/paper.pdf)

*Iwasawa theory · 18 December 2026*

For a specified quadratic matrix presentation, an adapted basis gives all elementary divisors of the coinvariants for every open subgroup.

The rank and Tate–Shafarevich conclusions require the arithmetic presentation and exact control. The example does not establish those inputs.

[Theorem 1](preprints/Elementary-divisors-in-two-variable-towers-December-18-2026/paper.pdf#page=1) · [Arithmetic hypotheses](preprints/Elementary-divisors-in-two-variable-towers-December-18-2026/paper.pdf#page=3) · [Example](preprints/Elementary-divisors-in-two-variable-towers-December-18-2026/paper.pdf#page=4)

[Source, citation and checks](preprints/Elementary-divisors-in-two-variable-towers-December-18-2026/)

## Family 032

### [A certified cluster of four zeros near the center of an elliptic curve L-function](preprints/Four-zeros-near-the-center-December-18-2026/paper.pdf)

*Elliptic curves · 18 December 2026*

For 234446.a1, the completed L-function has four zeros counted with multiplicity within radius 10⁻⁵⁰⁰ of the center.

The enclosure allows both a double and a quadruple central zero.

[Theorem 1](preprints/Four-zeros-near-the-center-December-18-2026/paper.pdf#page=1) · [Disk certificate](preprints/Four-zeros-near-the-center-December-18-2026/paper.pdf#page=4) · [Central resolution](preprints/Four-zeros-near-the-center-December-18-2026/paper.pdf#page=5)

[Source, citation and checks](preprints/Four-zeros-near-the-center-December-18-2026/)

## Family 033

### [A computational threshold for deterministic inference in stochastic Boolean circuits](preprints/Deterministic-inference-in-stochastic-Boolean-circuits-December-26-2026/paper.pdf)

*Computational complexity · 26 December 2026*

For stochastic Boolean circuits with at most two inputs per gate, the 1/3 versus 2/3 decision is in PromiseP at activity caps through 3/5 and PromiseBPP-complete at every larger fixed cap.

Each gate has an explicit dyadic table and a fresh private draw. Outputs may be reused. The result leaves unrestricted derandomization open.

[Theorem 1](preprints/Deterministic-inference-in-stochastic-Boolean-circuits-December-26-2026/paper.pdf#page=1) · [Endpoint proof](preprints/Deterministic-inference-in-stochastic-Boolean-circuits-December-26-2026/paper.pdf#page=6) · [Signal restoration](preprints/Deterministic-inference-in-stochastic-Boolean-circuits-December-26-2026/paper.pdf#page=7) · [Scope](preprints/Deterministic-inference-in-stochastic-Boolean-circuits-December-26-2026/paper.pdf#page=12)

[Source, citation and checks](preprints/Deterministic-inference-in-stochastic-Boolean-circuits-December-26-2026/)

## Companion notes

### [How much probability survives a disagreement?](notes/agent-disagreement.md)

*Multi-agent decisions · Information theory · 15 December 2026*

How does the number of distinct actions affect the probability lost when a router combines several agents' proposals? The note gives a sharp bound from pairwise total variation, derives the exact factor under optional review limits and shows what changes over repeated decisions.

[Full paper](#family-012) · [Benchmark and instructions](experiments/agent-disagreement/) · [Matched review rates](experiments/agent-disagreement/split-review.csv) · [Repeated decisions](experiments/agent-disagreement/results.csv)

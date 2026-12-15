# CIG V0.19 — Selective compression, orientation, and future-query representatives

December 14, 2026

## Scope and result

This note attacks the V0.18 selective value-to-coefficient transformation. It proves a quantitative density-versus-width inequality for any weighted function supported on an affine binary code, including sums of constantly many arbitrary tree layouts with cancellation between them. It then gives an exact orientation-based compression of affine cosets and a constructive bounded-degree future-query representative theorem for supplied binary tree sums. None of these results supplies a universal polynomial-time selector for arbitrary SAT. No claim of P=NP, P!=NP, RP=NP, priority, or new Lean verification is made. The lower bounds concern explicitly specified representation classes and do not constitute lower bounds on general Boolean computation.

## 1. The direct candidate and why support selection matters

For a CNF verifier with clause indicators C_i(x) in {0,1}, a natural weighted function is

    g(x) = product_i (2-C_i(x)) = 2^(number of violated clauses).

This is described by a polynomial-size local tensor network (local clause factors and variable-copy constraints). The coefficient tensor is obtained by leaving the original Boolean variables open; replacing each output bit by its two formal tags gives the corresponding formal coefficient polynomial. This is a succinct network description, not an explicit polynomial-size arithmetic circuit for evaluating its contraction. Its first nonzero valuation layer modulo 2 is the entire satisfying-set indicator when SAT holds. V0.17 and V0.18 provide exact or randomized readout for certain supplied explicit tree programs; they do not give a uniform compiler of the above general network into such programs. Simply treating an internally summed tensor network as an efficiently evaluable arithmetic circuit hides the contraction cost.

We test whether a construction can preserve even a substantial subset of the witnesses in the V0.18 deterministic output class. The result below is unconditional and does not depend on recent claimed arithmetic circuit lower bounds.

## 2. Exact support-density versus cut-width comparison

Let H be a binary matrix with n columns, b a consistent syndrome, and C={x in F2^n:H x=b}. Let g be a function on the binary cube, valued in a field or in R=Z/(2^h), with support contained in C. For any partition A|B, put

    w_H(A)=rank_2(H_A)+rank_2(H_B)-rank_2(H).

For ring-valued matrices use inner rank: the least r admitting M=UV where the shared dimension is r. This equals ordinary rank over a field. It equals the number of nonzero Smith invariant factors over R: a diagonal matrix with r nonzero entries factors with width r, and its image needs r generators since its image modulo twice itself has F2 dimension r. An image factoring through R^d is a submodule of a d-generated module, and over a principal ideal ring every such submodule needs at most d generators (take the preimage in R^d and apply Smith form). This also proves that a diagonal submatrix with r nonzero entries forces inner rank at least r, even when its determinant is zero because of zero divisors. All ranks of H itself remain binary ranks, independent of the coefficient ring for g.

**Theorem 1.** If r_A is the inner rank of the flattening of g across A|B, then

    |supp g| / |C| <= r_A * 2^(-w_H(A)).

Proof. Partition rows by u=H_A x_A and columns by v=H_B x_B. A permitted block has v=b+u; each such block has at most

    2^(|A|-rank H_A) * 2^(|B|-rank H_B)

entries. Distinct occupied blocks have disjoint row and column sets, so taking one nonzero entry from each forms a diagonal submatrix with nonzero diagonal. Thus at most r_A blocks are occupied. Divide by |C|=2^(n-rank H). QED.

For the full indicator 1_C, every viable syndrome block is all ones and has inner rank one. The number of viable syndromes is exactly 2^w_H(A), hence r_A(1_C)=2^w_H(A). This recovers a familiar linear-code state-space dimension formula. The extension to arbitrary subsets is the useful part of the comparison here.

## 3. A family hard for all tree layouts, including selective support

For sufficiently large even n=2m, choose a binary matrix H of size m by n with full row rank, satisfying these two properties:

(I) For every A with n/3<=|A|<=2n/3, w_H(A)>= n/6-O(1).

(II) For at least 7/8 of all A of size m, both H_A and H_{A^c} have rank at least m-4.

Such matrices exist by the elementary random-matrix argument below. No explicit deterministic construction of this particular family is needed for these representation lower bounds. The code itself has a succinct ordinary description of O(n^2) bits and Gaussian elimination solves it in polynomial time.

**Existence proof.** A uniform a-by-s binary matrix has rank at most r with probability at most 4*2^(-(a-r)(s-r)), for 0<=r<=min(a,s). Indeed its image lies in some r-dimensional subspace of F2^a. The number of those subspaces is at most 4*2^(r(a-r)) by the Gaussian binomial product (the reciprocal product of 1-2^-i is below 4). For each subspace the probability that all s columns lie in it is 2^(-(a-r)s). Set t0=ceil(n/12). A union bound over all column subsets shows, with probability tending to one, that all ranks on balanced-range subsets are at least min(m,|A|)-t0. Apply the same bound to their complements, and use rank H<=m, to get w_H(A)>=n/3-2t0>=n/6-2. For any fixed half-set, the probability that at least one of its two m-by-m submatrices has rank less than m-4 is at most 8*2^-16 (a conservative bound using deficiency at least four). The expected bad fraction is at most this number, so Markov's inequality gives probability at most 64*2^-16 that more than 1/8 of half-sets are bad. Full row rank holds with probability at least 1-2^-m by a union bound over nonzero linear combinations of rows. The three properties therefore hold simultaneously for some H. QED.

Any rooted binary tree with n named variable leaves has an edge partition A|A^c with n/3<=|A|<=2n/3. Descend from the root into a child of size >2n/3 while possible. At the last node one child must have size at least n/3 and neither child exceeds 2n/3. The flattening across that edge of a tree tensor program factors through the edge index; its inner rank is bounded by the index dimension. By Theorem 1 and (I), if a single tree has maximum internal edge width d and is support-safe, then

    |supp g|/|C| <= d * 2^(-n/6+2).

The same bound with sum_j d_j applies to the sum of any number of individually support-safe trees, since its support is contained in their support union. This last argument alone would not apply to signed crossing decompositions with false positives that cancel. We address cancellation separately.

## 4. Different layouts and signed cancellation

**Theorem 2.** Choose H as in (II), with rank m and C as above. Suppose g=sum_{j=1}^c g_j is support-safe, but individual g_j need NOT be support-safe. Each g_j is a supplied binary tree program, of maximum edge width d_j, with arbitrary variable layout. If n is large enough that t=floor(sqrt(n)/(64c))>=1, then

    |supp g| / |C| <= 2^(8-t) * sum_j d_j.

In particular, for fixed c, polynomial widths imply a retained fraction at most poly(n)*2^(-Omega(sqrt(n))). A full or even inverse-polynomial-density representation would require superpolynomial width. The result applies over any field and over R=Z/(2^h), for all h. It permits cancellation across all the different layouts.

Proof. For each program choose one balanced-range edge partition S_j|S_j^c, where s_j=|S_j|. Cutting the edge writes it as a sum of at most d_j products of one function on S_j and one on the complement. Now choose a uniform random half-set A, |A|=m, and write X_j=|S_j intersect A|. Put Delta_j=2X_j-s_j.

Flattening a product across A|A^c gives, up to row and column permutations, a Kronecker product of two matrices. Its inner rank is at most the product of the smaller matrix dimensions. For a split S of size s, this product is exactly

    2^(min(X,s-X)+min(m-X,m-s+X))=2^(m-|2X-s|).

Therefore, on any half-set A,

    r_A(g) <= sum_j d_j * 2^(m-|Delta_j|).

No assumption about the support of an individual term was used. The sum bound follows by concatenating matrix factorizations, so it also works over the ring.

The hypergeometric point probabilities of X_j are bounded by 6/sqrt(n). In fact

    Pr[X_j=x] = binom(s_j,x)binom(n-s_j,m-x)/binom(n,m),

and the usual central binomial bounds bound the numerator by 2^n * 2/sqrt((s_j+1)(n-s_j+1)) and the denominator below by 2^n/sqrt(2n). Since s_j is in [n/3,2n/3], the claimed constant follows. Thus Pr[|Delta_j|<t] <= 6(t+1)/sqrt(n). The union bound over j is at most 12ct/sqrt(n)<=12/64<1/4, using t>=1. Also at most 1/8 of the half-sets fail (II). There is consequently one half-set that satisfies (II) and has |Delta_j|>=t for every j. On this cut w_H(A)>=m-8, while r_A(g)<=sum_j d_j * 2^(m-t). Apply Theorem 1. QED.

This is a restricted-model bound. In particular it does not handle an arbitrary number of signed layouts when the inequality's t is too small; it does not rule out arbitrary arithmetic circuits, general tensor networks, or a polynomial-size singleton selector. It is not a proof of VP!=VNP or P!=NP. V0.18's deterministic readout is polynomial for a fixed number of supplied layouts, and its randomized readout allows a polynomial number of explicitly supplied layouts. Theorem 2 addresses the former class, not all possible readout classes. The method uses the usual random-partition flattening-rank reasoning familiar from multilinear complexity; no claim of priority is made.

## 5. Exact symmetry versus orientation

Let C=x0+ker H. The group ker H acts transitively on C by translation. A support-safe selector that is nonzero and whose support is invariant under this action must preserve all of C. Theorem 2 rules out a universally small fixed-layout selector with this semantic invariance property; property (I) gives the sharper single-layout bound. This also covers equivariance that multiplies nonzero output weights by invertible scalars, since it leaves the support invariant. It does NOT forbid covariance between different syntactic representations that transport an extra chosen orientation along with the verifier, nor forbid learning approximate representations.

One can quantify the orientation labels for a covariant family. Suppose an s-bit label indexes support-safe selectors, each a sum of at most c trees with total width at most D. Suppose translating any label's nonempty support by any code translation gives another labeled support. The union of the supports is all of C, since the translation group is transitive. Thus, under the hypotheses of Theorem 2,

    2^s D 2^(8-t) >= 1,
    s >= t-8-log2 D.

For a single layout under (I) replace t-8 by n/6-2. This lower bounds the number of possible orientation labels (and their binary length), not the computational cost of choosing a valid label. Even n bits of orientation is perfectly compatible with the galactic-polynomial budget.

### Constructive bypass

For affine cosets, choose one fixed column basis of H, set nonpivot coordinates to zero, and solve Hx0=b. If b is inconsistent, correctly return zero. Otherwise output the coefficient monomial z^x0, or the rank-one tree whose leaf at i is the delta indicator of x0_i. This is a uniform polynomial-time value-to-coefficient selector, without constructing the full-support tree. If constraints are invariant under a supplied translation subspace U, select any linear complement W to U and restrict the verifier to W. Every orbit contains exactly one representative in W, so this preserves existence and yields a valid original witness. With an explicitly supplied affine or linear map, circuit substitution and reconstruction are polynomial; this statement does not claim an encoded-size decrease for arbitrary CNF syntaxes.

The exact semantic period test is coNP-complete even on satisfiable bounded-width formulas. Given a 3-CNF Phi(x), form the 4-CNF

    F(x,z,b)=(not z or b) and AND_C(not z or C(x)).

It is always satisfiable at z=0. The translation that flips b is a period of F iff Phi is unsatisfiable. If Phi has a solution x, at z=1 the flip changes its truth value; otherwise all accepting points have z=0 and the flip changes nothing. Nonperiodicity has a short counterexample (an assignment where F changes), giving coNP membership. So a universal polynomial-time compiler for the exact full semantic translation subgroup of these inputs would itself prove P=NP. This does not prohibit using some readily certified symmetries without finding the entire group.

## 6. Constructive future-query compression (no assumption of known solutions)

The orientation idea above works when the subgroup is known. What if a selector is constructed before the next constraints are imposed? To avoid discarding a necessary witness, one must preserve the existence response to the relevant future queries, not simply one point. Here is an exact constructive theorem combining V0.18 and our V0.9 response bases.

Let g:F2^n->F2 be a supplied sum of a fixed number c of explicit tree tensor programs. Let S=supp g. For a fixed d, write v_d(x) for the evaluation vector of all squarefree monomials of degree at most d. The vector dimension is L=sum_{j<=d} binom(n,j). Then we can construct a set R subset S of at most L actual points such that, for EVERY Boolean polynomial p of degree at most d,

    exists x in S: p(x)=1   iff   exists x in R: p(x)=1.

The charged bit time is polynomial in the original program descriptions and L for fixed c. In particular this is polynomial in n for fixed c,d. The points R form a selective representation, and the resulting polynomial can be stored as a sum of |R| monomials or a same-layout direct sum of singleton trees. No enumeration of S is required.

Proof. Maintain a span V of evaluation vectors from points already found, starting at zero. Construct a basis of V^perp by Gaussian elimination. Each basis coefficient vector p describes a degree-at-most-d Boolean polynomial. Test g(x)p(x) for nonzeroness using V0.18's exact algorithm. To supply the tree programs for this test, for each monomial appearing in p multiply a copy of each tree by that monomial, by setting the relevant zero-bit leaf vectors to zero. Sum those at most L copies in the original tree layout by direct sum. This gives c trees of width at most L times their previous widths, not cL separate layouts. Cancellation remains exact in F2. If any query returns a word x, it lies in S and its evaluation vector is not in V, so adjoin it. If all queries return zero, every v_d(x) for x in S is orthogonal to V^perp, hence lies in V. Stop. There are at most L successful expansions and at most L(L+1)/2 oracle calls (including an unsuccessful final round, since the remaining codimension decreases by one at every expansion). Thus cost remains polynomial for fixed c,d. The final selected vectors span all evaluations on S. If p is zero on them it is zero on all of S, proving the equivalence. QED.

For up to t additional width-w clauses, the product of their satisfaction indicators has Boolean degree at most wt. Thus a fixed t,w allows a polynomial-size representative set that preserves compatibility with any such future conjunction. This supplies a rigorous limited version of progressive selective compression. It is not valid to infer an arbitrary sequence of m constraints from the degree bound of each single clause. The product may have degree n even if every factor has degree one. For example, the degree-one samples {0,e_1,...,e_n} on the full cube span all degree-one evaluations, but a two-pin conjunction x_1=x_2=1 loses all those samples. More generally, on any S, a sample subset preserving existence for all possible conjunctions of n unit pins must equal S, since those conjunctions isolate each individual point. A polynomial-size basis for each independent future query does not guarantee a polynomial-size basis that preserves all future conjunctions. If all future constraints are known and a small span containing their collective predicate is efficiently constructible, the theorem applies to that span by the same method when its products with the supplied trees can be compiled in the readout class. This is a conditional application, not a universally efficient method to obtain that span.

## 7. Actual proof attempt and remaining gap

We attempted the specific chain: succinct Boolean verifier -> selective arithmetic compression -> V0.18 exact readout -> deterministic polynomial-time SAT. The preceding results explain why the original weighted penalty network cannot simply be compiled by an exact, symmetry-preserving, dense-support fixed-layout transformation. They also supply two valid ways to achieve selective compression under explicit structural hypotheses: orbit anchoring, and preservation of a charged family of future responses. Neither method proves that an arbitrary SAT instance can be transformed into a chart where one of those hypotheses holds. Detecting all useful semantic periods is already coNP-complete, and preserving an arbitrary unknown future conjunction can require all support points. The obstruction is not a proof that an arbitrary input-adaptive algorithm cannot find one witness. In particular if P=NP a deterministic compiler can directly solve SAT and output a singleton (or zero); conversely the universal selective compiler into the V0.18 deterministic readout class implies P=NP. This equivalence is a boundary, not a solved lemma.

We have not obtained a contradiction from P!=NP. No use was made of unverified private claims. Clay continues to list P versus NP as unsolved. The proposed positive direction must provide a uniform construction, not just a small representation existing for each input.

## 8. Reproduction and tests

Run `python selective_orientation.py` and `python future_queries.py` from this folder. Python 3.10+ standard library, with a bundled copy of the V0.18 deterministic readout. JSON results record the actual tests. The first script checks 486 support-density inequalities and 486 full-support rank identities over Z/(2^h) for h=1,3,7; 100 cross-partition sum-rank inequalities; 80 signed singleton constructions (each branch may have off-support entries); and 140 guarded period comparisons. It enumerates all 51,766 balanced-range cuts of one 16-coordinate control; 12,862 of 12,870 half-cuts have both submatrix deficits at most two. The minimum shared width across the larger balanced range was two, not an asymptotic lower bound. Larger random affine controls use n=64,128,256,512, rank n/2 and random consistent right-hand sides. Each selects and verifies a width-one witness using Gaussian elimination without enumerating the space. The 512-coordinate control has 2^256 witnesses, and on 128 sampled half-cuts its observed shared widths range from 252 to 256. These sampled cuts do not certify the all-cut property of the theoretical random-matrix family; that property's existence is proved independently. The second script checks 32 small supplied binary tree sums including cross-layout cancellation, using 125 exact nonzero calls and 720 future-predicate comparisons. Its full-cube degree-one control retains the nine labels 0 and the eight coordinate units, and demonstrates loss under the missing point's pin constraints. The finite tests do not prove any asymptotic statement or general SAT result. Independent novelty review and Lean verification remain outstanding.

### References

- V0.18, *Cross-layout arithmetic cancellation and selective witness readout*, supplied previous manuscript and bundled `layout_readout_v18.py`.
- N. Kashyap, *On Minimal Tree Realizations of Linear Codes*, https://arxiv.org/abs/0711.1383 . Related minimal code state-space/tree decompositions.
- OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, November 24, 2026, supplied manuscript. Its crossing identities motivate distinct layouts and signed cancellation; the present bound is proved independently, not derived from the paper.
- Clay Mathematics Institute, P vs NP, https://www.claymath.org/millennium/p-vs-np/ (unsolved as checked December 14, 2026).

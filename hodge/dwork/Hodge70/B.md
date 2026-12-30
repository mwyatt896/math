# H70 B. Truncated reciprocal reduction for all even degrees

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

**1. Result and scope.** Let n≥4 be even, m₀=n/2, and use rationally pure Fermat profiles of the complex Dwork pencil as in H69. The following argument supplies a uniform initial reduction. Write h for the number of missing residues. The target packet can be tested on a weighted hypersurface with at most

    min(2h, 7n/10+1)

variables, counting a spare middle square. More precisely the cohomological implication uses the written invariant-transfer, suspension, averaging and rotated-transport arguments of H67 Quotient, H68 A and H69 C. If all rational middle Hodge classes of the reduced core are algebraic, those comparisons give algebraicity of the target packet. Thus h≤2 has a points or surface endpoint under the same comparisons. The universal statement concerns a first reduction, with no assurance that its output is another Dwork input. It does not furnish general termination.

**2. Even block correction, including multiples of four.** In degree n let b divide n, d=n/b. A complete b-block of residue labels a+jd, 0≤j<b, has 1≤a<d. Its first Newton quotient uses P=∏x_i and the elementary polynomials in x_i^d up to index b−1. With b even, take η a primitive n-th root and scale the first b−1 original coordinates by η and the last by η^(1−b). The product stays fixed, each d-th power is multiplied by ζ=η^d of order b, and the scaling normalizes the first group since every ratio of two scalars is a d-th root of unity. This is an automorphism of the whole pencil. Each elementary coordinate of index j acquires ζ^j. Its partner of index b−j in the Newton split acquires ζ^(−j) by index homogeneity, and the middle coordinate acquires ζ^(b/2)=−1.

For an odd permutation of k blocks correct the literal lift on one block by this scaling. On the middle coordinates the corrected action belongs to SO(k,C). On paired auxiliaries it belongs to GL(k,C) acting by its defining and dual representations. These actions are connected, preserve the split equation, and leave the block products fixed. Hence the corrected action has the same cohomology action on the quotient as the intended row permutation fixing auxiliaries. Odd b has no middle coordinate and needs no correction. On a prescribed Fermat tuple any nonidentity row permutation still moves the tuple when labels in each row are distinct. For identity permutations choose no correction. Internal permutations move distinct entries, and product-one scalings fix the character including the determinant. Consequently the nonzero averaging coefficient of H69 C §3 persists without a parity restriction on b. The corrections need not themselves form a representation, since the actual permutations on quotient coordinates do.

**3. Exact reciprocal formula.** A row of k blocks as above has d=qm, m/2<k<m, and distinct a congruent modulo q. Its product-one q-th root and permutation quotient uses R=∏P_i and the elementary coordinates of P_i^q through k−1. Write

    E(T)=∏(1−P_i^q T),    H(T)=[1/E(T)] through degree s=m−k,
    h_j=[T^j]H,            L_j=[T^j]EH.

The row coordinates can be replaced by h_1,…,h_s, L_(s+1),…,L_(k−1), R. Indeed h_j equals minus the coefficient of T^j in E plus lower terms for j≤s. For s<j<k the variable L_j equals the coefficient of T^j in E plus lower terms. These invertible homogeneous triangular substitutions respect the weights bqj and bk for R. Since EH begins with 1 followed by s zero coefficients, its logarithm in degree m contains L_m and nonlinear terms involving only L_(s+1),…,L_(k−1). Also L_m=(−1)^k R^q h_s. Therefore

    Σ P_i^(qm) = m[T^m] log H − m(−1)^k R^q h_s
                 − m[T^m] log(1+Σ_(s<j<k) L_j T^j).

The last term splits completely into products and possibly one square, independent of all remaining coordinates. Its paired quadratic coefficients are m, its central coefficient is m/2, and every higher monomial has total index m. Group each by its smallest index j. The multiplier of L_j is m L_(m−j) plus terms of smaller index, an invertible triangular change as in H66 Lift. Pair spare squares across all rows. The entire row polynomial is multiplied by the nonzero block factor c=(−1)^(b−1)b.

**4. Additional elimination for every q=1 row.** Before any coupling-changing elimination the interaction is −nt R U, U the product of all other row products and ungrouped variables. When q=1 the coefficient of R becomes −cm(−1)^k h_s−nt U, linear in h_s with nonzero constant multiplier. Translate h_s to this coefficient, subtract the value of the remaining polynomial at the translated coordinate zero, and absorb the divided difference into R. This removes a product of two more variables for any s, extending the earlier s=1 case. Only one such removal is promised, as the interaction changes.

For a fixed partition the number of variables after pairing all squares is the next even integer at or above one per ungrouped block plus s+1 per nonsingle row, minus two for one chosen q=1 row. Relative to k individual blocks the pre-rounding drop for a row is 2k−m−1, enhanced by two in that chosen row. The even count gives a well-founded measure whenever the actual rounded count drops. No assertion of closure under iteration follows merely from this measure.

**5. Universal first row.** Purity implies multiplicities zero, one, two with exactly h doubled slots V. Indeed comparing middle sums across any two consecutive missing origins forces one extra entry in that open gap. The same alternation after unit multiplication excludes unit differences within V. Thus h≤m₀. In the equality case all odds occur twice and all evens are absent, giving two complete blocks of size m₀ and a binary endpoint. Otherwise choose one copy of every occupied residue as a single row of n−h singleton blocks with q=1 and m=n. Use the h doubled extras as separate variables x_i. The row construction and extra removal leave h−1 coordinates h_j, the h extras and one square z². In root notation H=∏(1−w_i T), where the w_i are only formal roots and h_h=(−1)^h∏w_i is determined. The core is

    z² + Σ x_i^n − Σ w_i^n = 0,     ∏w_i = −t∏x_i.

This is a polynomial in x_i,z,h_1,…,h_(h−1) by Newton identities. The sign follows from n even and k=n−h. No geometric desymmetrization is assumed. For h=1 the binary endpoint is smooth for t^n≠1.

**6. Uniform improvement using the extras.** Let a≥b' denote the two densities of V in the parity halves, each of size m₀. Then a+b'+3ab'≤1. To see this, take the averaging operator from one parity side to the other over differences prime to n. By Chinese remaindering, on the 2-primary coordinate this is full averaging across the two halves. On each odd prime power p^e it averages across different classes modulo p, uniformly within each class. This factor has eigenvalues 1 on constants, −1/(p−1) on zero-mean functions constant on classes, and zero on functions of zero mean in each class. Hence the tensor operator on mean-zero functions has norm at most 1/2. Since there is no edge between the two indicator sets, subtract the means and use Cauchy–Schwarz to obtain

    ab' ≤ (1/2)√(a(1−a)b'(1−b')).

The stated bound follows by squaring, with zero densities immediate. If a≤1/2 then a+b'≤7/10. For a≤1/3 use b'≤a. On [1/3,1/2] use b'≤(1−a)/(1+3a) and the increasing function a+(1−a)/(1+3a). Then 2h=n(a+b')≤7n/10.

If a>1/2, then b'≤1/5. Before the q=1 elimination also group the dense parity subset into a q=2 row with m=m₀ and k=a m₀, possible because h<m₀ and all labels are distinct in V. The new pre-rounding count after the q=1 elimination is 2h−1−(2k−m₀−1)=m₀+2b'm₀. Rounding costs at most one. This yields ≤7n/10+1 variables and never increases the original 2h bound. Even for the smallest n≥4 this is a strict drop from n. If n is a power of two, the two sides cannot both be occupied and the count is bounded by n/2 for n≥4.

**7. A negative control.** In the uncompressed core of §5 set w_i=x_i for i<h, w_h=−t x_h and choose z a scalar times x_h^(n/2) with scalar squared equal to t^n−1. This gives algebraic graphs in the symmetric coordinates. Yet at t=0 each graph is fixed by scaling x_h alone by any (n/2)-th root of unity. This commutes with the Fermat quotient and the auxiliary product splitting, since the extras occur outside the original row and the coupling vanishes. Its class can detect only a residue divisible by n/2 in that position. Thus if V omits n/2 the graph with the specified assignment has zero projection to that tuple. For example n=2p with h=2, missing 0,p and extras 1,2p−1, p≥3, has this obstruction. It is pure by opposition including after translating by p. This control concerns one assignment and graph, without ruling out other cycles, permutations or monodromy.

**8. Checks.** From Hodge70 run python3 B.py with Cdata.txt and sibling Hodge68/Cdata.txt. The script reports 1,386 reciprocal evaluations, 517 even block corrections, and the bound checked on the indicated profile lists. Those finite checks complement the symbolic proofs. No independent claim of novelty, geometric formalization, or full Hodge result.

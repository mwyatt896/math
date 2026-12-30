# C. A complete recursive rule on powers of two and stress tests in 36 and 42

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

**1. Proposed theorem and scope.** For every n=2^r, r≥1, every pure profile in the H69 sense admits a middle complete-intersection germ on the Dwork pencil at Fermat with nonzero target period. Consequently translated families and limits span the transported pure subspace on every smooth finite fibre, under the ordinary period and specialization comparisons of H69 A §5 and H66 Lift. The descent in §§2–5 below is an elementary proof independent of a bounded search. It concerns the specified character packets. No assertion about additional Hodge classes, priority or Lean formalization is made.

**2. Missing and double entries.** Let h=n/2. In residue multiplicities p let M be the missing slots including 0. Between consecutive missing slots distance g, purity before and after changing origin says the interior contains exactly g entries. Thus each interior slot occurs once except for one doubled slot. Let V be the set of doubles. M and V alternate cyclically after every unit scaling. For every unit u and origin m∈M, subtracting the uniform list gives

    Σ_{v∈V} [u(v−m)]_n − Σ_{j∈M} [u(j−m)]_n = h.

At origins v∈V the expression is −h, by moving forward from the preceding missing origin in the scaled order. Thus the same rule holds after exchanging V and M and recentering. Two members of either set cannot have unit difference since scaling would make them adjacent. Hence at powers of two M is even and V homogeneous in parity.

If V is even, keep p at even slots and halve their labels. This gives a pure degree-h profile by the same difference formula divided by two, since every unit of h lifts. If instead p is periodic modulo h, keep one period. Every unit of h still lifts and the paired entries of any translated list contribute twice the lower residue plus h. The resulting list is again pure. These reductions are used for n≥4. The n=2 list consists of two ones.

**3. Why the odd case terminates.** Suppose V odd and n≥8. Fix m∈M. Replacing u by u+h translates each odd term by h and fixes all even terms. Subtract the two equalities of §2. For f(y)=1 on odd residues below h and −1 above h,

    Σ_{v∈V} f(u(v−m)) = 0    for all odd u.

Here is an elementary inversion proof. Odd residues are ±5^j for 0≤j<L=n/4. Indeed the valuation of 5^(2^i)−1 is i+2 by repeated squaring, so the powers exhaust residues 1 modulo 4 and 5^(L/2)=1+h modulo n. Write F_j=f(5^j), so F_(j+L/2)=−F_j and f(−y)=−f(y). The cyclic transform of F is nonzero at every odd frequency. At a primitive L-th root ζ it is twice Σ_{j<L/2} F_j ζ^j, nonzero because the minimal polynomial is x^(L/2)+1. Put g(y)=1_V(m+y). The equation for u=5^i says the cyclic correlation of F and B_j=g(5^j)−g(−5^j) vanishes. Therefore B has zero odd frequencies, hence period L/2. Equivalently Δ(y)=1_V(y)−1_V(y+h) is symmetric under reflection around m.

Composing two such reflections makes 2(m−m') a period of Δ. Every nonzero subgroup of the cyclic 2-group contains h, whereas Δ(y+h)=−Δ(y). Thus either V is h-periodic or M lies in {0,h}. Applying the same argument after exchanging sets shows that for |M|≥3 both sets are periodic. For |M|=1 the sole extra must be h, impossible when odd. For |M|=2 at least one of the two pairs is opposite. At n=4 the only odd case is M={0,2}, V={1,3}. This proves a strict halving or a terminal case, without assuming the existence of an admissible row.

**4. Lifting and first terminal case.** At degree two use a point. A periodic profile lifts from h by H66 Lift with block size two and parameter −t. Only a pointed algebraic germ is needed. In the even V case put the h odd residues in one block. Write W for its product and Q for the product of the remaining h coordinates y. The H66 Newton expansion on the squares leaves −hW², paired auxiliaries and a central square. Complete −hW²−2htWQ as −h(W+tQ)²+ht²Q² and pair the first term with the central square. The remainder is exactly the degree-h Dwork equation at parameter −t² on the squares y_i². Pull back the lower decomposition. At zero the odd block Vandermonde gives precisely the odd residues. The square substitution multiplies the lower determinant by a constant times ∏ y_i, converting each lower test exponent e into 2e+1 and its residue into twice its old value. When M={0,h} purity gives V={a,n−a}. H68 C §§4–7 gives the explicit second Newton construction, including the even h case pairing the spare middle squares.

**5. New dual terminal case.** Let V={a,a+h}, 1≤a<h. Then M={0,2a} by §2. This construction works for even n≥6. Take the two extra variables u,v as one pair, X=uv, L=u^h+v^h. Write E_j for the elementary coordinates of the other n−2 variables y. The equation is

    L²−2X^h + p_n(E)−nt X E_(n−2),

where p_n is the Newton power sum. Relative to E₂,…,E_(n−2) the quadratic terms in p_n pair indices j,n−j with nonzero coefficients n, middle square n/2. Eliminate from the outside in. Each highest variable enters linearly with coefficient n times the lowest remaining variable plus a polynomial of lower weight, possibly involving X. Replace that lowest variable by the coefficient divided by n. Absorb terms divisible by the replacement into the highest partner. The remaining quadratic terms are unchanged since each shift uses lower weights and at least two factors in the E variables or an external variable. Complete the middle square and pair with L². The coordinate change has constant nonzero relative determinant. The leftover polynomial G_t in E₁,X has weights 1,2 and degree n.

At zero all eliminated critical coordinates are E_j=E₁^j. Indeed the inverse elementary series through degree n−2 equals 1+E₁T and the partials are signed n times its coefficients in degrees 2 through n−2. The y roots are those of z^(n−1)=(−E₁)^(n−1) excluding −E₁. Thus G₀=−E₁^n−2X^h. Factor G_t by X−λ(t)E₁² using any of the h simple roots at zero, and take its quotient as partner.

At zero the Jacobian of this binary pair contains every E₁^(2j−1) X^(h−1−j), 1≤j<h, with coefficient ±4h λ^j by geometric division. The other factors in the determinant give a nonzero scalar times (u^h−v^h) times the y Vandermonde. For j=a the pair supplies the complementary exponents to residues a,a+h. The desired ordered y exponents form the increasing list T of 0,…,n−2 excluding n−1−2a. The coefficient of this monomial in the Vandermonde times E₁^(2a−1) has absolute value

    (2a−1)! ∏_{i<j}(T_j−T_i) / ∏_i T_i! = 1.

Expand the alternating determinant and apply the multinomial formula, obtaining a determinant of falling factorials after clearing the row factorials. The displayed equality then follows by deleting the omitted index from the complete Vandermonde. No other j has the required X power. These are genuine positive-degree product decompositions. Smoothness implies regularity as in H69 B. This completes the proposed induction with exponent r as decreasing invariant.

**6. Separate stress test.** The H69 admissible-row search charged two coordinates to each complete q=1 row before manually patching selected failures. Accounting immediately for their two extra removals and allowing the phase correction of H70 B gives the following partitions. In even size b use a primitive n-th root η on b−1 entries and η^(1−b) on the last. Product is fixed and all d-th powers acquire η^d for d=n/b, flipping E_(b/2). All other parts of the H69 C §3 argument are unchanged.

| Degree | Pure profiles | Points | Surfaces | Fourfolds |
|---|---:|---:|---:|---:|
| 36 | 232 | 80 | 146 | 6 |
| 42 | 132 | 64 | 44 | 24 |

These are quotient reductions subject to H69 C's written comparisons. Ccheck verifies at most one complete row removal per partition, coset disjointness within each row, exact profile multiplicities, every affine translate, endpoint weights and adjunction inequalities. Every potentially troublesome four-coordinate common-divisor stratum in the output of Ccheck.py includes the spare middle square variable, so its restriction is nonzero. No exhaustive failure conclusion follows from the search cutoff m−k≤3. No assertion that all n reduce by these rules follows from these tests.

**7. Replay.** Run clang++ -O3 -std=c++17 Cgen.cpp -o /tmp/h70gen and /tmp/h70gen >Cdata.txt, then python3 Corbs.py >Corbs.csv, python3 Csearch.py and python3 Ccheck.py. Cgen uses the exact alternating gap and unit tests of H68 C. Run the same compiler command on Cpow.cpp to regenerate Cp.txt and run python3 Cpower.py. It checks every pure profile in degrees 4,8,16,32 and the dual Newton stationary values and binomial determinant test for every even n through 100. The analytic comparisons are outside these finite checks. The method for odd V uses the cyclic 2-group property critically. With several prime factors, nonzero translation periods need not include h, which marks a precise failure in this proof of universal discovery.

**8. Exact census consequence.** Let T_r(z) count pure profiles of degree 2^r with weight z raised to the number of doubles. The even and periodic lifts in §2 also preserve purity in the forward direction by reversing the difference calculations. Their intersection consists of periodic lifts of even profiles. At r≥3 the two remaining branches are disjoint. For the first, M={0,h} and V={a,n−a}, with a odd between 1 and h−1. Each works by opposition after unit scaling. For the second, M={0,2a}, V={a,a+h} in the same range, each works by exchange and recentering. Thus

    T₁=z, T₂=z+z²,
    T_r(z)=T_(r−1)(z)+T_(r−1)(z²)−T_(r−2)(z²)+2^(r−1)z².

In particular T_r(1)=2^(r+1)−3r by induction. The ordered character count is (2^r)! T_r(1/2). This counts the specified pure profiles only.

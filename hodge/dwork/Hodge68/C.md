# C. A second symmetric reduction for an unbounded obstruction

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

**1. Census.** H67 uses blocks that are entire nonzero residue cosets modulo a divisor of n. Minimum block numbers can already exceed seven. For n equal to 20, 24, 30, 36 respectively, the pure profile counts are 72, 154, 186, 232 and the maxima of their minimum block numbers are 8, 7, 14, 9. Ctable.csv gives one minimum cover per affine orbit. Its final diagnostic merely counts variables in the largest even part of a complete row of nonzero residues in the selected cover. It is not a geometric assertion. Use C.log for distributions.

**2. Exact algorithm.** As in H67 D, enumerate missing residues M starting with 0 and choose one doubled residue in each cyclic gap. Require total displacement n/2, alternation and the same displacement after each unit scaling. Negation reverses the list, preserving the test. Adjacent missing residues or adjacent doubled residues in any unit scaling are impossible, so same-set differences that are units are excluded immediately. Cgen.cpp uses this pruning. Cslow.log gives the counts from a run without that pruning, with byte-identical profile lists. For each orbit representative C.py chooses an uncovered residue with fewest available cosets, tries all those cosets and minimizes recursively, caching multiplicity vectors. Affine changes carry cosets to cosets and preserve minimum length. In Hodge68 run clang++ -std=c++17 -O3 Cgen.cpp -o /tmp/h68gen then /tmp/h68gen >Cdata.txt 2>Cgen.log, python3 C.py and python3 Cbinary.py. The code uses only the indicated finite degrees and a 64-bit mask.

**3. Unbounded obstruction.** For n=2p with p an odd prime, remove 0,p from the full residue list and add 1,−1. Under every unit multiple the extras are opposite and remain distinct from 0,p. Translating by p also preserves opposition. Hence the profile is pure. Both possible size-p cosets meet the missing set, so only pairs and singletons remain. Each pair is (j,j+p), 1≤j<p, usable once because neither pair contains both extras. Thus the minimum is p+1. This disproves any constant bound for H67's first grouping. The following construction handles the obstruction for all p, even composite and even p.

**4. Second Newton step.** Let n=2p, p≥2. Write the coordinates as (a_j,b_j) for 1≤j<p and x,y. Set P_j=a_j b_j, L_j=a_j^p+b_j^p, E_j the elementary functions of the p−1 products, u=txy, σ=(−1)^(p+1), s=σu. The defining polynomial is

    Σ L_j² − 2Q + x^(2p)+y^(2p),   Q=Σ P_j^p + p u E_(p−1).

In the polynomial ring in E put D_j=E_j−s^j. The logarithmic derivative of the Newton sum gives ∂(Σ P_i^p)/∂E_j=(−1)^(j−1)p h_(p−j), with h the complete symmetric functions. At D=0 the generating series for h through degree p−1 equals 1+sT, since the denominator is Σ_{j=0}^{p−1}(−sT)^j. Hence all first derivatives of Q vanish, including j=p−1 by the sign of s. The corresponding P_i are the roots of (z^p−(−s)^p)/(z+s), so Q=σs^p there. This includes s=0 by polynomial identity.

**5. Explicit equations.** Assign weight j to D_j and weight one to s. Every nonconstant term of Q in D has at least two D factors. Group by smallest D index to obtain

    Q=σs^p+ Σ_{1≤j<p/2} D_j G_j + [p even] (p/2) D_(p/2)².

Each G_j is (−1)^p p D_(p−j) plus lower-index terms by the quadratic Newton coefficient. This triangular rule determines the discarded factors. Consequently take the following p first factors equal to zero.

* L_(2i−1)+iota L_(2i) for each consecutive pair, iota²=−1.
* D_j for 1≤j<p/2.
* If p is even, L_(p−1)+√p D_(p/2), pairing the remaining square with −pD_(p/2)².
* x−λy, where λ^(2p)+2(−1)^p t^p λ^p+1=0.

The last partner is the binary quotient by x−λy. Its roots are simple for t^(2p)≠1. Complementary factors in the square pairs use opposite signs. Together all factors have positive degree and no common projective zero by ambient smoothness. They form a regular sequence, hence the first factors cut the claimed middle complete intersection on every smooth finite member. Constant Koszul resolution gives a flat family on the root cover.

**6. Jacobian certificate.** At Fermat s=u=0. By triangularity the determinant of all factor rows is a nonzero constant times

    ∏(a_j^p−b_j^p) · ∏_{j<k}(P_j−P_k) · Σ_{r=0}^{2p−2} λ^(r+1) x^(2p−2−r)y^r.

Indeed the first product arises from the pairs (L_j,P_j), the second from passage to elementary functions, and the last from the two binary factors. Vandermonde expansion allocates 0,...,p−2 once each to the products. The pair factors choose one p increment per pair. All resulting terms are distinct and within cap 2p−2. Complementary residue indices in each pair are j and j+p after reordering, for j=1,...,p−1. The binary pair contributes a,2p−a for all 1≤a≤p up to permutation. No coefficient vanishes. This uses the ordinary complete-intersection period comparison of Villaflor Loyola (https://arxiv.org/abs/1812.03964), in H66's convention.

**7. Rank and transfer.** The resulting p profiles have missing set {0,p} with opposite extras for a<p. For a=p the missing set is {0} and p is doubled. These are pure since every unit preserves opposition and fixes p. By independent Fermat diagonal scalings and permutations each ordered coordinate is in the complex orbit span. As in H66 Lift, a diagonal scaling with product ξ acts from the family at ξt to the family at t. Continue from Fermat along each corresponding rotated path. All selected translated cycles therefore realize the same rank on each smooth finite fibre. Complexification of their rational primitive span gives dimension (p−1)(2p)!/4+(2p)!/2=(p+1)(2p)!/4. This refers to the full set of branch and rotated families. The profile list is P00, P17, P28, P35, P38, P39 at degree 12, with only P28 already in H67. The other five supply 718,502,400 additional directions before accounting for any overlap with H68 B. At degree 18 the nine profiles are precisely the six-block cases of H67. At degree six it specializes to the H65 geometry.

**8. Limits.** Cbinary.py checks the stationary Newton evaluation, high-index freedom, remaining square and profile arithmetic through degree 80. The family proof, comparison and transport are written mathematics. This method is not a general reduction for every profile. It succeeds on the prime obstruction because one full set of distinct paired residues supplies the second Vandermonde. Heterogeneous partial sets, notably the fourteen-block case at degree thirty, require further operations. No priority or Lean claim.

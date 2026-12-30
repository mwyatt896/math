# B. Degree 18 explicit complete intersections for 25 profiles

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

## 1. Census and conventions

Use zero-based IDs in lexicographic order of the sorted residues, one larger than the capped exponents. B.py reconstructs the list without using the prior list as input, then checks exact equality with H67 Blocks.csv. In the slots j=0,...,17 let d_j denote multiplicity, and c_j the sum of d_i−1 over i<j. Purity at any two consecutive missing origins implies by subtracting their translated sums that an interval of length g from one to the next contains g entries. Its interior has one double and all other slots single. Thus c_1=−1 and all c_j are −1 or zero, with nine minus ones by the middle sum 162. B.py enumerates these words, applies all admissible translations and units (negatives automatically follow), and obtains 45. Bprofiles.csv gives the 25 direct constructions below, of rank 19,219,625,753,328,000 under the geometric comparisons. The other 20 are assigned to separate work.

For ordinary degree-18 Dwork fibres in projective 17-space, use the H66 Newton change on each size-b block with X=c times its product, c^(18/b)=(−1)^(b−1)b. The remaining polynomial is the sum of X^(18/b), minus τ times the product of the X, τ=18t/∏c. Pair auxiliary squares except for a square z² of weight 18 when the number of blocks is odd. For each displayed product take its first factor as a cycle equation. Ambient smoothness excludes a common projective zero of all factors in the nine products. Thus their positive-degree list is a regular sequence. The first factors define middle complete intersections. At Fermat the block Jacobians contribute Vandermondes, so a surviving weighted test exponent e gives e+j(18/b) for 0≤j<b. As in H67 C §3, multiplication by the determinant of the factor Jacobian embeds the weighted factor quotient into the partial derivative quotient by the Koszul determinant rule. A nonzero top test monomial therefore certifies its complementary coefficient. Use the ordinary complete-intersection primitive class comparison and H67 C §8 parameter rotations, continuation and proper Hilbert specialization to obtain the stated span on smooth finite fibres. These comparisons are written inputs.

## 2. Nine second Newton profiles

For H68 C at p=9 use eight pairs with P_j=a_j b_j, L_j=a_j^9+b_j^9, plus x,y. Set s=txy. With E the elementary functions of P, Q=ΣP_j^9+9s E_8, the equation is ΣL_j²−2Q+x^18+y^18. At E_j=s^j the complete symmetric series through order 8 is 1+sT. Thus ∂Q/∂E_j=(−1)^(j−1)9 h_(9−j)+9s [j=8] vanishes. Q=s^9 by evaluating on the roots of (Z^9+s^9)/(Z+s). Writing D_j=E_j−s^j and grouping terms by least D index gives Q−s^9=Σ D_j G_j for j=1,...,4. The leading partner is −9D_(9−j) by Newton expansion, with remaining indices smaller than 9−j. Pair L squares two at a time, take D_1,...,D_4 and x−λy where λ^18−2t^9λ^9+1=0. At zero the binary Jacobian has all 17 coefficients nonzero by geometric division. The second Vandermonde assigns 0,...,7 once each and each pair contributes one increment of 9. This gives IDs 00,14,22,28,35,39,41,43,44, including the overlap 44 if obtained elsewhere. B.py rechecks profile expansion and modular stationary values.

## 3. Six elementary profiles

* Weights (9,9) give a binary quadratic with distinct linear factors near zero. Its quotient test is 1, giving ID 08.
* Weights (9,6,3) give W²+z²+A³+C⁶−τWAC. Pair W−τAC/2 ± iz. Write β=τ²/4. Extract A−k C² with k³−βk²+1=0, simple at zero. At zero the remaining ideal is (A−kC²,C⁴), so C³ and AC survive and give IDs 09,18.
* Weights (6,6,3,3) give A³+B³+C⁶+D⁶−τABCD. Put S=A+B, h=−τCD/3. Remove (S−h)(S²+Sh+h²−3AB). Extract C−kD from C⁶+D⁶−(τ/3)³ C³D³, choosing a simple root at zero. The ideal at zero reduces to (A+B,A²,C−kD,D⁵). Thus A C^j D^(4−j) for j=0,1,2 gives IDs 05,20,23.

## 4. Ten profiles via three collinear points

For weights (9,6,2,1) use W,A,B,x and set X=x², Y=W−τABx/2, β=τ²/4. The core is

    Y² + A³ − β A²B²X + B⁹ + X⁹.

A general polynomial section has more coefficient equations than unknowns. Impose that three conjugate solutions lie on a common line in the elliptic cubic over B,X. Define

    U = −B³ + a B²X + b BX² + c X³,
    V = x(m B U + n B³X + d X⁴).

In the chart x=1 put r=aB², s=bB, u=c−B³. For a primitive cube root ω prescribe the three roots in A to be r+ω^j s+ω^(−j)u for j=0,1,2 after setting Y=mBA+nB³+d. Their monic cubic is

    (A−r)³ − 3su(A−r) − s³ − u³.

Equating the coefficients to the core after the line substitution gives precisely

    m² + 3a = β
    2mn = 3(a²+b)
    2md = −3bc
    n² = −a³−3c−3ab
    2nd = −b³+3c²+3abc
    d² = −c³−1.

Homogeneity returns the identity V²+U³−βU²B²X+B⁹+X⁹=0. In particular the desired two products are

    (Y−V)(Y+V) + (A−U)(A²+AU+U²−β B²X(A+U)).

At β=0 modulo 17 take (m,a,b,c,n,d)=(2,10,9,7,1,8). Btest.py checks all six equations, the full homogeneous identity at zero and rank six of their parameter derivative. Hensel lifting gives a characteristic-zero zero. It is algebraic since it lies in the nonsingular zero-dimensional locus of a square polynomial system over the rationals. Under a complex embedding the implicit function theorem gives algebraic germs in β.

## 5. Nonvanishing and residual audit

At zero eliminate A=U, Y=V. The other factors yield (U²,V) in B,x. The socle weight is 12+9−2−1=18. In the ten columns B^j x^(18−2j) for 0≤j≤9 the multiples of U² by monomials of weight 6 and V by monomials of weight 9 give nine rows. Btest.py stores coefficients with x set to one at each fixed weight, without dropping the parity constraint. It checks rank nine modulo 17 and rank ten after adjoining each of the following tests.

| A exponent | B exponents in order | x exponent | IDs in order |
|---|---|---|---|
|0|1,2,4,5,7|18−2j|01,07,11,12,10|
|1|0,2,3,5,6|12−2j|04,26,36,25,03|

Nonzero augmented minors lift and the characteristic-zero quotient has top dimension one. This verifies the required coefficients without any claim that all weighted sections automatically realize the target. Run python3 B.py and python3 Btest.py in Hodge69. B.py uses the sibling Hodge67/Blocks.csv for the final census comparison. The run used no computer algebra library. This construction is independent of the indirect Lefschetz quotient argument. No novelty or full Lean claim.

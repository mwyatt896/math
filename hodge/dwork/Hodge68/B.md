# B. Three complete-intersection families realizing nine further profiles

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

**1. Scope.** Use H67 C's normalized mixed-block reduction, including the lifted Jacobian and the primitive period formula of [Villaflor Loyola](https://arxiv.org/abs/1812.03964). Profiles refer to H67 Cprofiles.csv, labelled from zero. The three constructions below supply P00,17,35,38, P04,26,32,37 and P39. The equations are algebraic germs at Fermat. As in H67 C §8 one uses simultaneous continuation of the finite list and Hilbert limits at exceptional smooth parameters. The arguments do not assume the H67 quotient reduction.

**2. Common substitution.** Group the twelve variables into five blocks of sizes (6,2,2,1,1) or (6,3,1,1,1). For a block of size b put m=12/b, X=c times the product of the entries, c^m=(−1)^(b−1)b. Apply the Newton decomposition of H66 Lift in each block, pairing middle squares across blocks except for one square z² (absorb a nonzero constant into z). This gives three auxiliary products, and the weighted remainder is W²+z²+Σ X_j^(12/b_j)−τW∏X_j for W of weight six and the four other block variables X_j, with τ=12t/∏c. Write W'=W−τ∏X_j/2 and β=τ²/4. Take W'+iz, W'−iz as a fourth product. The remaining polynomial is Σ X_j^(12/b_j)−β(∏X_j)². In the Jacobian calculation W,z contribute a nonzero scalar and W has residue exponent zero. Each time we reduce modulo a relation Q and obtain a product UV, use Q and (remainder−UV)/Q as one pair and U,V as the other pair. The cycle sets the first factor of each of the six pairs to zero. All degrees are positive, so smoothness of the ordinary degree-twelve hypersurface forces the twelve forms to be a regular sequence as in H67 C §2.

**3. Family I.** For weights (2,2,1,1) call the variables A,B,C,D. Reduce by C−λD with
    1+λ¹²=(β/3)³ λ⁶.
At β=0 any root is simple. The residual polynomial modulo C−λD is the Hesse cubic X³+Y³+Z³−3XYZ for X=A²,Y=B²,Z=(β/3)C²D². Split into the linear sum and the quadratic factor. At zero the ideal of four factors becomes
    (C−λD, D¹¹, A²+B², A⁴).
Indeed the quotient of C¹²+D¹² by the linear factor restricts to a nonzero multiple of D¹¹, and the quadratic factor reduces to 3A⁴. Thus AB³ C^u D^(10−u) is nonzero and spans the top degree 18, by reducing B² to −A². Values u=0,1,3,4 supply P00,17,35,38.

**4. Shared second completion.** For weights (3,1,1,1) call the variables A,C,D,E. The remaining polynomial is
    (A²−β(CDE)²/2)²+H,   H=C¹²+D¹²+E¹²−α(CDE)⁴,   α=β²/4.
Choose Q of degree four such that H=B² modulo Q for B of degree six. Pair Q with (H−B²)/Q, and split the sum of two squares over C. At zero the ideal reduces to (A²,Q,B,(H−B²)/Q). We seek A times a surviving degree-15 monomial in C,D,E.

**5. Family II.** Put X=C², Y=D², Z=E² and Q=Y²+X²+Z²−kXZ. Writing v=X/Z+Z/X, reduction by Q gives
    H=(XZ)³ [v³−3v+(k−v)³−α(k−v)].
This is a polynomial identity after clearing terms. The bracket is a quadratic whose discriminant at zero is −3(k⁴−6k²−3). Continue k by setting the discriminant to zero at a simple root. Its leading coefficient is 3k≠0, giving B a nonzero constant times CE times the homogenized linear square root of the bracket. At zero one may take B proportional to
    CE [6k(C⁴+E⁴)−3(1+k²)C²E²].
Modulo Q the divided remainder at zero equals 3D⁸ by differentiating in Y² with B independent of Y. Thus use ideal (Q,B,D⁸). Tests (0,7,8),(2,3,10),(2,7,6),(4,3,8) as powers of C,D,E give P04,26,32,37.

**6. Family III.** Use X=C⁴,Y=D⁴,Z=E⁴ and Q=kX+Y+Z. The restriction of H is
    X [(1−k³)X²+(αk−3k²)XY+(α−3k)Y²].
The binary discriminant at zero is 12k−3k⁴. Choose a simple root k³=4 and continue with zero discriminant. The square root exists since X=C⁴. After rescaling C so that X now denotes the former kX, the zero-parameter ideal becomes (C⁴+D⁴+E⁴, C²(C⁴+2D⁴), E⁸), by the same divided-remainder computation. Test (5,3,7) gives P39.

**7. Verification.** Run python3 Brank.py with sibling Hodge67/Cprofiles.csv. For II take k=18 modulo 61, a simple root lifting to characteristic zero. For III the rescaled ideal is integral. Degree 15 has 136 monomials. Both ideal matrices attain rank 135 modulo 61, with each designated test increasing rank to 136. Full augmented minors lift to characteristic zero and the ordinary complete-intersection Hilbert series with degrees 4,6,8 ensures the characteristic-zero quotient dimension is one. This certifies nonvanishing by H67 C §3's determinant transformation at socle degree 18, now with four variable weights summing to six. The embedded lifts use all coordinate rotations at Fermat followed by parameter rotation and permutation. Counts refer to primitive class spans under these comparisons.

**8. Result.** The nine profiles add 1,197,504,000 directions, hence 30/40 profiles of total rank 2,462,367,600 after H67. The residual two affine orbits have representatives P01 and P05. No universal statement follows. These are written geometric deductions with exact finite checks, without Lean verification or priority claim.

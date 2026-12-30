# Hodge 69 | Explicit constructions for the 45 pure degree-18 profiles

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

## What survived testing

For even n consider the complex Dwork pencil Σ x_i^n = nt∏x_i in projective (n−1)-space, with t finite and t^n ≠ 1. A pure profile here is a sorted list of Fermat residues in 1,…,n−1 such that every simultaneous unit multiplication and translation modulo n avoiding zero has sum n²/2. The proposed conclusion concerns the transported rational primitive subspace given by these packets. It leaves open additional Hodge classes on exceptional fibres.

* A.md reconstructs the degree-12 result independently, testing the determinants for all 40 profiles. The dimension is 2,941,369,200.
* B.md and the three constructions below give candidate complete-intersection families for 45 of 45 degree-18 profiles. Coverage.csv assigns each exactly once. Their ordered characters number 41,627,933,723,376,000. These are dimensions of character spaces, not counts of cycle families.
* C.md proposes quotient reductions for all 186 degree-30 profiles. The endpoints are one zero-dimensional, 83 surface and 102 fourfold cases. This is an existence route subject to the geometric comparisons. It supplies no list of 186 explicit complete intersections.
* D.md supplies a separate recognition test on arbitrary smooth hypersurfaces. E.md provides a second route for the ten profiles of weights (9,6,2,1) and a proposed monodromy argument. Neither is required for the 45 direct constructions.
* B.lean and Integration.lean record partial formal verification. All geometric conclusions are proposed written proofs for review. No claim of priority, general Hodge proof or complete Lean proof is made.

## I1. Common comparison

Use B §1, H66 Lift, H67 C §3 and the common-cover argument of A §5 with dimension adjusted. For a block of b inputs take its product times a constant c with c^(18/b)=(−1)^(b−1)b. Newton expansion splits off auxiliary pairs. Combine two squares by complex linear factors. With an odd number of blocks retain one square z². The coupling is −τ times the product of block variables with τ=18t/∏c. Complete the remaining equation as a sum of products, then set the first factor of each of the nine products to zero. Smoothness excludes simultaneous projective zeros of all eighteen factors. Positive degrees and the height bound give regularity and the expected dimension eight.

A weighted test exponent e in a block gives the b ordinary exponents e+j(18/b), 0≤j<b, via the Vandermonde. Add one for residues. We test the complementary coefficient of the factor determinant at zero using the cap 18/b−2 in weight b. Squaring a variable changes a test exponent e to 2e+1 by the chain rule. This uses the [ordinary complete-intersection period formula](https://arxiv.org/abs/1812.03964), applied after lifting. Inverting characters changes no coverage because the census is closed under inversion.

Translate by all Fermat diagonals and permute to span the individual coordinates over the complex numbers. A diagonal of product ξ transports the germ at ξt into the pencil at t. Simultaneously normalize the parameter line in the finite compositum of the selected germs. Extend the generic cycles by properness of the relative Hilbert scheme over the smooth locus. Their flat classes travel along a common lifted path, so the translated span contains the transported pure packet. Rational containment follows by scalar extension. This argument needs neither constant residue representatives nor a choice of global branch. It needs independent review at the geometric steps just cited.

## I2. Eight profiles from one Hesse cubic

Take weights (9,3,3,2,1) with variables W,C,D,A,x. Pair W−τCDAx/2 ± iz. Put β=τ²/4. The residual is

    C⁶+D⁶+A⁹+x¹⁸−βC²D²A²x².

Impose A=kx², choosing the simple germ at k=−1 satisfying 1+k⁹=(βk²/3)³. Use A−kx² times the divided difference for the discarded terms. The restricted equation becomes the Hesse cubic in C²,D²,(βk²/3)x⁶. Split it by the sum of its three arguments and the usual quadratic factor. At zero the ideal is (C²+D²,C⁴,A+x²,x¹⁶). Each C D³ Aʲ x^(15−2j), 0≤j≤7, survives. The eight complementary coefficients alternate 107 and 2 modulo 109. The indices are 2,15,17,24,30,32,37,38.

## I3. Six profiles from a binary section

Take weights (6,6,3,2,1) with A,B,C,D,x. For S=A+B and h=−τCDx/3 extract (S−h)(S²+Sh+h²−3AB). At zero the quotient gives A+B=A²=0, so test A. With γ=(τ/3)³, Q=x³ and M=D³ the residual is

    z²+C⁶+Q⁶+M³−γC³QM.

Seek U quadratic and V cubic in C,Q so that V²+C⁶+Q⁶+U³−γC³QU=0. At γ=0 modulo 109 the coefficients in ascending powers of Q are (2,1,73) and (10,43,76,49). Joint.py checks rank seven of the derivative columns 3U² times all quadratics and 2V times all cubics. Hensel lifting yields an isolated characteristic-zero solution algebraic over the rationals by the zero-dimensional étale locus. Choose a complex embedding. Invertibility then gives an algebraic germ in γ. The pairs are

    (M−U, M²+MU+U²−γC³Q), (z−V,z+V).

For indices 6,16,21,27,31,34 use respective powers of C,D,x given by (0,5,11), (1,2,14), (1,5,8), (3,5,2), (3,2,8), (4,2,5), with z exponent zero. Coefficients modulo 109 are 38,38,60,99,60,79.

## I4. The final six profiles

Use weights (9,3,2,1,1,1,1) and variables W,C,D,x,y,v,w. Pair W−τCDxyvw/2 ± iz. Put U=C², X=x², Y=y², Z=v², T=w². After dividing weights by two the residual is

    U³+D⁹+X⁹+Y⁹+Z⁹+T⁹−βUD²XYZT.

Set S=X³+Y³, H=Z³+T³, P=XY, R=ZT. Choose algebraic germs a,b satisfying

    a³+b³+1=0,   ab=β³/243,   (a,b) at zero = (0,−1).

The derivative in a,b is invertible there. Choose δ³=−3b and α=β/(3δ). Then α³=−3a. Extract the pairs

    (S−aD³, S²+aD³S+a²D⁶−3P³),
    (H−bD³, H²+bD³H+b²D⁶−3R³).

The pure D⁹ terms cancel. The remainder is exactly the Hesse cubic on U,αDP,δDR, since 3αδ=β. This gives the third pair. At zero take δ reducing to 4 modulo 61, a simple root of δ³=3. Test X,Y powers 2,5 throughout.

| Index | U,D,Z,T powers | Complementary coefficient mod 61 |
|---|---|---:|
| 13 | 1,0,3,6 | 39 |
| 19 | 0,1,4,7 | 36 |
| 29 | 1,3,0,6 | 22 |
| 33 | 0,4,1,7 | 25 |
| 40 | 1,6,0,3 | 39 |
| 42 | 0,7,1,4 | 36 |

The nonzero reductions certify characteristic-zero coefficients at the specified lifts. Finish.py differentiates the factors directly. Second.py instead takes determinants of exponent rows, independently reproducing the same 20 coefficients across I2–I4. This checks arithmetic on the same constructions. It does not check period comparison or specialization.

## I5. Where the general proof still breaks

The second reduction in C handles the fourteen-block example by reorganizing rows before eliminating variables. Its success requires admissible rows. There is no argument that all inputs supply them. D provides a different test. For a primitive class on a smooth degree-d hypersurface, compute the ideal of multipliers annihilating its residue functional in degree ra. Under the base-locus, intersection and dimension conditions of D §1, (r+1)a<d suffices for recognition. It remains open how to force such geometry or find a different productive detector for an arbitrary input. No claim follows for arbitrary smooth projective varieties from the Dwork counts.

## Replay

See the [check guide](../../CHECKS.md) for the included calculations.

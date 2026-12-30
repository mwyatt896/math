# Hodge 68 | Explicit cycle candidates for all 40 pure degree-12 profiles

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

## Scope

Consider the smooth finite complex Dwork fibres Σ x_i^12 = 12t ∏ x_i in projective 11-space, t^12 ≠ 1. Use the rationally pure primitive packets of H66–67. In Fermat coordinates the residues are the capped exponents plus one. Every simultaneous shift avoiding zero entries, after any unit multiplication, must have middle sum 72. We group the coordinates by sorted exponent list. The proposed conclusion is that the span of primitive projections of algebraic five-cycles contains the full transported pure subspace. Primitive projection here only subtracts an algebraic hyperplane contribution.

| Construction | Added profiles | Cumulative dimension |
|---|---:|---:|
| H66 | 7 | 306,860,400 |
| H67 | 14 | 1,264,863,600 |
| H68 B | 9 | 2,462,367,600 |
| Cubic lines below | 4 | 2,582,118,000 |
| Binary section below | 6 | 2,941,369,200 |

Coverage.csv gives the assignments. These dimensions count ordered Fermat characters. The sums do not count independent families or enumerate exceptional Hodge classes. The geometric conclusion depends on written comparisons, including H66 Lift, H67 C and the [ordinary complete-intersection period formula](https://arxiv.org/abs/1812.03964). Independent review of the entire chain remains necessary.

## Common lift and coefficient test

Follow B §2. For each of five blocks of size b use the weight-b variable c times the product of its coordinates, with c^(12/b) = (−1)^(b−1)b. Newton expansion in the elementary symmetric functions of the (12/b)-th powers gives three auxiliary products after pairing middle squares, leaving one square z² of weight 12. The remaining equation is the sum of the five normalized pure powers plus z² minus τ times the five variables multiplied together, where τ=12t/∏c. Below we split this into three products. Use the first factor of each of the six products to cut out a cycle. A common projective zero of all twelve factors would be singular on the fibre. Positive degrees and the height bound therefore give a regular sequence and the six selected equations have the expected dimension.

At zero the chain rule contributes the within-block Vandermondes by the triangular Newton change in H66 Lift. A test exponent a in a block gives exponents a+j(12/b), 0≤j<b, after complementing the determinant exponents in the ordinary Fermat ring. The distinct offsets in each block fix a unique determinant permutation for a specified ordering. For the final four weighted variables use H67 C §3. The four partials lie in the four-factor ideal by differentiation, so both ideals have finite colength. The Koszul determinant map embeds the factor quotient in the partial quotient by multiplication by the Jacobian up to sign. The source top weight is 24 minus the sum of the weights. Survival of a monomial there tests precisely the complementary determinant coefficient. The two discarded variables in each construction contribute the separate factors specified below.

## I1. Cubic lines

Use weights (6,2,2,1,1) and variables W,A,B,x,y. Pair W−τABxy/2 ± iz. W has test exponent zero. With S=A²+B², P=AB, T=x⁴+y⁴, Q=x²y², β=τ²/4 the remaining polynomial is

    S³−3SP²+T³−3TQ²−βP²Q.

At β=0 use both lines S=−T, P=−Q and S=hP, T=hQ with h²=3. For the first vary S,P as linear forms in T,Q. The two normal derivatives are 3(T²−Q²), −6TQ. For the second vary S,T as linear forms in P,Q. The derivatives are 6P²,6Q². In either case the quadrics are coprime, so no linear syzygy exists. Thus the four coefficient parameters map invertibly to the four cubic coefficients at first order. The equations yield algebraic germs by the implicit function theorem. Successively subtract substitutions and divide by the corresponding line equations. The final remainder vanishes identically. At zero the pairs on the first line are

    (S+T, S²−ST+T²−3P²), (P+Q, 3T(P−Q)).

On the second they are (S−hP,S²+hSP+(h²−3)P²) and the same expression in T,Q.

| Profile | Powers in A,B,x,y | First mod 97 | Second mod 97, h=10 |
|---|---|---:|---:|
| P01 | 4,0,9,1 | 3 | 44 |
| P11 | 2,0,9,5 | 94 | 0 |
| P13 | 4,0,7,3 | 0 | 82 |
| P29 | 4,2,5,1 | 94 | 0 |

The entries are complementary Jacobian coefficients in the script convention. The simple root h lifts. Each row has a nonzero entry.

## I2. A binary section

Use weights (4,4,2,1,1) and variables A,B,C,x,y. Set S=A+B, Q=xy, h=−τCQ/3. Extract the product

    (S−h)(S²+Sh+h²−3AB).

Indeed the terms involving AB are −3SAB−τABCQ. The residual is z²+C⁶+x¹²+y¹²−γC³Q³ with γ=(τ/3)³. At zero the extracted ideal gives B=−A and 3A²=0. Use powers (1,0) in A,B. Write X=x⁴+y⁴. Seek a quadratic U and cubic V in C,Q satisfying

    V²+C⁶+U³−3UQ⁴−γC³Q³=0.

At γ=0 modulo 37 use coefficients (3,3,5) and (3,5,3,1) respectively in ascending powers of Q. The seven derivative columns are the degree-two monomials times 3(U²−Q⁴) and degree-three monomials times 2V. Last.py checks the identity and rank seven. Multivariate Hensel lifting gives a characteristic-zero point with invertible Jacobian. It is algebraic since the nonsingular zero-dimensional locus of the square system over the rationals is finite. Embed its coefficient field in the complex numbers and continue by the same invertibility in γ. The remaining pairs are

    (X−U, X²+XU+U²−3Q⁴), (z−V,z+V).

| Profile | Powers in C,x,y,z | Coefficient mod 37 |
|---|---|---:|
| P05 | 3,8,0,0 | 13 |
| P08 | 0,9,5,0 | 16 |
| P16 | 1,10,2,0 | 2 |
| P23 | 4,5,1,0 | 12 |
| P24 | 1,8,4,0 | 22 |
| P34 | 3,6,2,0 | 25 |

## I3. Second check and transport

Last.py computes determinants. Verify.py checks membership by a different calculation on shared inputs. At top weight 18 the cubic ideal matrices have rank 384 in 385 columns. At weight 14 the section matrix has rank 92 in 93 columns. Adjoining each selected target on the indicated successful line or section gives full rank. The nonzero augmented minors lift and the regular-sequence Hilbert series gives codimension one in characteristic zero. This only needs reduction of the weighted certificates.

At Fermat use all diagonal translates to isolate the nonzero character components over the complex numbers, then permutations for every ordering. A diagonal with product ξ maps the fibre at ξt to that at t, so translate the germ at the rotated parameter. Continue the finite collection simultaneously along a path avoiding its extra branch values. Cycle classes transport in the smooth family, preserving the span. At an exceptional smooth endpoint take limits after finite base change in the proper relative Hilbert schemes. Flat specialization preserves the transported classes. Complexification detects containment of the rational pure packet in the rational span. This argument uses flat cycle classes, without treating individual residue expressions as flat sections.

## I4. Verification and other branches

The [check guide](../../CHECKS.md) lists the included computations. The geometric lift, residue comparison and continuation need independent review.

A audits all 85 degree-12 and degree-18 quotient assignments. B describes intermediate coverage before I1–I3. C gives a second Newton construction in degree 2p with p profiles and proposed dimension (p+1)(2p)!/4, overlapping the degree-12 count. D gives a conditional projector for a prescribed target and an obstruction to universal cone detection. E distinguishes parameter-cover degrees from cycle degrees. Its monodromy inputs are separate from I1–I3.

Next independently reconstruct the ordinary determinant and specialization proof. The [degree-18 follow-up](../Hodge69/Hodge-69.md) addresses the remaining profiles. A universal detection argument must also handle targets outside this pencil and classes appearing only on special fibres. No priority or general Hodge claim is made.

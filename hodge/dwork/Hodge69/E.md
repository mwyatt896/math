# E. A bounded surface detector and propagation by rotation

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

## 1. Claim and status

For the degree-18 Dwork family over the complex numbers, group the variables into blocks of sizes 9,6,2,1. Subject to the H67 quotient comparison recalled below, a moving divisor of O(18)-degree at most 18 on the weighted surface suffices for the ten profiles indexed 1,3,4,7,10,11,12,25,26,36 in H67 Blocks.csv (zero-based within degree 18). Here moving means its class changes under the specified order-three symmetry. We prove the existence of such a divisor, without giving polynomial equations. The degree bound is on the surface, before lifting. The argument is written mathematics. E.py checks orbit arithmetic and numerical inequalities.

## 2. The surface and its symmetry

After nonzero constant scalings the residual equation in P(9,6,2,1) is

    A²+B³+C⁹+x¹⁸−τABCx=0.

The block constants have powers 9,−6,−2,1 respectively as in H67 Quotient §1. Quasismoothness holds for smooth pencil parameters by the chain rule argument there. The ambient space is well formed. Coordinate points are absent. The weight-(9,6) line has one surface point with stabilizer of order three, and the weight-(6,2) line has three with stabilizer of order two, by the two pure powers on each line. Transverse chart weights are (2,1) modulo three and (1,1) modulo two, giving one A₂ and three A₁ singularities. The minimal resolution S is K3. Indeed adjunction gives trivial canonical sheaf, the singularities are rational double points with crepant resolution, and H¹ of the structure sheaf vanishes by the weighted hypersurface exact sequence and vanishing of intermediate line-bundle cohomology of weighted projective space (equivalently the graded polynomial ring is Cohen–Macaulay).

With ω a primitive cube root let g multiply B by ω² and C by ω. It preserves the equation and has determinant one on coordinates, preserving the holomorphic residue. It lifts to a symplectic automorphism of order three on S, cyclically permutes the three A₁ curves by its action on B/C³, and fixes the two A₂ classes individually because their diagram has no order-three symmetry.

## 3. A small integral class without searching for sections

Use the classical order-three symplectic K3 result of [Garbagnati and Sarti](https://arxiv.org/abs/math/0603742) for rank 12 of the coinvariant lattice L, the orthogonal complement in integral H² of the fixed part. It is negative definite and algebraic by the fixed holomorphic form, an invariant ample class, Hodge index and Lefschetz (1,1). For clarity its absolute determinant is at most 3⁶. L is primitive in unimodular H², so restriction maps H² onto L*. Since (1−g)H² lies in L and kills the fixed space, (1−g)L* lies in L. Its determinant as an operator on the rational span is 3⁶ by six conjugate eigenvalue pairs. The covolume inequality gives the bound.

Inside L take the lattice K spanned by consecutive differences of the three mutually disjoint A₁ curves. It has Gram entries −4 on the diagonal and 2 off it, determinant 12. The orthogonal complement M in L has rank ten and determinant at most 12·3⁶. Indeed the index of K⊕M in L is at most 12 by projection to K*/K. This argument does not require primitivity of K. M is orthogonal to all exceptional curves since their other directions are fixed.

Negate the form. The radius-three open ball in dimension ten has volume π⁵·3¹⁰/120 > 2¹⁰√(12·3⁶). Minkowski gives a nonzero D in M with −D²<9, hence D²≥−8. The pullback H of O(6) is integral because every actual stabilizer order divides six. It is nef, invariant and H²=6²·18/(9·6·2·1)=6. Thus (H+D)²≥−2 and H·(H+D)=6. K3 Riemann–Roch and Serre duality give an effective representative of H+D since its negative has negative H-degree. Push it down. Its O(18)-degree is 18. Its class is non-invariant since D is nonzero, coinvariant and perpendicular to the exceptional span, precisely the kernel removed by resolution pushforward. At least one irreducible component still has non-invariant class and positive degree at most 18.

## 4. Identifying exactly what this detects

H67 Quotient §§1–2 and H68 A identify surface middle homology with quotient middle homology after adding seven auxiliary products, then with the block-invariant part of the original hypersurface. Each step commutes with g. Indeed lift g by scaling a single coordinate in each of the size-six and size-two blocks by ω² and ω respectively. Their third and ninth powers are unchanged, so the auxiliary coordinates are fixed and the scaling product is one. The rational Thom maps send cycles to cones with stabilizer factors and finite quotient transfer lifts their classes algebraically. Subtract the three-term average under g to isolate a nonzero primitive direction.

At Fermat, block invariance under the product-one scalings forces all residue entries within a block to agree modulo 18 divided by the block size. Sign under permutation forces distinct residues, so the block contains the whole coset, with multiplicity one after antisymmetrization. The possible first residues in the four blocks are 1,b+1,c+1,x+1 with b=0,1, c=0,...,7, x=0,...,16. The sum test gives 6b+2c+x=0 mod 18. The moving condition is 2b+c nonzero mod 3. E.py checks exactly ten possibilities and that their expansions give the single affine orbit listed in §1. These group tests transport as the actions are fibrewise. This also checks the expected ten-dimensional moving subspace before expanding the orbit.

Apply the construction at a very general parameter. By countability of Hilbert components and properness, the component of a selected curve dominates the parameter line, since one can avoid every nondominating image. Take a generically finite multisection and use all branches. The moving part stays nonzero by flatness. The lift above and the next argument give the entire indicated packet, using proper limits on exceptional smooth fibres as in H67 D. Alternately choose a flat multisection after lifting the cycle components on the original family. The result bounds degree on the surface alone.

## 5. Removing the full-period caveat in H67 D

On the punctured smooth base put s=t^d, y₁=t x₁ and y_i=x_i otherwise. The descended family has first pure power coefficient 1/s and mixed term −d∏y_i. Its product-one diagonal group is unchanged. For an ordered character, call its descended primitive local system V. By [Katz, Another Look at the Dwork Family](https://math.nyu.edu/~tschinke/.manin/final/katz/katz.pdf), Theorem 5.3 and §6, the pullback of V agrees geometrically with the pullback of an irreducible cancelled hypergeometric system U. Over characteristic zero apply the projection formula for this cyclic cover, as in Katz Lemma 6.2, to obtain

    ⊕χ (V ⊗ χ) ≅ ⊕χ (U ⊗ χ),

over all d characters of the cover. The right side has length d. Each nonzero summand on the left has length at least one, hence exactly one. This uses geometric irreducibility of U and the usual comparison with Betti monodromy, and requires no exclusion of self-twists. It asserts irreducibility downstairs. The pullback can still split.

View a dominant multisection upstairs as a multisection downstairs by composing finite maps on an open. Its sheets now include all rotated parameter branches, identified by the change of coordinates above. Projecting their span to one ordered character and closing under the product-one group gives that entire character if the projection is nonzero, by irreducibility. Rationality supplies the unit multiples and permutations the reorderings. At t=0 use smooth continuation and proper limits upstairs. Thus a single nonzero test per affine orbit suffices even for periodic profiles if these rotations are admitted. E.csv partitions 45 profiles into 12 orbits. Three are Newton, four are periodic, and five have first indices 1,2,6,13,24. This does not produce the initial witness for each orbit.

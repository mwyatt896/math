# A separate geometric route for degrees 12 and 18

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

## Scope

This is a proposed written argument for independent audit, separate from A's conditional preprint route. It targets the purely middle rational diagonal packets only, on the complex smooth finite Dwork pencil. It supplies existence via low-dimensional quotients. C gives more detailed equations for a subset. The arithmetic in Blocks.csv does not certify the geometric argument. No priority claim.

## 1. Quotient in blocks

Let n=12 or 18, t^n≠1 and X: Σx_j^n=nt∏x_j. In Fermat residue notation a profile is the sorted list of e_j+1 modulo n, where 0≤e_j≤n−2. Use a partition into blocks of size b dividing n. Each block must contain once each entry

    a, a+m, ..., a+(b−1)m,   m=n/b, 0<a<m.

Weights.py enumerates these partitions by removing a possible block through the smallest remaining entry. Blocks.csv stores pairs (m,a). Within each block take permutations and product-one scalings by mth roots. The invariant ring is polynomial in P=∏x_i and E_j, 1≤j<b, elementary symmetric functions of x_i^m. Indeed the diagonal invariants have all exponents equal modulo m, and E_b=P^m. Finite group invariants commute with taking the quotient by the invariant Dwork equation by averaging. Thus the projective quotient is a weighted hypersurface W.

As in H66 Lift, the bth Newton sum is
    (−1)^(b−1)b P^m + Σ_{j<b/2} E_j G_j + [b even] (b/2) E_{b/2}².
The G_j have leading terms (−1)^b b E_{b−j} plus lower-index terms. Therefore replacing the upper E's by G's is an invertible triangular graded coordinate change. Pair the middle squares two at a time over C. If the number k of blocks is odd one square remains, since n is even. This gives
    W : H(P,z) + Σ u_i v_i=0,
    H=Σ (−1)^(b−1)b P_b^m − nt∏P_b + [k odd] z².
Block indices are implicit even if sizes repeat. The P weights are b, z has weight n/2, and paired weights sum to n. The hypersurface H=0 will be called Y. Quasismoothness follows by the chain rule since the finite quotient on cones has no nonzero point above zero, and the original cone is smooth off zero. The same argument works for the further finite polynomial quotients below.

## 2. Removing pairs and handling quotient singularities

If the middle rational Hodge classes on Y are algebraic then so are those on W. To see this, add a single pair uv to a weighted equation of degree n, passing from dimension 2j to 2j+2. Work in rational Borel–Moore homology with mixed Hodge structures. The open u≠0 is affine space modulo a finite cyclic group, since v can be solved for. Its homology vanishes away from top degree by finite quotient invariance. Localization in degree 2j+2 identifies the middle homology with that of the closed u=0. Removing its vertex does not change this degree. The remainder is an affine-line bundle over Y in weighted stack charts, with rational Thom isomorphism H_{2j}(Y)(1) ≅ H_{2j+2}^{BM} for homological Tate conventions. Indeed the chart maps are finite cyclic quotients of line bundles, complex orientations are preserved and rational cohomology of finite stabilizers vanishes in positive degrees. Equivalently use compact-support cohomology and dualize. The isomorphism sends an irreducible cycle to the cone over it up to a positive stabilizer factor, so algebraicity passes. Iterate. A zero-dimensional starting scheme causes no difficulty.

All quasismooth weighted spaces used here have finite quotient charts, hence rational Poincaré duality. On a proper quotient V/G by a finite group the rational homology pushforward identifies invariants with quotient homology by transfer, compatibly with Hodge structures. Algebraic classes downstairs lift to invariant algebraic classes by averaging preimage components and dividing by their generic degrees. Consequently it suffices to prove algebraicity downstairs. This avoids assuming a Chow pullback for an arbitrary singular target.

In dimensions zero and two middle algebraicity follows from points and Lefschetz (1,1) on a resolution. For a quasismooth weighted fourfold of degree n with weights summing to more than n, stack adjunction gives negative canonical class. On the coarse space the canonical divisor plus the effective stabilizer boundary pulls back to that stack canonical class, by the local ramification formula. Remove the common generic ineffective stabilizer if present. The resulting pair is klt by its finite smooth charts and is log Fano. See [weighted adjunction background](https://www.math.ucla.edu/~totaro/papers/public_html/klt.pdf) and [Zhang](https://arxiv.org/abs/math/0408301). A smooth projective resolution is uniruled, so rational middle Hodge algebraicity follows by Conte–Murre, or the H59 D domination by a threefold times a projective line and smooth blowups. In each resolution argument, pull back a cohomology class and push its dual cycle forward using the projection formula and degree one.

## 3. Detecting the original profile

Let V be the rational packet given by the product-one diagonal character and its unit conjugates in primitive cohomology. All its classes remain of middle type by the purity test, so any rational vector in V at Fermat continues as a Hodge vector along any smooth path. Within a block the Fermat monomial of the chosen profile is invariant under product-one mth roots. Permutations contribute the determinant sign on residues, and distinct entries make their signed orbit sum nonzero. Thus averaging over the block group has nonzero coefficient on this monomial. One can use the dual homology basis via Poincaré duality. If needed first allow complex vectors in the complexification of V. The averaging maps are rational, so nonzero response is witnessed by some rational input.

We use this argument also with further quotients of W by groups given below. For these, first project the block invariants down to W, then average there and lift by transfer. These operations commute with parallel transport. Indeed W and the further quotients are fibrewise finite quotients with fixed finite groups after the stated graded coordinate changes. Rational cohomology of the quotient family is the invariant summand of the direct image by proper base change and averaging. This is a local system and the orbit averages are Hodge morphisms. The extra transformations need only lift to X at Fermat to check the nonzero coefficient there.

Once the final quotient has algebraic middle classes, every transported averaged packet vector is algebraic by step 2. To isolate a single Fermat coordinate one may use the whole Fermat diagonal group. For a scaling g with product ξ, transport first along the path ξt from zero, then apply g from X_{ξt} to X_t. Thus every translated initial vector transports to an algebraic vector on the desired path, even when g is not a fibre automorphism. The independent Fermat characters separate individual capped tuples. Permutations give the entire pattern. Taking complex spans suffices since all the averaged rational inputs and their translates give rational classes. This argument requires no algebraicity of parallel transport in general.

## 4. The exact case split

* Two to four blocks give Y of dimension zero or two. Five blocks give a fourfold of weight sum 3n/2.
* Six blocks occur here at n=18. Swap two singleton blocks with distinct entries. They appear in H through their separate nth powers and product. Replace the two coordinates by their sum and product, increasing the weight sum by one. The image is again a weighted hypersurface, now log Fano in dimension four. The swap leaves all auxiliary pairs untouched. At Fermat it lifts to a permutation of the singleton coordinates. Since the entries are different, the transformed term cannot cancel the original term under averaging.
* Seven blocks occur at n=18 with sizes 9,3,2,1,1,1,1. Complete the square in the size-nine variable P: the terms are 9P²−18tPR+z², with R the product of the others. This becomes 9(P−tR)²+z²−9t²R². Pair the first two squares as another uv. The remaining core has weights 3,2,1,1,1,1. Its equation involves the size-three and four size-one variables only through squares. Flip these five signs independently, fixing the new pair, then swap the four squared singleton variables in two disjoint pairs independently. This group acts in the completed coordinates. The invariant polynomial coordinates have weights 6,2,2,4,2,4, summing to 20>18. The new core is therefore a log Fano fourfold. At Fermat every indicated sign change lifts by changing the sign of one original coordinate in that block, since m is even and the E's are unchanged. Each residue e_i+1 in these five blocks is even by the census, so the residue form is fixed including its determinant factor. The four singleton entries are distinct, so the two swaps contribute no cancellation. The two swap generators act on disjoint pairs. Neither changes the centered variable or the other auxiliary rows.

The finite maps used in the last two cases are polynomial quotients by swaps and independent signs. There is no need to lift the centered transformations to the original fibre at nonzero t.

## 5. Status

Weights.py checks the hypotheses above separately for all 40 and 45 profiles and computes their orbit sizes. The counts by number of blocks are 21+19 for degree 12 and 16+14+9+6 for degree 18. This argument, if upheld, reaches all these pure packets without the general CM Hodge assertion. It is not a proof for arbitrary rational classes in mixed packets. The weighted cone step, quotient transfer and changing-coordinate family argument merit independent review. No novelty claim.

# Yang–Mills 874–880 | Joint holonomy tests and seam ordering

19 December 2026. Research derivations following §§839–873. No formal verification. Unit-coupling SU(2), even cubic spatial torus of side L≥4, V=L³ sites and N=3V spatial links. Fix a seam change and the reflected bridge horizon h, 1≤r<h. X and Y denote consecutive active endpoint records as in §864. Set I(f)=Var f(X) and D(f)=E Var(f(X)|Y). All straight holonomies below have one chosen basepoint and orientation per geometric line. Do not count different basepoints on the same line as disjoint observations.

## 874. A seam change exponentially small in volume

Use a Hamiltonian path for the first crossed spanning tree on one route, then close it to a Hamiltonian cycle of length V. Such a cycle exists by scanning the yz rows in a snake reversing y at each new z, traversing successive x rows in alternating directions. Since L is even the final row ends directly across the periodic z boundary from the start.

Write F(x)=Σ_{j≥1}(j+1)² x^j=(1+x)/(1−x)^3−1. The §867 character expansion holds for a simple cycle of any length s. The series of §873 gives b_{j+1}(1)/b_j(1)≤1/[2(j+2)] by comparing terms. With |η_j|≤j+1,
    sup |q_r/b_0−1| ≤ F(4^(−s)).
This bound also holds at radius zero and at h. For s=V the right side is ≤5·4^(−V). Consequently the §841 seam angle has tangent ≤δ/(1−δ) with δ=5·4^(−V), by bounding the standard deviation and mean separately. This is an actual exponentially small angle for one chosen insertion. Reversing the order treats its inverse removal by symmetry of the angle. It leaves the other cycle insertions uncontrolled.

A further bound for the first cycle follows because η_j is the expected initial character given the final endpoint in the one-sided clean path starting with spatial half-weight Ω. For r≥1 the initial slice has four spatial staples and one temporal staple per link. Given the complement, any same-color subset of cycle links is independent with tilt lengths ≤5. In the j representation the mean matrix norm is ≤κ₅^j with κ₅=(√109−3)/10 by the sphere calculation in §873. Multiplying along the path yields |η_j|≤(j+1)κ₅^(js/6), choosing the largest of six colors. A straight cycle allows all s links. This estimates amplitude, not decay in r.

## 875. Conditional regression with a visible exterior

Let R be an exterior part of X and H a collection of holonomies of the hidden links. Suppose every R-conditionally centered reading of (R,H) has squared prediction norm onto (R,Y) at most B times its own squared norm. Put
    V_R=E Var(f|R),  A=E Var(E[f|R,H]|R).
Then
    D(f) ≥ [√((1−B)A) − √(B(V_R−A))]_+².
Indeed write f−E[f|R] as √A times a unit vector u in the reading space plus an orthogonal remainder. With P prediction onto (R,Y), test against (1−P)u normalized. Its inner product with u is at least √(1−B), and its component perpendicular to u has norm at most √B. Apply Cauchy and use that conditioning on (R,Y) only lowers the loss. The A=0 case is trivial. Selection among loop families is permissible if the event choosing each family is measurable from its own exterior, with the choice included in R.

## 876. Higher interaction orders

Decompose g in the product-Haar orthogonal expansion by link supports, g=Σ g_S, with |S|≤d. For inclusion-maximal nonempty supports M,
    D(g) ≥ [θ(1−θ)^12 exp(−12)]^d Σ_{S in M} ‖g_S‖²_Haar,  θ=1/13.
To see this, mark X links independently with probability θ. Condition on the rest of the path including Y. Connected components of marked links under sharing a spatial plaquette are independent blocks. Each S is a union of whole marked components whenever all of S is marked and every exterior neighbor unmarked. This event has probability at least [θ(1−θ)^12]^|S|. In the conditional orthogonal expansion over blocks take the component indexed by those exact blocks. Its top product-Haar projection in S is g_S, since centering subtracts functions missing a block, and no strictly larger original support contains S. The conditional density over S dominates exp(−12|S|) times Haar by successive one-link conditioning. Distinct successful supports give orthogonal block components. Sum and average. For products of k plaquettes d≤4k. This controls combined maximal components only.

## 877. One holonomy with an arbitrary exterior

Let a path of s distinct spatial links have no two sharing a plaquette. Given all path variables except these links, their laws are independent quaternion tilts of length ≤6. By §873 the j-th nontrivial Fourier matrix of their ordered product has operator norm ≤κ^(js), κ=0.781, including inversions and fixed rotations. If ρ is the density of the product relative to Haar, character inversion and matrix coefficient orthogonality give
    ‖ρ−1‖∞ ≤ u_s=F(κ^s),    ‖ρ−1‖²₂ ≤ v_s=F(κ^(2s)).
Indeed dimension j+1 times the squared matrix Frobenius norm is at most (j+1)²κ^(2js), and the uniform bound follows by the analogous trace bound. Both bounds survive averaging over any subset of exterior information. In particular one may retain Y or drop it.

## 878. Arbitrary joint nonlinear readings, including adjacent lines

Take fixed link-disjoint paths as in §877. Links on different paths may share plaquettes. R can contain arbitrary information from X outside their union. Reveal ordered products H_i one at a time and form
    d_i=E[g|R,H_1,…,H_i]−E[g|R,H_1,…,H_{i−1}]
for any g=g(R,H). Set P_i=(R,H_1,…,H_{i−1}). Given P_i, write d_i as a function of H_i and subtract its Haar average to get w_i. The conditional density given P_i is ≥1−u_i, so ‖w_i‖²_Haar≤E[d_i²|P_i]/(1−u_i) by minimizing over constants. Given P_i,Y the density differs from Haar by squared L² norm ≤v_i. Hence
    Var(E[d_i|P_i,Y] | P_i) ≤ v_i ‖w_i‖²_Haar.
The subtracted Haar average is constant given P_i. Since E[d_i|P_i]=0, this variance equals the conditional second moment. Jensen down to R,Y and Cauchy over i now give
    ‖E[g|R,Y]−E[g|R]‖² ≤ B E Var(g|R),
    B=min(1,Σ_i v_i/(1−u_i)).
Use B=1 if any u_i≥1. This argument avoids a joint independence assumption.

All three families of straight lines in both active slices partition their links. A direction crossing another at a vertex shares no link. Thus one may take R empty and all 6L² straight products. At L=32 the upper predictable fraction is below 0.003318 for any square-integrable function of these products. This includes gauge-invariant readings. The same argument works for disjoint open straight segments when each segment is assigned one ordered product.

## 879. Propagation can leave the original loop immediately

For the first-cycle geometry of §867 with a straight winding loop, η_1 at r=1 is not a function of the original holonomy alone. On physical inputs the clean kernel acts by convolution in temporal gauge with spatial half-weights. Cancel the output half-weight. If the ratio were g of that output loop, deconvolve every exterior output link on both sides. This is injective by §873 and commutes with multiplication by g. Thus for fixed exterior input the remaining normalized loop integral would always equal g. To justify pointwise evaluation, the original ratio is continuous with positive denominator. Haar integration over exterior coordinates gives a continuous representative depending only on loop coordinates if the claimed equality holds almost everywhere. After deconvolution the remaining integrals are continuous as well.

Set the output loop links to identity. All input exterior links identity yield field 5 on each loop link, hence expected fundamental character 2m(5)^L with m the axial mean. Negate the four neighboring parallel lines and retain identity transverse links. The field becomes −3, giving 2m(3)^L since L is even. These differ because the derivative of m is a strictly positive variance. This rules out exact representation by that single original loop. It does not rule out accurate approximation by many loops.

## 880. Reapply the test at a variable spatial resolution

Partition every straight line in both slices into disjoint consecutive segments of lengths between s and 2s−1 by using floor(L/s) pieces and distributing the remainder. Let H_s be all their ordered products. This is a coarse record of the whole spatial field. By §878
    B_s ≤ min(1, (6L³/s) F(κ^(2s))/(1−F(κ^s)))
when F(κ^s)<1. The right side tends to zero for s=ceil(c log L) with c>3/(2 log(1/κ)), e.g. c=7, for sufficiently large L. One can choose aligned partitions and coarsen by joining segments, so products compose exactly.

For the actual centered predictor define γ_s=Var(E[f|H_s])/I(f) when I(f)>0. Sections 875 and 878 give
    D(f)/I(f) ≥ [√((1−B_s)γ_s)−√(B_s(1−γ_s))]_+².
At side 32 with whole lines, γ_L≥0.01 would already force positive relative loss. To make this useful uniformly, prove positive capture on a positive density of radii for each remaining seam, or control those seams directly. This is unproved. Logarithmic segment length ensures strong erasure of the coarse record but does not guarantee that the predictor is still visible there. Local plaquette information may be missing. No volume-uniform gap or continuum claim follows.

Wilson-874-880.py checks the rational majorants and the Hamiltonian construction on four finite tori. The tabulated bounds come from the inequalities, not field simulations.

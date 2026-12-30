# Yang–Mills 867–873 | Quadratic plaquettes and winding holonomies

19 December 2026. Research derivations, not formally verified. Same fixed-horizon reflected Wilson bridge as §§839–866, SU(2) at unit coupling, even spatial periods at least four. X and Y are the active pair of endpoint slices at clean radii r and r+1, 1≤r<h. Write D(g)=E Var(g(X)|Y), I(g)=Var(g(X)). The target remains a uniform accumulated relative loss for the actual seam ratios q_r. Haar measures are normalized.

## 867. A winding component of an actual seam ratio

Use the crossed additions after removing all straight temporal terms. On one route choose a spanning tree containing all but one edge of a straight spatial winding cycle of length L, then insert that last edge. Before insertion every route is a forest. The tree integrates to constants by leaf integration. The two active endpoints are independent in the pre-change reflected law, and each separately admits a center cut (negate the links crossing a fixed transverse dual plane). Spatial plaquettes stay invariant.

Write Ω for the spatial half-weight, K for one clean transfer, χ_j for the character of Sym^j of the fundamental representation (dimension j+1), and W for the cycle holonomy. Put
    b_j(t)=∫ exp(t Re g) χ_j(g) dg /(j+1),
    η_j=K^r(Ω χ_j(W))/(K^r Ω).
Here Re is the scalar part of the unit quaternion. With b_j=b_j(1), the cycle insertion gives
    q_r = b_0 Σ_{j≥0} (b_j/b_0)^L η_j ⊗ η_j.
Indeed integrate off-cycle leaves first. Along the cycle the kernel on successive temporal gauge vertices is the central convolution exp(Re g) translated on the left and right by the two spatial links. Taking the trace of the product closes the cycle. The j block contributes b_j^L times the two characters of the two holonomies, since left and right multiplication act on opposite matrix indices. Divide by the L−1 earlier tree factors b_0, then propagate both endpoints. See §873 for coefficients.

Odd j change sign under a center cut at either endpoint. Clean transfer commutes with this cut and is injective on physical functions. In fact its convolution part has strictly positive products of b_j as eigenvalues on matrix coefficients, gauge averaging fixes physical inputs, and Ω is positive, gauge invariant and invertible at finite volume. Thus η_1 is nonzero. By the identical independent endpoint laws, the odd component has squared norm at least
    b_0² (b_1/b_0)^(2L) ‖η_1‖⁴,
since cross inner products are squares. This component is orthogonal to all contractible-loop functions. It has strictly positive D by positivity of the joint density, and its residual after conditioning on Y is still odd under a joint X,Y cut at one endpoint. No uniform fraction follows. The independent endpoint symmetry used here is specific to the pre-cycle step.

## 868. Quadratic extension of §861

Let Z_p be the normalized unoriented spatial plaquette trace on X. For
    g = constant + Σ a_p Z_p + Σ b_pp Z_p² + Σ_{p<q} b_pq Z_p Z_q
put θ=1/13, u=θ(1−θ)^12 and λ=0.027 (the one-link covariance lower bound of §861). Then
    D(g) ≥ u exp(−24)/16 Σ b_pp² + u² λ² exp(−72)/16 Σ_{p<q} b_pq².
These small absolute constants do not control I(g). The linear coefficient bound from §861 cannot simply be added.

Select each X link independently with probability θ and retain it only if no other selected link shares a spatial square. There are at most 12 neighbors. Each link survives with probability ≥u, each nonadjacent pair with probability ≥u². Condition on all path variables except the survivors, including Y. All survivors are independent with quaternion tilt fields of norm ≤6. Each has covariance ≥λ times identity and density ≥exp(−12) relative to Haar. The latter bound persists under partial conditioning by averaging. Orthogonal decomposition under this conditional product law separates the following contributions.

**Two distinct free links.** For nonadjacent surviving i,j the component centered separately in both variables is
    (x_i−μ_i)ᵀ A_ij (x_j−μ_j),  A_ij=Σ_{p∋i,q∋j} b_{pq} s_{pi} s_{qj}ᵀ,
where each staple s is a unit quaternion vector and μ is the conditional mean. Its variance is at least λ²‖A_ij‖_F². The matrix depends only on nonsurvivors. For any one target pair, compare the unconditional expectation of its matrix norm squared to averaging the at most six staple links of that pair with independent Haar, costing exp(−72) by successive density bounds.

Under that partial Haar average the target rank-one term has norm one before its coefficient and is orthogonal to every other term. To see this, its odd link set is the symmetric difference of the two square boundaries minus i,j, of size four or six. A nonzero cross term would require the other odd set to contain this one by sign symmetry. Their difference then has at most two links and is a mod-two cycle, hence empty. Equal boundaries of different pairs would leave a closed surface of at most four distinct squares. Each edge of one square needs a different neighboring square, requiring at least five. Thus E‖A_ij‖² is ≥exp(−72) times the largest coefficient squared, hence ≥exp(−72)/16 times their squared sum.

Every distinct p,q admits nonadjacent pivots. Take i in p outside q. If i is parallel to q's plane and in it, only two coplanar incident squares can share q edges. If parallel outside it, only a normal shift can reach q. If perpendicular, only the two q edges through the intersection vertex can participate. Choose j in q outside this neighbor set. Counting each pair at least once proves the mixed bound.

**One free link.** Its component is a centered linear plus quadratic polynomial with quadratic matrix B_i from products of two squares both containing i, including the diagonal. Conditional averaging of the other free links can add only constant and linear terms. Comparing i to Haar costs exp(−12). By odd symmetry and the fourth moments on S³, variance is at least exp(−12)‖B_i^0‖²_F/12 for traceless part B_i^0. For a chosen p through i, average one of its staple links under Haar at a further cost exp(−12). Its traceless projector s sᵀ−Id/4 has squared norm 3/4 and mean zero. Other incident staples are disjoint, so all other terms are constant or linear in this staple, orthogonal to the projector. Taking the maximum over four choices and counting each square four times proves the diagonal coefficient. The two orders add by conditional orthogonality.

## 869. Direct attenuation of matched winding traces

For a unit quaternion tilt of length t≤6, let m be the mean axial coordinate. Integration by parts gives 3m=t(1−E v²)≤6(1−m²), so m≤κ=(√17−1)/4<0.781. Two straight winding loops of length L in separate active endpoints have 2L links with no common action plaquette at these clean radii. Given all other variables, their independent mean matrices have norm ≤κ. Hence the product of their normalized traces has conditional mean given Y bounded in absolute value by κ^(2L). Section 873 treats arbitrary nonlinear readings of these same loops.

## 870. A length-independent relative estimate

Suppose k loop holonomies admit one distinct pivot each traversed once, absent from the other loops, with no two pivots sharing a plaquette. For any square-integrable function g of those holonomies,
    D(g) ≥ exp(−12k) I(g).
Given all path variables except the pivots, the induced joint density relative to product Haar lies between (exp(−6)/b_0(6))^k and (exp(6)/b_0(6))^k. Indeed exp(±t)/b_0(t) attain their respective extrema at six by differentiating and using |m|≤1. Fixed left/right translations and inversions preserve Haar. The same bounds hold conditionally on Y and marginally. Compare variances by minimizing squared distance to constants. This is uniform in loop lengths for fixed k.

## 871. Interaction orders

Let P_i integrate link i given the entire remaining path. For any random independent set C of the spatial link conflict graph chosen independently of the fields define
    B_j=Σ_{independent S, |S|=j} Pr(S⊂C) ‖∏_{i in S}(1−P_i) f‖².
On C the projections commute. A centered product component of order s contributes binomial(s,j) times its energy to order j. Hence D(f)≥B_1−B_2+…−B_{2m} by the alternating binomial identity, with coefficient 1−binomial(s−1,2m) for s>0. Independent thinning gives D≥max_{0≤t≤1}(t B_1−t² B_2). If f is a sum of products of at most k plaquettes, s≤k. Choosing a uniform color yields D≥Σ_i ‖(1−P_i)f‖²/(6k). This needs a lower bound on the summed energy to give relative loss.

## 872. Why a fixed list of probes cannot suffice for all readings

On a fixed finite Wilson bridge the space of functions of a single plaquette trace is infinite dimensional by full support. Imposing centering and orthogonality of f−E[f|Y] to a finite list leaves an infinite-dimensional kernel. Take an orthonormal sequence in it. The conditional prediction operator is compact since its density ratio is continuous on compact spaces, hence its image norms tend to zero. The sequence has D tending to one while every listed probe misses it. This does not construct a seam ratio or exclude tests adapted to f.

## 873. Reapply the estimate to arbitrary functions of two long loops

Here are details of the harmonic calculation. The SU(2) matrices on homogeneous polynomials of degree j have distinct torus weights j,j−2,…,−j, connected by the raising and lowering actions, hence are irreducible. Their characters are sin((j+1)θ)/sin θ for Re g=cos θ. Haar averaging of matrix coefficients gives the orthogonality relations by projection onto intertwiners. Their span is dense since products of fundamental coefficients decompose into these representations (the character recursion χ_1χ_j=χ_{j+1}+χ_{j−1}), and coordinate polynomials are dense. A scalar convolution acts by its character integral divided by dimension.

Using Haar angle density 2 sin²θ/π and expanding exp(t cos θ) in Fourier series gives
    b_j(t)=Σ_{a≥0}(t/2)^(2a+j)/(a!(a+j+1)!).
Indeed the angle integral subtracts Fourier coefficients j and j+2 then divides by j+1. All are positive for t>0. The ratio b_{j+1}/b_j is the logarithmic derivative of b_j/t^j by the series. Up to a constant this latter function is the tilt partition integral on the sphere in dimension 2j+4, as follows by integrating the axial density proportional to (1−x²)^(j+1/2). The same integration by parts as §869 yields ratio ≤κ for t≤6. At zero use continuity of the coefficients. Thus convolution by any translated normalized tilt has mean-zero L² norm ≤κ. Inversion and rotations do not affect this bound.

Condition on the complement of the two straight loops as in §869. For each loop its holonomy has a convolution density of L independent tilts. Each factor has squared L² distance from 1 at most sup density minus 1, bounded by exp(6)/b_0(6)−1<20. Contract the interior L−2 factors on mean-zero functions and apply Cauchy to the two end factors. The density differs uniformly from 1 by at most u_L=20(0.781)^(L−2). The two-loop density differs from product Haar by at most ε=(1+u_L)²−1. Averaging preserves this both given Y and marginally.

Subtract the product-Haar mean of g. Then |E[g|Y]|≤ε‖g‖_Haar and I(g)≥(1−ε)‖g‖²_Haar. In particular for ε<1,
    Var(E[g|Y])/I(g) ≤ ε²/(1−ε) ≤ (ε/(1−ε))².
At L=32 the last bound is below 0.000617. Thus every nonconstant reading of those two straight holonomies loses more than 99.938% of its variance. This concerns a specified pair, not arbitrary superpositions across many loops.

**Next obstruction.** The propagated functions η_j in §867 depend on the rest of the slice. For any approximation g in the two-loop class with centered error ≤δ√I(f), the triangle inequality gives √(D(f)/I(f))≥[√(1−B)(1−δ)−δ]_+ with B the predictable fraction bound capped at one. A useful uniform approximation across enough radii and seams has not been proved. Neither a volume-uniform gap nor continuum existence follows.

**Checks.** Wilson-867-873.py enumerates distinct square pairs on periods four and six, checks pivot geometry and mod-two uniqueness, and uses rational majorants for §873. These checks do not simulate the Wilson field.

# Yang–Mills §§1513–1524 | Conditional refinement on the rational slow-mode dictionary

## Combined analysis

There are two routes. A and E eliminate stationary data from a finite matrix spectral test, with additive error selectable below the physical scale. Separately, §1507 gives a rational dictionary using stationary data with an error relative to dissipation. The following argument transfers a second refresh to that entire gauge-invariant dictionary. It uses the true Wilson law. Its price depends on the local polynomial degree. It does not supply a continuum lower bound.

## Additional paper theorem | A second refresh using the gauge orbit of a vertex

Use stationary finite spatial SU(2) Wilson theory with normalized trace and periods ≥6. Let n=3V, β>0, 0<δ<1, c=1−δ. Use §1507's per-link positive truncation with

    d = ceil(2(e−1)β + log(n/δ)).

Write f=P/Z_d where numerator and positive row denominator each have degree ≤d per link, and f is gauge invariant. Centering in π preserves this class. Select any directed spatial link X out of vertex v, reversing its orientation locally if necessary. Let U be the other current links, Y both adjacent slices and temporal connectors. Write W for the five other spatial links at v. Define

    m=E[f | U,Y],  b=E[f | U outside W,Y],
    S_X=E(f−m)²,    J_v=E(m−b)²,
    l_d=min over 0≤j≤d of β^j/[2^j (j+1)!],
    α=½ c² exp(−72β) l_d².

Then for every such f,

    D(f)=‖f‖²−‖Af‖² ≥ S_X+J_v ≥ (1+α) S_X.

The left inequality follows from orthogonal conditional differences and the fact that Y contains the forward slice. The proof below is local in the six links at v. It allows arbitrary dependence on all the remaining links. Unlike the §1512 grid argument it requires no square-free restriction. For fixed local degree and tolerance the factor has no explicit volume dependence. The degree required by this coverage proof grows with volume.

### 1. Produce an angular family from the second refresh

Hold U,Y fixed for now. The conditional law of X on the unit three-sphere has density proportional to exp(β X·(h+s)). Here h is the sum of the four spatial staples, |h|≤4, and s is the sum of two transported time neighbors, |s|≤2. Denote f with these U fixed by F(X).

For a Haar vertex rotation g, change all six spatial links at v, holding Y fixed. This is a change of variables in the spatial integral. All spatial action terms are invariant. At most twelve temporal plaquettes change by at most 2β each in the log weight. Thus the transformed joint law has density relative to the old law at most exp(24β). The predictor b is unchanged. After the rotation, substituting the rotated X back into the integral defining m cancels the spatial rotation by gauge invariance of f. Only the temporal vector rotates. Hence with r=|s| and ω uniform on the unit sphere,

    J_v ≥ exp(−24β) E ∫ |M(ω)−b|² dω,
    M(ω)= ∫ F(x) exp(β x·(h+rω)) dx / ∫ exp(β x·(h+rω)) dx.

All sphere measures are normalized Haar. For r=0 the integrand is independent of ω. The argument uses the averaged squared error, not an assumption that rotations preserve the conditional law with Y frozen.

### 2. Recover polynomial information without dropping the denominator

For r≥1 let T_r have kernel exp(β r x·ω). On degree j spherical harmonics its eigenvalue is at least (βr)^j/[2^j (j+1)!]. Indeed the jth Taylor term acting on a traceless symmetric tensor gives this value by sphere moments. The surviving contractions pair all j indices across the two tensors, giving j! pairings divided by 4·6···(2j+2). Each remaining Taylor kernel is positive semidefinite by its tensor representation, and rotation invariance preserves harmonic degrees. The constant case uses the zeroth term.

Put H=(F−b) exp(β x·h) and let P_d be Haar projection to degrees ≤d on this link. The normalizer in M is at most exp(6β). Therefore

    ∫ |M−b|² ≥ exp(−12β) l_d² ‖P_d H‖².

Test P_d H against the polynomial Z_d(F−b). By positivity and Cauchy,

    ‖P_d H‖ ≥ exp(−4β) (min_X Z_d / max_X Z_d) ‖F−b‖.

In §1507 the truncated row lies between c times the exact row and the exact row. Changing one link varies each exact integrand by a factor at most exp(2β), including before connector averaging. Thus the ratio above is at least c exp(−2β). Together the last estimates give

    ∫ |M−b|² ≥ c² exp(−24β) l_d² Var_Haar(F).

### 3. Cost of the radius condition and comparison

Freeze all spacetime links except the single time-one neighbor entering s. Its full conditional density is at least exp(−12β) against Haar. The hemisphere with nonnegative dot product against the other transported neighbor gives r≥1. Since Var_Haar(F) depends only on U, retaining that hemisphere costs at most a factor 2 exp(12β). Finally the conditional X density is ≤exp(12β), so S_X≤exp(12β) E Var_Haar(F). Combining with the cost of the vertex rotation proves the stated α.

### 4. What composes

For any convex mixture of such individual link choices the lower bounds average, even with overlapping stars. They may not be summed at unit weight without a separate comparison. For any nested sequence of further reveals the later orthogonal increments in D can be retained, counting the star increment once. The comparison above is for the original measure. A bound for the surrogate in D must use its own conditional expectations.

In particular define s as the infimum of the convexly averaged S_X over unit π-centered dictionary vectors. For the spectral edge d_* = 1−‖A‖² on the centered gauge-invariant sector, §1507 and the projection argument in D give

    d_* ≥ min{1−exp(−2aE), (1+α)s/(1+κ)},   κ=δ² exp(2aE)/(4c).

Here s and α are separate. The argument improves a given floor and does not establish one of order a. In fact a uniform average over all links can have cost O(1/V) on a localized test if it belongs to the dictionary. A block or symmetry-sensitive bound is still needed. The factorial degree loss and exponential coupling loss also preclude claiming uniform gain.

## Verification status

Orbit1524 verifies two scalar steps only. The analytic argument above, including the angular reduction, needs independent review. The six reports follow with their respective hypotheses. The ledger distinguishes selected Lean checks from remaining obligations.


# §§1513–1514 | Removing the stationary denominator

## §1513. Exact local measure

Use the finite spatial SU(2) Wilson setting of §1507. Normalize the Haar ground state φ to unit norm, let w be the spatial half-weight and k the temporal exponential averaged over connectors, before dividing by the top eigenvalue λ of wkw on Haar. The following equations use the same constants throughout:

    μ(dx)=w(x)² dx,     Z=φ/w,      π=Z² μ,     ν=Z μ,
    K P(x)=∫ k(x,y)P(y) μ(dy),      K Z=λZ.
    A f=K(Z f)/(λ Z).

Indeed multiplication by w takes K unitarily to the Haar transfer. Multiplication by Z takes L²(π) unitarily to L²(μ), sends the constant to Z, and conjugates A to K/λ. Both weights are gauge invariant and preserve the neutral sector. Thus for P=Z f,

    Eπ f=⟨P,Z⟩μ,      D(f)=‖P‖²μ−‖KP‖²μ/λ².

The measure μ is the ordinary local spatial Wilson weight, with no stationary ground state. The centered condition removes the top eigenvector. For a general conditioning record U on that slice, the residual after predicting f from U is exactly

    inf_b ‖P−Z b(U)‖²μ.

Thus on each conditional fiber the direction removed is Z, generally nonconstant. This obstructs simply applying a centered polynomial refresh under μ. For an independent spatial color the underlying μ conditionals factor into single-link tilts. The extra direction Z need not factor.

The row polynomial Z_m in §1507 obeys cZ≤Z_m≤Z, c=1−δ. For the rational observable f=P/Z_m the exact transformed norm uses μ'=(Z/Z_m)² μ and the exact energy above uses (Z/Z_m)P in place of P. For each conditioning record on the slice,

    inf_b ‖P−Z_m b(U)‖²μ ≤ Eπ Varπ(f|U) ≤ c⁻² inf_b ‖P−Z_m b(U)‖²μ.

This is a single global comparison, without raising c⁻² to a power equal to the number of links. It does not include adjacent slices in U. It follows by minimizing over the same predictors in both norms.

## §1514. A different finite matrix with no stationary moments

Truncate the *unnormalized* k by the positive Taylor scheme in §1507, with degree m and relative tolerance δ. Call the resulting kernel k_m. Here we deliberately omit row normalization. Before connector averaging every term of the shifted exponential series is a positive semidefinite kernel, since n+∑ x_e·y_e is a Gram kernel and integer powers are tensor products. Each term commutes with simultaneous gauge action on the two inputs. Averaging on one side is thus orthogonal compression to gauge invariants and preserves positivity, including for the discarded tail. These statements hold also for symmetric per-link cutoffs obtained by retaining a product of truncated series. Consequently

    0 ≤ K−K_m ≤ δλ Id.

The upper bound follows by integrating the pointwise kernel bound against |P(x)P(y)| and using ‖K‖=λ. This does not assert K−K_m≤δK. The entire spectral window of K/λ above r>0 is within operator norm δ/r of the polynomial range in the following sense. For v in that window put h=λ K⁻¹v there. Then ‖v−K_m h/λ‖≤δ‖v‖/r. In particular this holds for the centered slow space under the exact unitary. Projecting off Z preserves the error but may leave the polynomial range.

Write k_m(x,y)=Φ(x)·Φ(y) using the finite invariant polynomial features. The nonzero spectrum of K_m is that of ∫ΦΦᵀ dμ by interchanging the two factors of the feature map. For a sector containing the ground state, restrict features by orthogonal symmetry projection if needed. One can eliminate even the spatial exponential integrals. Write N for the number of spatial plaquettes with normalized traces t_p, and μ=e^(−βN) exp(β∑(1+t_p))dx up to a common scalar. Replace this second exponential by its degree-l series with relative tolerance η. It suffices to take

    l=ceil(2(e−1)Nβ+log(1/η)),    m=ceil(2(e−1)nβ+log(1/δ)).

The bound follows from the Poisson exponential moment at 1. Denote the resulting measure by μ_l. Then (1−η)μ≤μ_l≤μ and the same sandwich holds for the feature Gram matrices by integrating squared linear combinations. All entries of G=∫ΦΦᵀ dμ_l now use finite polynomial integrals against product Haar. For unit quaternions, odd coordinate moments vanish and the moment with exponents 2a_i is ∏(1/2)_(a_i)/(2)_(∑a_i) in rising factorial notation, by normalizing an isotropic Gaussian. This also evaluates connector averages. Common positive scalars can be dropped for the eigenvalue ratio. The matrix may be extremely large.

Let λ_j be the descending eigenvalues of K and θ_j those of G with zeros appended. Min-max first for the kernel then for the Gram gives, with ρ=δ+η−δη,

    0 ≤ λ_j−θ_j ≤ δ(1−η)λ+ηλ_j ≤ ρλ.

In particular θ₁≥(1−ρ)λ. Writing λ₂/λ=(θ₁/λ)(θ₂/θ₁)+(λ₂−θ₂)/λ bounds both signed differences by ρ. Therefore

    |(1−λ₂/λ)−(1−θ₂/θ₁)| ≤ ρ.

This additive comparison uses no prior lower bound on either gap. In fixed physical units δ=η=a² for small dimensionless spacing a gives an o(a) error with logarithmic extra total degrees. The same truncation can use a union bound over separate plaquette and link tails to control local degrees. The row-normalized comparison of §1508 instead allows fixed tolerance and needs stationary moments.

The remaining problem is a uniform order-a separation of the top two eigenvalues of this explicit family. The matrix construction makes that question independent of unknown stationary inputs. It supplies neither the separation nor a bound on effective interaction order. All results in this branch are paper arguments.


# §§1515–1516 | Two different spatial tensor ranks

Paper argument in the finite stationary SU(2) setting of §1507. Write n=3V, c=1−δ, 0<δ<1. Use the positive joint truncation by total degree m and per-link degree d of §1507. The first result concerns its kernel before row normalization. The second concerns numerators in its actual normalized range.

## §1515. Kernel cut bound

Partition spatial links into L and R. Keep both times of each link together. Let b count spatial vertices incident to both parts. The connector-averaged polynomial kernel q has a separated expansion across (x_L,y_L) versus (x_R,y_R) of rank at most

    (m+1) [(6d+1)(6d+2)(12d+3)/6]^b.

Indeed expand the two sides separately with local Taylor orders ≤d. Group the left terms by total order j, pairing them with the right sum up to m−j. Integrate all nonshared vertex connectors locally. At each shared vertex the left polynomial in its unit quaternion has degree ≤6d because each incident link supplies at most d factors, each linear or constant in that connector. On the three-sphere the dimension at degree ≤6d is Σ_{l=0}^{6d}(l+1)² = (6d+1)(6d+2)(12d+3)/6. Expand in an orthonormal polynomial basis and integrate shared connectors by matching indices. With no total cutoff, omit the factor m+1. This argument controls the local kernel. Integration against the stationary weight or division by the row sum can change the rank.

## §1516. Some centered numerators require exponentially many separated terms

Take β≥1 and a torus of even side lengths ≥6. Use m=ceil(2(e−1)nβ+log(2/δ)), p=ceil(8(e−1)β+log 100)+3 and d=max(p,ceil(2(e−1)β+log(2n/δ))). These are valid §1507 cutoffs. In opposite halves along the third axis choose r=floor(V/64) disjoint xy plaquettes on each side plus one extra on the left. Use stride two in x and y and alternate the exposed horizontal edge by z layer. No two exposed links share an action plaquette. Let L,R contain their respective plaquettes.

For each plaquette let t be its normalized trace and a=√2 T_p(t), with T_p(cos θ)=cos(pθ). Label the paired readings a_i,b_i and the extra a_0. Form

    P=(s+t₀ a_0) ∏_{i=1}^r(1+a_i b_i).

Choose real s,t₀ with s²+t₀²=1 to enforce ∫P/Z_m dπ=0, a single homogeneous condition. P has degree ≤p per link and ≤4p(2r+1)≤m in total. In fact p≤23β and V≥216. This numerator occurs in the polynomial feature span: each allowed monomial has positive diagonal coefficient in the ambient dot-product expansion before gauge averaging. Averaging projects the span onto invariants, retaining P. The normalized operator has range equal to the feature span divided by Z_m since the stationary density is everywhere positive and the Gram matrix on independent features is invertible. The plaquettes are neutral.

Up to fixed common normalization, π=Z ν and ν=wφ dx, with Z=φ/w from the ground-state equation, w the spatial half-weight. Hence

    ‖P/Z_m‖²_π = ∫ |P|² w² (Z/Z_m)² dx,     1 ≤ Z/Z_m ≤ 1/c.

Under w² dx freeze all links except the exposed ones. The remaining conditional law is a product of Haar tilts exp(h·u) with |h|≤4β. Each t is a unit linear projection of its quaternion. For the two functions (1,a), the conditional Gram eigenvalues lie in [0.99,1/0.99]. Indeed replace the tilt by exp(−|h|) times the Taylor sum of exp(|h|+h·u) to degree p−3. Its relative error is ≤0.01 by the Poisson tail bound of §1507. Against this polynomial weight the normalized Gram is exactly identity: at fixed t=cos θ averaging a degree p−3 polynomial over perpendicular directions gives a polynomial of degree ≤p−3 in t. Multiplication by the Haar factor sin²θ gives frequencies ≤p−1, orthogonal to cos(pθ) and cos(2pθ). Comparing normalized measures proves the claim.

For each frozen exterior the left and right product Gram matrices therefore have eigenvalues between 0.99 raised to their respective numbers of exposed links and the reciprocal. In orthonormal coordinates the kernel P across the two groups is the product of the left feature map, an isometric coefficient embedding (the extra factor has unit coefficient norm), and the right feature adjoint. Its 2^r nonzero squared singular values are each between 0.99^(2r+1) and 0.99^(−2r−1). A sum U of R₀ separated terms on the original cut retains rank at most R₀ after freezing. The best rank approximation inequality gives, after integrating the exterior and comparing the weights,

    ‖(P−U)/Z_m‖²_π / ‖P/Z_m‖²_π ≥ c² [1−R₀ 0.99^(−4r−2) / 2^r].

Thus relative error ≤c/2 requires R₀≥(3/4) 2^r 0.99^(4r+2). This applies to separated numerators with the prescribed common denominator. It does not bound rank after an arbitrary additive recentering or complexity of a circuit with products. The constructed high harmonics are not shown to be slow. Compression for physical purposes must exploit spectral selection or another notion of complexity.


# §§1517–1518 | Explicit weak-coupling cost for the additional refresh

## 1517. Using both temporal links

In the regular even-period geometry of §1512 take β≥1, B=1+6β, d=1/(100B). For square-free grid polynomials of degree ≤K the same refresh operators satisfy

    S+(J₀+J₁)/2 ≥ (1+d^(1100K)/(2K)) S.

This is a conservative polynomial in inverse coupling for each fixed K. The proof changes the conditioning used to estimate the costs, leaving the costs themselves unchanged. It is a paper proof.

For each exposed X_i free the horizontal links above AND below it in time. Given everything else the triples are independent by the same plaquette incidence check as in §1512. With connectors frozen denote the two transported unit quaternions by q,p. Write v for the unit reading vector determined by W_i, and h for the remaining three staples. The conditional mean of t_i is

    μ=v·M(s),   s=v+h+q+p,   M(s)=E_s X,   density ∝ exp(β X·s).

Here |h|≤3. On additionally freeing W_i, v ranges over the sphere by a Haar isometry and h is unchanged. The following estimates are uniform in the exterior.

1. With v fixed the variance of μ over q,p after integrating X_i is ≥d^1100.
2. With v free the average over q,p of the variance in v given q,p after integrating X_i is ≥d^1100.

### Proximity to a mode

Use normalized product Haar and chordal distances. In either joint law on q,p or q,p,v, log density is 6β-Lipschitz per coordinate by the six touching plaquettes, also after integration. Within 5d per coordinate of a maximizer the density is ≥exp(−1) times its maximum, hence ≥exp(−1). In the second law the conditional v density there is also ≥exp(−1) since its normalizer is at most the joint maximum. A cap of chord radius ρ≤1 has Haar mass ≥ρ³/10 by integration in the round angle.

Within 4d of each maximizing q,p their sums cover a Euclidean ball of radius η=d⁴. Indeed rotate one by ≤2d so the mutual angle lies in [2d,π−2d]. The sum y then has |y|≥d and the half-difference has length ≥d. Write the pair as y/2 ± sqrt(1−|y|²/4)e with e a unit normal to y. For |y'−y|≤η replace e by its normalized projection perpendicular to y'. Its change is ≤4η/d, and the square root changes by ≤2η/d. This proves the assertion.

### Variation of the reading

On |s|≤6, M'=β Cov_s(X) ≥ β/(8192 B²) Id ≥ d³ Id by §1431. Also ‖M'‖≤β and ‖M''‖≤8β² by the centered third moment. Consequently μ is at most 2B-Lipschitz per coordinate, and its second derivative along a unit-speed great circle in v is bounded by 100B².

For estimate 1 take two sums within the ball differing by η v. Then μ differs by ≥d³η. For estimate 2 fix v at its maximizing value. The available s ball contains a center s₀ with r=|s₀|≥η/2 and margin η/4 (move its original center radially outward by η/2). On this radius M(s)=L(|s|²)s and L≥d³ by the transverse derivative bound. The tangential gradient in v at fixed q,p is

    (L+2(v·s)L') (s−(v·s)v),

where the prime denotes differentiation in squared radius. Choose two s at radius r by shifting the polar angle from v by χ and 2χ toward the equator from the nearer pole, continuing through the equator if necessary, with χ=η/100. They stay inside the ball since r≤6. Throughout this angular interval the sine is ≥χ/2. Thus their values of v·s differ by at least ηχ²/4, and both transverse lengths are ≥ηχ/4. An affine function L+2tL' at two such arguments |t|≤6 must have maximum absolute value ≥Lηχ²/48 by eliminating its slope. Hence at one choice the tangential gradient has norm ≥d^32. Move v along that gradient through angle d^36. The second derivative bound yields a difference ≥d^70 at the same q,p.

In each case take caps of radius ρ=d^75 around the test points. The differences stay ≥d^70/2 by Lipschitz continuity. In case 1 use two independent samples of q,p. In case 2 use a single q,p and two conditionally independent v readings, with joint density at least exp(−2) on the specified caps. Half the expected squared difference in either case is at least exp(−2)(ρ³/10)^4 d^140/8 ≥ d^1100.

## 1518. Transfer to the refresh estimate

With both neighbors free, conditional product orthogonality compares E p(μ)² to E p(t)² for every square-free p of degree ≤K−1, since the means agree and each variance ratio is ≥d^1100 by estimate 1 and |t|≤1. The resulting factor is d^(1100(K−1)). In the single-W refresh, ∂_i f(μ) excludes μ_i and does not involve either temporal link of index i. Estimate 2 therefore supplies a further d^1100. Sum these costs and use the same parity count as §1512 to obtain the claim.

One can retain more information. Put H_j equal to the sum over i of the expected conditional squared order-j components of ∂_i f(t) in the independent triples. The same proof gives

    ⟨f,(J₀+J₁)f⟩ ≥ K⁻¹ ∑_j d^(1100(j+1)) H_j.

Since ∑ H_j≥⟨f,Sf⟩, Jensen permits replacing the exponent K by 1+∑j H_j/∑H_j for positive total. The prefactor still uses K. The gain remains very small, and neither the full rational dictionary nor repeated refinement follows from the square-free argument.


# §§1519–1520 | A local three-slice measure and orthogonal block gains

## 1519. Preserve spatial conditional independence at all scales

Work in the finite stationary setting of §1507, with n spatial links, outer slice and connector records Y on both sides of the central slice X. Keep δ in (0,1), c=1−δ. Use only the per-link cutoff p=ceil(2(e−1)β+log(n/δ)) of §1507. For a link inner product t use

    k_p(t)=exp(−β) ∑_{j=0}^p [β(1+t)]^j/j!.

Write μ for the true three-slice law with connectors included. Form an unnormalized measure M by replacing every temporal factor exp(βt) between these slices by k_p(t). The Poisson bound on each side gives c² ≤ dM/dμ ≤ 1. The comparison is paid once. There is no dependence on the number of refinement levels in this factor.

Let ν=wφ dx as in §1507. Multiplying the two neighboring joint laws and dividing by the central marginal φ² dx shows that M has density proportional to

    ν(dx₋) ν(dx₊) dh₋ dh₊ w(X)² dX ∏_{e,±} k_p(X_e · V_e^±).

Thus the central ground state cancels. Given Y and all links outside a block, its conditional law uses only the spatial plaquettes touching it and one-link factors. Blocks with no common plaquette are then independent. This statement concerns the measure. The rational observables themselves can be nonlocal. In particular the conditional expectation of P/Z_p generally still requires a block integral with the denominator inside it. The outer law and Z_p still require stationary data.

Take nested sets of central links B_0=∅ ⊂ B_1 ⊂ ... ⊂ B_N. One possible schedule leaves separators between dyadically merged blocks, deleting separators only on the next merge. Put F_j=σ(Y,X outside B_j), h_j=E_M[f(X)|F_j]. Use unnormalized squared norms and write Var_M(f)=inf_t ∫(f−t)²dM. Then

    S_j(f)=‖f−h_j‖²_M,     S_{j+1}=S_j+‖h_j−h_{j+1}‖²_M,
    S_N(f) ≤ inf_g ∫(f(X)−g(X₊))² dμ = D(f).

These are orthogonal differences of nested conditional projections. Any family of trial functions at step j may be made into certified tests by taking F_j-measurable readings and subtracting their F_{j+1} predictions. Squared projections of f onto their span lower bound that increment. Across levels these estimates add directly, even if the rational dictionary has extremely high order. Within a level use the joint Gram matrix or an upper frame bound. Reusing a prediction difference twice is invalid.

If increments are at least δ_j S_j/(1+ε_j) on a common subspace for j≥1, with nonnegative parameters, then

    S_N ≥ S_1 ∏_{j=1}^{N−1} (1+δ_j/(1+ε_j)).

This is an optional sufficient recurrence. The additive sum remains valid when S₁ has a kernel or when different modes are detected at different levels. A uniform positive relative gain cannot persist indefinitely since S_N≤D.

## 1520. One comparison cost for the entire rational dictionary

Let s∈[0,1] be any proved lower bound S_N(f)≥s Var_M(f) on the full per-link rational dictionary of §1507 with denominator Z_p, including constants. An estimate for the trial sum suffices. With π the true stationary marginal we obtain D(f)≥c² s Var_π(f). Write d=1−‖A‖² on the chosen centered sector. For a>0, E>0 define x=1−exp(−2aE), κ=δ² exp(2aE)/(4c). Then

    d ≥ min{x, c² s/(1+κ)}.

Indeed if d≤x choose a centered unit eigenvector v at the spectral edge, possible by compactness and positivity. Project it in π onto the centered dictionary, getting g with m=‖g‖², e=1−m≤κd by §1507. If m=0 then 1≤κd suffices. Otherwise g=mv+h with h perpendicular to v and ‖h‖²=em. Thus c² s m≤D(g)≤d m²+em. Divide by m to conclude. The bound holds with the same s for any number of scales. It needs a physical-order floor s≳a to be useful for the mass gap.

The spatial refresh construction is therefore well-defined on the full covering dictionary and admits a comparison without repeated measure distortion. This does not establish the uniform floor or carry over the §1512 two-color gain automatically. Local conditional evaluation can still be expensive. D1524.lean checks scalar cancellation, division and iterated growth. The Wilson and conditional projection arguments are paper proofs.


# §§1521–1522 | A rational spectral certificate without stationary moments

## §1521. A Haar Gram matrix and two one-sided errors

Use the stationary finite spatial SU(2) model of §1507. Work in Haar coordinates on the gauge-invariant sector containing the vacuum, also projecting to the neutral sector if desired. Let n be the spatial link count and p the spatial plaquette count. Multiplying the transfer by a constant leaves spectral ratios unchanged. Use half-weight w²=exp(β∑_p(1+t_p)) and temporal exponential exp(z) with z=β∑_e(1+x_e·V_e(y,h)), integrated over temporal connectors h. Write λ₀,λ₁ for the largest two transfer eigenvalues, including multiplicity and padding with zeros if needed. Ground-state conjugation gives the physical one-step gap g=1−λ₁/λ₀.

Replace exp(z) by its degree m Taylor sum as in §1507, with relative remainder ≤δ<1. Each power of z before connector averaging is a Gram kernel of tensor powers of (√n,x). Gauge averaging projects commuting positive operators onto the invariant sector. Hence both the truncated transfer and remainder are positive semidefinite after multiplication on the two sides by w. Moreover the remainder kernel is pointwise at most δ times the original. Testing on the absolute value of a function bounds its quadratic form above by δλ₀ times squared norm. The vacuum realizes the unrestricted top. Thus by min–max the truncated eigenvalues satisfy

    λ_i−δλ₀ ≤ q_i ≤ λ_i,     i=0,1.

The polynomial temporal kernel has features F_α equal to invariant averages of monomials x^α. Average over the neutral symmetry too when restricting sectors. The coefficients are diagonal,

    C_α = ∑_{j=|α|}^m β^j n^(j−|α|) / ((j−|α|)! α!).

Here α indexes the 4n real coordinates. Invariance under simultaneous rotations allows averaging the monomials on both sides independently. Thus q_i are the top eigenvalues of C^(1/2) (∫ F Fᵀ w² dx) C^(1/2), by the two Gram factorizations.

Now replace w² inside this Gram integral by its degree l Taylor sum W_l in β∑(1+t_p) with relative error ≤η<1. The resulting eigenvalues b_i satisfy (1−η)q_i ≤ b_i ≤ q_i by matrix order. Neither integration requires the ground state. From b₀>0, b₀≤λ₀ and b₀≥(1−η)(1−δ)λ₀, obtain

    1−δ−(b₁/b₀)/(1−η) ≤ g ≤ 1−(1−δ)(1−η)b₁/b₀.

For positive tolerances the sufficient cutoffs m=ceil(2(e−1)βn+log(1/δ)) and l=ceil(2(e−1)βp+log(1/η)) follow from Poisson tails. Taking δ,η=o(a) makes the additive loss negligible on the physical scale. This approximation differs from row normalization in §1508 and makes no fixed-tolerance relative gap claim.

## §1522. Rational inertia test

At rational β>0 all entries of H=∫ F Fᵀ W_l dx and C are rational. Quaternion multiplication and conjugation are polynomial with integer coefficients. For every Haar unit quaternion x, monomials with any odd exponent integrate to zero and

    ∫ ∏ x_j^(2r_j) dx = ∏ (1/2)_(r_j) / (2)_(∑r_j),

with rising factorials, by normalizing four independent real Gaussians. This computes connector, vertex and spatial integrals by products of moments. For nonrational β the exact matrix entries are polynomials in β and may be enclosed on rational intervals. A strict certificate with nonzero pivots persists in a sufficiently small interval by continuity.

For rational s>0 and 0≤t<s, certify a positive direction of H−s C⁻¹ and at most one positive eigenvalue of H−t C⁻¹. Exact symmetric elimination with one- or two-dimensional pivots and zero blocks gives these inertia counts. Congruence by C^(1/2) then gives b₀>s, b₁≤t, even when monomials are redundant. In particular

    t/s ≤ (1−η)(1−δ−ca)  implies  g ≥ ca.

The test concerns only local Haar data and the two truncation budgets. It does not require a proposed vacuum eigenvector, a lower gap assumption or uniform mixing. Matrix size can reach binom(4n+m,m), and no family of inertia bounds at physical scale has been proved. E1524.lean checks the scalar lower bound, ratio conversion and physical threshold. The kernel comparison, Haar integration and inertia argument remain paper proofs.


# §§1523–1524 | Audit and the conditional centering obstruction

## §1523. Backfill for the previous two estimates

The §1512 regular-grid argument survives the following checks in the stationary finite spatial setting. The alternating horizontal choices avoid a shared transverse plaquette between neighboring layers on an even cycle. After freezing the connectors, temporal interactions couple an exposed horizontal link only with its own forward partner among the selected forward links. Each vertical test edge influences just its own exposed horizontal edge. The two parity refreshes need not be independent of each other, since their costs are averaged. For the second local variance test, taking |h+q|>1 suffices whenever h≠0. When h=0 the antiparallel value is zero and the parallel value remains strictly positive. The strict difference persists by continuity. Conditional comparison of squares only needs matching conditional means and the two within-family product laws. No independence between the two families is used. This argument uses square-free dependence and cannot be carried verbatim to polynomials divided by a variable denominator.

For §1507 the integrated density ratio is a positive weighted average of the pre-integration ratios. It remains in [c,1]. The conditional covariance bound follows from

    (1−c)² b² − 4c(1−b)(b−c) = ((1+c)b−2c)².

Here b is the conditional mean of the ratio. The projection error uses the original stationary metric, so the approximant must be centered in that metric. For §1508 one should keep joint and marginal measures unnormalized by the same convention. The infimum over constants makes the quotient comparison independent of the two different centering conventions. No estimate of a small physical eigenvalue by an absolute spectral perturbation is needed for this specific row-normalized comparison. A truncation followed by recomputing the ground state is a different construction and needs its own error estimate.

## §1524. A negative control for transferring refresh estimates

Let Z>0, π=Z²μ and f=P/Z, with an irrelevant common normalization. Given frozen variables, write p,q,z for the conditional μ moments of P²,PZ,Z². The unnormalized conditional refresh after the isometry is measured by

    inf_t E_μ[(P−tZ)² | exterior] = p−q²/z.

Integrate against the μ exterior marginal for the total cost. The polynomial P is projected off the line of Z on each fiber. The stationary centering constraint is ∫PZ dμ=0 and does not force q=0 pointwise. Projection off the constant line is valid only with an additional comparison.

For example let X,Y be independent uniform signs under μ, take Z=1+rX with 0<r<1, and P=YZ. This is a centered example since ∫PZ dμ=0. Refresh X at fixed Y. The ordinary polynomial conditional variance is r² while the actual refresh is zero since f=Y. Even arbitrarily small positive r defeats any strictly positive multiplicative transfer for general centered numerators. This is an algebraic negative control, not a Wilson counterexample.

There is an additive comparison. On each fiber the norm of the difference between the two line projections is the sine of their angle,

    s² = 1−E_μ[Z | exterior]²/z.

This follows by diagonalizing on the span of the two normalized vectors, with zero difference if collinear. Taking the triangle inequality on the direct integral of fibers gives

    |√(actual cost) − √(ordinary polynomial cost)| ≤ (∫ s² p dμ_exterior)^(1/2).

If Z lies in [l,h] on that fiber with l>0, the elementary inequality Z²≤(l+h)Z−lh yields s≤(h−l)/(h+l). This compares Z itself to constants. A small relative error of a truncated denominator compared to the exact denominator instead controls the angle between those two denominator lines in a shared measure. It does not imply small oscillation of either line relative to constants. At physical energy order a, an additive comparison must be controlled on the scale of √a in norm or absorbed by an independent relative estimate.

F1524.lean checks the scalar row-variance estimate, the implication from a conditional covariance estimate, and the regression square identity and lower bound. Conditional integration, the fiber operator comparison and the Wilson geometry remain paper arguments.



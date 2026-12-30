# Yang–Mills §§1525–1536 | Eliminating high spin sectors with a cumulative error bound

## Combined result

In the finite spatial SU(2) Wilson setting of §1521 use n links, normalized traces, shifted exponentials and the temporal and spatial polynomial cutoffs of A. Denote the leading exact eigenvalue by λ₀. Write j_e for twice the spin on a link. Consider the representation Gram matrix G of A. For a set of omitted spin networks, a bound b on the norm of their diagonal block is enough for the recursive elimination of B. For threshold T>b the total Schur correction on the final retained coordinates satisfies

    0 ≤ Δ ≤ b/(T−b) G_retained.

This compares quadratic forms and holds for every order of exact elimination of those omitted indices. If b/T stays strictly below one, computing p terms as in B leaves at most (b/T)^p times this bound. A large correction can remain even if the uncertainty is small. Low-sector separation is open.

## Additional paper result | Direct estimates in the spin labels

The following alternative to Taylor-degree counting uses rotations with an imaginary angle. It applies before spatial weighting even with the finite total Taylor cutoff. For any subset I of h links and nonnegative parameters t_e on it, define

    L(j,t) = ∑_{e in I} [ t_e j_e/2 − log 4 − β(cosh t_e−1) ].

A block consisting only of labels with L(j,t)≥s has norm at most exp(−s)λ₀. The parameters must be fixed across that block. In particular the cost of discarding all networks with some j_e≥d is at most

    b = 4n exp[β(cosh t−1)−td/2] λ₀.

For u=log(4n/ε), choose t=min(1,√(u/β)) and d=ceil(4(√(βu)+u)). Since cosh t−1≤t² on [0,1], this gives b≤ελ₀. Using all links together also permits omitting networks with total label ≥4(√(β n v)+v), where v=n log 4+log(1/ε), at the same separate cost. Add costs when combining omissions. For β large compared with u the single-link threshold is of order √(βu). For u large compared with β, the improvement may disappear.

### Derivation

Before connector averaging, the temporal polynomial is the Taylor sum of exp(β∑(1+x_e·y_e)). Rotate each chosen x_e by left multiplication with cosh t_e + i sinh t_e a_e, where a_e is a unit imaginary quaternion, i denotes the commuting complex scalar, and directions are averaged independently and uniformly. This is the analytic continuation of a unit quaternion rotation. The new scalar product on one link is cosh(t) x + i sinh(t) y with x,y the original and orthogonally rotated real scalar products. Since x²+y²≤1,

    |1+cosh(t)x+i sinh(t)y| ≤ cosh(t)+x.

The modulus of the rotated Taylor sum is thus bounded by the exact unrotated positive exponential times exp(β∑(cosh t_e−1)). This argument also works for termwise cutoffs in powers of the shifted individual link factors.

On degree j the averaged rotation is scalar. For real rotations this follows from conjugation averaging in the irreducible left representation, with the right index unchanged. Continuing its finite character sum to the imaginary angle gives the positive multiplier

    a_j(t)=∑_{r=0}^j exp((j−2r)t)/(j+1) ≥ exp(jt/2)/4,

since at least a quarter of the weights are ≥j/2. All these assertions concern a finite polynomial, so evaluation at complex arguments requires no continuation of the stationary law. The averaged multiplier commutes with the gauge projection and the optional center projection. Divide by the exponential cost above. The resulting kernel is positive semidefinite by the harmonic expansion in A and, in absolute value before center projection, bounded by the exact kernel after connector averaging. Its spatially weighted norm is at most λ₀ by testing on absolute values and using the smaller spatial weight. On the omitted labels it dominates exp(s) times their original temporal contribution. Spatial multiplication preserves this order. Passing to the feature Gram block as in A proves the estimate. A union is bounded by summing positive contributions. No commutation of spin cutoffs and spatial multiplication is assumed.

### Adaptive per-link costs without a union over spin profiles

For β≥1 define

    I_β(j)= j²/(32β) for j≤4β, and j/8 otherwise.

For a fixed set of h links the whole block with ∑ I_β(j_e)≥h log 32+s costs ≤exp(−s)λ₀. To see this, average each normalized rotation independently over t. Give mass 1/2 to t=1/2 and the other half to density proportional to exp(−βt²) on [0,1]. For j≤4β integrate over [j/(8β),j/(8β)+1/(2√β)] inside [0,1]. The density normalizer is ≤1/√β. Completing the square gives jt/2−2βt²≥j²/(32β)−1/2 there. Thus the multiplier is at least exp(I_β(j))/32. For j>4β the atom alone gives at least exp(j/4−β/4)/8. Multiplication and the preceding comparison finish the argument. This estimate charges the link count even on low labels. It does not isolate a finite number of surviving collective modes.

## Implications and proof status

For the doubly truncated top eigenvalue b₀, use λ₀≤b₀/[(1−δ)(1−η)] to express costs relative to the matrix. A certified upper bound on b₀ can be substituted in numerical threshold tests. Alternatively compare the retained and exact leading ratios via A's additive spatial-operator comparison with the temporal, spatial and spin omission errors added. An order-a gap still requires an independent estimate on the retained eigenvalues. The strong-coupling estimate in C is outside the weak-coupling continuum trajectory. F uses one open spatial square only.

All operator arguments are paper proofs pending review. Spin1536 checks three scalar inequalities. The ledger records the other Lean checks. The previous verification bundle is nested in the archive.


# §§1525–1526 | Exact spin reduction and a high-label estimate

## §1525. A nonredundant pencil

Use the periodic three-dimensional spatial SU(2) lattice of §1521, normalized Haar measure, β>0, n=3V links, temporal total cutoff m and spatial cutoff l. Use the shifted temporal exponential exp(β(n+∑ x_e·y_e)) before averaging the connectors. Write W_l≥1 for the truncated shifted spatial density. Let λ₀ and b₀ be the leading exact and doubly truncated eigenvalues in this normalization.

Label each link by j_e≥0, twice its spin. In the degree-j harmonic space on the unit three-sphere the eigenvalue of the kernel t^q, t=x·y, is

    a(q,j) = 2^(−q) [binom(q,r)−binom(q,r−1)]/(j+1),    r=(q−j)/2,

with a=0 unless r is a nonnegative integer, and binom(q,−1)=0. Indeed the degree-j projection has kernel (j+1)U_j(t) by the SU(2) character formula, where U_j is Chebyshev of the second kind. Expanding (2t)^q by the recursion 2t U_j=U_(j+1)+U_(j−1) gives the binomial difference. Thus before spatial weighting the temporal eigenvalue on a label array j is

    D_j = ∑_{k+∑q_e≤m} (βn)^k/k! ∏_e [β^(q_e) a(q_e,j_e)/q_e!].

This is strictly positive exactly for ∑ j_e≤m. Vertex gauge averaging acts as the orthogonal invariant projection within each such eigenspace. The link harmonic space consists of matrix coefficients with one representation index at each endpoint, since left and right SU(2) act by the spin-j/2 representation and its dual. Regrouping all indices by vertex gives an exact rank

    r_m = ∑_{∑j_e≤m} ∏_v N_v(j),
    N_v(j) = [z⁰] ∏_{e incident v} χ_(j_e)(z) − [z²] ∏_{e incident v} χ_(j_e)(z),
    χ_j(z) = z^j + z^(j−2) + ... + z^(−j).

The coefficient difference counts trivial factors because every nontrivial even label contributes one to both weights and odd labels contribute neither. Dual representations have the same character. For the center-neutral projection retain only even total j across each of the three periodic seams. The parity is cut-independent by the even sum rule at every occupied vertex. W_l is invariant under these center flips.

Choose Haar-orthonormal invariant spin networks ψ_α from those vertex factors, repeating D_j according to multiplicity. Then all nonzero eigenvalues of §1521 are exactly those of

    G = D^(1/2) H D^(1/2),      H_αγ = ∫ conjugate(ψ_α) ψ_γ W_l dx.

Indeed this interchanges the two factors of the weighted kernel, and H≥Id guarantees full rank on the reduced space. Inertia above t is the positive inertia of H−tD⁻¹. For rational arithmetic use independent invariant projections of rational homogeneous harmonic polynomials separately within each label sector, chosen by ordinary rational Gram elimination. The gauge integrals are rational by §1522. In this nonorthogonal basis replace D⁻¹ by the Haar Gram matrix times D⁻¹, by congruence. The exact sparsity rule is

    H_αγ=0 if ∑_e |j_e(α)−j_e(γ)| > 4l.

Indeed each spatial trace inserts one fundamental representation on four links. Multiplication by a fundamental changes each affected label by ±1. A product of ≤l plaquettes admits at most 4l changes. A similar support rule excludes a difference pattern no such plaquette multiset can reach.

Translation, seam parity and lattice isometries preserving the periods commute with G. Resolve translations by the character projections V⁻¹∑_x exp(−ip·x) T_x, then decompose the subgroup fixing p. The strictly positive kernel W_l^(1/2) k_m W_l^(1/2) has a simple leading vector in the trivial sector by positivity and uniqueness. Every other sector needs zero positive inertia at the upper threshold for the second eigenvalue. The trivial sector needs at most one. There is no general reason to drop the next vector in the trivial sector.

**Exact dimension check.** For periods ≥6 and m=4 or 5, r_m=1+3V. The nonzero label graph has no leaf by local invariance and therefore contains a cycle. Below six units the only possible cycle is an elementary plaquette. A fifth unit could only create a leaf or violate parity. Each plaquette gives one invariant. Hence nonzero momentum blocks have size 3 and the zero block size 4. For equal periods the zero block splits into two scalar copies (constant and orientation sum) and the two-dimensional traceless orientation space under axis permutations. This example concerns low cutoffs only.

## §1526. A uniform tail criterion for elimination

Let P_bad select labels with at least h specified-by-count links satisfying j_e≥d, d,h≥1. Put p_d=Pr{Poisson(2β)≥d}. Then

    ‖P_bad G P_bad‖ ≤ λ₀ min(1,binom(n,h) p_d^h).

For a prescribed set of h links instead of any h, omit the binomial. To prove this, expand the unaveraged temporal polynomial in products of (1+t_e)^(q_e) with coefficients ∏ β^(q_e)/q_e! and ∑ q_e≤m. Each term is positive semidefinite, commutes with gauge projection and vanishes on labels with any j_e>q_e. Keep terms where at least h exponents reach d. This positive sum dominates the bad spectral part of the temporal kernel in operator order. Pointwise the sum is bounded by the exact exponential times the probability that at least h independent Poisson counts of means β(1+t_e)≤2β reach d. Apply the union bound and then integrate the connectors. Multiplication on both sides by W_l^(1/2) preserves order. The pointwise comparison with the exact weighted kernel on absolute values bounds the norm. Interchanging feature and spatial factors identifies the bad temporal part after weighting with the stated compression in nonzero spectrum.

Since b₀≥(1−δ)(1−η)λ₀, divide by (1−δ)(1−η) to get the relative cost against b₀. For h=1 one may take d=ceil(2(e−1)β+log(n/ε)) for cost at most ελ₀ by the Poisson exponential moment at 1. More sharply, deleting the bad features changes each ordered eigenvalue by at most ελ₀ by min-max on the spatial side where the discarded part is additive. This does not incur a square-root off-diagonal loss. It also does not assert that the low-label compression is small. In particular a fixed label d at arbitrarily many sites still requires volume accounting. A uniform physical separation in the remaining sectors is open.

These are paper arguments. The coefficient expansion and dimensions require no stationary moments or presumed gap.


# §§1527–1528 | Controlling all high-degree Schur corrections at once

## §1527. Tilt the actual Haar feature coefficients

Use the finite SU(2) Gram G of §1521, including its spatial polynomial weight W_l, with λ₀ denoting the exact top in the same scalar normalization. Keep the monomial features before removing linear dependencies. For each link e write d_e(α) for the total coordinate degree of that link in feature α. Let H denote a set of discarded feature indices covered by tests of the form

    ∑_e s_{ie} d_e(α) ≥ h_i,    s_{ie} ≥ 0.

For this union, the discarded principal block obeys

    ‖G_HH‖ ≤ λ₀ ε,    ε = ∑_i exp(β ∑_e (exp(s_{ie})−1) − h_i).

Indeed the discarded principal block has the same nonzero spectrum as the sum of the discarded weighted feature outer products on Haar space. In each test that sum is dominated in positive operator order by the full feature sum with coefficients multiplied by exp(∑ s_{ie}d_e−h_i). This dominance uses nonnegative coefficients of outer products, without requiring monomial values to be nonnegative. Extend the temporal Taylor series to all degrees with those multipliers. The enlarged kernel before averaging, ignoring exp(−h_i), is

    exp(βn + β∑_e exp(s_{ie}) x_e·y_e).

Averaging over gauges and any neutral projection preserves the operator comparison. The enlarged kernel is pointwise at most exp(β∑(exp(s_{ie})−1)) times the original untruncated one, since unit quaternion inner products are ≤1. Spatial multiplication by √W_l costs nothing in this comparison since √W_l≤w. Use the absolute value of a test function in the original positive kernel to bound the norm by the indicated multiple of λ₀. Summing over tests proves the result.

Example. On a link set I, discard degree ≥d>β|I|. Put s=log(d/(β|I|)) on I and zero off I. Its contribution is exp(−d log(d/(β|I|))+d−β|I|). For a common per-link threshold a sufficient integer d is ceil(β+√(2βL)+2L/3), with L=log(n/ε) and 0<ε<1. This follows by the exponential series bound exp(s)−1−s≤s²/(2(1−s/3)) on 0≤s<3, using s=(d−β)/(β+(d−β)/3) and a union bound. The same test on all links with mean nβ uses L=log(1/ε). The bound on λ₀ can be evaluated without a stationary eigenvector. By §1514 it suffices to divide any upper bound on the finite top by (1−δ)(1−η).

## §1528. No repeated losses under recursive elimination

Partition any positive semidefinite Gram matrix as G=[[A,U],[U*,C]] with C the discarded block and ‖C‖≤b. Choose threshold T>b. Then the number of eigenvalues strictly above T is the positive inertia of

    A−T Id + Δ,    Δ=U(T Id−C)⁻¹U*,     0 ≤ Δ ≤ [b/(T−b)] A.

Indeed fixing retained x, the discarded y maximize the shifted quadratic form at y=(T Id−C)⁻¹U*x. The residual square is strictly negative except at the optimizer, giving the inertia identity by congruence, including at zero pivots of the final retained matrix. Positivity of G gives |⟨x,Uy⟩|²≤⟨x,Ax⟩ b‖y‖². Completing the resulting scalar square proves the upper bound.

Partition the discarded features into any sequence of groups. Every discarded pivot stays ≤−(T−b) Id because maximizing over previously eliminated discarded coordinates with retained input zero preserves this upper bound. Each step adds a positive correction to the block on the final retained indices. Their sum is exactly Δ by iterated maximization. Consequently the sum of directional corrections on any fixed retained x is bounded by b⟨x,Ax⟩/(T−b), independent of the number and order of eliminations. This is a matrix-order statement. A bound on the sum of individual operator norms does not follow.

Writing N_M(t) for the number of eigenvalues above t gives

    N_A(T) ≤ N_G(T) ≤ N_A(T−b).

This yields a rational test on the smaller matrix if one uses rational outward bounds on b and T. For example if A has top ≥s>0, second ≤T−b and T/s≤1−ca−ρ, then the physical one-step gap is ≥ca by §1514, with ρ=δ+η−δη. The scalar errors can all be made o(a) by choosing ε,δ,η=o(a) and b=ελ₀ or a comparable certified upper bound. This does not prove the retained-block separation.

For a sharper certificate retain a finite part of the correction. For integer p≥0 define Δ_p=∑_{j=0}^{p−1} U C^j U*/T^(j+1). By diagonalizing C,

    0 ≤ Δ−Δ_p ≤ (b/T)^p Δ ≤ (b/T)^p b A/(T−b).

This controls the uncertainty after explicitly computing a few correction terms, even when the whole tail bound b is too large to discard. The retained matrix with these corrections still needs an inertia certificate. B1536.lean checks the scalar pivot inequality, threshold comparison and tail division only. The kernel and operator statements are paper arguments.


# §§1529–1530 | Exterior-square tests and an independent strong-coupling bound

## 1529. Two rational partition traces suffice for a sharp purity test

Take G from §1514 with top two eigenvalues b₀≥b₁≥0, b₀>0. For integer T≥1 write Z_T=tr G^T. The exterior-square trace is (Z_T²−Z_{2T})/2 on the T-step operator. It is the sum of products of distinct eigenvalue entries. Both traces are rational for rational coupling after removing common factors, since one may take powers of CH from §1522. Equivalently each trace contracts a periodic chain of T polynomial kernels with the spatial polynomial weight at each site of the chain.

For any rational 0≤r<1 the certificate

    (1+r)² Z_{2T} ≥ (1+r²) Z_T²

implies b₁/b₀ ≤ r^(1/T). Indeed put x=b₀^T, y=b₁^T, z=Z_T. All remaining entries are at most y, so Z_{2T}≤x²+y(z−x). Since z≥x+y and y(x+y)≤x²+y² this implies

    Z_{2T}/z² ≤ (x²+y²)/(x+y)².

The function (1+s²)/(1+s)² decreases strictly from s=0 to 1. Equality in the spectral estimate is possible in rank two. With ρ=δ+η−δη from §1514, the genuine gap is at least 1−r^(1/T)−ρ. This test requires no chosen vacuum vector or external lower bound on b₀.

There is a volume cost. If N subleading eigenvalues of G are at least h b₀ with 0<h<1, the same purity is ≤x/z≤1/(1+Nh^T). Certification requires Nh^T≤2r/(1+r²). At fixed β, §1477 with k=1 gives at least order V subleading eigenvalues of the normalized physical transfer above θ>0. By the §1514 eigenvalue error, ρ≤θ/2 transfers these to G with h=θ/2. Thus fixed T fails at growing volume even for a gapped system.

## 1530. Direct Wilson bound in temporal gauge

Here is an independent sufficient estimate for the genuine Wilson transfer at strong coupling. Let h=tanh β, assume 0<h<1/14, and choose q∈(0,1) by

    h(12+q+1/q)=1.

Then on finite spatial tori of periods ≥5 the physical ratio λ₁/λ₀ is at most q, uniformly in volume. In particular the exterior-square norm of G divided by ‖G‖² is ≤q+ρ by §1514. The method is a single-site influence argument. This regime excludes the weak-coupling continuum trajectory.

Use the transfer L with temporal connectors fixed to identity. On invariant inputs this equals the connector-averaged transfer by changing variables on the next slice. With x pinned at time zero, an open slab through time T has full spatial Wilson weights at times 1 through T and temporal factors exp(β x_e(t)·x_e(t+1)). Endpoint expectations of invariant f are

    L^T(w f)(x) / L^T w(x),

where w is the spatial half-weight. The extra w fills in the last half-weight. Each free spatial link has twelve spatial neighbor incidences (four spatial plaquettes) and at most two time neighbors. Replacing one neighbor in one incidence changes the unnormalized conditional log density by a function of oscillation ≤4β. The resulting total variation is ≤h. Indeed if the normalized likelihood ratio is in [m,M], then m≤1≤M and M/m≤exp(4β). The chord bound on its positive excess above one gives (1−m)(M−1)/(M−m), maximized at reciprocal endpoints for fixed ratio, with the identical-law case immediate. Telescope over incidences.

Start two copies with their own slab laws for different pinned boundaries. Update a common uniformly random free link by maximal coupling of the two conditional laws, leaving each marginal stationary. At a selected link, the new disagreement probability is at most h times the sum of the old neighboring probabilities, counting incidences. The profile q^t dominates this update when neighbors obey the profile, including the boundary value one and a missing time neighbor at the far end. More explicitly, if the maximum positive excess above the profile before the update is M, then after averaging over the random site it is ≤[1−(1−14h)/N]M with N the number of free links. Iterating at each fixed slab gives a bound 2n‖f‖∞ q^T on the difference of endpoint expectations for any bounded invariant f, n the spatial link count.

Take φ positive and ψ a nonzero real subleading invariant eigenfunction. Both are continuous by the kernel. Use f=ψ/w. After division of numerator and denominator by λ₀^T the numerator is (λ₁/λ₀)^T ψ(x), while the denominator tends uniformly to ⟨φ,w⟩ φ(x) for unit φ by compact spectral convergence followed by one bounded smoothing step. Simplicity at fixed volume follows from strict kernel positivity. Choose two x values with different ψ/φ. The endpoint difference divided by (λ₁/λ₀)^T tends to a nonzero number when λ₁>0. Taking Tth roots proves the claim. No uniform convergence rate was used in the spectral limit.

C1536.lean checks the scalar purity inequality, monotonicity and a maximum-principle implication. The trace realization, Wilson coupling and transfer argument are paper proofs only.


# §§1531–1532 | Gluing with matched boundary charges

## §1531. A spatial cut of the Wilson operator

Use the untruncated finite spatial SU(2) Wilson transfer at β>0 and the vacuum-containing invariant sector of §1513. Partition the spatial links into L and R. Split spatial plaquettes into internal ones on each side and crossing ones. Let T_i be the child transfer on the full product Haar space of its links, with the two internal spatial half-weights, and temporal kernel exp(β ∑ x_e·y_e) **without connector integration**. These are positive compact self-adjoint operators by the Taylor Gram expansion. Each commutes with vertex actions on its links. The strictly positive kernels have simple positive leading eigenfunctions invariant under all vertex actions.

Let H be the globally gauge-invariant subspace. For functions in H the change of y variables by the connector gauge transformation removes all temporal connectors since the spatial action is invariant. Hence on H the parent equals

    T(s) = exp(sF/2) T₀ exp(sF/2),   T₀ = (T_L ⊗ T_R)|H,
    F = β ∑_{crossing p} (t_p−1),     s=1,

up to a common positive scalar. Here t_p is normalized trace. The all-sector statement concerns all gauge-invariant states. A further neutral-sector restriction is valid if the chosen center symmetries commute with the child product and seam factors, as for ordinary sheet flips preserving each plaquette.

Crucially the product restriction does not mean a tensor product of child invariant spaces. At unshared vertices require the trivial representation. At shared vertices keep the tensor invariants for the diagonal group. Finite-dimensional eigenspaces of each compact child at positive eigenvalues split into irreducibles of the product vertex group. Schur's lemma pairs each shared representation with its dual, one invariant contraction per pair of copies. This gives all positive eigenvalues of T₀ as matched products, with a further symmetry projection if requested. Its vacuum is the product vacuum. For example the normalized second eigenvalue is the largest allowed nonvacuum product divided by the product vacuum eigenvalue. This can include nontrivial boundary charges on both sides.

## §1532. A certificate using only low child states and boundary moments

Normalize T₀ to top eigenvalue one. Put B=exp(F), b=‖B‖∞≤1. The nonzero parent spectrum is that of G=T₀^(1/2) B T₀^(1/2), by swapping the factors of a Gram operator. Fix a spectral cutoff r in (0,1) and let P select the matched products exceeding r. Write Q=Id−P, Λ=PT₀P on ran P and

    M=PBP,   N=PB²P,   A=Λ^(1/2) M Λ^(1/2),   V=Λ^(1/2)(N−M²)Λ^(1/2).

Entries of M,N are integrals over boundary links alone after taking the partial traces of child eigenvector outer products over interior links. To see this, expand each matched product into its finite sum of child tensors. In each matrix entry integrate the child bra and ket over all links absent from F, leaving their transition densities on the two boundaries paired with exp(F) or exp(2F). Thus no global excited eigenvector is an input. Exact child data can be costly.

For t>rb, the Schur correction of the discarded product space obeys

    0 ≤ PGQ (tQ−QGQ)⁻¹ QGP ≤ r V/(t−rb).

Indeed QGQ≤rb Q and PGQGP≤r Λ^(1/2) PBQBP Λ^(1/2)=rV. Completing the square in the Q variable shows the count of eigenvalues above t is the count of positive eigenvalues of A−tP plus the correction, meaning the inertia is taken after adding the correction. Thus the sufficient test

    λ₂(A+rV/(t−rb)) ≤ t < λ₁(A)

certifies parent relative gap at least 1−t/λ₁(A), by the variational principle. Pad a missing second eigenvalue by zero. For b=1 the elementary bound V≤Λ^(1/2)(M−M²)Λ^(1/2) permits a cheaper test. The correction vanishes if the seam preserves the retained space. All estimates are on the gauge-invariant space and can be applied afresh at spatial cuts. Recursive use must retain or enclose the boundary transition densities and charge sectors as well as eigenvalues.

### A second comparison using pressure curvature

Write p(s)=log λ₁(T(s)) and Δ(s)=log(λ₁(T(s))/λ₂(T(s))). For any h>1,

    Δ(1) ≥ (1−1/h) Δ(0) − 2[(1−1/h)p(0)+p(h)/h−p(1)].

Indeed log ‖∧²T(s)‖=2p(s)−Δ(s) is convex by applying the three-lines theorem to matrix elements of the analytic exterior square. Imaginary boundary shifts act by unitary multipliers on both sides. Interpolate between 0 and h and use Δ(h)≥0. The same proof gives convexity of p. In particular if p''≤L along the interpolation, the loss is at most L(h−1), by convexity of Ls²/2−p(s). With the tilted transfer at fixed s normalized to a stationary Markov operator, p'' is the integrated seam susceptibility as in §1503. A bound uniform in cutoff cannot be assumed.

These are local-to-global inequalities with explicit interface costs. The low-state test may require r exponentially small in seam area relative to the cut normalization. The pressure cost may also grow with seam area. Neither test presently proves a uniform physical gap. They apply directly to the Wilson operator. For comparison with §1514's finite Haar matrix, charge its δ+η−δη relative-gap error once at the root. A global Taylor cutoff does not itself factor across children.


# §§1533–1534 | Energy-sensitive angular refresh

Paper estimates in the stationary finite spatial SU(2) setting of §1524. Use the single-link X, remaining links U, two-sided record Y, vertex v, conditional reading m and star predictor b there. Put S=E(f−m)² and J=E(m−b)². The first estimate sharpens one spectral factor in §1524. The second bypasses its density comparisons for an explicitly measured part of the energy.

## §1533. Exact harmonic response

With normalized Haar and t=βr>0, the degree j eigenvalue of the sphere kernel exp(t x·ω) is

    λ_j(t)=∑_{k≥0} (t/2)^(j+2k) / [k!(k+j+1)!] = 2 I_{j+1}(t)/t.

Indeed the Taylor term of order j+2k contracts the j traceless indices against distinct external indices and pairs the remaining 2k, giving (j+2k)!/(2^k k!) contractions with sphere denominator 2^(j+k)(j+k+1)!. Normalize the k-weights of λ_0 to a probability law on N. Shifting the sum gives E[N(N+1)]=t²/4, hence E N≤t/2. Jensen applied to the exponential and concavity of log yield

    λ_j/λ_0 = E ∏_{i=2}^{j+1} (t/2)/(N+i)
             ≥ ∏_{i=2}^{j+1} (1+2i/t)⁻¹ ≥ exp(−j(j+3)/t).

Thus in §1524 one may replace l_d by max(l_d, λ_0(β) exp(−d(d+3)/β)), using the positive series and r≥1. More finely for any nonzero H in the notation of step 2 there, put L=∑ j(j+3)‖H_j‖²/‖H‖² for its harmonic components. Jensen gives ‖T_r H‖²≥λ_0(t)² exp(−2L/t) ‖H‖². This controls average angular cost. The global density comparisons in that proof still deteriorate with coupling.

## §1534. A local rotation bound without the worst degree

Assume β≥1. For arbitrary real gauge-invariant L² observables define

    C=Cov(f,X | U,Y),   s=V⁺+V⁻,   H₁=E[|s|² |Proj_{s⊥} C|²].

Use zero contribution at s=0. Here V⁺,V⁻ are transported unit link neighbors, and X is a quaternion in R⁴. There is an absolute c>0 such that for H₁>0

    J ≥ c H₁ / log²(e+S/H₁).

In particular H₁≤4S by conditional Cauchy. If H₁≥ρS with ρ>0, then D(f)≥[1+cρ/log²(e+1/ρ)] S. There is no dictionary-degree cost on this branch. This criterion does not assume a physical gap.

To prove it rotate the spatial vertex v by each of the three unit one-parameter quaternion subgroups, holding Y unchanged. Let M_i(t) be the resulting m−b evaluated at rotated U. As in §1524, b is unchanged, while m is the conditional mean of the fixed function F(X)=f(X,U) after replacing s by g_i(t)⁻¹s. Consequently

    ∑_i ‖M_i'(0)‖²₂ = β² H₁,

since the three infinitesimal changes of s are mutually orthogonal tangent vectors of length |s|. For real t the joint density ratio from rotating the star is bounded by exp(12β|t|), using the twelve touching temporal terms. The same comparison applies after marginalizing X. Thus ‖M_i(t)‖₂≤exp(6β|t|)√J.

For |y|≤a/β with small absolute a, continue to t+iy. Relative to the real tilted law the new weight differs from one pointwise by at most 1/2, since the complex change in β X·s is bounded by C₀ β|y| for an absolute C₀. The denominator is bounded away from zero. Subtracting the real tilted mean before applying conditional Cauchy bounds the change in m by a constant times the real conditional standard deviation. Its integrated squared norm is at most a constant times exp(12β|t|) S by the same rotation argument applied to the conditional variance. These estimates also justify L² analyticity by local domination, or by truncating the observable in L² first.

Multiply M_i(z) by exp(−β²z²). The resulting function on the two half strips has norm ≤C₁√J on the real axis and ≤C₁(√J+√S) on the outer boundaries. If J=0 analyticity forces H₁=0. Otherwise three-lines interpolation, applied to scalar unit dual functionals, and Cauchy's estimate on the circle of radius a/[2β log(e+√(S/J))] give

    ‖M_i'(0)‖₂ ≤ C₂ β √J log(e+√(S/J)).

The multiplier has derivative zero at zero. Summing proves H₁≤C₃ J log²(e+√(S/J)). For inversion, when J≥S use H₁≤4S. When 0<J<S the logarithm squared is ≤C₄√(S/J), so H₁≤C₅√(JS). Substituting √(S/J)≤C₅ S/H₁ back gives the claim.

This leaves observables with negligible transverse covariance, including possible radial or high harmonic responses. For H₁/S≥β^(−p) the gain costs at worst a constant times β^(−p)/log²(e+β^p). No such lower bound has been proved uniformly on slow modes. Convex averaging of single-link bounds is valid. Summing overlapping stars at unit weight needs additional control.


# §§1535–1536 | Exact Wilson inertia checks on a single open spatial square

## §1535. Representation reduction

Take four spatial links around one square, free spatial boundary, one spatial plaquette and four temporal plaquettes per transfer step. Use the SU(2) Wilson weight exp(βt) with normalized trace t, and the gauge invariant sector. This is a genuine small Wilson transfer problem with a different spatial geometry from the periodic three-dimensional lattices. A tree gauge leaves the conjugacy class of the loop holonomy. Its Haar orthonormal characters are the Chebyshev polynomials U_j(t) of the second kind. Indeed t=cos θ has measure (2/π)sin²θ dθ and U_j=sin((j+1)θ)/sin θ.

After a common positive scaling use the same degree d Taylor polynomial p(t) of exp(β(1+t)) on all five plaquettes, written ∑ a_j U_j. Check.py computes a_j by tU_j=(U_{j+1}+U_{j−1})/2 with U_{−1}=0. Haar convolution on one link acts in representation j by a_j/(j+1), by character orthogonality. A loop character uses that representation on each of its four links, and connector averaging preserves the invariant loop. Thus the temporal operator has eigenvalues b_j² with b_j=(a_j/(j+1))². Taking the nonzero spectrum after adding spatial half weights gives the Gram matrix

    G_ij = b_i b_j ∑ a_l,    l = |i−j|, |i−j|+2, …, i+j,

where unavailable coefficients are zero. This follows by multiplying U_i U_j using the sine formula. Positive a_j and positive p give rank d+1. The raw monomial feature count binom(d+4,4)^4 counts redundant coordinates before sphere relations and gauge reduction. The script constructs only the reduced matrix.

## §1536. Exact inertia and truncation

Divide by G₀₀. Fraction-free symmetric elimination on the shifted rational matrix counts positive pivots using ratios of consecutive leading minors. The code asserts all required pivots nonzero and all integer divisions exact. For the top two eigenvalues it bisects 22 times between zero and the trace in descending degree order and independently verifies both endpoints in ascending order. At shift one each high degree pivot is negative and the last scalar is positive. That scalar is precisely the cumulative Schur correction since the initial shifted degree-zero entry vanishes. The trace of the exterior square is computed from the first two power sums and checked against the product of the two lower brackets.

For each plaquette the relative truncation error is bounded by e=(2β)^(d+1)/[(d+1)! (1−2β/(d+2))] by geometric summation. The temporal remainder is positive semidefinite by the tensor-power expansion with positive coefficients, and its pointwise relative bound is 1−(1−e)^4. The spatial Gram step loses a factor of at most 1−e in the lower bound. Applying §1514 gives additive normalized gap error at most 1−(1−e)^5. All brackets below include that error and are outward rounded. Diagnostic Schur values alone are approximate.

| β | d | Raw features | Rank | Schur correction | Full gap interval |
|---|---|---|---|---|---|
| 1/2 | 9 | 261351000625 | 10 | 0.0000143470 | [0.999771, 0.999775] |
| 1 | 12 | 10971993760000 | 13 | 0.000771023 | [0.997044, 0.997060] |
| 2 | 16 | 551029849700625 | 17 | 0.0278391 | [0.977777, 0.978399] |

These are dimensionless one-step gaps 1−λ₂/λ₁ for the open square. No volume or continuum conclusion follows. The rational checks in Check.py are independent of Lean and rely on the representation and comparison arguments above.



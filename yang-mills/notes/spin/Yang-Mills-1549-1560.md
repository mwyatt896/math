# Yang–Mills §§1549–1560 | Subtracting the vacuum in spatial elimination

## Combined findings

C identifies the precise quantity replacing the worst-case seam cost in §1540. For each discarded node the enlarged comparison charge is its initial norm ratio times exp(E_v), where E_v integrates the signed excess response to the crossing plaquettes. Independent spectator factors cancel exactly. The actual global discard is bounded by this comparison. Controlling the excess for a growing connected system is open. The two-plaquette measurements in F concern a different quantity, equal-time observable overlap.

B removes the repeated-singleton cost of §1505 by deterministic Wick subtraction. D gives a variance route requiring estimates only along certain swept time sums. E finds a barrier to taking absolute values even after intermediate replica signs have been integrated out. All analytic results are paper arguments pending independent review.

## Additional result | Schur reduction at the vacuum eigenvalue with its induced metric

Let A be a positive self-adjoint stationary transfer, top eigenvalue one with simple vacuum and g the gap of H=Id−A on the centered sector. Work first in finite spatial volume. Split the Hilbert space orthogonally into retained and discarded coordinates, with

    H = [ B  U ; U*  C ],      C ≥ d Id,  d>0.

The retained coordinates need not contain the vacuum. Form

    Lx = (x, −C⁻¹U*x),     S = B−UC⁻¹U*,     M = L*L = Id+UC⁻²U*.

The retained vacuum is its first coordinate and L reconstructs the full vacuum exactly. Let s be the positive gap of S relative to M after removing this retained vacuum in the M inner product. Assume at least one remaining direction. Then

    sd/(s+d) ≤ g ≤ s.

Indeed every vector has a unique decomposition Lx+(0,z), orthogonal in the energy form, with energy ⟨x,Sx⟩+⟨z,Cz⟩. Project away the full vacuum in the ordinary norm. The norm of the projected sum is ≤√(⟨x,Sx⟩/s)+√(⟨z,Cz⟩/d). Cauchy gives the lower bound and testing only Lx gives the upper bound. The metric M is essential when extension amplifies the norm.

At a hierarchy of cuts retain the induced metric at each stage, orthogonalizing the next split in that metric. If s_final is the last positive gap and d_i are the discarded coercivity bounds, iteration gives

    1/g ≤ 1/s_final + ∑ᵢ 1/d_i.

A sufficient physical budget is an O(1/a) right side. Simply having each d_i of order a does not suffice at growing depth. The sum can be sharpened: lift every discarded subspace to the initial space via the previous extensions and project off the vacuum. For unit energy coordinates, the exact inverse gap is the squared synthesis norm of the resulting columns including the last centered subspace. This follows since the lifted splitting is energy-orthogonal and parametrizes the vacuum quotient bijectively. If off-diagonal blocks of their ordinary Gram vanish the sum improves to a maximum. Otherwise the largest row sum of block norms is sufficient. This describes the remaining overlap problem without assuming small correlations.

### A local Wilson pivot

Use H=Id−A² instead for this application. Retain functions of the current slice outside a block of m spatial links under π. The conditional projection preserves gauge invariance by equivariance. The discarded functions have conditional mean zero given those outside links. Condition further on both neighboring slices and temporal connectors. Relative to the same conditional spatial Boltzmann factor, varying this extra record changes the log density on the block before normalization by at most 4βm, since each link enters two temporal plaquettes. Thus each normalized conditional density dominates exp(−8βm) times the mixture given the outside links. Taking infima over constants in the variance formula proves

    ⟨f,(Id−A²)f⟩ ≥ exp(−8βm) ‖f‖²

for discarded f, by conditional variance comparison with prediction from the forward slice. This applies to a first cut in the original metric. Later induced metrics require fresh estimates. The bound deteriorates rapidly in β and m. It supplies no uniform continuum claim.

## Larger geometries | Collective direction after vacuum removal

Collective.py reuses the exact §1548 Haar integrals for β=1 and total Taylor cutoffs four. In the constant and uniform face coordinates the matrix is [a,√p b;√p b,h], where p counts faces, b is one vacuum-face coupling and h is the common face row sum. Write λ₊ for the larger eigenvalue. The orthogonal direction after removing the true top eigenvector of this truncated matrix has Rayleigh value a+h−λ₊. Compare with the raw uniform face value h. The fractional decrease is (λ₊−a)/h. This is a spin Gram diagnostic, distinct from F's equal-time correlations.

| Geometry | Fractional decrease |
|---|---:|
| Three-square chain | 0.312527 |
| Planar 2 by 2 | 0.312316 |
| Elementary cube | 0.287570 |
| Periodic 8 by 8 by 8 | 0.002593 |

In every case a nonuniform face contrast exceeds the remaining uniform eigenvalue. To check this, on the zero-sum face space the all-ones term drops out. The common-cube adjacency has largest contrast eigenvalue zero in the planes and −1 on the cube. On the periodic lattice this is the line graph of the cubic dual graph. Its incidence matrix gives nontrivial upper eigenvalue 6+4+2 cos(π/4)−2=8+√2, bracketed by 9 and 10. Rational bisection and comparison decide the signs. These tests do not control omitted terms. The very low total cutoff is particularly severe at large volume. No volume trend is inferred.

## Verification boundary

Schur1560 checks the scalar conversion and physical scale implication. C1560 and D1560 check selected branch implications. The numerical certificates rely on the stated mathematical reductions. No full Lean formalization of the operator estimates or mass gap is claimed.


# §§1549–1550 | Vacuum-relative link innovations and signed cancellation

## §1549. Two spatial filtrations on the same vacuum

Paper argument on a finite spatial SU(2) Wilson torus of periods ≥5. Let X be a stationary spatial slice, Y the next spatial slice, π the slice law and A the normalized physical transfer. With the positive unit ground state Ω, every centered gauge-invariant excitation Ωf has squared norm Varπ(f). Its two-step defect satisfies

    D(f)=‖f‖²−‖Af‖²=E Var(f(X) | Y).

Reveal X in a fixed order of disjoint batches covering all links. Let F_i contain the first i batches, H_i=F_i∨σ(Y), and use Δ_i^F, Δ_i^H for consecutive conditional expectation differences, starting from the empty spatial record. Set d_i=Δ_i^F f. These innovations are gauge invariant by equivariance of conditional expectation, since both the measure and the prefix sigma-fields are invariant. Any prefix consisting of forest edges has only constant gauge-invariant readings because vertex gauge changes act transitively there. A spanning tree first leaves at most 2V+1 nonzero singleton innovations on a 3V-link lattice. For a local invariant reading one may order its supporting links first. Then every later increment vanishes and only its cycle rank many increments may remain. A constant contribution shared with the vacuum cancels identically. A prescribed order need not localize every observable simultaneously.

Let U_i be the closed space of gauge-invariant F_i-measurable functions with zero projection onto F_(i−1), omitting zero spaces. Let T_ij on U_j send h to Δ_i^H h. Then

    Varπ(f)=∑_j ‖d_j‖²,       D(f)=∑_i ‖∑_{j≥i} T_ij d_j‖².

Indeed Δ_i^H annihilates every earlier increment. This exact upper triangular representation retains future-conditioned cancellation and never bounds a full boundary multiplier by its supremum. The columns satisfy

    ∑_{i<j} ‖T_ij h‖² = ‖E[h|H_(j−1)]‖² − ‖Ah‖².

### A batch lower bound independent of the prefix length

Write L_i=T_ii* T_ii. For d in U_i,

    ⟨d,L_i d⟩=E Var(d | H_(i−1)) ≥ sech(12β m_i) ‖d‖²,

where m_i is the number of links in batch i. In particular every single-link pivot is bounded below independently of spatial volume. To prove it, given the previous spatial record let p_y be the batch density relative to Haar after observing Y=y, and p its average. Conditioning on the full spacetime exterior of the batch bounds the largest to smallest density ratio by R=exp(12β m_i), since each link touches at most six plaquettes. Mixtures preserve the same ratio bound. Thus

    E_y[p_y(x)p_y(z)] ≥ E_y[p_y(x)²+p_y(z)²]/(R+R⁻¹)
                      ≥ 2p(x)p(z)/(R+R⁻¹).

Integrate against half the squared difference of the two readings, then average the previous spatial record. This proves the claim without a lower bound on the probability of any chosen prefix.

## §1550. Signed path criterion

Put L=diag(L_i) and define a strictly upper triangular operator N by

    N_ij=L_i⁻¹ T_ii* T_ij,    j>i.

Its entries are signed conditional predictive covariances. For u∈U_i, h∈U_j with i<j,

    ⟨u,L_i N_ij h⟩ = −⟨E[u|H_(i−1)],E[h|H_(i−1)]⟩.

Indeed Δ_i^H u=u−E[u|H_(i−1)] and ⟨u,h⟩=0. Orthogonally projecting each triangular row onto ran T_ii, closed by the pivot bound, yields

    D(f) ≥ ‖L^(1/2)(Id+N)d‖² ≥ ‖f‖² / ‖(Id+N)⁻¹ L^(−1/2)‖².

All discarded residuals are nonnegative. For q nonzero increments the inverse is exactly ∑_{k=0}^{q−1}(−N)^k. The resulting certificate uses signed sums over increasing chains before taking a norm. It is enough to bound the maximum row sum and maximum column sum of the norms of its final blocks after weighting column j by L_j^(−1/2). If their product is M, Cauchy gives D(f)≥‖f‖²/M. This also gives 1−‖A‖≥1/(2M) on the centered invariant sector. Conditional projections here may use the full stationary law.

More flexibly the construction can use multiple orders: for each order the defect dominates the associated positive form, so any convex average of those forms is valid. The pivots, off-diagonal terms and omitted orthogonal residuals can depend strongly on the order. For a tensor product of independent stationary link pairs, j>i implies E[h|H_(i−1)] can depend on the future of link j, but its inner product with E[u|H_(i−1)] vanishes by averaging that future and the spatial links after i. Thus N=0 in this control and no loss accumulates from independent components.

The sufficient physical target M=O(1/a) remains open. The explicit sech bound alone may be too costly at weak coupling, and the number of signed paths can be large. This decomposition isolates those losses. It supplies neither a uniform bound on the inverse nor a mass-gap proof.


# §§1551–1552 | Connected Gram estimates without repeated singleton charges

Paper result for the stationary finite SU(2) Wilson theory of §§1480 and 1500. Use the exposed grid on even spatial tori of periods ≥6, scaled readings z_i=(1+6β)(1−t_i) and x_i=z_i−E z_i. Given the spacetime exterior of the exposed edges the x_i are independent with conditional means μ_i and variances σ_i²≥u=1/8192. For the physical transfer A, D(f)=‖f‖²−‖Af‖² dominates the expected conditional variance since the exterior includes the adjacent slice. Work on a downward closed family of subsets through order K, excluding the empty set from counts.

## §1551. Deterministic vacuum subtraction

For real formal sources t let W_S(x) be the mixed derivative indexed by the distinct indices S at zero of

    exp(t·x) / E exp(t·x).

Thus W_empty=1, W_i=x_i, W_ij=x_i x_j−E x_i x_j. These are generalized Wick polynomials for the actual stationary law. The transformation is triangular with leading coefficient one and preserves the centered span. It does not orthogonalize the different orders.

For f=∑ c_S W_S, formal differentiation in the *reading* coordinates gives ∂_T W_S=W_(S minus T) when T⊆S, and zero otherwise. Since all the nonempty polynomials are centered,

    c_T = E ∂_T f = E ∂_T f(μ).

The last identity uses conditional independence and square-free degree. Expand f about the conditional means. Conditional orthogonality followed by Jensen gives

    D(f) ≥ ∑_T E[ |∂_T f(μ)|² ∏_{i in T} σ_i² ] ≥ ∑_T u^|T| |c_T|².

In particular the deterministic operator R_W=∑_T u^(−|T|) W_T⊗W_T obeys |⟨f,g⟩|²≤D(f)⟨g,R_W g⟩. This dual uses a different coefficient identity than §1500. The extra variance of the random shifted pair columns responsible for the order-volume penalty of §1505 is absent. The deterministic pair columns can still overlap singleton directions through third cumulants. No domination between the two unoptimized duals is presumed.

Write F(t)=log E exp(t·x). The two-factor Gram generating function is

    exp(F(t+s)−F(t)−F(s)).

Hence E[W_S W_T] is a sum over partitions of two labeled lists S and T, each block meeting both lists, of products of joint cumulants. Repeated physical indices across lists remain distinct slots. This removes exactly the blocks internal to one list. Products of multiple crossing blocks remain. For independent plaquettes the Gram becomes diagonal with entry ∏_{i in S} Var x_i, and arbitrary disjoint independent systems tensorize. In the Wilson problem no such independence between plaquettes is assumed.

A useful volume test uses the matrix K_{p,q} of (p+q)-point cumulants between ordered p-tuples and q-tuples. Include repeated entries and take Euclidean operator norms. Define

    L_{j,k} = (j! k!)^(−1/2) ∑_partitions ∏_blocks ‖K_{p,q}‖,

where each block has p left and q right slots, both positive. For any one partition the corresponding tensor is a tensor product up to independent permutations of the two sets of slots. To restrict to subsets, isometrically spread each subset over its orderings, each with weight 1/√(j!) on the left and 1/√(k!) on the right. Compression of the whole partition sum gives √(j! k!) times the subset Gram, by permutation symmetry. Consequently

    ‖f‖² ≤ ‖(u^{−(j+k)/2} L_{j,k})_{1≤j,k≤K}‖ D(f).

This is an algebraic sufficient test at fixed K. Bounding the flattened cumulants uniformly and covering the full physical sector remain open.

## §1552. Pair correction and linear dependence on collective amplification

At order two one can improve the cost of the disconnected pairings. Write f=a·x+∑_{i<j} b_ij W_ij, extend missing coefficients by zero and set T_ij=T_ji=b_ij/√2 and T_ii=0. Then ‖T‖_F=‖b‖. Set G=Cov(x), Σ=Cov(μ), L=‖G‖, M=max_i E σ_i² and H=max(0,λ_max(K_{2,2})). In particular G=Σ+diag(E σ_i²) and M is bounded independently of volume and coupling by the §1480 second moment. Put R=tr(T* Σ T).

The first-order conditional coefficients are a+√2 Tμ. Keeping their full mean square in §1551 gives

    D(f) ≥ u ‖a‖² + 2u R + u² ‖b‖².

The variance of the pair part is exactly

    tr(T* G T G) + ½ ⟨vec T,K_{2,2} vec T⟩
    ≤ L R + (L M + H/2)‖b‖².

Indeed the two pairings of singleton covariances give the trace term, and G≤L Id bounds one of its factors. Use the squared triangle bound on singleton and pair parts, avoiding any separate third-cumulant estimate. Thus

    ‖f‖² ≤ 2 max{ L/u, (L M+H/2)/u² } D(f).

The contribution from disconnected pairings costs only linear growth in L even for coherent mixtures of the first two orders. The remaining fourth-cumulant term may be large. For the deterministic dual itself, a unit singleton g=a·x satisfies ‖a‖²≤1/u and

    ⟨g,R_W g⟩ ≤ L/u + ‖K_{1,2}‖²/(2u³)

when K=2, by the singleton covariance and the ordered pair convention. Large dual response must therefore come from amplified stationary covariance or third cumulants, rather than the artificial multiplicity of shifted columns.

These estimates identify quantities to test. They assume neither decay of connected correlations nor a uniform Wilson spectral gap. They are specific to the exposed square-free grid. The dense spin-network sector of §1538 and the full rational dictionary of §1507 need separate comparisons.


# §§1553–1554 | Vacuum-normalized spatial elimination

## §1553. Replace the seam area by a signed excitation response

Use the exact full Haar transfers and Wilson elimination tree of §§1539–1540. For a nonroot node v write T for its exact transfer, D for its discarded positive part (0≤D≤T and ‖D‖≤r_v ‖T‖), U for the exact transfer of its full complement. Skip D=0. Use the unshifted normalization. For F=β∑_p t_p over the h_v crossing plaquettes set

    W(s)=exp(sF/2),   X_s=W(s)(D⊗U)W(s),   Y_s=W(s)(T⊗U)W(s).

The propagated discard in §1539 is bounded in positive order by X₁. The exact parent at the global cut is Y₁, with norm λ equal to the physical top. Y_s has a simple positive unit vacuum Ω_s. Let ψ_s be a real unit vector at the top of X_s, allowing multiplicity. D may have a sign-changing integral kernel, so ψ_s need not be positive. Define

    π_s = Ω_s² dx,     q_s=ψ_s²/Ω_s²,
    E_v=β ∫₀¹ ∑_p Cov_{π_s}(q_s,t_p) ds.

Then the exact enlarged discard charge is

    ‖X₁‖/λ = (‖D‖/‖T‖) exp(E_v).

Indeed X'_s=(FX_s+X_sF)/2, and similarly for Y_s. Both log norms are Lipschitz by bounded conjugation in either direction. At every differentiability point a fixed maximizing unit vector at that point attains the same first derivative by the two-sided variational inequality. Thus the logarithmic derivatives are the two expectations of F. Subtraction, normalization ∫q_s dπ_s=1, and integration prove the formula. One can equivalently define the integrand a.e. by the derivative difference. Only the total signed sum is required at degeneracies. This argument invokes no uniform spectral gap.

For an explicit support-sensitive inequality, let d_p(s) be total variation distance (supremum over events) between the two marginals of the four links of p under ψ_s² dx and π_s. Then

    E_v ≤ 2β ∫₀¹ ∑_p d_p(s) ds.

This follows by testing the marginal difference against the bounded trace. If at most k marginals differ along the path, the charge costs at most r_v exp(2βk). More generally a summable profile independent of seam size suffices. Marginals need not agree away from a naively localized spin label. This is a criterion on the actual tilted states.

One exact cancellation case is a disjoint spectator. If X_s=X'_s⊗Z_s and Y_s=Y'_s⊗Z_s with the same nonzero positive spectator for all s, all spectator factors cancel, irrespective of their norms, spectra or number of crossing plaquettes. In particular for a product Wilson system with D acting as a discard on just one component tensored with exact transfers on all the others, only that component contributes. A simultaneous cutoff on total eigenvalue need not factor in this way.

The Jensen lower bound of §1539 and the crude seam supremum give E_v≤β h_v. Thus a certified upper bound e_v on E_v replaces the earlier tree budget by

    ε = ∑_v r_v exp(min{β h_v,e_v}).

The same inertia and cumulative correction bounds apply, with b=ελ at threshold t>b. The connected estimate does not by itself bound the protected rank or prove that e_v is small on connected large lattices.

## §1554. Finite moment enclosures without selecting a vacuum eigenvector

For positive nonzero trace-class A define u_p(A)=(tr A^p)^(1/p) and l_p(A)=tr A^(p+1)/tr A^p, p≥1. The finite spatial Wilson transfers are trace class by the continuous positive kernel trace formula, and the bounds pass to positive suboperators. Ordered eigenvalues give

    l_p(X₁)/u_p(Y₁) ≤ ‖X₁‖/λ ≤ u_p(X₁)/l_p(Y₁).

Both ends converge to the same ratio at fixed volume. This upper endpoint can be used directly as a node charge, taking its minimum with r_v exp(β h_v). To track the connected part itself set

    P_p(s) = (1/p) log(tr X_s^p / tr Y_s^p).
    P'_p(s) = tr(F X_s^p)/tr X_s^p − tr(F Y_s^p)/tr Y_s^p.

This follows by differentiation under trace and cyclicity. Each finite-p derivative difference cancels any common tensor spectator exactly. Moreover E_v is squeezed by the lower and upper log-ratio bounds above at s=1 minus the opposite bounds at s=0. Hence no top eigenvectors or prior separation are needed for convergent enclosures. The traces still involve the discarded operator, including any child spectral data used to define it. This method may be expensive and the convergence is not claimed uniform.

For many identical spectators one should strip common factors before using the absolute trace bounds. For example u_p(Z)≥‖Z‖ while l_p(Z)≤‖Z‖, so applying the upper charge directly to N such spectators incurs the spurious multiplier (u_p(Z)/l_p(Z))^N. The pressure difference has no such penalty. A practical test for the next step is to estimate signed boundary responses or enforce spectral moment bounds only on a connected neighborhood, with a rigorous remainder for correlations across its edge.

C1560.lean checks three scalar comparison steps only. The Wilson order comparison, derivatives, marginal bounds and trace convergence are paper arguments pending independent review.


# §§1555–1556 | Restricting the variance budget to physical tests

Use the periodic SU(2) Wilson law of §1544. Let b≤19 be the number of link colors, Δ=18 the link adjacency degree bound, P_i the single-link conditional expectation given the other links, and Q_i=Id−P_i. The sufficiency result below does not require a single-link redraw gap on the full space of spacetime functions.

## §1555. A directional seam budget

Fix the finite gauge-invariant rational dictionary of §1507 with δ in (0,1). In a time torus of length N>T+1 let F be the centered sum of one dictionary observable f over times 1 through T. Sweep the links once by colors as in §1544 and write g for the result. The only needed variance inequality is

    ‖g‖² ≤ K ∑_i ‖Q_i g‖².

The same K should work for all f, arbitrarily large T and all sufficiently large N for each such T. The sweep preserves gauge invariance by equivariance of the conditional laws. The argument below uses g as it stands, without assuming it still belongs to the dictionary.

For a region B put v_B=‖g−E[g|outside B]‖² in the actual periodic law. Split B into A,C with union B and permitted overlap. Put p_A=E[g|outside A]−E[g|outside B], and likewise p_C. Define s=‖p_A‖²+‖p_C‖² and c=⟨p_A,p_C⟩. These are exterior-averaged quantities. The identities s=⟨g−E[g|outside B],p_A+p_C⟩ and v_A+v_C=2v_B−s give

    s² ≤ v_B(s+2c),      (1−r)v_B ≤ v_A+v_C

for r=max(0,2c/s), taking r=0 if s=0. This tests only the two predictions of the same g. No maximal correlation over arbitrary pairs of boundary readings or supremum over exterior configurations occurs.

If the cuts are randomized with fixed weights and mean r≤r_j<1 for every required g and node at level j, and any link is repeated with probability at most p_j, the recursion to singleton leaves gives

    K ≤ ∏_j (1+p_j)/(1−r_j).

Indeed the child inequalities involve the same full-law costs ‖Q_i g‖². Average those inequalities and use the overlap probability. Every directional seam test at a fixed node and cut is a quadratic form comparison in the coefficients of f, since the sweep and all predictors are linear. For instance 2c≤r_j s is such a comparison. Its entries still require conditional Wilson integrals. Coarse cuts or poorly chosen subspaces can make r_j near one.

## §1556. Physical gap and unrelated slow redraw modes

Write D_sw=‖F‖²−‖g‖². The degree argument of §1544 gives ∑‖Q_i g‖²≤Δ² D_sw and D_sw≤4∑_colors ‖(Id−P_color)F‖², where P_color refreshes the entire color. Consequently

    ‖F‖² ≤ C ∑_colors ‖(Id−P_color)F‖²,     C=4(1+KΔ²).

An alternative sufficient hypothesis tests F itself. Put L=∑Q_i, the unnormalized redraw generator in positive sign. Suppose the spectral projection of L below θ>0 captures squared norm at most ρ‖F‖² for some ρ<1, uniformly on these tests. The projection above or at θ then gives

    (1−ρ)‖F‖² ≤ 2‖F−g‖²+2⟨g,Lg⟩/θ ≤ 2(b+Δ²/θ)D_sw,

by summing the b color increments by Cauchy. This gives C=8(b+Δ²/θ)/(1−ρ). Arbitrarily slow eigenmodes of L are permitted if their combined overlap is controlled. Neither this condition nor the directional seam condition has been established uniformly.

For both versions, take N to infinity first at fixed spatial lattice and T, then T to infinity along the allowed subsequence. With A the stationary positive transfer, D(f)=‖f‖²−‖Af‖² and f centered in its stationary law, the color variance terms each cost at most T D(f) in the N limit. Indeed variables refreshed in distinct slices of one color are independent given the color exterior. For each summand one may additionally condition on all refreshed links at other times without changing its averaged conditional variance. The predictor Af on the next slice now suffices. The covariance sum on the left divided by T converges to the stationary susceptibility, giving

    ⟨f,(1+A)(1−A)⁻¹ f⟩ ≤ b C D(f).

Finite-window convergence and summability here use the simple top eigenvalue and compactness at each fixed lattice. No uniform rate is used.

Let λ be the largest centered transfer eigenvalue. If λ<exp(−aE), the desired physical separation at fixed E>0 already holds. Otherwise take a unit eigenvector v at λ and f its orthogonal projection onto the stationary centered dictionary. With d=1−λ² and κ=δ² exp(2aE)/(4(1−δ)), §1507 gives e=‖v−f‖²≤κd. Choose δ with κ(1−exp(−2aE))≤1/2. Put m=‖f‖²=1−e≥1/2. Then f=mv+h with h perpendicular to v and ‖h‖²=em, so

    m²(1+λ)/(1−λ) ≤ b C D(f) ≤ b C(d m²+em) ≤ b C(1+2κ)d m².

It follows that

    1−λ ≥ min{1−exp(−aE), 1/√(b C (1+2κ))}.

Thus either K=O(a⁻²) for the swept physical tests or θ bounded below by a positive multiple of a² with ρ bounded away from one suffices at fixed δ for small a. This is a transfer-gap reduction only. The dictionary may be very large and uses stationary data. D1560.lean verifies the scalar directional inequality, overlap arithmetic at b=19, Δ=18, dictionary cost and final cancellation. Projection, limit and Wilson bounds are paper arguments.


# §§1557–1558 | Exact replica signs and an obstruction after path summation

Paper argument in stationary finite-spatial SU(2) Wilson theory with normalized real trace and even periods ≥6. The obstruction below concerns the temporal-gauge enlargement. Gauge projection before taking absolute values could change it.

## §1557. A signed one-dimensional conditional law

Use temporal gauge on the time interval and the corresponding stationary chain on all spatial link configurations. Its reversible density k(x,y) against the stationary measure π has the form

    k(x,y)=a(x)a(y) exp(β ∑_e x_e·y_e)

for positive a, by the transfer ground-state transform. Indeed the positive gauge-invariant ground state of §1513 remains a ground state of the ungauged transfer because gauge averaging on the input leaves it fixed. Strict kernel positivity gives simplicity. On invariant functions the ungauged chain acts by the physical transfer A. Equivalently start with the stationary slab with connectors and change variables at vertices to set the open interval's connectors to identity. Endpoint weights are separately gauge invariant.

Take two independent chains. At each time write the unordered pair U in a measurable reference order (x,x′), recording a sign for the actual order. Ties have probability zero. Give unordered pairs their stationary law ρ. For a transition U to V=(y,y′) put

    b=k(x,y) k(x′,y′),   c=k(x,y′) k(x′,y),
    M=(b+c)/2,          L=(b−c)/2.

These are kernels against ρ. M is a reversible Markov density. L represents the product chain on antisymmetric functions, by identifying such a function with its value on the reference order. Changing reference orders only conjugates L by signs. Conditional on the unordered path the initial sign is fair, and successive sign increments are independent with means

    L/M = tanh[(β/2) ∑_e (x_e−x′_e)·(y_e−y′_e)].

Indeed the path density factors into b for equal signs and c for different signs and the change to initial sign and increments is bijective. Therefore the kernel ratio L^T/M^T, where powers denote compositions, is precisely the conditional expectation of the product of these means given the two unordered endpoints. In particular all intermediate path cancellations occur before this ratio is computed.

For any centered gauge-invariant f, the isometric embedding (f(x)−f(x′))/√2 intertwines A and L. Thus a physical certificate at lag T is an upper bound on L^T restricted to that image. One signed test for a dense family is to bound the integral of the product of the two endpoint differences (in reference order), times the above product of means, against stationary unordered paths. With the isometric normalization this is exactly ⟨f,A^T f⟩. No independent upper bound is implicit in this identity.

## §1558. Absolute values after summing the paths still lose information

Let P denote the joint law of the two ordered initial and two ordered final slices after T steps, and P' the same law with just the final two replicas exchanged. Write |L^T| for entrywise absolute values of the already composed kernel. With TV normalized to lie in [0,1],

    ‖ |L^T| ‖ ≥ ⟨1, |L^T| 1⟩_ρ = TV(P,P').

The equality follows from the two product densities built from the single-chain T-step density in place of k. It also follows by conditioning on unordered endpoints and comparing a binary orientation and its reversal. The norm is at most one by domination by M^T.

Take m=V/2 vertex-disjoint spatial links along one coordinate, with V spatial vertices. The ordered endpoint statistic R is the average of x_e(0)·x_e(T) in the first replica over this matching. Under P', the two slices in the statistic are independent. The matching entries within either slice are independent Haar by vertex gauge invariance. The summands are independent centered variables in [−1,1], so P'(R≥1/2)≤exp(−m/8) by the bounded-variable exponential estimate.

Under P let D_{e,t}=1−x_e(t)·x_e(t+1). By telescoping each unit quaternion difference and applying Cauchy,

    m(1−R) ≤ T ∑_{e,t} D_{e,t}.

These are the original temporal plaquette defects, unchanged by the open temporal gauge choice. The subset chessboard bound of §1480 as used in §1542 gives E exp[(β/2)∑ D_{e,t}]≤C^(mT), C≥1 absolute for β≥1. All mT plaquettes are distinct and parallel. Independence between times is unnecessary. Take the stationary time limit at fixed finite spatial lattice, T and β first. Hence

    ‖ |L^T| ‖ ≥ 1−exp(−m/8)−exp[m(T log C−β/(4T))].

In particular if β≥(4 log C+1)T² and β≥1, the second error is at most exp(−mT/4). Even after exact signed path summation over T steps the absolute kernel has norm approaching one exponentially in volume. A positive comparison using this absolute kernel at one such lag cannot supply a volume-uniform contraction.

The distinguishing statistic uses gauge frames transported through time. It need not be a product of physical endpoint readings. Accordingly this result does not exclude stronger cancellation from projecting both ends to the physical sector, from retaining the signed operator, or from longer lags such as fixed physical times with T much larger than √β. It sharpens the warning in §1542 by considering the exact sign average through a block. The remaining test is to control signed cancellation after gauge projection on the excitation subspace.


# §§1559–1560 | Vacuum centering on two Wilson plaquettes

## §1559. Exact stationary overlaps

Use open SU(2) spatial squares with either one common edge or disconnected, and stationary time. Let u,v be the normalized traces of the two elementary loops. In the vacuum probability law π define the raw normalized Gram entry R=E[uv]/E[u²] and its centered counterpart C=Cov(u,v)/Var(u). Symmetry makes both Gram diagonals equal before normalization. Eliminating the first direction in either unit-diagonal Gram by Schur complement reduces the second diagonal by R² or C². These quantify equal-time linear prediction in two observable directions only. They do not measure the full transfer gap or an operator-norm bound for its spatial interface.

Full open-geometry intervals, including Taylor, spin and eigendirection errors, follow. The disconnected control uses the single-square vacuum twice independently, so C=0 exactly.

| β | Disconnected R | Adjacent R | Adjacent C |
|---|---|---|---|
| 1/2 | [0.059449246169, 0.059449246170] | [0.059449355167, 0.059449355168] | [0.000000103229, 0.000000103230] |
| 1 | [0.208659397990, 0.208659397991] | [0.208679744051, 0.208679744052] | [0.000017488027, 0.000017488028] |
| 2 | [0.569004402578, 0.569004427419] | [0.570212684186, 0.570212800870] | [0.001008847887, 0.001008964571] |

At β=2 the adjacent raw Schur reduction exceeds 0.325 and the centered reduction is below 0.000001019. A genuine positive connected response survives at each coupling tested.

## §1560. Reproducible rational certificate

Check.py adapts the §1547 theta graph and one-square Haar calculations. Each shifted plaquette weight exp(β(1+t)) is divided by a common per-plaquette scalar, its degree-26 Taylor approximation's Haar mean. This has no effect on the eigenvectors. Keep twice-spin labels through 5, giving dimensions 6 for one square and 69 for the shared-edge pair. Write D for the positive diagonal norm-over-temporal-multiplier matrix and G for the spatially weighted Gram in the unnormalized Haar-orthogonal polynomials of §1547. In the D inner product the finite operator is B=D⁻¹G. Mapping coefficients x to the polynomial ∑ x_i p_i multiplied by the square root of the spatial Taylor weight defines L with B=L*L. Thus LL* is the symmetrized finite transfer and the vacuum density is approximated by the square of Lx divided by its integral.

Thirty rational rounded power steps supply a trial x. The checks use exact fractions. Write q for its Rayleigh quotient, r for the squared relative residual, τ for tr B. The program verifies q>1, τ<2 and r<10⁻⁴⁸(q−τ+1)². By positivity the second eigenvalue is at most τ−1, so the sine to the leading line is below 10⁻²⁴. Applying L and renormalizing can only decrease this sine, by the singular-value decomposition.

For the truncation comparison let M bound the Taylor spatial weight by evaluating all traces at 1. Let h be the largest omitted temporal eigenvalue from enumerating the normalized Taylor character products, with the one-square case following from the checked monotone ordering. The omitted part of the spatial sandwich costs at most Mh. If e is the per-factor geometric Taylor remainder in §1548, each full positive transfer kernel lies between the spin-unrestricted Taylor kernel and (1−e)⁻⁹ times it, including both endpoint half weights. A pointwise comparison on absolute test functions bounds the additional norm error by M[(1−e)⁻⁹−1] since the normalized temporal Taylor convolution has norm one. This exponent also covers a single square. Denote the combined norm error by b.

Project the full top eigenvalue equation onto the finite top line's complement. Since the full top eigenvalue is at least q−b and the finite complementary norm is at most τ−q, the sine of the angle is at most b/(2q−τ−b). Consequently the absolute error of any moment tested here is bounded by a=4(10⁻²⁴+b/(2q−τ−b)) using unit-vector Cauchy and bounded traces. Mean squares and the disconnected product use the corresponding two-factor inequality. Each covariance and variance error is ≤3a. With trial variance V>3a, either normalized ratio error is ≤6a/(V−3a), using absolute trial ratios at most one. Output lines labeled full give outward-rounded bounds in trillionths. Floating-point diagnostics are not used for decisions.

This is a finite experimental certificate conditional on the analytic reduction. The representation, kernel and error arguments remain paper proofs. No bound uniform in geometry or coupling is claimed.



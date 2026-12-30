# Yang–Mills §§1477–1488 | Which modes require separated measurements?

The previous pair construction has trivial intersection with a sufficiently slow transfer window under the condition in B. This does not rule out large overlap. Branch A locates a hierarchy of hard directions in intermediate spectral bands. The extension below allows sums over many patches even at growing coupling. All conclusions beyond the named scalar Lean implications are paper arguments pending review.

## Additional result | Combining the band construction with smooth local responses

In the stationary finite spatial SU(2) setting of A, fix k≥2 and β≥1 at most polynomial in log V. For any prescribed N=O(V^(k−δ)) output-coordinate and patch pairs of size ≤s, with fixed δ>0 and s, and any fixed p>0, the band subspace in A contains a unit v with detected quotient K(v)≤V^(−p) for sufficiently large V. K is the §1476 quotient optimized over sums of arbitrary square-integrable readings on the prescribed pairs. One region containing the output and j−1 other regions of bounded size with finitely many shapes per translation give O(V^j) pairs. Thus j<k fails on that band. Count an independently located output separately. Branch A gives positive detection with k plaquettes at fixed β. Under a β^(2k+1)→0 this band lies outside every fixed physical slow window.

### Proof

By F, each field W is a sum of n≤2^s N terms b_e,S over the downward closure, with sum of squared product-Haar norms ≤3^s 2^(13s) exp(24βs) ‖W‖_π². Here e includes the output axis. Write v=A g with ‖g‖≤1/θ using the lower band endpoint in A. Define h_e,S by

    ∫ ∇_e v b_e,S dπ = ∫ h_e,S b_e,S dx_S

where dx_S is Haar. Integrate g of the forward slice times the centered forward score against the joint law, retaining density in X_S. The score is β times the difference of the transported neighbor tangent reading and its conditional mean given X.

Rotate any link in S by a unit-speed quaternion coordinate subgroup. As a function of angle, h extends to a strip of width c/(1+β) with supremum ≤C(1+β)exp(12βs)/θ. Indeed condition on the full exterior of S including the forward slice and connectors. The real conditional density is ≤exp(12βs). An imaginary angle τ changes at most six action terms by ≤Cβ|τ| each for |τ|≤1. For the score's mean the forward law is a tilt by exp(β∑ X_l·V_l) of a measure independent of X. Relative to the real-angle law the complex tilt differs from one by at most exp(Cβ|τ|)−1≤1/2 for small c. Thus the denominator stays away from zero and the tangent reading remains bounded even when the rotated link is e. Integration against the exterior costs at most ‖g‖ by Cauchy. The uniform bounds justify analytic integration.

Let P_L cut each link at spherical harmonic degree L. Then

    ‖(1−P_L)h_e,S‖₂ ≤ C_s (1+β)^2 exp(12βs) θ⁻¹ exp(−c' L/(1+β)).

Indeed the Fourier tail on each rotation circle above absolute frequency L/3 has this bound by contour translation and geometric summation. On degree l>L the three squared generator norms sum to l(l+2) times squared norm by the round Laplacian. Circle frequencies have magnitude ≤l by homogeneous polynomial restriction. Frequencies ≤L/3 in absolute value contribute at most l²/3 times squared norm in total. Hence the three high-frequency tails together control that eigenspace. Rotations preserve each degree, so sum squares in l and then over ≤s links.

Impose P_L h_e,S=0 for all pairs in the downward closure. These are linear constraints on v, at most n(L+1)^(3s) since degree l on the three-sphere has dimension (l+1)². Take L the ceiling of C_(s,k,p)(1+β)(1+β+log V). This costs o(V^k) constraints. A nonzero solution in the band subspace exists and can be normalized. Multiply the tail bound by √n and the square root of the expansion bound by Cauchy. Since θ⁻¹ is polynomial in β and the §1465 Fisher lower bound λ stays positive for β≥1, taking the fixed constant sufficiently large makes the pairing ≤V^(−p/2)√λ ‖W‖_π. Squaring and dividing by the Fisher cost proves the assertion, also for the closure by continuity.

## Verification boundary

Tail1488 checks two scalar inequalities related to the tail estimate. D1488 and E1488 check scalar steps in those branches. The full harmonic argument, band construction, reflection estimates, support expansion and continuum estimates have not been formalized. See the ledger. No uniform physical contraction or continuum mass gap follows.



# §§1477–1478 | An intermediate spectral band for every interaction order

Paper proof in the stationary finite-spatial SU(2) setting of §1476. Fix β>0 and 1≤k≤M, with the disjoint grid of M≥4V/25 plaquettes and exposed edges of §1431. Write t_i for their normalized traces, A for the stationary physical transfer and H=C* C ≥ A² for the auxiliary transfer. Define

    w=1/[8192(1+6β)²],   T=(1+4/β)^4−1,   D²=(1+T/w)^k,
    m=3k w^k/2,   B=2+18β+36 C₁ (1+β)k,

where C₁≥1 is the one-link inverse constant of §1442. The following band of the physical transfer has rank at least binom(M,k)/2 on the centered gauge-invariant neutral space.

    θ=m/(16 B D²),     α=(1+m/(16 B))^(−1/2),     θ ≤ A ≤ α.

On a subspace of that dimension the gradient tests of linear combinations of k-plaquette products detect at least m/(4B) times the squared norm. This bound is uniform in V for fixed β,k.

## Retention

For real coefficients indexed by k-element sets let f be the centered sum of c_S times ∏_{i∈S}t_i, with y=‖f‖². Conditional on the spacetime exterior of the exposed edges, t_i are independent with variances σ_i²≥w. Expand f in products of t_i minus conditional means, with conditional coefficients b_U. Write ∂_J for the mixed derivative with respect to the scalar readings indexed by J. For 1≤l≤k,

    ∑_{|J|=l} (∏_{j∈J}σ_j²) E_cond |∂_J f|²
       = ∑_U binom(|U|,l) b_U² ∏_{i∈U}σ_i² ≤ binom(k,l) E_cond f².

Indeed each monomial containing J loses precisely the factors indexed by J, and the resulting centered products remain orthogonal. In particular y≥w^k ∑ c_S², proving linear independence.

Use the coherent transform J₀ and normalized vector ψ=J₀1 from §1476. There, each coordinate annihilator a_i acts on the kernel vector u(x) by multiplication by x_i, and [a_i,a_j*]=δ_ij/β. Consequently for the ambient polynomial P=f(a), one has ⟨J₀g,P*ψ⟩=⟨g,f⟩ and

    ‖P*ψ‖² = ⟨f,A f⟩ + ∑_{ν≠0} β^(−|ν|) ‖J₀(∂_x^ν f)‖² / ν!.

This is the same finite normal ordering as for pairs. Each nonzero ambient derivative hitting plaquettes J is bounded in absolute value by |∂_J f| by multilinearity and unit quaternion replacement. The total weight hitting exactly J is at most T^|J|. Since J₀ is contractive, the mixed derivative identity gives ‖P*ψ‖²≤z+(D²−1)y≤D²y with z=⟨f,A f⟩. Therefore y²≤z[z+(D²−1)y]. Putting q=D²−1 and ρ=2/(q+√(q²+4)), we obtain z≥ρy and ⟨f,H f⟩≥ρ²y. The spectral ranks above or at ρ for A and ρ² for H are both at least binom(M,k) by the variational principle.

## Excluding both tails while preserving detection

The Gram trace of the centered products is at most binom(M,k), hence y≤2∑ c_S² on a coefficient space of at least half that dimension. On this space the exposed-edge derivatives give

    E(f) ≥ ∑ᵢ E[(1−t_i²)|∂_i f|²] ≥ 3k w^k ∑ c_S² ≥ m y.

Indeed the three complementary quaternion coordinates each have conditional variance ≥w, and the top conditional interaction terms of ∂_i f give at least w^(k−1) times the sum of c_S² over sets containing i. The degree estimate of §1442 with p=1,d=4k gives

    ‖Lf‖² + ∫∇fᵀ I ∇f dπ ≤ B E(f).

Split f=g+v+h into the spectral bands of A below θ, in [θ,α], and above α. Pairing g with P*ψ through J₀ yields ‖g‖≤D√θ√y since ‖J₀g‖²≤θ‖g‖². Thus |⟨g,−Lf⟩|≤E(f)/4. For h=A u with u the restricted inverse applied to h, the one-sided score inequality of §1436 gives

    F(h) ≤ (‖u‖²−‖h‖²)/2 ≤ (α^(−2)−1)y/2.

The factor 1/2 comes from using the inverse of the two-sided Fisher matrix I. Weighted Cauchy yields |⟨h,−Lf⟩|≤√(F(h) B E(f))≤E(f)/4. Hence ⟨v,−Lf⟩≥E(f)/2. This proves injectivity of the band projection on the selected space. The test W=∇f has squared pairing divided by ∫ Wᵀ I W dπ at least E(f)/(4B)≥m‖v‖²/(4B). Any fixed detector span of dimension smaller than this image dimension has a blind direction there by linear algebra.

For fixed k and β≥1, θ is of order β^(−3k−1) and 1−α of order β^(−2k−1). If a β(a)^(2k+1) tends to zero as a tends to zero, then α<exp(−a E_*) eventually for every fixed positive E_*. The entire displayed band is then outside the physical slow window. This identifies where a large interaction hierarchy can occur without resolving the slow window itself.


# §§1479–1480 | Which multipoint obstructions survive at low physical energy?

Paper argument. Stationary finite-spatial SU(2) Wilson law, β>0, normalized trace, unit round links, spacing a, A the positive stationary transfer, H the full adjacent-record operator in §1476, R its projection at θ. Write D(f)=‖f‖²−‖Af‖² and Q=1_[exp(−aE),1](A) on centered invariant functions.

## Excluding the original pair image

Condition on the full spacetime exterior of the exposed links in §1476. The exterior contains both adjacent slices and connectors. Therefore the mean conditional variance is bounded above by ⟨f,(Id−H)f⟩ ≤ D(f). In particular on the coefficient half-space selected in §1476 it is ≥ w²‖f‖²/2. Since R commutes with H,

    D(Rf) ≥ ⟨Rf,(Id−H)Rf⟩ ≥ (w²/2 − D₀² √θ) ‖f‖².

Under the stated §1476 threshold, D₀²√θ ≤ (3w²/(2B))² ≤ w²/4. Thus the *entire* constructed image misses the physical band in the sense of trivial intersection when 1−exp(−2aE)<w²/4, for instance at fixed E if a(1+6β)^4 → 0. This uses no continuum conjecture. It allows a nonzero projection onto the band.

## Stronger version with constants independent of β on even spatial tori

Take spatial periods even ≥6, with stationary time obtained as the limit of even periodic time at fixed spatial lattice and β. Put b=1+6β and z_i=b(1−t_i). For every fixed k, centered square-free k-fold products of the z_i have a coefficient subspace of dimension ≥ half the number of products with

    ⟨f,(Id−H)f⟩ ≥ δ_k ‖f‖²,       δ_k>0 independent of β and volume.

The proof needs a uniform moment bound. We give the details since a bound from a single tilted-link variance alone would be insufficient.

### Plaquette moment bound

On the four-dimensional even torus of N vertices use the partition function Z(β) with density exp(−β∑_p(1−t_p)) relative to product probability Haar. For fixed plaquette orientation let g_p=exp(β(1−t_p)/2). Then

    E g_p ≤ (E ∏_{p parallel} g_p)^(1/N) ≤ (Z(β/2)/Z(β))^(1/N).

For the first inequality index parallel plaquettes by centers, with half-integer coordinates along their two axes and integer coordinates along the others. Cut the torus into equal halves between center layers, reflecting across two opposite planes. Along a plaquette axis these are vertex planes. Given the links in the planes the halves are independent mirror copies, so Cauchy–Schwarz bounds the squared expectation of a product over a subset by the two expectations obtained by mirroring each half. For a transverse axis the planes bisect links. Gauge these crossing links to identity by independent vertex changes at their endpoints, valid since the cut links form a matching, Haar measure on other links is preserved and the insertions are gauge invariant. Crossing weights are then products of exp(β x·y−β) on mirrored tangential links. This is a positive definite kernel by its power series, giving the same Cauchy–Schwarz inequality. No test plaquette crosses a transverse cut.

To see full dissemination, maximize log expectation divided by subset size over nonempty subsets and among maximizers first maximize cardinality, then maximize the number of neighboring pairs with equal membership (count all four directions). Both mirror extensions of a maximizer attain the same optimal log bound, with the empty set allowed at zero total log. Both extensions have the original cardinality since they average to it and any larger nonempty maximizer is excluded. If a cut has a mismatched neighboring pair, the two extensions together strictly improve twice the agreement count since interior edges are copied twice and every cut edge now agrees. For a nonconstant maximizer use a cut through a mismatch. One extension then strictly improves the agreement count at equal cardinality, a contradiction. Thus the full set attains the maximum.

### Uniform partition ratio

A spanning tree gauge leaves 3N+1 free links with product Haar. Restrict these to distance ≤(1+β)^(-1/2) from identity. Each ball has mass ≥ c(1+β)^(-3/2), and each plaquette costs at most 8 in the exponent by the triangle inequality and 1−cos x ≤ x²/2. Thus

    Z(β) ≥ exp(−48N) [c(1+β)^(-3/2)]^(3N+1).

For the upper bound select 3N−3 plaquettes ordered to introduce one fresh link at a time after tree fixing, leaving four initial wrap links free. First use the nonwrapping rectangle. Induct on dimension by taking a tree at height zero and all nonwrapping height links. Starting with the base construction, each horizontal nonwrapping edge on the next layer is introduced by the vertical plaquette above its predecessor. This handles every nontree nonwrapping edge, with the one-dimensional interval as base. For each direction the remaining wrap links are indexed by the transverse rectangle. Start with one root wrap link. Traverse a spanning tree of that rectangle using one wrapping plaquette per new wrap link, with the two transverse nonwrapping edges already present. This introduces every remaining link except the four roots. Drop unselected factors, which are ≤1, and integrate in reverse order. Each integral is

    ∫ exp(−β(1−Re u)/2) du ≤ C(1+β)^(-3/2)

by radial Haar density proportional to sin² r and 1−cos r ≥ 2r²/π² on [0,π]. Tree fixing itself follows by choosing root gauge identity and recursively solving along tree links, preserving Haar on each remaining link. Hence Z(β/2)/Z(β) ≤ C₁^N (1+β)^6 with absolute C₁. Taking the Nth root then infinite-time limit at fixed β removes the residual factor. The periodic marginal converges by the positive compact transfer with simple leading eigenvalue. In particular E exp(z_i/12) ≤ exp(1/6) C₁ and E z_i^(2k) ≤ M_k = exp(1/6) C₁ 12^(2k) (2k)!.

### Consequence and surviving obstruction

Let r be the number of distinct k-subsets of the exposed grid. By Hölder each centered product has squared norm ≤ M_k. The coefficient Gram trace is ≤ r M_k. At least half its eigenvalues are ≤ 2 M_k. Given the exterior, the highest centered interactions for distinct k-subsets are orthogonal and each has squared conditional norm ≥ u^k with u=1/8192, by §1440 and scaling. This proves the claim with δ_k=u^k/(2 M_k). On this subspace

    D(Rf) ≥ (δ_k − ε²) ‖f‖²

whenever ‖(Id−R)f‖ ≤ ε ‖f‖. For example the coherent bound in §1476 extends to these polynomials by summing derivatives over touched plaquette subsets S. For |S|=j the derivative in z variables is the coefficient of the centered S interaction plus contributions from higher interactions before conditioning. More precisely conditional orthogonality gives

    u^j ∑_{|S|=j} E |∂_S f|² ≤ binom(k,j) ‖f‖².

Indeed after expanding in products of conditionally centered z variables, differentiating removes S and its variance factors. Multiplying back those factors counts each interaction T exactly binom(|T|,j) times. Each touched plaquette in the ambient derivative costs at most b²[(1+4/β)^4−1] after summing squared coordinate weights. Thus one can take ε=θ^(1/4)(1+b²[(1+4/β)^4−1]/u)^(k/2), which may require a β-dependent θ.

For the full raw product span, a slow vector f=∑ c_S centered(∏_{i∈S} z_i) must satisfy

    ‖f‖² / ∑ c_S² ≥ u^k / (1−exp(−2aE)).

Consequently its intersection with the slow band has dimension at most r M_k (1−exp(−2aE))/u^k by the trace bound. The ratio tends to zero at fixed k and E. Any survivors must be unusually coherent linear combinations in the large-eigenvalue tail of the Gram matrix. This argument does not bound the rank of Q on the whole Hilbert space or exclude low-energy *overlap*. It suggests targeting that tail and its coupling to higher orders, without assuming decay of correlations.


# §§1481–1482 | Pair tests, sparse choices and separable products

Paper deductions conditional on the §1476 pair construction, for real centered neutral observables. They concern its retained image at fixed β and small fixed θ. They do not locate this image in a near-unit spectral window.

## §1481. Recovering a detector from responses alone

Use M disjoint plaquettes, r=M(M−1)/2, f_c the centered pair polynomial with coefficient vector c, and Q its covariance matrix. Let P project onto Q eigenvalues ≤2 and S=R f_(ran P) with D=dim S≥r/2. Put α=3w²/2, λ the §1465 Fisher lower bound and B the §1476 degree constant. Let G be the Fisher Gram matrix of the raw fields ∇(t_i t_j), and let b(v) be their response vector against ∇v in ordinary integrated inner product. Then

    6λw² Id ≤ G ≤ B² Q,
    α w ‖v‖ ≤ ‖P b(v)‖ ≤ √2 B ‖v‖    for v in S.

The exposed-edge derivative bound works for every coefficient vector and proves the first lower bound. The degree estimate proves the first upper bound and ‖L f_c‖ ≤ B√(cᵀQc). Integration by parts gives the response upper bound. For v=R f_c with Pc=c, §1476 gives cᵀb(v) ≥ α‖f_c‖² and ‖c‖≤‖f_c‖/w, proving the other bound.

Thus use coefficients z=P b(v) directly, without solving for c. The detection quotient is ≥ α² w² ‖v‖²/(2B²). Even if z is perturbed within ran P by an error of norm ≤ ε‖z‖ with 0≤ε<1, multiply this guarantee by ((1−ε)/(1+ε))². The covariance and responses must still be obtained. No uniform sampling cost or stability of the spectral cut in Q is assumed. For retained v, F(v)≤(θ⁻¹−1)‖v‖² by conditional score Cauchy applied to C H⁻¹v, so this is also a relative floor for fixed parameters.

## §1482. How many terms are necessary?

**Adaptive sparsity.** For every 1≤m≤r, some unit v in S satisfies

    sup_{c with ≤m nonzeros} |b(v)ᵀc|²/(cᵀGc)
      ≤ (θ⁻¹−1) · 8 [m log(5er/m)+log 8]/(D−1).

Here and below omit zero denominators. Indeed T=G^(−1/2)b has operator norm ≤√(θ⁻¹−1) on S by the Fisher inequality. For each support the quotient is bounded by the squared projection of Tv onto the span of the corresponding columns of G^(1/2). Cover each such m-dimensional unit sphere by a Euclidean 1/2-net of size ≤5^m by disjoint balls. There are at most (er/m)^m supports of size m. For uniform v on the sphere in S and a fixed unit test u, the probability that |u·Tv| exceeds √(θ⁻¹−1) t is bounded by 2 exp(−(D−1)t²/2). This follows by writing v as a normalized Gaussian, conditioning on the transverse norm and using the Gaussian tail, giving 2(1−t²)^((D−1)/2) for 0≤t≤1. Above 1 the tail vanishes. Union bound with t²=2[m log(5er/m)+log 8]/(D−1) and doubling the net maximum proves the claim with failure probability ≤1/4.

Consequently even signal-dependent selection of o(V²) raw pair terms loses uniform coverage on S. A fixed linear dictionary of fewer than D fields has an exact blind direction by rank alone. These conclusions differ from imposing a single prescribed patch at each output link.

**Adaptive separable compression.** Even allowing dense pairs generated by low-rank factors has a limitation. Suppose c_ij for i<j are off-diagonal entries of a symmetric matrix A of rank ≤h. Its diagonal is arbitrary and discarded. Some unit v in S has quotient at most

    (4h / (6λw²)) · 16 B² · 4 [2M log 9 + log 8]/(d−1),

where d≥r/4, for d>1. In particular h=o(M) fails. To see this, restrict to the subspace of S where b(v) has no Q components above 4. This costs at most r/4 dimensions since tr Q≤r. On this d-dimensional subspace ‖b(v)‖≤2B‖v‖ by integration by parts. Write N(v) for the symmetric zero-diagonal matrix with entries b_ij(v). Its Frobenius norm is ≤2√2 B‖v‖. For two Euclidean 1/4-nets in dimension M with at most 9^M points each, apply the same spherical bound to xᵀN(v)y with

    t²=2[2M log 9 + log 8]/(d−1).

With probability ≥3/4, ‖N(v)‖op ≤ 4√2 B t by approximating both unit vectors. For a random equal-probability independent partition U,W of the indices, b(v)ᵀc equals twice the expected Frobenius pairing of the U,W blocks of N and A. Each block of A has rank ≤h and Frobenius norm ≤‖c‖, so the absolute pairing is ≤√h ‖c‖ ‖N(v)‖op by singular value decomposition. This avoids any bound on the discarded diagonal. Squaring and using G≥6λw² Id proves the estimate. The sparse estimate also holds on this same smaller sphere with D replaced by d, so both failures can occur on a common signal.

A product of two linear plaquette sums, with same-index terms removed, contributes rank at most two after symmetrization. Conversely spectral decomposition realizes any pair coefficient array with at most M such products. Thus the worst-case count of these factors is of order M, while the worst-case raw pair count is of order M² for a fixed sufficiently small positive coverage target. This distinction does not rule out sparse reconstruction for particular physical observables, more general nonlinear tests, or the near-unit sector.


# §§1483–84 | Cumulative detection across all interaction orders

## 1483. A single cost bound for mixed degrees

Use §1465's spatial Wilson law at β>0 and the left orthonormal frame. Grade a product of link polynomials of degrees d_e by n=∑_e d_e². Let P_n be the ordinary L²(π) orthogonal projection onto the span of all products of grade at most n, applied componentwise. Put P_{−1}=0 and Δ_n=P_n−P_{n−1}. The following bound holds for every polynomial field W at every finite volume.

    ∫ Wᵀ I W dπ ≤ ∑_{n≥0} M_n ‖Δ_n W‖²,
    M_n = 6 + 18β + 18 C n.

In particular the constants have no dependence on the number of different patches used or the highest degree allowed. The grade itself charges every link with nonconstant dependence.

**One-link calculation.** On the unit quaternion sphere tilted by exp(b·x), |b|≤B=6β, split h into orthogonal increments h_d of degree d in tilted L². The positive weighted Laplacian T maps polynomials of degree d into degree ≤d+1. Its degree d+1 block is the projection of d(b·x)h_d because the drift acts on a homogeneous piece of degree j by b·∂ minus j(b·x). Its norm is at most Bd times the input norm.

For the diagonal put m=⌈2B⌉+1, z=(B+b·x)/2, q=∑_{j=0}^m z^j/j!. Then exp(z)/2 ≤ q ≤ exp(z) by the Poisson mean bound on the tail, and |∇q|≤Bq/2. Haar energy of qh_d is bounded by (d+m)(d+m+2) times its squared norm by the spherical spectrum. Differentiating the product and comparing q² to exp(2z) gives

    ‖∇h_d‖² ≤ [8(d+m)(d+m+2)+2B²] ‖h_d‖²

in the tilted law, with zero energy at d=0. By symmetry and 2xy≤x²+y² the adjacent blocks charge at most 2Bd to level d. Thus

    ‖∇h‖² ≤ C ∑_d d² ‖h_d‖²,    C=8(1+m)(3+m)+2B²+2B.

**From one link to all grades.** Condition on the spacetime exterior of one of the nine spatial colors. The free links have independent tilts of the above type. Tensor the degree splittings for these links. By applying the one-link bound separately and summing, the color energy is at most C times the sum of squared component norms weighted by conditional grade ∑ d_e² in that color. This weighted sum is exactly the sum over n≥0 of squared distances to conditional grade ≤n. Every global P_n h restricts to a conditional polynomial of grade ≤n because degree splittings only lower degrees. After integration the conditional distance at n is therefore bounded in squared mean by ‖h−P_n h‖². Summing yields the scalar bound 9C∑ n‖Δ_n h‖². Apply this componentwise and use the connection and divergence estimates of §§1459 and 1469 to obtain the asserted cost.

## 1484. Residual recursion with a computable certificate

Write g=∇v, a_n=‖Δ_n g‖². At stage N append Δ_N g/M_N to the current field, initialized at zero. Its pairing with g and its upper cost estimate both equal

    S_N = ∑_{n≤N} a_n/M_n.

Consequently detected energy K_N ≥ S_N, including all cross-grade terms. Each monomial needs at most N input links plus the output link. Gauge and center averaging preserves that budget since group actions rotate each input separately. Arbitrary sums of different patches are required. For any target fraction ρ, the residual bound λ F(v) ≤ ‖g‖² of §1465 gives the sufficient stopping test λ S_N ≥ ρ ‖g‖². A sharper test for any candidate W is

    F(v) − K_N ≤ ‖g−I W‖²/λ

when W belongs to the stage, by completing the square. Reoptimizing over all accumulated fields dominates either certificate. For fixed finite lattice the optimized residual tends to zero since polynomials are dense and I is bounded above and below. For the unoptimized sum the remaining certificate increment is bounded by ‖g−P_N g‖²/M_{N+1}.

In particular if ∑ n a_n ≤ L ‖g‖², choosing N≥2L retains at least half of the gradient norm squared and K_N/F(v)≥λ/(2M_N) whenever F(v)>0. This reduces the problem to an ordinary spatial degree-tail estimate, without an inverse Fisher matrix or losses multiplied across levels. No uniform L or continuum bound is proved. The constants deteriorate with β. D1488.lean checks scalar inequalities only, including tail summation and a reciprocal-weight gain. Its diagonal lemma is an auxiliary polynomial inequality and does not formalize the tilted spectral estimate.


# §§1485–86 | A macroscopic odd time block measures the spectral edge

In the stationary Wilson chain of §1474 let w be a centered real calibrated slice observable with finite positive norm. Write C(t)=⟨w,A^t w⟩ for integer time, x_j=C(2j). Choose 0<m<j. For any square-integrable real reading S of the slab [−m,m] odd under time reflection, set G=E[S²]>0 and t=E[S w(U_j)]. Then

    2 t² / G ≤ x_(j−m) − x_j.

Indeed let h=A^(j−m)w. The Markov property and oddness give 2t=E[S(h(U_m)−h(U_−m))]. The squared norm of the difference is 2(x_(j−m)−x_j). Equality is attained with that difference as S whenever its norm is positive. The same upper bound holds in the calibrated limit for each converging reading. The lattice-to-continuum step requires convergence at the indicated physical lags, including rounded ones, and a nonzero limiting denominator when taking a ratio.

## One fixed word is exponentially optimal

In physical units assume C(t)=∫exp(−tE)dν(E) with 0<C(0)<∞. A fixed preliminary positive-time smoothing can ensure finiteness, provided its calibration is justified. Let b=inf supp ν and fix 0<α<1. Use just S=w(U_(αT))−w(U_(−αT)), interpreted by its limiting correlations. Then

    G=2(C(0)−C(2αT)),
    t=C((1−α)T)−C((1+α)T),
    Q(T)=1+2t²/[G C(2T)].

Take Q=1 when G=0. For this specific trial

    lim log Q(T)/(2αT) = b.

For any other odd slab trial the limsup is at most b. In fact Q(T)≤C(2(1−α)T)/C(2T) by the block inequality. For every u>0, log C(uT)/T tends to −ub by bounding the integral above with C(0) exp(−ubT) and below by the mass in [b,b+ε] times exp(−u(b+ε)T). This proves the upper estimate and settles b=0. If b>0 the second term in t is bounded by exp(−2αbT) times the first, so eventually t≥C((1−α)T)/2. Since G≤2C(0), the reverse exponential estimate follows. No spectral atom or uniform approximation of h is needed.

A sufficient and necessary test for b≥c is therefore that for every ε>0, along arbitrarily large T the endpoint Q(T) is at least exp(2α(c−ε)T). For any odd trial the same lower estimate suffices. A finite-T certificate Q≥R also gives

    ν([0,d]) ≤ exp(2dT) C(2(1−α)T) / R.

The finite-T bound alone does not exclude a smaller positive spectral weight. All limits are taken after physical calibration at each fixed T. A common c>0 on a dense family orthogonal to the vacuum would annihilate the spectral projection below c there and hence throughout the centered space. Uniform finite-cutoff contraction is stronger and is not obtained this way.

## Consequence and limitation

Allowing the time window to grow linearly makes a single endpoint difference sufficient at the exponential scale, even if the spectral edge is continuous. The price is an exponential lower estimate for a ratio of decaying correlations. For the endpoint trial this repackages the spectral edge exactly. It supplies no independent positive bound for Wilson theory. The concrete opportunity is to use other odd slab observables whose correlations admit independent estimates, or to show the required lower bound along sparse times by a comparison across scales. E1488.lean checks only scalar conversions, including the factor of two and endpoint lower estimate. Reflection, the spectral asymptotics and calibration remain paper arguments or hypotheses.


# §§1487–1488 | Audit and arbitrary sums over prescribed supports

## 1487. Independent audit of the §1476 synthesis

I found no fatal error in the fixed small threshold argument under its stated hypotheses. This paper audit concerns finite spatial volume. Neutrality here allows individual plaquette traces and their products. Additional projection onto a momentum sector would need a separate dimension count.

* The stride-two grid works on odd cycles with the specified final-layer change of direction. Frozen connectors and time neighbors are essential for independent refresh. The degree-two conditional decomposition counts each squared component at most twice. Gram trace selection avoids a volume-dependent upper bound on the shared linear part.
* Noninvariant derivatives require the ungauged kernel on all spatial functions. Simultaneous gauge equivariance carries invariant inputs to invariant outputs, so the invariant positive ground state remains an eigenfunction there. Its normalized symmetric kernel is Markov, sufficient for full-space contraction. Distinct pair indices ensure at most one derivative per edge. The normal-ordering costs are 2T/w and T²/w². The discarded component estimate requires only A² ≤ H in quadratic form.
* The selected test has Fisher cost ≤ B² y by integration by parts. The retained inverse acts only on [θ,1]. The unit coordinate score is bounded by 4β after centering. Taking the ratio of the two patch densities costs exp(24βs) before squaring. Bessel uses squared synthesis norm ≤1/θ. The witness can depend on the prescribed patches.
* The proof leaves the near-unit window open. The one-patch argument alone gives no bound for sums using different patches at a common output.

The previous archive passed integrity checking. A Python rerun reproduced both AtlasCheck counts. The previous logs list eleven theorems with standard axioms. Three are inner-product estimates and eight are scalar or recurrence estimates. This audit did not rebuild them. The main Wilson arguments remain on paper.

## 1488. Extension allowing arbitrary linear combinations

Fix finite families of allowed link supports per output e, closed downwards by adjoining all subsets. Write D_e for the enlarged family, m for the maximum support size, and λ for the §1465 Fisher lower bound. Allow W_e to be any sum of square-integrable functions of supports in D_e. The family itself is fixed. The bound extends by continuity to the L² closure.

**Stable expansion.** For any scalar component h with family D, let Z have stationary law π. Write Δ_S h(u,Z) for the alternating sum of h evaluated with links T replaced by u_T for all T⊆S, with signs (−1)^(|S|−|T|). For S empty the reading is h(Z). Put b_S(u)=E_Z Δ_S h(u,Z). Then

    h(X) = ∑_{S∈D} b_S(X_S),
    ∑_{S∈D} ‖b_S‖²_Haar ≤ 3^m 2^(13m) exp(24βm) ‖h‖²_π.

Summing all subsets cancels everything except total replacement. Any support outside D gives zero mixed difference on each summand. Finite-volume positivity and compactness allow these operations on L² classes.

Mark each spatial link independently with probability 1/2. Connect links sharing an elementary spatial plaquette. The degree is at most twelve. Discard marked components larger than m. Given the marks and spacetime exterior of surviving components, the Gibbs law factors over these components. A component of size b has density between exp(−12βb) and exp(12βb) against product Haar by action oscillation. Split this conditional law into a Haar part of weight exp(−12βb) and the nonnegative remainder independently per component. Let R be the links in components drawn from the Haar part.

Given marks, exterior, split labels and non-Haar values, Z_R has product Haar law. Conversely, given all original spacetime values, for any S of size ≤m the probability that S⊆R is at least

    p = 2^(−13m) exp(−24βm).

Require all S marked and all external neighbors unmarked. The marks are independent of the original configuration since the mixture recovers the original law. Components intersecting S then partition S and survive. Each has posterior Haar probability at least exp(−24βb) by the upper density bound.

Under the first conditioning, expand h in orthogonal product-Haar components h_T of Z_R, each centered in every link of T. No |T| exceeds m. With U independent Haar replacements, Δ_S annihilates terms missing any link in S. For T⊇S each replacement choice has the same squared norm, and distinct choices are orthogonal by centering in a variable used by only one choice. Different T stay orthogonal. Therefore

    ∑_{S⊆R} E |Δ_S h(U,Z)|² = ∑_{T⊆R} 3^|T| ‖h_T‖² ≤ 3^m E |h|²

with conditional expectations. Average and use the posterior lower bound for each S, then Jensen for b_S. This proves the stable expansion even for highly overlapping supports.

**Trace consequence.** With the retained orthonormal v_j of §1476, for each output coordinate and S the pairing of its derivative with b_S is an integral against Haar. The kernel on Y for this integral at fixed u is the density of X_S=u given Y times the conditional mean score given u,Y. Its absolute value is ≤4β exp(12βm). Bessel applied to g_j=C H⁻¹v_j and integrated in u bounds the sum over j of the squared Haar dual norms by (4β)² exp(24βm)/θ. Cauchy across supports and coordinates, the stable expansion and I≥λ Id give

    ∑_j K_D(v_j) ≤ 3 (4β)² 3^m 2^(13m) exp(48βm) (∑_e |D_e|)/(λ θ).

On any retained witness space of dimension d with a uniform Fisher floor one direction has detected energy bounded by the right side divided by d. For bounded-size regions of finitely many shapes, one anchored at the output and at most k−2 independently translated others, the total support count is O(V^(k−1)). Against dimension Ω(V^k) this gives O(1/V) for fixed k≥2, β and θ. Without anchoring the count can gain a factor V. This proof imposes no bound on the number of combined terms. It gives no uniform continuum estimate.



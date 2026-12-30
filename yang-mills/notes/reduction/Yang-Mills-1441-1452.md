# Yang–Mills 1441–1452 | A finite neutral-sector test

This synthesis and the six notes below use the stationary finite-spatial SU(2) Wilson transfer at positive coupling. All centered norms are for its slice law. The main reductions are paper arguments. The uniform lower bound that would make them a gap proof remains open.

## Restrict the Fisher test to one finite symmetry sector

Let A be the positive stationary one-step transfer. Let R be the spectral projection at threshold θ in (0,1) of the all-links-free two-sided bridge operator H=C* C in Recur.md. Its range is finite at fixed cutoff. Work first on the centered gauge-invariant space unchanged by all three spatial center seam flips. R preserves this sector since the flips act simultaneously on all slices, preserving the Wilson law and the bridge.

Denote by κ_R the least eigenvalue of the two-sided Fisher form on this neutral part of range R, using infinity for an empty space. This is a finite generalized eigenvalue problem using the Fisher matrix and the L² Gram matrix on a basis. Set

    b=(1−θ)/θ,   u=min(b,κ_R),   g=2u/(1+2u).

The symmetric lift in Recur.md gives, for every centered neutral f,

    D(f)/2 ≥ F(RAf)+b ‖(I−R)Af‖² ≥ u ‖Af‖².

Thus D(f) ≥ g ‖f‖². This argument never projects an absolute value into the retained space or assumes that taking absolute values preserves that space. At fixed θ, κ_R ≥ c a along the cutoff sequence would suffice for physical-time contraction on neutral readings. With time spacing a and Na approaching τ, it would give limsup ‖A^N‖ ≤ exp(−cτ) on the centered neutral space. The coefficient c is not supplied by finiteness.

## Consequence for the other seven sectors

For a real unit h in one nonzero seam charge, |h| is neutral. The two-step loss D is half the mean squared increment along the stationary two-step transition. Hence D(h) ≥ D(|h|) ≥ g Var(|h|). In any real orthonormal pair of the same charge, a unit linear combination has mean absolute value at most 2√2/π by the circle average in Near.md. Its loss is at least (1−8/π²)g. Therefore the full centered gauge-invariant transfer has at most seven eigenvalues counted with multiplicity above

    √[1−(1−8/π²)g],

at most one per nonzero charge and none in the neutral sector. Real operators allow the argument on a real eigenbasis. This extends the multiplicity test to a lower bound required only on the finite neutral bridge space. Combine1452 checks scalar conversion and a conservative coefficient 0.18 in place of 1−8/π². Near.md also records the separate full-form argument.

Fixed contractible loop traces are exactly neutral since their intersection number modulo two with each seam is zero. Their products and L² limits are neutral too. Thus the exceptional lines have zero pairing with such readings. This does not by itself identify a dense calibrated continuum field family. Calibration, the continuum construction and uniformity in volume and cutoff remain necessary.

## A finite family of spatial tests

For a finite linearly independent list of centered smooth test functions h_i modulo constants let w_i=−L h_i with L from Fisher.md. Form the matrix G of inner products of their gradients weighted by the information matrix I, not its inverse. For a neutral retained orthonormal basis v_j put T_ij=⟨w_i,v_j⟩. Integration by parts and weighted Cauchy–Schwarz imply

    κ_R ≥ λ_min(T* G^(−1) T).

Indeed the square of the pairing of any linear combination of the w_i with v is bounded by the corresponding G quadratic form times F(v). Optimize in the coefficients and then minimize over unit retained vectors. One can replace G by an upper matrix bound from Fisher.md when the entire test span meets its degree hypotheses. A rank-deficient T gives zero. Choosing tests with stable coverage, bounded cost and no dependence on an unknown physical gap is the next problem. Computing these matrices may itself be difficult.

## Audit and replay

Audit.md includes a massless comparison in which the score inequality is saturated. Curve.md's strong-coupling improvement concerns small β alone. Fifteen Lean declarations check selected steps, including the score remainder. The full symmetry and measure arguments remain on paper. From the project root with existing compiled dependencies run bash YM1452/Env.sh Audit1452 Combine1452 Near1452 Physical1452 Recur1452. The upstream rebuild remains paused. Historical backfill is incomplete.


# §§1441–42 | Local degree, intrinsic Fisher geometry and a spatial detector

Paper result under the stationary finite-spatial SU(2) assumptions of §1440, β > 0, unit round link spheres, normalized real trace. Use the full two-sided score covariance I from Rigid.md. Let π be the smooth positive stationary slice density relative to product Haar, L = Δ + ∇ log π · ∇ the nonpositive weighted Laplacian, E(h) = ∫|∇h|²dπ and F(h) = ∫∇hᵀ I⁻¹∇h dπ. The ordinary geometry uses the product metric.

## Intrinsic metric identity

Write S for β times the sum of elementary spatial plaquette readings. With the one-sided normalizer Z of Rigid.md the ground-state equation gives π proportional to exp(S) Z². The ambient Hessian of log Z restricted to tangents is I/2. Passing to intrinsic Hessians on the spheres subtracts the radial derivative β E[x_e·V_e | x] times the metric g_e on each link e. Therefore

    I = Hess log π − Hess S + 2β ∑_e E[x_e·V_e | x] g_e.

For a spatial plaquette, differentiate along the product geodesic with velocity v. Reversing a quaternion uses linear conjugation. Each unmixed second derivative has magnitude at most |v_e|², and each ordered mixed term at most |v_e||v_j|. Thus the total is at most 4 times the sum of |v_e|² on that plaquette. Each spatial link appears four times, giving |Hess S[v,v]| ≤ 16β |v|². The weighted integrated Bochner identity on this compact product with Ricci tensor 2g gives for smooth real h

    ∫ ∇hᵀ I ∇h dπ ≤ ∫ |Hess h|² dπ + (2+18β) E(h) − ‖Lh‖².    (1)

Indeed the integrated square of Lh is the Hessian norm squared plus the integral of (Ric − Hess log π) on ∇h. Equation (1) retains the full covariance, including cross-link terms.

## Volume-free degree estimate

Use the nine spatial colors of §1356. Suppose h is a finite sum of coordinate polynomials, each of degree at most p per link and involving at most d links in each color. Arbitrary coefficients and arbitrary overlap are allowed. Assume p,d ≥ 1. Then for a constant C_p independent of volume, β, d and number of terms, put

    B = 2 + 18β + 9 C_p (1+β) d.

The following inequalities hold:

    ∫ ∇hᵀ I ∇h dπ + ‖Lh‖² ≤ B E(h),
    F(h) ≥ E(h)/B.

For details, take the three left invariant orthonormal fields per link and denote the resulting frame by X_j. Each X_j h retains the same support and degree restrictions since generator multiplication is linear in quaternions. The symmetric part of the frame matrix (X_i X_j h) is the Hessian because the connection coefficients in this frame are antisymmetric in i,j. Consequently its squared Hilbert–Schmidt norm is bounded by ∑_j |∇(X_j h)|².

Condition on the full spacetime exterior of one color. The remaining links have independent Haar tilts proportional to exp(b·u) with |b| ≤ 6β. For any one-link polynomial P of degree ≤ p the inverse estimate is

    ∫|∇P|² ≤ C_p (1+β) Var(P).

To see this, subtract its tilted mean and shift u on the right by the unit quaternion ((1−|tz|²),2tz)/(1+|tz|²), where |z| ≤ 1 and t = (1+β)^(-1/2). Keep the half-ball where the first variation of b·u is nonnegative. The shifted density there dominates a fixed multiple of the initial density by the uniform second derivative bound. Multiplication of the shifted polynomial by (1+|tz|²)^p gives a polynomial in z of degree ≤ 2p. The derivative at zero is bounded by the half-ball L² norm with constant depending only on p by finite dimensionality and rotational invariance. The denominator is bounded and its first derivative at zero vanishes. The derivative at zero of the shift scales by 2t. Integrate in u, compare densities, enlarge to the full ball and use right Haar invariance. This proves the inverse estimate uniformly.

For each X_j h the orthogonal product decomposition by centered coordinate subsets in a color has no order above d. The sum of the single-coordinate conditional variances weights the squared norm of each component by its order, hence is at most d times the full conditional second moment. Apply the inverse estimate and sum over colors, then j. This yields ∫|Hess h|² ≤ 9 C_p(1+β)d E(h). Insert into (1). The second asserted inequality follows by Cauchy–Schwarz pairing I^(1/2)∇h with I^(−1/2)∇h and treating E(h)=0 separately.

## What slow modes must escape

Let Q_s be the spectral projection of A on [s,1] in the centered invariant space, 0<s≤1. For gauge-invariant h as above, Lh is centered and invariant. On this band §1440 gives F(v) ≤ (s^(-2)−1)‖v‖²/2 by taking f=A⁻¹v. For unit v in the band integrate by parts and apply the metric estimate. Taking the supremum yields

    ‖Q_s Lh‖² ≤ (s^(-2)−1) B E(h)/2.

At s = exp(−aE₀) with E₀ fixed, the right side normalized by ‖Lh‖² tends to zero whenever a B E(h)/‖Lh‖² tends to zero. This controls the spectral visibility of the weighted Laplacian readings. It does not say the original h has small low-energy weight. Lh uses the stationary density through its drift.

A possible independent target is a uniform bound on the cost B E(h) of testing a candidate slow vector v by the pairing ⟨−Lh,v⟩. A lower bound on the squared pairing divided by this cost of at least c a for every unit near-unit vector would exclude that band when s^(-2)−1 < 2 c a. The test may use arbitrary coherent sums within a fixed degree class. No such lower bound has been proved. Likewise the Fisher lower estimate does not extend uniformly to all retained modes without control of p,d or an alternative Hessian bound. The continuum gap remains open.


# §§1443–44 | Eight symmetry sectors and at most seven exceptional modes

Use §1440's stationary finite-spatial SU(2) setting with β positive. Take the spatial Fisher energy F and the all-links-free two-sided auxiliary H of Rigid.md. Let κ be the optimal constant in F(h) ≥ κ Var(h) on gauge-invariant functions invariant also under all three spatial center seam flips. This is a **neutral-sector** constant. Smooth ellipticity and compactness give positivity at finite cutoff only. The rate κ ≥ c a is an open input.

The seam group is G=(Z/2)^3. The law, transfer A and H commute with the G action by simultaneous twists on both time sides. The Fisher tensor transforms covariantly by the same orthogonal changes in the conditional score. On gauge invariants translations preserve each charge since moving a seam is a gauge transformation. Consequently all these operators split into eight real characters. Spatial translations preserve the Fisher form too.

## Multiplicity bound

Let c₀=1−8/π². In any fixed charge, every two-dimensional real plane of smooth functions contains a unit vector h with F(h) ≥ c₀ κ. Take orthonormal u,v and h=u cos t + v sin t. Averaging E|h| over t uniform on the circle gives

    (2/π) E√(u²+v²) ≤ 2√2/π.

Choose a t attaining at most this average. Since |h| is neutral, κ (1−(E|h|)²) ≤ F(|h|) ≤ F(h). To avoid nonsmoothness apply the bound to √(h²+ε²) and let ε tend to zero. A real orthonormal pair suffices because the operators are real.

Thus on centered invariants **at most seven directions in total** can lie in any one of these spectral bands, counting multiplicity for each operator separately, one per nonzero charge and none neutral:

* Spatial Fisher eigenvalues below c₀ κ.
* Physical transfer A eigenvalues above (1+2c₀ κ)^(-1/2).
* Auxiliary H eigenvalues above (1+c₀ κ)^(-1).

For the second and third statements use the inverse-on-band estimates of §1440, F(h) ≤ (s^(-2)−1) ‖h‖²/2 on the A band [s,1], and F(h) ≤ (s^(-1)−1) ‖h‖² on the H band. A violation by an open band already occurs inside a closed subband. The bounds need no assertion that H commutes with A. Each exceptional real line for these translation-invariant operators transforms by signs under spatial translations, so its momentum in each direction is either zero or π, and only zero on odd periods. Arbitrarily chosen compressions can break this symmetry.

The four angles 0, π/4, π/2, 3π/4 suffice for a weaker elementary constant (2−√2)/4. Pointwise, the sum of the absolute values equals x+y+√2 x for x=max(|u|,|v|), y=min(|u|,|v|). Squaring and Cauchy give a bound (4+2√2)(u²+v²), so some direction has (E|h|)² ≤ (2+√2)/4. Near1452.lean verifies the pointwise square, scalar variance implication and rate conversion. The analytic and symmetry arguments are on paper.

## Structure of surviving exceptions

Suppose κ ≥ c a, c>0. For normalized charged eigenfunctions with 1−λ=o(a), the Fisher upper bound implies F(f)=o(κ), and

    E (|f|−1)² = 2(1−E|f|) ≤ 2 F(f)/κ = o(1).

Along the same cutoff sequence the charges admitting such slow modes, with the constant charge adjoined, form a subgroup. Indeed for distinct nonzero charges choose their two normalized eigenfunctions f,g and clip each to [−1,1] by the odd map C. The product p=C(f) C(g) has their sum charge and norm tending to one by the preceding estimate. On the stationary adjacent pair its squared change has expectation at most twice the sum of those for f,g by boundedness and Lipschitz continuity. Hence ⟨p,(I−A)p⟩=o(a), producing the required eigenvalue by compactness. Squaring a character gives zero charge. For all sufficiently small a the exceptional line in the sum charge has the product translation sign, since a different sign would make p orthogonal to that line and force energy at least of order a. There can therefore be 0,1,3 or 7 nonzero charges with this asymptotic property along a fixed sequence. This classification does not show any such charged mode exists.

## Visibility

A gauge-invariant slice word supported away from a representative seam in each direction belongs to the neutral sector exactly. For these centered words the stronger neutral comparison gives ‖A‖²_neutral ≤ 1/(1+2κ). Thus the neutral lower bound at order a would suffice for uniform decay of this family without resolving the seven possible charged exceptions. Passing to a full continuum theory requires appropriate calibration and density. A bound on a positive H-energy alone, or a high auxiliary expectation alone, does not assert membership in a spectral band.


# §§1445–46 | A Fisher cut within the finite auxiliary space

Work on the centered gauge-invariant stationary slice at positive coupling as in YM1440/Rigid.md. Use the all-free one-step bridge Y, both neighboring slices with their temporal connectors. Let C f = E[f(X₀) | Y], H=C* C and R=1_[θ,1](H), with 0 < θ < 1. This is the finite-dimensional retained projection. The spatial Fisher form F uses the two-sided information matrix of §1440. Diagonalize the restriction of F to range R in the slice L² inner product. Let S retain its eigenvectors with eigenvalues strictly below κ, for κ>0. Both cuts are chosen before examining the physical spectrum. Set

    b=(1−θ)/θ,   c=2 min(b,κ),   D(f)=‖f‖²−‖Af‖².

## The joint estimate

For every centered gauge-invariant f,

    D(f)/2 ≥ F(RAf) + b ‖(I−R)Af‖²,
    D(f) ≥ c ‖(I−S)Af‖².

To prove this, use the symmetric lift g=(f(X₁)+f(X₋₁))/2. Reversibility and conditional independence of the two sides given X₀ give C*g=Af and ‖g‖²−‖Af‖²=D(f)/2. Decompose g into g₁, its projection on C(range R), and the orthogonal remainder g₂. Since H preserves range R and its orthogonal complement, C*g₁=RAf and C*g₂=(I−R)Af. These statements hold on the invariant channel, which suffices since g and both projections respect the gauge action. The conditional score inequality in §1440 gives F(C*g₁) ≤ ‖g₁‖²−‖C*g₁‖². On the other part ‖C*g₂‖² ≤ θ‖g₂‖² by duality against the orthogonal complement of range R. Adding gives the first inequality. By construction F(RAf) ≥ κ ‖(R−S)Af‖². Orthogonal addition proves the second inequality without any assumption that the Fisher form commutes with R.

Thus a lower bound on the *finite restricted* Fisher matrix suffices. If S is empty, ‖A‖² ≤ 1/(1+c). A uniform κ ≥ const·a at fixed θ would suffice at spacing a. The lower bound itself remains open.

## Transfer and recursion

Let T=A^(2N), N≥1. For a unit eigenvector v of A with squared eigenvalue t and p=‖(I−S)v‖² one has c t p ≤ 1−t. Hence

    N c t^N p ≤ 1−t^N.

The same bound holds on an entire top subspace, in the following sense. Write x for the j-th positive eigenvalue of T, t=x^(1/N), and take any unit v in the top j-dimensional subspace. Apply the joint estimate to f=A⁻¹v using only the inverse on that finite subspace. Then c p ≤ D(f)=‖f‖²−1 ≤ 1/t−1, as required.

Further reductions may be made from S by the projected global-cut rule of §1440. For lags n_i and thresholds θ_i, put B=∑ (n_i/N) θ_i/(1−θ_i). The orthogonal increments of these later cuts discard squared mass r with x r ≤ B(1−x) by the §1440 argument. Let q be the j-th eigenvalue of the final compression of T, padded with zeros. On the top subspace x(p+r) ≤ [1/(Nc)+B](1−x). The squared norm of the final projection is 1−p−r there. Applying min–max to the projected top subspace as in §1440 yields

    1−x ≤ 1−q ≤ [1+1/(Nc)+B](1−x).

With no further steps take B=0. Thus κ of order a and N of order 1/a allow a bounded comparison even when S is nonempty. The size and contraction of S still require independent control. For example, a mode carrying physical squared eigenvalue t very close to one must have a large component inside S. The estimate does not assert its absence.

Recur1452.lean verifies the two-cut scalar combination with D/2 and c/2 substituted, the integer lag inequality, and the final arithmetic with z=Nc. The score estimate, bridge decomposition, finite-dimensional diagonalization and min–max argument are on paper.


# §§1447–48 | Tangential conditioning on one plaquette

**Paper estimate.** Use the finite spatial SU(2) law with normalized real trace and periods of YM1404/Block.md. Put ρ = β√(221/3000), δ = 1−18ρ. In the range 0 ≤ β < √(3000/221)/18 ≈ 0.204688,

    D(f) ≥ δ Var(f) / [36 (δ + (18ρ)²)].

The same lower bound holds for the largest of the nine expected spatial color variances. Use the strongest preceding estimate where intervals overlap. This extends the paper interval of §1404 from 0.19642. This is a small-β estimate and says nothing uniform at weak coupling.

## Sharper derivative variance

Use the tilted unit quaternion Poincaré constant 1/3 and coordinate covariance upper bound I/4 of YM1392/Couple.md. For two links x,y in a plaquette given the exterior, apply orthogonal changes so the interaction is β x·y. Conditional fields have magnitude at most 6β. Assume β ≤ 0.205. In either one-link conditional law the second moment matrix has minimum eigenvalue at least s = 0.2184. Indeed the axial second moment is at least 1/4 and at most 1/4+(6β)²/16 by integrating the mean derivative bound. Transverse second moments are each at least 1/4−(6β)²/48.

For g=g(y), define F(x)=E[g|x], μ=E[y|x], m(x)=Cov(g,y|x). Scale to E Var(g|x)=1, with zero case trivial. Put M=E|m|² ≤ 1/4. Differentiating in the ambient exponential family gives

    Dm = β Cov(g,(y−μ)⊗(y−μ)|x).

For any unit Frobenius matrix C, symmetrize it, leaving norm at most one. The quadratic test h=(y−μ)ᵀC(y−μ) has conditional variance bounded by

    Var(h|x) ≤ (4/3) E[|C(y−μ)|² | x] ≤ 1/3.

The first inequality uses conditional Poincaré and dropping the normal part of the gradient. The second uses the conditional covariance bound. Cauchy–Schwarz and Frobenius duality thus give ‖Dm‖² ≤ (β²/3) Var(g|x) in squared Frobenius norm. Conditional Poincaré on x given y and summation over the four components give

    b(y)=E[m|y],   V=E|m−b|² ≤ β²/9 ≤ v = 0.00467.

## A centered radial bound

The tangent energy divided by β² is M−E|x·m|². If M ≤ 0.221 this is already sufficient. Otherwise put U=x·b and S_y=E[xxᵀ|y]. Then ‖U‖² ≥ s(M−V). Since m−b is conditionally centered,

    E[U(x·(m−b))] = E[((xxᵀ−S_y)b)·(m−b)].

Here E|(xxᵀ−S_y)b|² = E[bᵀ(S_y−S_y²)b] ≤ (1−s)‖U‖². Pair x·m with U and divide by ‖U‖ to obtain

    ‖x·m‖ ≥ √(s(M−v)) − √((1−s)v).

This is positive for M > 0.221. After squaring and subtracting from M the upper bound is increasing in M, by expanding the square. At M=1/4 we have √(s(1/4−v)) > 0.2314 and √((1−s)v) < 0.0605. Hence M−E|x·m|² < 1/4−0.1709² < 0.221.

## Transfer

Undoing normalization gives E|∇F|² ≤ 0.221 β² E Var(g|x). Apply Poincaré for x given y. For a normalized centered right singular function g of the compact conditional expectation from y to x with singular value r, this yields

    r²(1−r²) ≤ (221/3000) β² (1−r²).

Positivity of the joint density excludes r=1. The resulting conditional angle bound r ≤ ρ plugs directly into the finite-volume 18-neighbor projection comparison in YM1392/Couple.md and the sweep estimate in YM1404/Block.md. In detail, the single-link sum L of complementary projections has L² ≥ δL by pairwise angles. The sweep applied to centered f yields z with δ‖z‖² ≤ (18ρ)²Δ where Δ = ‖f‖²−‖z‖². The color comparison gives Δ ≤ 36 times the maximum spatial color variance, bounded by 36D(f). Pass to stationary time as in §1392 by convergence of local window laws. No multiscale or cutoff-independent Fisher lower bound is obtained.


# §§1449–50 | A word-specific inverse Fisher test

Paper result under the stationary SU(2) assumptions and one-sided Fisher estimate of §1440. Write A for the positive self-adjoint one-step transfer, a for physical spacing, F for the spatial Fisher quadratic form, and

    U(w) = sup |⟨w,h⟩|² / F(h)

on smooth centered gauge-invariant h with F(h)>0. Use β>0 at finite spatial volume. Equivalently U is the inverse Fisher quadratic form on the centered space, or infinity if a null direction couples to w. No physical spectral projector is needed to define U.

## Finite correlation sum

For any centered invariant slice word w and any integer M≥1,

    2 ∑_{j=1}^M ‖A^j w‖² ≤ U(w).

Indeed take v = ∑_{j=1}^M A^(2j−1) w and y = ⟨w,Av⟩, the sum on the left before the factor 2. Av is smooth by the finite-cutoff kernel. Then

    D(v) = ⟨v,(I−A²)v⟩ = y − ∑_{j=1}^M ‖A^(M+j) w‖² ≤ y.

Now y² ≤ U(w) F(Av) ≤ U(w)D(v)/2 by §1440. Divide when y>0. This does not take powers of a noncommuting operator inequality.

## How to certify U

A tangent field J with negative weighted divergence w under the stationary spatial measure π gives U(w) ≤ ∫ Jᵀ I_x J dπ by integration by parts and weighted Cauchy–Schwarz (use fields in the range of I_x). It suffices to approximate w by such a divergence in L². For z the divergence approximation and r=w−z, the squared tail sums obey the sharper square-root estimate

    (∑_{j=1}^M ‖A^j w‖²)^(1/2) ≤ √(U(z)/2) + √M ‖r‖,

by the triangle inequality and contraction. A finite-volume flux identity is not yet a uniform bound on flux cost.

## Transfer to the continuum

Fix τ>0, N with Na→τ, and a calibrated family of centered words w whose moments ‖A^(kN)w‖² converge for every fixed integer k≥0 to ∫exp(−2kτE)dν_w(E). One can start at a fixed positive smoothing time if equal-time masses diverge. Suppose, for each fixed k and word, w_k=A^(kN)w admits approximations z with ‖w_k−z‖→0 and

    a U(z) ≤ C ‖w_k‖² + o(1)

for one C>0 common across words and k. The error need not be uniform in k. For fixed J≥1 the last term in each consecutive N-step block is at most its average. Apply the square-root bound at M=JN, multiply by √a, and pass to the limit. Thus the continuum moments m_k satisfy

    2τ ∑_{i=1}^J m_{k+i} ≤ C m_k.

Let J increase. Writing u=exp(−2τE), this excludes an atom at u=1 and gives ∫ u^k [2τu/(1−u)−C] dν ≤ 0 for all k. Above any r>C/(C+2τ), the positive contribution is at least a positive constant times r^k times the mass there. The negative contribution is at most C[C/(C+2τ)]^k times the total mass. Sending k to infinity excludes all such mass. Hence the spectral threshold is at least log(1+2τ/C)/(2τ) on the calibrated words. If the same criterion holds at arbitrarily small τ with common C this reaches 1/C. A dense family and the usual physical identification are needed for a full spectral conclusion.

A bound on U at k=0 alone controls an integrated correlation, not a gap. For example the measure 2E dE on (0,1) has finite inverse energy moment but no gap. The open problem is constructing fluxes with the stated cost on the physical orbit. This requirement can be substantially weaker in scope than a Poincaré inequality for every lattice vector. It has not been established for Wilson words.

Physical1452.lean verifies scalar comparisons, including the division step and finite block conversion. Integration by parts, operator telescoping and spectral passage remain paper arguments.


# §§1451–52 | Exact score remainder and a massless control

## Lean backfill

At a fixed spatial state let E be the real conditional L² space of one side, S the linear map taking a tangent direction to its centered score, z a centered observation, g the gradient of the prediction. The score identity is ⟨g,w⟩ = ⟨z,Sw⟩. For the two-sided Fisher matrix I = 2S* S let v solve Iv=g. This includes the minimum-norm solution if I is singular and g lies in its range. Audit1452.oneSided verifies the exact identity

    2⟨g,v⟩ + ‖z−2Sv‖² = ‖z‖².

Theorem fisher handles I = S* S with remainder ‖z−Sv‖². Theorem scoreSquare supplies the directional estimate. These are Hilbert space identities. The Wilson differentiation, identification of the conditional variables and integration over the slice remain paper steps. For z=f(X₁)−Af(X₀) the integrated one-sided identity reads

    D(f) = 2 F(Af) + E ‖z−2Sv‖².

Thus equality is possible, and a strict improvement requires an independent separation from the score span.

## Massless Gaussian negative control

Take a free massless scalar field on a spatial torus of side L, with zero mode removed and a finite Fourier cutoff. In a real Fourier basis each independent mode has energy ω = |k|. Normalize its amplitude X to stationary variance one. At temporal spacing a its next amplitude is Y=rX+√(1−r²)Z where r=exp(−aω) and Z is independent standard normal. This follows from the stationary Gaussian covariance exp(−ω|t|) after normalization. The two adjacent amplitudes are conditionally independent given X. Their combined score variance is I=2r²/(1−r²). For f(X)=X,

    Af = rf,       D(f)=1−r²,       F(Af)=(1−r²)/2,
    F(f)=(exp(2aω)−1)/2,           Hf=2r² f/(1+r²).

The first score is r(Y−rX)/(1−r²), so z=Y−rX is exactly in its span. The H identity follows by regressing X on the two endpoints. At lag n the endpoint auxiliary eigenvalue is 2r^(2n)/(1+r^(2n)). For the lowest nonzero frequency take L=2π/a along a reciprocal integer sequence, so ω=a, r=exp(−a²), and F(f)/a tends to zero. Uniformly at all lags n≤τ/a the auxiliary eigenvalue tends to one, and the mode survives every fixed threshold below one in the endpoint recursion. The physical-time multiplier also tends to one.

This tests a proposed proof against an actual Gaussian Fourier mode. It is not a Wilson counterexample. High recoverability, survival under compression and very small Fisher energy coexist here, including saturation of the score estimate. Any exclusion must use further structure. The example varies the volume and does not assert that a given fixed continuum word sees that particular normalized mode.

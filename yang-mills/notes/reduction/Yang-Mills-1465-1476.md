# Yang–Mills §§1465–1476 | What local detectors miss

## Synthesis and extension of §1476

Paper proof, pending independent review. Fix β>0 in stationary finite-spatial SU(2) Wilson theory, periods ≥5, V vertices, normalized real trace. Use the full time-zero slice X, both adjacent slices with temporal connectors Y, Cg=E[g(X)|Y], H=C* C ≥ A² for the stationary physical transfer A (projection onto the future alone gives the comparison). Work on centered gauge-invariant neutral functions, invariant under the relevant symmetries of H. Write π for the spatial law, I for the conditional Fisher matrix of Y given X and R for the spectral projection of H on [θ,1].

For each output link e prescribe a patch P_e of at most s spatial links. Allow all square-integrable tangent fields W whose three left-frame coefficients at e depend only on P_e. Define

    K(v) = sup_W |∫ ∇v · W dπ|² / ∫ Wᵀ I W dπ
    F(v) = ∫ ∇vᵀ I⁻¹ ∇v dπ.

Omit zero denominators. For sufficiently small fixed θ>0 depending only on β, there is a unit v in ran R with

    F(v) ≥ c(β)>0,      K(v) ≤ C(β) exp(48βs)/(θ V).

This applies even for s=o(log V) at fixed β and θ. The patches can be disconnected. A sum using different patches at the same output can exceed the allowed support. Indeed gradients of products of two separated plaquettes detect the entire subspace constructed below with a volume-independent lower bound.

### 1. Pair space

Use the disjoint grid of §1440 Rank with M≥4V/25 traces t_i. Choose one exposed edge per plaquette, no two on a common action plaquette (alternate bottom and top horizontal edges across transverse layers, using left vertical edges on the last layer for odd period). Freeze the spacetime exterior of those edges. The readings are independent projections of unit quaternions with tilt ≤6β. Every unit projection has conditional variance ≥w=1/[8192(1+6β)²] by the one-link estimate of §1440.

Center the polynomial ∑_{i<j} c_ij t_i t_j by subtracting its π mean to obtain f. Extend coefficients symmetrically with zero diagonal. Write y=‖f‖² and S_i=∑_j c_ij t_j. Orthogonality of the conditional centered pair terms gives y≥w²∑_{i<j}c_ij². Further,

    w ∑ᵢ E[S_i²] ≤ 2y.

Indeed summing the expected single-edge refresh variances counts each conditional centered interaction once per participating index, at most twice. The Gram matrix of the centered products has trace ≤r=M(M−1)/2. On a coefficient subspace of dimension ≥r/2 we therefore have y≤2∑_{i<j}c_ij². The exposed derivatives contribute (1−t_i²)S_i² each. The three complementary quaternion coordinates give conditional mean of 1−t_i² at least 3w. Independence gives conditional second moment of S_i at least w∑_j c_ij². Hence on this subspace

    E(f)=∫|∇f|² dπ ≥ 6w²∑_{i<j}c_ij² ≥ 3w²y.
    ∫∇fᵀ I ∇f dπ + ‖Lf‖² ≤ B E(f),     E(f) ≤ B y.

Here L is the π-weighted Laplacian. Use §1452 Fisher with p=1,d=8 and B≥1 depending only on β, then Cauchy applied to E(f)=⟨f,−Lf⟩.

### 2. Uniform retention of pair information

In the coherent representation of §1440 let U be the spatial half-weight, φ the normalized ground state, λ₀ the leading eigenvalue and dx product Haar. With ambient quaternion coordinates define

    u(x)_n=(√β x)^n/√(n!),     Jg=∫u(x) U(x) φ(x) g(x) dx /√λ₀.

The kernel is exp(β x·x′). On invariant functions ‖Jg‖²=⟨g,Ag⟩ since gauge averaging can be removed. On arbitrary functions ‖Jg‖≤‖g‖ by the Markov contraction of the ungauged symmetric kernel transformed by the same positive ground state (the kernel sends invariant inputs to invariant outputs). Put ψ=J1 and (a_l z)_n=√((n_l+1)/β) z_(n+e_l). Then a_l u=x_l u. For the ambient multilinear polynomial D=f(a), DJg=J(fg), hence ⟨Jg,D*ψ⟩=⟨g,f⟩ using π=φ² dx. Commuting each annihilation past the creations using [a_l,a_k*]=δ_lk/β gives

    ‖D*ψ‖² = ∑_α β^(−|α|) ‖J(∂^α f)‖² / α!.

In each coordinate one either contracts the two occurrences or leaves them ordered, yielding the displayed derivative terms. Factorial tails justify these operations at each finite volume. The zero term is ≤y. Derivatives hitting only plaquette i have magnitude ≤|S_i|, those hitting both i,j at most |c_ij|, by replacing differentiated quaternion factors with unit basis vectors. The total nonempty derivative weight per plaquette is T=(1+4/β)^4−1. Thus

    ‖D*ψ‖² ≤ (1+2T/w+T²/w²)y = D₀² y.

For g=(Id−R)f, ‖Jg‖²≤√θ ‖g‖² by A²≤H. Pairing with D*ψ yields ‖g‖≤D₀ θ^(1/4) √y. Choose θ with D₀ θ^(1/4)≤min(1/2,3w²/(2B)). Then v=Rf is injectively parameterized and

    ∫ ∇v · ∇f dπ = ⟨v,−Lf⟩ ≥ (3w²/2)y.

Thus even the single test W=∇f gives quotient ≥(3w²/(2B))² y ≥ (3w²/(2B))² ‖v‖². This proves the asserted floor and the two-plaquette repair on this image. Finding the coefficients for unknown input remains a separate task.

### 3. Trace bound for the prescribed patches

For an orthonormal basis v_j of the image put g_j=C H⁻¹ v_j using the retained inverse. Then v_j=C* g_j and the synthesis map of the g_j has norm ≤θ^(−1/2) by its Gram form. In one tangent coordinate the derivative of v_j is the conditional expectation given X of g_j(Y) times the conditional score. Only the two adjacent temporal plaquettes enter before centering, so the score is bounded by 4β. Smooth finite-volume kernels justify differentiation.

Given Y the density of X on P_e against product Haar lies between exp(−12βs) and exp(12βs) by the single-link full conditional bound, successive conditioning and averaging. The marginal satisfies the same bounds. Bayes therefore expresses the derivative conditioned on P_e as pairing g_j with a kernel against the Y marginal bounded by 4β exp(24βs). Bessel and integration give

    ∑_j ‖E[∇_e v_j | P_e]‖² ≤ 3(4β)² exp(48βs)/θ.

Since I≥λ Id by §1465, K is bounded above by the sum of these projected gradient squares divided by λ for each v_j. Sum over 3V links and divide by dimension ≥r/2 to obtain the claim for some basis vector.

### Scope and verification

This strengthens the shrinking-threshold example in the audit below for sufficiently small fixed thresholds. It leaves near-unit modes, physical-time scaling, and continuum reconstruction open. The next test is whether separated products can be restricted by distance or energy while retaining a uniform bound on slow modes. The appended branches give complementary estimates and checks. The four Lean modules cover selected implications only. The full paper proofs and earlier Lean backfill remain open. No upstream rebuild was requested here.




# §§1465–66 | Inverse Fisher control from the Wilson specification

Paper argument for the stationary finite-spatial SU(2) setting of YM1440/Rigid.md. The spatial periods are at least five. Use normalized plaquette trace and β>0. Fix a spatial configuration X=x at time zero. Write V_e for the corresponding time-one link transported by its two temporal connectors. Identify tangent vectors with three real components in orthonormal frames at each link. Then I_x is 2β² times the tangent restriction of the conditional covariance of V. Use the regular version from the positive transfer kernel.

## A uniform bound for every positive β

Let λ=β²/[36864(1+6β)²]. Then I_x ≥ λ Id and ‖I_x⁻¹‖ ≤ 1/λ, uniformly in x and spatial volume.

Indeed condition on every link except one color of spatial links at time one, including the connectors and time two. Conditional on that exterior the free links are independent with densities proportional to exp(h·u) on the quaternion sphere and |h|≤6β. Every unit linear functional has variance at least v=1/[8192(1+6β)²] by YM1440/Rank.md. Transport is orthogonal. Thus the conditional variance given x of ∑ z_e·V_e is at least v times the sum of |z_e|² in that color. Take the largest of the nine color sums and multiply by 2β². This is a lower bound on I, hence an upper bound on inverse-weighted energy. A Fisher lower bound requires more information.

## Conditional decay for q=9β<1

Make a link graph with edges between links sharing a plaquette. Use the whole spacetime graph to define distance d, and identify each spatial e with its time-one link. In the future half-space conditional on x, the one-link total variation influence matrix C is bounded by β/2 per common plaquette, counting multiplicities, with row sum at most q. Indeed the field changes by at most 2β per common plaquette, and differentiating the normalized tilted density gives half its absolute derivative integral at most one quarter of the field speed by the covariance bound I₄/4 of YM1380/Refresh.md.

For clarity, the comparison used below follows by coupling two finite-region conditional Gibbs laws using random one-link redraws. If a boundary set T changes, site disagreement probabilities are bounded after convergence by the sum of products of C along paths from the site to T, stopping on first reaching T. To see this, start with any coupling of the two equilibrium marginals. With M free links, one random site update with maximal coupling bounds the new mismatch vector by [(1−1/M)Id+C_free/M] times the old one plus C_boundary 1_T/M. Iteration gives the path sum since the matrix norm is at most 1−(1−q)/M. This proves expectation comparisons without requiring a limiting coupling. For the infinite half-space truncate at a remote time, condition on the omitted links, and let the time distance tend to infinity. Their contribution is at most q^distance/(1−q) per starting site. The argument allows additional fixed links.

Let S_e be the three links defining V_e. Conditional on S_f, expectations of a unit scalar component of V_e have oscillation at most

    2 ∑_{i∈S_e, j∈S_f} ∑_{n≥0} (C^n)_{ij},

where C here is the common uniform majorant on all future links before pinning S_f. The n=0 term covers overlap. Pair against a component of V_f bounded by one, subtracting the unconditional mean from the first conditional expectation. This bounds the covariance block norm by the same expression. Each site belongs to at most six supports and a path of length n between supports gives d(e,f)≤n+2. Consequently

    ∑_f ‖I_ef‖ exp(α d(e,f)) ≤ M(α)=72 β² exp(2α)/(1−q exp α).

Choose α>0 small enough that q exp α<1 and M(α)−M(0)≤λ/2. The same path calculation bounds row sums weighted by exp(αd)−1 by M(α)−M(0). Conjugate I by the diagonal weight exp(α d(e₀,e)) with arbitrary base e₀. The conjugation changes I by operator norm at most λ/2 by the row and column sum bounds. The conjugated inverse therefore has norm at most 2/λ. In particular

    ‖(I⁻¹)_ef‖ ≤ (2/λ) exp(−α d(e,f)).

All estimates hold for principal submatrices with the same constants. No physical gap estimate enters this comparison.

## Actual local reconstruction of an inverse row

Let U be the spatial link ball of radius R around e₀, with m links. Its size is at most C₀(1+R)³ by lattice geometry, also on tori. Write J=I_UU. The e₀ row of I⁻¹ restricted to U differs from the corresponding row of J⁻¹ by −(I⁻¹)_{e₀,Uᶜ} I_{Uᶜ,U} J⁻¹, by block multiplication. The omitted row tail in operator norm is at most C₁ exp(−αR/2) by the block bound and polynomial ball growth. Thus padding the principal inverse row by zeros costs at most (1+M(0)/λ) C₁ exp(−αR/2).

To avoid needing the full x to compute J, take just the future links at graph distance at most R+2 from U. Pin every omitted future link to identity; use the given x only in plaquettes incident on the free links. Let J' be 2β² times the projected covariance on U in this finite law. The comparison above gives an expectation error ≤ 2s q^R/(1−q) for a bounded unit test supported on s links from the union of the S_e in U. Apply it to a product and the two separate factors to bound

    ‖J'−J‖ ≤ 48 β² m q^R/(1−q).

The same color proof yields J' ≥ λ Id. Thus replacing J⁻¹ by J'⁻¹ adds at most 48 β² m q^R/[λ²(1−q)] to the row error. These reconstructed rows also give a volume-uniform operator approximation. For the omitted true inverse blocks use the summable row and column exponential tails. For the errors inside each row ball multiply the single-row bound by the maximum ball size and apply the row and column sum test. The net error is ≤ C₂ exp(−cR) for constants depending only on β. One may symmetrize and average over vertex gauges and center flips acting on the input and output tangent frames. Equivariance of the exact operator and invariance of the norm preserve the bound, while each local dependency stays local.

This approximates the action on a supplied gradient. A nonlocal input gradient still needs its own construction. For q<1 the relative Fisher reconstruction loss of a truncated inverse with operator error ε is at most M(0)² ε² since I≤M(0)Id. For q≥1 the path argument supplies no decay. In particular the all-coupling lower bound λ alone cannot establish locality or the desired continuum lower bound.


# §§1467–68 | Exact local frames without a global tree

Paper result for positive-coupling stationary SU(2), spatial periods at least five. Write B=1+3β. There is a gauge-covariant Parseval frame on each output link with nine columns depending only on a fixed neighborhood of its source. It is exact almost everywhere and has a volume-independent fourth moment bound for its derivative. This replaces global frame transport and discards no configurations of positive measure. It does not localize arbitrary coefficients.

## Three nearby roots

At the source vertex o of each output link use roots o−x, o, o+x, where x denotes the first spatial unit displacement. At each root take the (+x,+y) and (−x,−y) plaquettes of Comm.md in §1464 with the two x edges at transverse offsets ±1 designated. At each transverse offset, the three designated links have different longitudinal starts. Across offsets the separation is two. Hence no plaquette meets two designated edges, and each designated edge occurs in just its assigned loop among these six. Other edges can overlap. Conditional on everything except the six designated links, the three defects Q_j are independent and each has lower tail at most B²t at t≥0. Thus for M=max Q_j,

    Pr(M≤t) ≤ min(1,B⁶t³),    E M^(−2) ≤ 3B⁴.

The moment follows by integrating the tail of M^(−2) split at B⁴. This requires no independence across output links.

## Polar normalization

At each root use columns a=Im U, b=Im V, a×b. Transport by adjoint holonomy along the one-edge path back to o (identity for the middle root). Concatenate as a 3 by 9 matrix F. A single triple has squared minimum singular value at least Q_j/4, since the two-column Gram matrix has determinant Q_j/2 and trace at most 2, and the third column is perpendicular with squared norm Q_j/2. Hence FFᵀ ≥ (M/4)Id. Set

    W=(FFᵀ)^(−1/2) F,     W Wᵀ=Id.

Use right translation on the output quaternion to turn these columns into tangent vectors. The gauge action rotates the rows through the source adjoint action, so the construction is covariant. Center seam flips leave the contractible loops and adjoint transport unchanged. Transition matrices W_iᵀ O_ij W_j for adjacent frames with adjoint transport O_ij have norm at most one and compose along any path with the corresponding product transport. Dependence on paths remains through curvature.

## Uniform local derivative budget

For a variation ξ of the link variables in product round metric, each plaquette holonomy changes at speed ≤2|ξ| by Cauchy–Schwarz over four edges. The cross product has speed ≤4|ξ|. Adjoint transport adds ≤2|ξ| to each column speed. Thus |dF[ξ]|_F² ≤ 3(16+16+36)|ξ|² =204|ξ|². At most 26 input links occur, so the summed squared derivative is ≤15912. All matrix norms with subscript F are Frobenius.

Use smooth regularizations F_ε=[F, ε Id], with row polar factor W_ε. For two such rectangular matrices X=S U, Y=T V with positive left polar factors S,T bounded below by m Id, the Frobenius pairing of X−Y with U−V is tr[(S+T)(U−V)(U−V)ᵀ]/2 ≥ m|U−V|_F². Differentiating yields a derivative bound by the reciprocal minimum singular value. The first nine columns of W_ε therefore have summed squared derivative ≤63648/M. Passing to ε→0 gives W in W^{1,4} by dominated convergence on the full-rank set, with

    (E |dW|_F⁴)^(1/2) ≤ 63648 √3 B².

In particular there is no singular derivative contribution from the zero-measure bad set.

## Cost of actual measurements

Let c_e be smooth nine-component coefficient functions on configuration space. Use output V_e=W_e c_e translated to the tangent space. The right-invariant frame connection on the unit quaternion sphere acts by signed cross product, whose squared norm summed over the three orthonormal output directions is 2|W_e c_e|². By the three-term square bound, Hölder, and Cover.md of §1464,

    ∫ Vᵀ I V dπ + ‖divπ V‖² ≤ J(V)
    ≤ ∑_e [3‖dc_e‖₂² + 190944√3 B² ‖c_e‖₄² + (8+18β) ‖c_e‖₂²].

Smooth regularization justifies the estimate at each fixed cutoff, where the Fisher matrix and stationary drift are bounded. No overlap penalty appears across output links. For invariant scalar coefficients on local neighborhoods all vector fields are local and covariant. Their divergence readings can still involve the stationary drift; the detection pairings use integration by parts. Conversely any equivariant output v_e can be represented by c_e=W_eᵀ v_e with identical pointwise norm. This preserves its original dependence outside the frame neighborhood. In particular v_e=(I⁻¹∇f)_e may still require global information. The next problem is approximating these coefficients by functions of bounded neighborhoods with controlled error and test cost.

AtlasCheck.py checks the designated links, periodic incidences and exact quaternion triple Gram relations. The moment, Sobolev and Wilson-law steps are on paper.


# §§1469–1470. Residual refinement inside a polynomial dictionary

## 1469. Volume-independent conditioning at fixed complexity

Use the stationary finite spatial SU(2) Wilson setting and normalizations of YM1440/Rigid.md, with β>0. Let W be a finite span of vector fields whose scalar components in the left-invariant orthonormal frame have per-link polynomial degree ≤p and use ≤d input links of each color per monomial. Take p,d≥1. Use an L²-orthonormal basis, built separately by output link and axis for a componentwise dictionary. Write G for the matrix of E[Xᵀ I X] in this basis. Then

    l Id ≤ G ≤ M Id
    l = 2β² / (9·8192(1+6β)²)
    M = 6 + 18β + 18 C_p (1+β)d.

Indeed I at fixed x is 2β² times the tangent covariance of the transported next slice V. For a tangent test v choose a spatial color carrying ≥1/9 of its squared norm. Condition on the other links including connectors and the following slice, leaving that color free. These links are independent Haar tilts of parameter norm ≤6β. Transport preserves quaternion norms, so the conditional variance of the sum of v_e·V_e is bounded below by the selected squared norm times 1/[8192(1+6β)²] by YM1440/Rank.md. Total variance gives l.

For each component h apply the YM1452/Fisher.md scalar chart estimate conditionally on each color. In the centered product decomposition each term uses ≤d active links of that color. Distinct subsets stay orthogonal in each differentiated energy because both must contain the differentiated link and any other differing link centers the product. Summing over nine colors gives E|∇h|² ≤ 9 C_p(1+β)d E h². On unit S³ the connection on left-invariant fields is half the bracket, so its squared contribution summed over directions is 2|X|². Bounding the square of the sum by twice the sum of squares gives E|∇X|² ≤ (18 C_p(1+β)d+4) E|X|². The YM1464/Cover.md Bochner estimate adds 2+18β, giving M.

G products use the paired score identity β² E[(X·(V⁺−V⁻))(Y·(V⁺−V⁻))] for conditionally independent copies at x. No pointwise Fisher inverse is required.

## 1470. Quantitative residual search

For selected columns U take P the Euclidean projection onto ker(UᵀG), computable by orthogonalizing GU. For a weakest unit retained signal f put b_j=E[∇f·X_j]. On ran P the compression A=PGP has spectrum in [l,M]. Define the comparison vector r by Ar=Pb there and k=rᵀGr. This is the remaining squared detection in W. Starting at zero iterate

    z_{i+1} = z_i + P(b−Gz_i)/M.

Diagonalizing A bounds the G-squared error at n by s k, s=(1−l/M)^(2n). Thus with a=bᵀz_n and B=z_nᵀGz_n one has k−2a+B ≤ sk. For n≥1 and k>0 this implies B>0 and the added detection a²/B ≥ 2a−B ≥ (1−s)k. The YM1464/Greedy.md trace argument therefore applies with efficiency η=1−s, at least 1/2 once n≥M log(2)/(2l). With P=Id one can also take the span of the iterates for a signal basis, since the iteration is linear in b.

This controls exact iterations inside W. Coverage of ideal detectors, raw basis conditioning, sampling error, cost of dense products and uniformity as complexity or β grows remain open. Refine1476.lean verifies the scalar contraction, recurrence and gain only.


# Wilson block tests with cost exponential only in cycle rank

In the setting of YM1464/Cover.md take any nonempty set A of m spatial links. Write r for its number of edges outside a spanning forest. Let p be its marginal density against product Haar. The following estimates apply at all positive β, with no degree cutoff.

## Marginal geometry

Gauge transformations put every forest edge at the identity. Since p is gauge invariant, its entire oscillation can be tested between configurations differing only on the r chords. Conditional on the full spacetime exterior of A, its density is proportional to the exponential of the sum of touching action terms. Changing the chords affects at most 6r terms, each with oscillation 2β. Integrating this ratio bound against the exterior law yields max p/min p ≤ exp(12βr). By comparison of variance and energy to Haar on the product of unit three-spheres, the positive gap of −L_A with L_A = Δ + ∇log p · ∇ is at least

    λ_A = 3 exp(−12βr).

Here L_A refers to the marginal, not the full generator. Differentiating the same mixture twice gives Hess log p equal to the posterior mean action Hessian plus the conditional covariance of its gradients. The spatial Hessian costs 16β and the two temporal incidences cost 2β per link because they are linear in the individual spatial link. Every link gradient has length at most 6β. Hence Hess log p ≤ K_A Id with K_A = 18β + 36β²m. Differentiation under the mixture holds by the uniform bounds at fixed A. For forests take K_A = 0 since p is constant.

For centered smooth g on A solve −L_A u = g with zero mean by compact elliptic theory. Extend V_A(g) = ∇u by zero outside A. Weighted Bochner under the marginal and the product connection give

    J(V_A(g)) ≤ C_A ‖g‖²,   C_A = 1 + (18β + K_A)/λ_A.

Indeed ‖Hess u‖² = ‖g‖² − 2‖∇u‖² + ∫ Hess log p(∇u,∇u) p, and ‖∇u‖² ≤ ‖g‖²/λ_A. All local norms agree with the global slice norms.

## Multiscale inequality

For a smooth centered unit slice f put

    z_A = sup_{centered smooth g, ‖g‖=1} ∫ ∇f · V_A(g) dπ.

For any finite collection of patches with nonnegative weights w_A satisfying ∑_{A containing e} w_A ≤ 1 for each link e, set D = ∑ w_A z_A²/C_A. Then

    D ≤ F(f)/(1 + F(f)).

Choose unit tests with nonnegative readings t_A approaching z_A. Sum the fields with coefficients w_A t_A/C_A. The pairing is d = ∑ w_A t_A²/C_A. Weighted Cauchy on each output link, also for its covariant derivatives, gives total J ≤ d. By Cover.md the Fisher cost is at most d − d² since the divergence has squared norm at least d². Thus d² ≤ F(f)(d − d²), and passing to the supremum proves the claim. Scales may overlap under the same weight budget.

## What the estimate rules out

For disjoint patches and f = ∑ h_A with each summand centered and depending only on A, integration by parts under the marginal gives z_A = ‖h_A‖ exactly. If Λ is the largest eigenvalue of the Gram matrix of the nonzero normalized summands, then

    F(f)/(1 + F(f)) ≥ 1/(Λ max_A C_A).

This allows arbitrary degrees and arbitrary correlations. For disjoint simple loops of length ≤ m one can take max C_A ≤ 1 + 12(β + β²m) exp(12β), independent of the number of loops. Thus a sequence of such unit sums with F = o(a) requires a Λ max C_A → ∞. No bound on Λ is assumed or proved. For general f the readings are gradient pairings, not conditional expectations. Neither a lower bound on their total coverage nor sufficiently good weak-coupling constants follow here. This is a finite-volume paper estimate only.


# §§1473–74 | A single local correlation at sparse physical times

Use the finite-spatial stationary SU(2) Wilson law of §1440, with normalized real trace, positive one-step transfer A, spacing a and a centered gauge-invariant word w. The following is a paper criterion. It bypasses assembling the full detector matrix when only particular calibrated words are required.

## Two adjacent slices remove the unknown drift

For any smooth spatial tangent field X of the current configuration U₀, write V_e⁺ and V_e⁻ for the adjacent link quaternions transported back to time zero by the temporal connectors. Use the same forward spatial orientation on both sides. Form the real reading

    s_X = β ∑_e ⟨X_e(U₀), V_e⁺ − V_e⁻⟩.

A gauge-equivariant field gives a gauge-invariant reading. If X uses one bounded patch and has outputs only there, s_X also uses just the corresponding three-slice patch. For example, take a fixed plaquette trace gradient on one edge, optionally multiplied by an invariant polynomial of nearby traces. All such fields are candidates. No claim that a particular field succeeds is implied.

The sides are conditionally independent and identically distributed given U₀. Their difference centers the scores exactly. Consequently for j≥1

    G = E s_X² = ∫ Xᵀ I X dπ,
    t = E[s_X w(U_j)] = ∫ ⟨X,∇A^j w⟩ dπ.

The second identity follows by first predicting w(U_j) from U₁, then differentiating the one-sided conditional exponential family of §1440. The past term supplies precisely the conditional centering of the future score. These are direct spacetime correlations without an inverse Fisher matrix or spatial density derivative. The score estimate also follows directly. Let h=A^(j−1)w. Reversibility yields 2t = E[s_X(h(U₁)−h(U₋₁))], and E[(h(U₁)−h(U₋₁))²]=2(‖h‖²−‖Ah‖²). Thus

    2t² ≤ G (x_{j−1}−x_j),    x_j=‖A^j w‖²=E[w(U₀)w(U_{2j})].

Only an absolute lower bound on the cross-correlation and an upper bound on G are needed. With a predetermined list of linearly combined local readings, optimize their covariance with the word using their ordinary second-moment matrix. Alternatively, if the coefficients used are estimated from other data, validate the resulting single reading with simultaneous error control. G may be very small and vanishing G gives no certificate.

## Sparse times and changing tests

Assume calibrated convergence of x_floor(T/a) to M(T)=∫exp(−2TE)dν(E) for every fixed positive T, allowing a fixed preliminary positive-time smoothing of the word. For a common c>0 and any unbounded sequence of fixed positive times T (possibly word-dependent), at each such T seek one field, allowed to vary with a,T and w, with G>0 and

    t²/(aG) ≥ c x_j − o(1),    j=floor(T/a).

Only the limit at each separately fixed T is required. Monotonicity of x_{i−1}−x_i by spectral calculus gives, for 0<δ<T and k=floor((T−δ)/a),

    x_k − x_j ≥ (j−k) (x_{j−1}−x_j) ≥ 2a(j−k)(c x_j−o(1)).

Pass to the calibrated limit first, then δ→0. The Laplace transform is differentiable by finiteness at T/2. Thus

    ∫ (E−c) exp(−2TE) dν(E) ≥ 0

at the tested times. If ν([0,c−ε]) were positive, the negative contribution there has magnitude ≥ ε exp(−2T(c−ε))ν([0,c−ε]). For fixed T₀>0 the positive part is bounded by exp(−2(T−T₀)c) times the finite positive-part integral at T₀. This contradicts the inequality along the unbounded sequence. Hence ν has no mass below c. A single physical lag does not suffice. Unlike the fixed-projector criterion of §1464, the choice of detector can change freely at each tested time. A common c on a dense calibrated physical family would still be required.

This test demands an order-a lower bound on a squared correlation ratio. It does not require approximating the full propagated vector or detecting every weak direction. It can fail for fields of bounded support when the signal is delocalized. The necessary lower estimate in the actual Wilson law, control of cancellations in any linear combination, and continuum calibration are open. The two-sided identities and spectral limit are on paper. Visible1476.lean checks three scalar steps for trial conversion, conservative error bounds (after choosing sign), and backward accumulation.


# §§1475–76 | Audit of local vector tests

## Lean check

In a real inner product space let I be symmetric, u the desired detector and x a trial. Audit1476.defect and gain prove the exact error identity and conversion of a relative error into a lower bound on the measured score. They apply when Iu is the gradient being tested. Theorem blind bounds the score above by r²/m when the pairing is at most r‖x‖ and the cost dominates m‖x‖². All three passed with standard axioms. The Wilson argument below is on paper.

## A Wilson example with genuinely remote coefficients

Fix β>0 and a finite spatial torus large enough for two disjoint elementary spatial plaquettes U,V. Take a fixed locality radius so each link of U has a neighborhood missing all links of V, and conversely. Work with vector tests in an invariant tangent trivialization. Require the coefficient for each output link to depend only on the links in its neighborhood. Allow all such square-integrable vector fields, even without imposing gauge equivariance. Summing these fields still obeys the same restriction. A local basis with coefficients depending on the entire configuration is outside this class.

Use normalized trace τ, angle t(W)=arccos τ(W), the positive spatial half weight w and normalized transfer ground state φ as in §1344. The slice density is φ² against product Haar. Set b=w/φ and center the neutral gauge-invariant function

    f_n = b cos(n t(U)) cos(n t(V)).

Both cosine factors are Chebyshev polynomials in the corresponding trace. The derivatives of b and the density are bounded at this fixed lattice, with b and the density bounded below. Uniformly in n, the part of ∇f_n obtained by differentiating b has bounded L² norm. On each U link the remaining derivative is

    −n b sin(n t(U)) ∇t(U) cos(n t(V)),

and similarly for V. The angle gradient has norm one almost everywhere since multiplying by fixed quaternions and inversion are isometries. Product Haar gives independent angles with density 2 sin²(t)/π. Thus by the positive lower weights and elementary trigonometric integration the norm of ∇f_n grows at least linearly in n. The Fisher energy grows at least quadratically by the finite upper bound on I.

Condition the displayed derivative on all links except one V link. All U-dependent factors are retained. The remaining conditional mean of b cos(n t(V)) is uniformly O(1/n). Indeed change the missing Haar variable to the holonomy V, then use the angle-axis parametrization. The conditional normalizer is bounded below and the numerator integrates cos(nt) against a smooth density times sin²(t), whose first derivative has uniformly bounded integral by compactness. Integration by parts proves the claim. By conditioning down to the allowed neighborhood, the projected gradient on the U link is O(1). The same argument holds on the V links. All other links have only the bounded derivative of b. Therefore

    |⟨X,∇f_n⟩| ≤ C ‖X‖

for every permitted local field, with C independent of n. The finite-cutoff Fisher lower bound I ≥ m Id, m>0, makes the optimal local score at most C²/m. Its fraction of the ideal Fisher energy tends to zero. This is an obstruction even with unrestricted refinement inside a fixed local class.

## What survives a bridge cut

Each f_n belongs to the range of the physical transfer A, including after centering. To see this, write A on gauge-invariant functions as multiplication by b/ρ after product convolution by exp(β x·y) against wφ times the input. The convolution preserves finite per-link polynomial spaces by spherical harmonic decomposition on each three-sphere. It is injective there by the positive power expansion and polynomial density. It commutes with gauge and seam actions. Invert it within the finite space containing the two trace polynomials' product, multiply by ρ/(wφ), and subtract a constant if required. The preimage norm need not be bounded in n.

Write f_n=C* g_n by using the corresponding future-slice preimage in the two-sided bridge. For fixed n, project g_n onto the images under C of the H=C*C modes with eigenvalues ≥θ. As θ decreases to zero the omitted component converges to an element of ker C*. The score estimate of §1440 applied after subtracting that kernel part proves convergence of R_θ f_n to f_n in Fisher norm. The square root of the optimal local score is a projection norm in the Fisher metric, hence continuous in the same norm. Thus thresholds θ_n can be chosen tending to zero with the same failure on retained vectors.

This does not establish failure at a fixed positive threshold, at bounded physical energy, or for adaptive nonlocal coefficients. A detector for these product readings can instead use the distant scalar cosine as a coefficient of a local field. Counting this coefficient dependence is essential when reporting locality.

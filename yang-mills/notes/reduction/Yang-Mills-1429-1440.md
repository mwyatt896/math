# Yang–Mills 1429–1440 | Recursive comparison without multiplying the losses

The six branch notes follow the synthesis. All physical claims are for the normalized-trace SU(2) theory on a finite spatial lattice in stationary infinite time under the prior transfer assumptions. The counting theorem below is a paper result. Its final scalar implications were checked separately in Lean.

## Simultaneous control of the near-unit spectrum

Work on the centered gauge-invariant space. Write T = A^(2N), with A the compact positive stationary one-step transfer. Use Aux.md's two-endpoint auxiliaries H_i ≥ A^(2n_i) at lags 1 ≤ n_i ≤ N. Let S_i be the global spectral cut of H_i at θ_i in (0,1). Start with R₀ = I and project at step i onto the image of range(S_i) under R_{i−1}. These ranges are finite dimensional. Thus R_i ≤ R_{i−1} and D_i = R_{i−1}−R_i has range perpendicular to range(S_i). Write R for the final projection. There is no assumption that the cuts commute.

Let x_j be the descending eigenvalues of T and q_j those of R T R padded with zeros. Put

    C = 1 + ∑ (n_i/N) θ_i/(1−θ_i).

Then for every j,

    1−x_j ≤ 1−q_j ≤ C (1−x_j).

In particular, for powers of two up to N with N a power of two, C < 3 at threshold 1/2 and C < 2 at threshold 1/3. For arbitrary N start at N and successively halve rounding down to 1, reversing the list for increasing lags. The same bounds hold. Smaller thresholds can increase rank. These estimates strengthen the single-vector bound in Aux.md.

### Proof

Fix x = x_j > 0, take a j-dimensional top spectral subspace with projection F, and a unit v in it. Set a_i = n_i/N, y = x^a_i and p_i = ‖D_i v‖². Then

    y |v⟩⟨v| ≤ y F ≤ T^a_i ≤ H_i ≤ I−(1−θ_i)D_i.

The last inequality holds because D_i projects into the global low space. It need not hold for a cut obtained merely by diagonalizing a restriction. Conjugate the rank-one inequality by the inverse square root of the right side. This gives

    y [θ_i(1−p_i)+p_i] ≤ θ_i.

Concavity of x^(1−a_i) at 1 gives x(1−y) ≤ a_i y(1−x). Thus

    x p_i ≤ [θ_i/(1−θ_i)] a_i (1−x).

Summing the orthogonal increments yields x ‖(I−R)v‖² ≤ (C−1)(1−x) uniformly on the top subspace. If the proposed lower bound on q_j is positive, R restricted to that subspace has all j squared singular values at least 1−(C−1)(1−x)/x. Since R T R ≥ x R F R, min–max gives q_j ≥ 1−C(1−x). Otherwise the bound is automatic, as for x=0. The opposite inequality follows by ordinary compression. Count1440 checks the weighted scalar step and the final arithmetic, not the operator or min–max arguments.

### Interpretation

A mode with deficit at most ε forces a retained eigenvalue with deficit at most Cε, counting multiplicity. This gives a rank lower bound, not a mechanism for strict rank reduction. It also proves that a cutoff-independent contraction on the retained centered matrix would suffice with a fixed loss factor. It does not establish that contraction. The matrix is R A^(2N) R, not an iterated power of a compressed transition. Even a single final-lag cut gives a useful comparison, so recursion earns its cost only if the other cuts improve rank, conditioning or access to estimates.

For comparison, averaging auxiliaries with convex weights preserves domination of T. If S_i are their global cuts, a unit vector v with average auxiliary expectation ≥1−ε satisfies ∑ w_i(1−θ_i) ‖(I−S_i)v‖² ≤ ε. Near-parallel subspaces can still have trivial exact intersection. Loss.md and Audit.md explain why additional assumptions are needed for other recursion rules.

## Audit and next target

The disjoint-edge selection in Rank.md was corrected during integration. Taking the same bottom edge in every transverse layer would put two free links on a common plaquette. Alternating edge positions and changing direction on the last odd layer resolves this. GridCheck.py also tested all 125 triples of periods from 5 through 9, covering 128625 spatial plaquettes. The argument for general periods is in the note. The resulting rank lower bound concerns small thresholds at one step, not every threshold at a fixed physical time.

A concrete next target is the spatial Fisher inequality of Rigid.md on centered gauge-invariant functions with constant κ at least c times the lattice spacing. That estimate would give squared one-step norm at most 1/(1+2κ). No such uniform spatial estimate is supplied here. Physical.md provides an alternative word-specific route. Continuum calibration and the mass gap remain unresolved.

## Verification

Eleven Lean declarations across five modules passed using the existing imports. Audit1440 includes a Hilbert-space comparison. Some scalar modules emit unused-variable linter warnings. Historical backfill remains incomplete. From the project root replay with bash YM1440/Env.sh Audit1440 Aux1440 Count1440 Loss1440 Physical1440 and python3 YM1440/GridCheck.py. The upstream rebuild remains paused.


# §§1429–1430 | Project global auxiliary modes before each cut

Use finite-spatial SU(2) Wilson theory in stationary infinite time as in §1428. On centered gauge-invariant slice functions let A be the positive compact self-adjoint transfer. Fix an integer N ≥ 1 and T = A^(2N). For each lag n ≥ 1 let H_n = J* P_n J, where P_n conditions on the pair of full slices at times −n and n and J embeds a function at time zero. This auxiliary uses only endpoint data. The one-end prediction A^n is a coarser conditional expectation. Hence

    A^(2n) ≤ H_n ≤ I.

The two-end kernel is explicit. With p_n the n-step transition density relative to the stationary slice law π, the posterior of x given endpoints y,z has density p_n(y,x)p_n(x,z)/p_{2n}(y,z) relative to π. Strict positivity and compactness at fixed cutoff make the posterior kernel bounded. The channel to endpoints is Hilbert–Schmidt, so H_n is trace class. The representation uses the uncompressed stationary law only. Equivariance preserves the invariant space. One can enrich the two-end data by other records with the same lower bound, if the required rank bounds are retained.

## Nested recursion

Take lags n_i in [1,N], thresholds 0 < θ_i < 1, R₀ = I and S_i the global spectral projection of H_{n_i} onto [θ_i,1]. Define R_i as orthogonal projection onto the image of S_i's range under R_{i−1}. This is finite dimensional. Its rank is bounded by the minimum over j ≤ i of Tr(H_{n_j})/θ_j. The new discarded projection D_i = R_{i−1}−R_i satisfies S_i D_i = 0. Indeed, a vector in that difference space is in the old range and orthogonal to the projected new modes, hence orthogonal to the new modes themselves. This order of projection matters. No reduced Markov property and no commutation are needed. An implementation can lose numerical stability if projected modes become nearly dependent.

Put x = ‖T‖ and q = ‖R_k T R_k‖. Then

    1−x ≤ 1−q ≤ (1 + Σ_i n_i/[N(1−θ_i)]) (1−x).

For x > 0 choose a top centered unit eigenvector v of A with squared eigenvalue t, so x = t^N. The discarded squared mass at step i satisfies

    (1−θ_i) ‖D_i v‖² ≤ ⟨v,(I−H_{n_i})v⟩ ≤ 1−t^{n_i}.

The scalar lag lemma gives N x (1−t^n) ≤ n(1−x), since 1−t^n ≤ n(1−t) and N t^N (1−t) ≤ 1−t^N. Sum over orthogonal D_i. By positivity T dominates x times projection onto v. Compression gives q ≥ x ‖R_k v‖², proving the comparison. The x=0 case is immediate.

For increasing powers of two up to N, Σ n_i < 2N. Thus θ_i = 1/2 costs at most a factor five uniformly in depth. More generally, on the spectral band T ≥ r > 0 the squared projection error of the entire schedule is at most ((1−r)/r) Σ n_i/[N(1−θ_i)] by the spectral theorem. Choosing the largest lag o(N) can make this vanish at fixed r.

## Limitation

No strict rank decrease follows. When all high-mode projections coincide the recursion stabilizes immediately, and generic projections between two equal-dimensional spaces may preserve the full older rank. A single final global endpoint cut can already give a better comparison constant. The recursive estimate is useful when distinct cuts actually simplify the retained representation or must be nested. Uniform physical decay, constructive computation of the endpoint kernels and useful uniform rank bounds remain open.

Aux1440.lean checks the integer-lag inequality and scalar conversion to the compressed deficit. The channel and operator claims are paper arguments.


# §§1431–32 | A volume obstruction to small-threshold compression

**Paper theorem.** Take the stationary finite-spatial SU(2) Wilson theory of §1344, spatial periods ≥5, β>0, normalized real trace. Write A for its stationary transfer on the centered invariant space. For every positive auxiliary operator H ≥ A², including the one-step construction in §1428, the spectral subspace of H above a positive threshold depending only on β has dimension at least a constant times the spatial volume. No near-unit lower bound follows.

Let V be the number of spatial vertices. In a fixed coordinate plane direction take a grid of disjoint plaquettes with bases even in those two coordinates, omitting the last even coordinate on each odd cycle. Include every transverse layer. There are M ≥ 4V/25 plaquettes, with no shared links. Use normalized traces t_i and centered combinations f = ∑ c_i (t_i−E t_i). Put

    B = 1 + 6β,  v = 1/(8192 B²),
    C = (1 + 4/β)^4 − 1,   r = 2/(1 + √(1+4C/v)).

Then ⟨f,A f⟩ ≥ r ‖f‖² and ⟨f,H f⟩ ≥ r² ‖f‖². Thus rank 1_[θ,1](H) ≥ M for 0 < θ ≤ r² when H is a contraction. The rate r² is at least order 1/β for large β. The thresholds here are conservative. The result also applies to convex mixtures of the same dominators.

## Uniform local variance

Expose all links except one per selected plaquette. In successive transverse layers alternate bottom and top edges parallel to the first axis. For odd transverse period use the left edge parallel to the second axis in the final layer. Within a layer the stride two and wraparound gap at least two prevent a common plaquette. Between neighboring layers a shared plaquette would require parallel edges at identical in-plane coordinates. The alternation rules this out, including the wraparound. Using bottom edges alone in every layer would fail this test. No two chosen edges are in one plaquette, so conditional on the spacetime exterior they are independent and each has density proportional to exp(h·u) on S³, with |h| ≤ 6β. Each trace is a unit linear functional of its free quaternion. Consequently

    ‖f‖² ≥ v ∑ c_i².

Here is an explicit check of the constant. The axial density on [−1,1] is proportional to √(1−x²) exp(|h|x). Its supremum is at most 16 B. Indeed after removing exp(|h|), integrate with u=1−x over [0,1/B] to obtain a denominator at least (2/3)e^(−1) B^(−3/2). The numerator is at most 2 B^(−1/2) since for B≥2 it is bounded by √(2u) exp(−Bu/2), and for B<2 by 1. The probability of lying within 1/(64B) of its mean is at most 1/2, so the axial variance is at least 1/(8192 B²). Also P(1−|x| ≥ 1/(64B)) ≥ 1/2 by the same bound. Each transverse variance equals E(1−x²)/3 ≥ 1/(384 B). Cross covariances vanish. Both estimates imply the stated v.

## A coherent-state lower bound for lag one

Use the ungauged kernel exp(β x·y) on concatenated quaternion coordinates. The vertex gauge projection acts trivially in every integral here because the spatial half weight w, normalized ground state φ and f are gauge invariant. Let ρ be the top eigenvalue in §1344. In a real Hilbert space indexed by nonnegative integer multi-indices take

    u(x)_n = (√β x)^n/√(n!),   ψ = ∫ u(x) w(x)φ(x) dx / √ρ.

Thus ⟨u(x),u(y)⟩ = exp(β x·y) and ‖ψ‖ = 1. Define a_j by (a_j z)_n = √(n_j+1) z_(n+e_j)/√β. It satisfies a_j u(x) = x_j u(x) and [a_j,a_k*] = δ_jk/β. These computations are valid on the vectors used below since coordinates are bounded, each lattice is finite, and factorial decay dominates every polynomial weight after finitely many shifts.

Use the ambient multilinear extension of the traces, conjugating reversed quaternions. Set F=f(a). The transfer identity and ground-state equation give

    ‖Fψ‖² = ⟨f,A f⟩ = z,    ⟨ψ,F²ψ⟩ = ‖f‖² = y.

Creation cost is controlled by moving annihilators to the right. Repeatedly using the commutator gives

    ‖F*ψ‖² = z + ∑_{α≠0} β^(−|α|) ‖(∂^α f)(a)ψ‖² / α!.

For each nonzero derivative at most one plaquette contributes, since their supports are disjoint. It uses at most one coordinate per edge. Replacing a differentiated quaternion by a coordinate unit preserves unit norm, so the derivative magnitude is bounded by |c_i|. Its vector norm squared is bounded by c_i² by positivity of the kernel and ‖ψ‖=1, even for a derivative that is not gauge invariant. Counting choices of k edges and four coordinates per edge gives the extra cost ≤ C ∑ c_i² ≤ Cy/v.

By Cauchy–Schwarz, y² ≤ z(z+Cy/v), proving z ≥ r y. Hence ⟨f,H f⟩ ≥ ‖Af‖² ≥ r² y. The local variance proves dimension M, and any spectral cut of smaller dimension would leave a nonzero vector of this span entirely below r², a contradiction.

## Consequence and limit

In a nested reduction retaining full one-step domination and repeatedly taking smaller thresholds, the *first* cut with θ ≤ r² must pay this volume cost when applied on the full space. On later compressed spaces the argument requires preservation of a corresponding test span. It does not automatically propagate through an arbitrary earlier cut. For domination only of A^(2N), Jensen gives r^(2N) in place of r², often too small to matter. This distinction favors a physical-time or near-unit cut. None of the test vectors has been proved slow in physical units.


# §§1433–34 | Orthogonal witnesses and a sharp warning for nested cuts

**Paper result.** Work on the centered gauge-invariant slice space with isometric path inclusion J. Let P_i be decreasing orthogonal path projections whose ranges all contain the centered next-slice readings. For example, retain both neighbors and temporal connectors and erase successively larger nested sets of current links. Put H_i = J*P_i J and B = A^(2N) for the stationary positive transfer with N ≥ 1. Thus B is dominated by the compression of the next-slice projection. In the abstract version assume directly that B is dominated by the compression of a common subprojection of the P_i.

Set S_0 = I. In range S_{i−1}, retain the spectral subspace S_i of the compression of H_i for [θ_i,1]. Put U_i=S_{i−1}−S_i and θ=max θ_i<1. All projections are extended by zero to the full space when necessary. In particular

    U_i H_i S_i = 0,    U_i H_i U_i ≤ θ_i U_i.

## Orthogonal loss accounting

Write u_i=U_i f, w_i=(I−P_i)Ju_i, s²=∑‖u_i‖², and W=∑w_i. For i<j the nesting gives ⟨w_i,w_j⟩=⟨w_i,Ju_j⟩=0 by spectral orthogonality. Thus ‖W‖≤s, with no factor for color count or depth. For a common subprojection P as above, PW=0. Hence

    |⟨Jf,W⟩| ≤ √⟨f,(I−B)f⟩ s.

Spectral orthogonality also kills the final retained component against each w_i. Define the strictly upper block matrix T with entries U_i H_j U_j, i<j, on the orthogonal discarded sum. Then

    ⟨Jf,W⟩ = s² − ∑⟨u_i,H_i u_i⟩ − ⟨u,T u⟩.

Write b for the positive part of the top spectral value of (T+T*)/2, zero on the empty sum. It suffices to use half the maximum row sum of the symmetric matrix of off-diagonal block norms, by twice-product comparison. If θ+b<1 we obtain

    c = (1−θ−b)²,    c(I−S_n) ≤ I−B.

This comparison costs no cumulative product. A sharper version uses the actual top spectral value of diag(U_i H_i U_i)+(T+T*)/2 instead of θ+b. If b=0 the identity ⟨Jf,W⟩≥‖W‖² also gives c=1−θ directly.

For compact positive B, take its unit top vector v with eigenvalue x>0. Put p=‖(I−S_n)v‖² and q=‖S_n B S_n‖. Conjugating x|v⟩⟨v| ≤ B ≤ S_n+(1−c)(I−S_n) by the inverse square root of the last operator gives x(1−c+cp)≤1−c. For c=1 use any smaller positive c and pass to the limit. Also x(1−p)≤q. Thus

    1−x ≥ c(1−q).

For the Wilson application the off-diagonal blocks must still be bounded from its geometry. A direct conditional test is to bound how much earlier discarded modes are reintroduced by each later projection. Since U_i H_i U_j=0, one may use U_i (H_j−H_i)U_j instead of U_i H_j U_j. This tests changes of the record, not the full physical spectrum.

## Failure of automatic depth independence

Even exact orthogonality of the witnesses and nested path projections do not give a uniform result without further structure. In real Euclidean space with basis e_0,…,e_n take slice span e_1,…,e_n, let J be inclusion and fix 0<a<1. Starting with v_0=e_0, recursively put

    w_i = √(1−a²) v_{i−1} + a e_i,
    v_i = a v_{i−1} − √(1−a²) e_i.

The w_i are orthonormal. Let P_i project off the first i witnesses. Its range is spanned by v_i and later e_j. The compression of J*P_i J to span(e_i,…,e_n) is diagonal with first entry 1−a² and other entries 1. Choose any common threshold θ strictly between 1−a² and 1. Each cut discards exactly e_i. With B=J*P_n J the final retained operator is zero but ‖B‖=1−a^(2n) since ⟨v_n,e_0⟩=a^n. The example can also be realized by conditional expectations on the first Gaussian chaos using independent standard normals for the e_i. It is not a Wilson counterexample. Taking a² arbitrarily close to 1−θ approaches the naive product loss at each fixed depth.

Loss1440.lean checks scalar norm comparison, margin squaring and final contraction conversion. The path-space orthogonality, spectral argument and example are on paper.


# §§1435–36 | Spatial rigidity of retained Wilson modes

**Paper estimate.** Use the stationary SU(2) transfer A of §1344 with spatial slice X of law π. In Mode.md of §1428 take all spatial links free. In particular no copy of the current slice is present in the conditioning record Y, which consists of the two adjacent slices and the temporal connectors to them. Let C f = E[f(X) | Y], H = C* C and R = 1_[θ,1](H), 0 < θ < 1. Work with centered gauge-invariant readings. For any f in the range of R,

    ∫ max_e |∇_e f|² dπ ≤ 2β² (1−θ)/θ ‖f‖².

The gradient uses the round unit quaternion metric per spatial link. The maximum is inside the integral. There is no multiplicity of links and no assumption of bounded polynomial degree. For a retained space conditioned on some unchanged links, the estimate only covers free directions.

## Proof

Given X=x, the two sides of Y are independent by the stationary Markov law and conditionally independent restoration of connectors. The conditional density of each side relative to product Haar is proportional to

    exp(β ∑_e x_e · V_e) w(y) φ(y),

where V_e is the neighboring quaternion transported by the connectors, y the neighboring slice, w the spatial half-weight and φ the positive transfer ground state. Factors depending only on x cancel in normalization. The conditional score applied to tangent v at x equals β times the centered sum ∑ v_e · (V_e⁺+V_e⁻). Its covariance matrix I_x is twice β² times the tangent restriction of the covariance of the transported neighboring slice given x. Hence

    vᵀ I_x v ≤ 2β² (∑_e |v_e|)².

This argument uses temporal independence only. No spatial independence is asserted.

For g in L²(Y) put h = C* g. Then d h_x(v) is the conditional covariance of g with that score. Differentiation is justified at fixed finite volume by uniform bounds on the density and derivatives and compactness, using the positive continuous marginal density. Thus

    |d h_x(v)|² ≤ Var(g | X=x) vᵀ I_x v.

Choosing one link and optimizing the tangent gives the maximum-slope estimate pointwise with right side 2β² Var(g | X=x). Optimizing in all directions gives

    ∇hᵀ I_x⁺ ∇h ≤ Var(g | X=x),

where the superscript + denotes the Moore–Penrose inverse. The differential annihilates the nullspace. For β > 0 all tangent directions of nonzero length have positive variance since the conditional law has full support. In particular the inverse exists at each finite cutoff. At β=0 H kills centered signals.

The integral of the right side is ‖g‖²−‖h‖². For f in the retained space take g = C H⁻¹ f, with the inverse only on that space. Then h=f and

    ‖g‖²−‖h‖² = ⟨f,(H⁻¹−I)f⟩ ≤ (1−θ) ‖f‖²/θ.

This proves both estimates. The Fisher form I_x is computable in principle from the stationary slice density and spatial action: in ambient coordinates the Hessian of log ∫exp(β∑x_e·V_e)w(y)φ(y) dy dg is I_x/2 upon restriction to tangent vectors. This uses the ambient extension of the integral, not the intrinsic Hessian on the product of spheres.

## What uniform contraction failure forces

For an arbitrary unit centered f let h = Hf. With D(f) = 1−‖Af‖², domination A² ≤ H ≤ I implies

    ‖f−h‖² ≤ D(f),
    ∫ ∇hᵀ I_x⁺ ∇h dπ ≤ ⟨f,(H−H²)f⟩ ≤ D(f),
    ∫ max_e |∇_e h|² dπ ≤ 2β² D(f).

The second line uses g = C f. Therefore along a sequence of slow modes with D=o(a) at spacing a, h is a smooth asymptotically unit surrogate with Fisher energy o(a). Its integrated squared maximum slope vanishes if β²a stays bounded. This statement by itself allows collective variation over increasingly many links.

## A static sufficient test

If all smooth centered gauge-invariant h satisfy

    ∫ ∇hᵀ I_x⁺ ∇h dπ ≥ κ ‖h‖²,

the top centered eigenvalue λ of H obeys κ ≤ (1−λ)/λ by the retained estimate. Compactness follows from the strictly positive bounded finite-volume kernels. The case λ=0 is immediate. Thus ‖A‖² ≤ 1/(1+κ). A lower bound κ ≥ c a uniform over the cutoff sequence would suffice for stationary block contraction. Alternatively a lower bound k on the integrated maximum-slope form against variance gives ‖A‖² ≤ 2β²/(2β²+k). A sufficient scaling for k is c β² a. Neither spatial inequality is established here. The maximum-slope version can lose a factor of volume on normalized sums of many local readings, so the full Fisher form is the preferred test.

The Fisher energy involves a joint conditional covariance. Replacing it by coordinatewise variances would need a separate spatial comparison. The estimates are paper results and do not establish continuum calibration or a mass gap.

## Sharper one-sided test for physical modes

Using only the future side halves the score covariance. Take g=f(X₁), constant in connector coordinates. Its prediction h=Af satisfies exactly

    ∫ ∇hᵀ I_x⁺ ∇h dπ ≤ D(f)/2,
    ∫ max_e |∇_e h|² dπ ≤ β² D(f).

Here D(f)=‖f‖²−‖Af‖² for nonunit inputs. Thus the static comparisons actually give ‖A‖² ≤ 1/(1+2κ) or ‖A‖² ≤ β²/(β²+k), respectively. Moreover a positive physical eigenfunction in the sense Af=λf with λ>0 (the function can change sign) satisfies the same inequalities with h replaced by f and right sides divided by λ². These avoid any approximation error in passing from the stationary transfer to the spatial test. At finite volume the same Fisher form gives an eigenvalue counting bound by the min–max principle: the dimension of the A-spectrum in [s,1] on centered invariants is at most the dimension of the centered invariant spatial Fisher operator's spectrum in [0,(s⁻²−1)/2]. For 0<s≤1, apply the estimate to f=A⁻¹h in that spectral band. Smooth ellipticity and compactness at each β>0 justify the spatial spectral count. No uniform bound on that count is claimed.


# §§1437–38 | A retained-word test with squared compression error

In the §1428 stationary setting let A be the positive one-step transfer and R the auxiliary retained projection. Restrict to centered gauge-invariant readings. Take N steps with 2Na approaching a fixed positive physical time τ. Define

    W = R A^N,   T = A^(2N),   S = W*W,   B = WW* = R T R.

The sandwich order matters. On the full slice space T−S is positive and has norm d = ‖(I−R)A^N‖² ≤ 1/[(1−θ)(N+1)]. This squares the reconstruction error. On the retained space B has the same nonzero spectral values as S. No commutation of R and A is presumed.

## Transfer to a specific word without a uniform operator gap

Fix a centered vector v with ‖v‖ ≤ C. It can already be smoothed, e.g. v=A^N f with only a uniform positive-time second moment required. For 0 < q < r ≤ 1 let E be the T spectral projection of [r,1], F the S projection of [0,q], and G the B projection of (q,1]. Then

    ‖E v‖ ≤ ‖G Wv‖/√q + C d/(r−q).

Indeed r‖EF‖ ≤ ‖TEF‖ ≤ ‖EFS‖+d ≤ q‖EF‖+d, using commutation with each operator's own spectral projection. Also W intertwines S with B, so ‖G Wv‖² = ⟨v,S(I−F)v⟩ ≥ q‖(I−F)v‖². Split v at F. This controls an original spectral projection from the energy of the retained word on retained eigenvectors. If q is fixed and d tends to zero, every fixed r>q is covered. The estimate also permits moving thresholds with d/(r−q) tending to zero.

For a proposed gap M>0 take q₀=exp(−τM). Assume fixed moments of the smoothed v converge to calibrated continuum moments and masses remain bounded for each word. The necessary and sufficient condition for limiting support in [0,q₀] is

    ‖1_(q,1](B) Wv‖ → 0 for every fixed q₀ < q < 1.

Sufficiency follows from the bound and weak convergence on [0,1], testing open upper intervals. Necessity follows because the n-th retained moment equals ⟨v,S^(n+1)v⟩, differing from ⟨v,T^(n+1)v⟩ by at most (n+1)C²d by telescoping. Its limiting measure is the original limiting measure weighted by the spectral variable. Test the closed interval [q,1]. Starting with v=A^N f introduces one additional power of the variable in the limiting measure, which cannot hide weight above q₀. The test includes any remaining atom at energy zero. A common threshold over a dense physical family is still required.

## Practical alternative with no matrix powers outside the retained space

Let y=Wv. For any k≥1 the retained mass over (q,1] is bounded by ‖B^k y‖²/q^(2k). Thus one may seek, for each fixed q>q₀, a sequence k=k(a) with ‖B^k y‖=o(q^k). This suffices even if there are retained eigenvalues tending to one that escape the chosen words. It is unnecessary to multiply the compression error by q^(−k), since the spectral projection comparison precedes the power test. Numerical error in computing B^k y itself must still be o(q^k). A sharper sufficient approach uses a polynomial p on [0,1] with |p|≥1 on [q,1] and tests ‖p(B)y‖. For example g(u)=max(0,(u−q₀)/(q−q₀)) is a continuous ramp that admits uniform polynomial approximation with an arbitrarily small upward shift. With moment calibration, a fixed such ramp tends to zero on the limiting measure if the gap holds.

The construction still needs an independently proved Wilson bound on retained-word spectral weight and physical calibration. The matrix entries may cost substantial work, and the retained rank may grow exponentially. Physical1440.lean checks only the scalar separation and word inequalities. The spectral comparison and limit passage are paper results.


# §§1439–1440 | A Hilbert-space comparison without an extremal eigenvector

Audit1440.gap proves the quadratic-form comparison directly on a real inner product space. Let V admit an orthogonal projection P. Assume B is linear, symmetric and positive and take q > 0 and 0 < t ≤ 1. Assume the quadratic form of B on V is at most q times squared norm, and for all p ∈ V and r perpendicular to V,

    ⟨p+r, B(p+r)⟩ ≤ ‖p‖² + t ‖r‖².

Then for every v,

    ⟨v,Bv⟩ ≤ [t + (1−t)q] ‖v‖².

For q=0 apply the result with any positive q and let it decrease to zero. The limiting argument is on paper. No compactness, eigenvalue attainment, commutation of B with P, or Markov property is used. In particular this proof works for recursive compressions once the two form inequalities are proved on the current space.

The proof decomposes Bv=p+r orthogonally. Audit1440.probe uses positivity on w−a v to turn ⟨w,Bw⟩ ≤ a⟨w,Bv⟩ into ⟨w,Bv⟩ ≤ a⟨v,Bv⟩. Apply first at w=p with a=q, then at w=tp+r with a=t. Combine and complete a square. Both Lean declarations passed with standard axioms. Identifying the Wilson hypotheses remains a paper step.

## Why separate diagonal estimates fail

Take the projection onto (1,1)/√2 in the plane and retain the first coordinate. Both diagonal blocks have norm 1/2 but the full norm is one. Even multiplying this operator by 1−ε for 0 < ε < 1/4 gives a strict contraction with both diagonal blocks below 1/2 and full norm above 3/4. Taking t=q=1/2 would falsely predict a norm at most 3/4 from those blocks alone. The domination hypothesis must include cross terms. Similarly, thresholding a new auxiliary operator after compression requires proving domination on the current subspace, and changing the auxiliary alone gives no guarantee of rank decrease.

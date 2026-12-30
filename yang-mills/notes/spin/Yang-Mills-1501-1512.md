# Yang–Mills §§1501–1512 | When conditional refinement improves the estimate

## Main findings

Changing the exposed edge on the same pair grid has an obstruction from repeated singleton contributions (C). Even the stronger simultaneous certificate of E suffers it. For the same centered unit singleton vector f, each squared exceptional projection error is ≤L_i/Λ, so γ≤W/Λ by taking its Rayleigh quotient. Thus (γ−B)/W≤1/Λ, regardless of weights. This concerns the original random-shift operator. It is not an upper bound on the physical gap.

The remedy studied here is to optimize the conditional dual and enlarge the observed variance. The next argument strengthens A on the regular grid by obtaining a comparison constant independent of spatial volume at fixed coupling and order. Branch D supplies a different positive finite-rank approximation with relative error for the entire slow window. Connecting that approximation to a physical lower bound remains open.

## Additional paper result | Volume-independent relative gain for a second refresh

Use the even-period grid of §1500, spatial periods ≥6. Tile each xy layer by the stride-two grid of disjoint plaquettes. Expose horizontal links X_i, alternating bottom and top across z layers. Let W_i be each plaquette's left vertical link. Write T_i for the horizontal link directly above X_i at time +1. All temporal connectors remain in the exterior. Use normalized traces t_i, which generate the same downward closed polynomial space as their scaled defects. Let f be any centered square-free polynomial of degree ≤K, K≥1. Use S and m_f of A. Define J_0,J_1 as in A, refreshing all W_i in even or odd z layers respectively, after integrating X. There is a number c_β in (0,1] independent of V and K such that

    D(f) ≥ ⟨f,[S+(J_0+J_1)/2]f⟩ ≥ (1+c_β^K/(2K)) ⟨f,Sf⟩.

The first inequality follows by conditional variance decomposition for either parity. The second is proved below. Inverting gives the corresponding factor of decrease for the optimized dual. No uniformity in β or indefinitely repeatable gain is asserted.

### Local geometry and variance constants

No two X links share an action plaquette. The same holds for T. X_i shares a plaquette with T_j only when i=j. Each W_i touches just one exposed X, namely X_i, and W links of one parity share no plaquette. These facts follow from the stride-two spacing, the alternating horizontal positions and the right-angle choice of W. In particular given all other links except X and T, the pairs (X_i,T_i) are independent. After integrating X, conditional on everything except a parity of W, those W are independent.

Put μ_i=E[t_i | exterior of X]. The following two bounds hold uniformly over frozen exterior configurations, using regular positive conditional laws.

1. Given everything except X and T, Var(μ_i)≥c_β.
2. Given everything except X, W_i and T_i, the conditional average over T_i of the conditional variance of μ_i in W_i is ≥c_β.

Here is a compactness proof. In quaternion coordinates t_i=X_i·v where v runs over the unit sphere as W_i varies. The tilted mean is

    μ_i = v · M(v+h+q),   M(s)=∫ x exp(β x·s) dx / ∫ exp(β x·s) dx.

The transported T_i gives q ranging over the unit sphere. The other four staples h are fixed, independent of v and q. All conditional densities in the local blocks are positive, and parameters range over a compact set of boundedly many link variables. For the first bound vary q between v and −v. The directional derivative of v·M in direction v is β times a strictly positive variance. For the second, choose q with |h+q|≥1. At v parallel and antiparallel to h+q the values are respectively positive and nonpositive by radial symmetry and strict monotonicity. This persists on an open set of q. Continuity and compactness give a common positive minimum for both bounds. Decrease it to at most one.

### Comparison across orders

Given all links except X and T, the μ_j are independent, have the same means as the t_j and have variance at least c_β. The t_j are also conditionally independent with variances ≤1. Expanding a square-free polynomial p of degree ≤K−1 around these common conditional means and summing orthogonal squares gives

    E p(μ)² ≥ c_β^(K−1) E p(t)².

Write J_i' for the quadratic cost of refreshing just W_i after integrating X. Since m_f=f(μ) and W_i affects no other μ_j, bound 2 gives

    J_i' ≥ c_β E (∂_i f(μ))² ≥ c_β^K E (∂_i f(t))².

Indeed the derivative excludes index i and is independent of W_i,T_i as a function of the frozen variables. Given the exterior of one W parity after integrating X, the conditional product expansion of m_f has interaction size at most K. Summing its single-coordinate refresh costs counts each nonconstant interaction at most K times. Thus ∑ J_i' ≤ K ⟨f,(J_0+J_1)f⟩. In the original X expansion, summing the single-coordinate refresh variances counts each nonconstant interaction at least once and each trace variance is ≤1. Therefore ⟨f,Sf⟩ ≤ ∑ E (∂_i f(t))². Combining proves the claim.

## Status and next test

The result concerns the regular grid and a single refinement. A small baseline S eigenvalue can remain small. The full-slice rational dictionary in D has a common denominator and global support, so the grid argument cannot be applied to it without another theorem. A useful next test is whether its row-normalized basis admits a conditional variance comparison with a controlled loss on near-unit directions. The stationary moments needed by D are not supplied by the approximation.

All six branches follow. Analytic and operator arguments are paper proofs pending independent review. The archive includes the Lean sources and logs for selected steps, the previous bundle and a ledger of remaining work.


# §§1501–1502 | A strict refinement from a second spatial refresh

## §1501. Optimal conditional dual

Use the finite stationary SU(2) setting and real centered product space P of §1500, β>0. Denote by Y the two adjacent slices and connectors, by U the remaining time-zero spatial links after exposing one edge on each disjoint plaquette, and by X the full current slice. Write m_f=E[f(X)|U,Y]. Operators below use the stationary inner product on P. Let

    ⟨f,S f⟩ = E Var(f|U,Y),       D(f) = ‖f‖²−‖Af‖².

Conditional independence and positive density imply S>0. In fact at fixed U,Y the traces on the exposed plaquettes independently fill [−1,1] in support. A polynomial with zero conditional variance is constant. The §1500 shifted-product proof, retaining S in place of D, gives |⟨f,g⟩|² ≤ ⟨f,Sf⟩ ⟨g,Rg⟩. Taking f=S⁻¹g proves S⁻¹≤R. This is the smallest dual in positive operator order supported by the S inequality alone. It is computable from stationary moments and single-link tilted integrals. It need not have the same eigenvectors as R.

## §1502. A new observation on the same polynomial space

Color U in a graph in which two links are adjacent if they occur together in a current spatial plaquette or are both spatial neighbors of the same integrated exposed edge. Each spatial link shares a spatial plaquette with at most 12 others, so at most 145 colors suffice by greedy coloring (degree ≤12+12·11). Use h nonempty colors. Given Y and all U outside a color C, the links in C are conditionally independent. Indeed integrating each exposed link contributes a single positive factor depending only on its adjacent spatial staples and Y, and no action plaquette contains two exposed links. Define

    ⟨f,J_C f⟩ = E Var(m_f | Y,U outside C),
    J = (1/h) ∑_C J_C.

The variance decomposition gives S+J_C ≤ D as quadratic forms, since the conditioning includes the future slice. Hence S+J ≤ D. This gain uses the same P for all colors. The conditional variances of m_f can be obtained by resampling the indicated links in their marginal law with the exposed links already integrated. Overlapping color gains cannot simply be summed without the averaging factor.

**Strictness for the actual Wilson model.** J>0 on P. If ⟨f,Jf⟩=0, then m_f is independent of every color given Y and the other colors. At finite volume all variables in (U,Y) have strictly positive joint density on their entire product. The tilted formula for m_f is continuous. Equivalently, compare the values at two independent resamplings of one color given its exterior. Full support extends the resulting equality everywhere, so m_f(U,Y) is independent of U for each fixed Y.

Identify unit quaternions with the Euclidean three-sphere. For each exposed link i, the conditional density at q_i is proportional to

    exp(β q_i · (H_i(U)+y_i)),

where H_i is the sum of the spatial staples and y_i is the sum of the two transported temporal neighbors. The normalized trace t_i equals q_i·v_i(U) for a unit staple v_i, up to the fixed orientation convention absorbed by conjugation. Only the y_i from Y enter the conditional expectation of f. Fix connectors to identity and vary the two neighboring slices. Each y_i independently ranges over the ball of radius two, since it is a sum of two independent choices on the unit sphere. This argument uses support only.

For any U,U′ the difference of the conditional expectations is real analytic in all y_i on the entire Euclidean space. Indeed the compact-group integrals are entire in complex parameters and denominators are strictly positive on the real domain. Equality on the open product of balls extends to all real parameters. Take y_i=t w_i for arbitrary unit w_i and t→∞. The tilted probability concentrates at q_i=w_i by the unique maximum of q_i·w_i and bounded fixed H_i. Therefore f evaluated with the exposed quaternions fixed at w_i is independent of U. Varying one remaining link of each disjoint plaquette independently realizes every trace vector in the cube, forcing f constant. Centering gives f=0.

**Quantitative update.** Put R₀=S⁻¹, K=R₀^(1/2) J R₀^(1/2). Then

    R₁=(S+J)⁻¹=R₀^(1/2)(Id+K)⁻¹R₀^(1/2) ≤ R₀/(1+λ_min(K)).

Thus every ordered eigenvalue strictly decreases at fixed finite lattice. More locally the gain in trace is tr(R₀ K(Id+K)⁻¹). Each rank-one summand b⊗b of J updates the current dual T to

    T − (Tb)⊗(Tb)/(1+⟨b,Tb⟩).

The updates can prioritize the largest trace drops, using each summand only once. For the projector Π above L in R₁ we still have ‖(Id−Π)f‖²≤L D(f). A strict decrease need not cross any fixed threshold.

The proof is qualitative. Analytic continuation to large external parameters supplies no uniform estimate for the physical distribution on the ball. A small λ_min(K) or a common exceptional direction at fixed L is compatible with the result. Further rounds require fresh conditional variance or verified orthogonal innovations. Repeating the same J would double count. This paper argument neither proves uniform transversality nor covers arbitrary slow physical states.


# §§1503–1504 | A susceptibility test including zero spatial momentum

## §1503. Pointwise Wilson identity

Work on the even finite spatial torus of §1480 with V sites, stationary time and β≥1. On the exposed parallel plaquette grid choose real weights c_i with ∑ c_i²=V and |c_i|≤C. For instance c_i=2 on this V/4 grid gives the collective zero phase of §1492. A uniform sum over **all** plaquettes of one fixed spatial orientation, c_i=1, also works as explained below and has actual zero spatial momentum. Put b=1+6β, z_i=b(1−t_i) and W=∑ c_i z_i. Add h W per time slice to the log Boltzmann weight, keeping the definition of z fixed. Write p(h) for the log leading transfer eigenvalue per spatial site, A_h for the stationary normalized transfer and f_h=(W−E_h W)/√V. Set H=1/(14C). For |h|≤H every plaquette coupling lies between β/2 and 2β.

Then for |h|<H,

    p''(h) = ⟨f_h, (1+A_h)(1−A_h)⁻¹ f_h⟩.

The inverse acts on the centered subspace. Indeed the unnormalized transfer changes by multiplication by exp(h W/2) on each side. The leading eigenvalue is simple and isolated by positivity at fixed finite volume. For a direct calculation work in stationary coordinates at h, and perturb by s. The perturbed normalized kernel is exp(s W/2) A_h exp(s W/2). Subtracting E_h W from W only changes the linear term of its log eigenvalue. With centered insertion X, derivative on the unit constant gives (1+A_h)X/2 and second derivative paired with the constant gives ⟨X,(1+A_h)X⟩/2. Differentiating the eigenvector equation on the centered subspace adds ⟨(1+A_h)X,(1−A_h)⁻¹(1+A_h)X⟩/2 to the second derivative. Divide by V. The expansion is valid locally by the resolvent series around the isolated simple eigenvalue. No uniform gap is used.

Let r=exp(−aE) with a,E>0 and Q_h the centered spectral projector on [r,1]. Define y_h=‖f_h‖² and t_h=1−‖Q_h f_h‖²/y_h. The identity yields

    p''(h) ≥ (1+r)/(1−r) · (1−t_h) y_h.
    y_h ≥ γ / [1−r²+r² t_h].

For the second inequality D_h(f_h)=‖f_h‖²−‖A_h f_h‖² dominates mean variance conditional on the exterior of exposed links, by conditioning first on the full next slice. The exposed links are independent given the exterior, with tilt at most 12β. Each scaled trace has conditional variance at least b²/[8192(1+12β)²]≥1/32768, giving γ=1/32768 for grid observables. The spectral theorem gives D_h(f_h)≤(1−r²+r² t_h)y_h.

For the full spatial orientation sum there can be cancellation of two plaquette derivatives about a shared link. Instead expose one oriented edge per grid plaquette as above, and pair each such edge with its opposite edge on that grid plaquette. Condition first on all but the exposed edges. As a function of each exposed link the two traces have combined coefficient vector q+q' in quaternion coordinates, each summand unit. Only q uses the opposite edge. To lower bound E|q+q'|², freeze all but that opposite edge, including the exposed edges. The opposite edge has tilt ≤12β, so the one-link projection variance gives only a β-dependent lower bound by itself. A uniform bound follows from the good-plaquette event at h=0 by §1480. For nonzero h one needs the spatial average version below.

## §1504. Integrated bound and its limitation

For |h|≤H the shifted partition function is bracketed by the uniform-coupling partition functions at 2β and β/2 using action β(1−t). The tree bounds of §1480 applied at these fixed multiples show osc p ≤ C₀ absolute, after taking infinite time at fixed β and V. In particular

    ∫_{−H/2}^{H/2} p''(h) dh ≤ 4 C₀/H

by convexity. For the full orientation sum the same convexity bounds p'(h)≤2C₀/H on that inner interval. Since p'(h)=E_h W/V, the expected sum of unscaled defects over that orientation is ≤2C₀ V/(Hb). Each exposed link sees two members of that orientation. Their incidences are disjoint across exposed links. The identity |q+q'|²≥4−4[(1−t)+(1−t')] follows by taking the scalar product with the exposed link and using the tangent line to the square at 2. Summing gives E∑ |q+q'|²≥V−8C₀V/(Hb)≥V/2 for b≥16C₀/H. For the remaining bounded interval of β the opposite-edge variance bound above gives a uniform positive constant per pair. Thus the second inequality of §1503 holds throughout the inner interval also for the full orientation sum with a reduced absolute γ>0.

For each fixed observable of either type and any 0≤t<1, the length of the set in the inner interval where t_h≤t is at most

    (4C₀/(Hγ)) · (1−r)/(1+r) · (1−r²+r²t)/(1−t).

This is O((aE)²) for exact alignment or t=O(aE). More generally the integrated absolute slow weight ∫ ‖Q_h f_h‖² dh is ≤(4C₀/H)(1−r)/(1+r). The parameter measure and constants refer to the dimensionless source h. The estimate uses no nonzero spatial frequency and applies to any fixed real bounded standing wave on the grid. Selecting a different observable at each h is outside this assertion.

At the original point h=0 these formulas give a necessary large susceptibility for strong alignment. The integrated estimate cannot prevent a narrow peak exactly at zero. A pointwise upper bound on p''(0) or a quantitative persistence estimate in h remains an independent Wilson question. This is a paper argument. It proves neither uniform contraction nor continuum coverage.


# §§1505–1506 | Why changing the exposed edges alone fails

Paper result for the actual stationary finite-spatial SU(2) Wilson law of §§1431 and 1500. Use the same grid of M disjoint spatial plaquettes, even periods ≥6, scaled readings z_i=(1+6β)(1−t_i), u=1/8192. Keep a common downward closed dictionary containing all pairs and singletons. Higher orders may be included. Write U for the span of x_i=z_i−E z_i. For any valid simultaneous exposure with one edge per plaquette and no common action plaquette among exposed edges, let μ_i be the conditional mean of z_i given the full spacetime exterior of those edges. Write R for the unoptimized §1500 operator on this dictionary, with weights u^(−|S|). The result concerns this precise normalization and construction.

## 1505. A common lower bound of order volume

Let r be the lag-one constant in §1431,

    C=(1+4/β)^4−1,    r=2/(1+√(1+4C(1+6β)²/u)).

We claim the following operator order bound, uniform in the exposure choice,

    R ≥ Λ P_U,        Λ = 1+(M−1)r²,

where P_U is the orthogonal projector onto U. In particular the obstruction holds on the collective direction ∑ x_i, which is invariant under all grid translations.

First the covariance G of x is ≥u Id by conditional independence. Also Σ=Cov(μ)≥r²G. Indeed for any real coefficients c let f=∑ c_i x_i. The adjacent slice is contained in the exterior. Thus the variance of the prediction from the exterior is at least ‖Af‖², where A is the physical transfer. The lag-one estimate ⟨f,Af⟩≥r‖f‖² of §1431 applies unchanged after scaling. Ordinary Cauchy gives ‖Af‖²≥r²‖f‖².

In the fresh-slice Hilbert space of §1500, with m_i=E z_i and ξ_i=μ_i−m_i, the shifted centered pair column equals

    ψ_ij = x_i x_j − E[x_i x_j] − ξ_i x_j − ξ_j x_i.

The first two terms together have no shift randomness. Therefore for any g, writing b_i=⟨g,x_i⟩, the expected squared pairing is at least

    E |ξ_i b_j + ξ_j b_i|² ≥ r²u (|b_i|²+|b_j|²).

Sum over pairs, multiply by u^(−2) and add the singleton contribution u^(−1)∑ |b_i|². The singleton frame has lower bound u on U since G≥u Id. This proves the claim without assuming any independence among the μ_i. More generally replace M−1 by the minimum degree of the allowed pair graph. With only singletons, R is exactly exposure-independent.

For any dictionary there is also an exposure-independent lower operator obtained by replacing each random column by its mean before taking its outer product. Indeed products of distinct μ_i have expectations equal to the corresponding moments of z by conditional independence. The pair covariance calculation above detects an additional large common contribution lost by that replacement.

## 1506. Consequences for the projector strategy

For exposure h take Π_h=1_(L_h,∞)(R_h). For any unit f in U and w=(Id−Π_h)f,

    Λ ‖w‖⁴ ≤ Λ ‖P_U w‖² ≤ ⟨w,R_h w⟩ ≤ L_h ‖w‖².

Here ⟨w,f⟩=‖w‖². Thus every unit singleton combination lies within √(L_h/Λ) of the exceptional space. For q=‖Π_m⋯Π_1‖ telescoping on that common f gives

    1−q ≤ ∑_h √(L_h/Λ),
    (1−q)²/(∑_h √L_h)² ≤ 1/Λ.

This upper bound on the proposed certificate holds for any number and ordering of exposures, with positive thresholds. For β≥1, r² is bounded below by a positive absolute constant divided by 1+β. Since M is proportional to V the gain is O((1+β)/V). In particular it is o(a) on trajectories with aV/(1+β)→∞. The proposed telescoping certificate using these operators cannot deliver the needed order-a lower bound there.

This is a limitation of the test. It says nothing adverse about the physical gap. The singleton directions are counted repeatedly by the random pair columns. The next refinement should remove that redundancy by optimizing the conditional dual or treating lower orders separately and controlling their coupling. Changing the dictionary, weights or domain requires a fresh argument.


# §§1507–1508 | Relative slow-space coverage by a positive rational dictionary

Paper argument for the stationary finite spatial SU(2) model. Work on gauge-invariant functions, optionally restricted to the neutral sector. Take n spatial links, coupling β>0, and the one-sided transfer A of §1436. Write ν(dx)=w(x)φ(x)dx with Haar dx, half spatial weight w and positive ground state φ. Up to a global constant the stationary joint law J of neighboring slices is

    ν(dx) ν(dy) ∫ exp(β ∑_e x_e · V_e(y,h)) dh,

where h are the temporal connectors with product Haar and V is the transported neighboring link. This law is symmetric. Its marginal is π and its conditional kernel is A. No cutoff-uniform ground-state estimate is used.

## 1507. Positive approximation and coverage of an entire spectral window

Fix 0<δ<1, c=1−δ. Set z=β∑_e(1+x_e·V_e), 0≤z≤2nβ. Replace exp(z) in the integrand (retaining exp(−nβ)) by ∑_{j=0}^m z^j/j!. Choose m so that a Poisson variable with mean 2nβ exceeds m with probability ≤δ. For example its exponential moment at 1 permits m=ceil(2(e−1)nβ+log(1/δ)). Thus the new measure J_m, left unnormalized, has

    c ≤ dJ_m/dJ ≤ 1.

A simultaneous per-link cutoff d is possible by truncating each exponential exp(β(1+x_e·V_e)) separately with tail δ/n, giving d=ceil(2(e−1)β+log(n/δ)) and total degree ≤nd. To impose both cutoffs discard terms violating either and use δ/2 for each error.

Let q(x,y) denote the resulting integrated kernel against ν⊗ν, absorbing the common normalizing constant. Its row sum Z_m(x)=∫q(x,y)ν(dy) is strictly positive. The marginal is π_m=Z_m ν and the row-normalized Markov operator A_m is reversible on π_m. Its range lies in polynomials of degree ≤m divided by the single invariant polynomial Z_m. Indeed before connector averaging the terms are tensor-power Gram kernels in the ambient link coordinates (including a constant coordinate), with positive coefficients. Gauge averaging compresses to invariants, since simultaneous vertex actions are orthogonal and the kernels commute with them. Thus A_m is positive semidefinite and finite rank. Use all sectors or project consistently onto the neutral sector. This rational dictionary includes constants.

Let P_m project in π onto the π-centered dictionary, Q onto the centered A window [exp(−aE),1]. Then for every v in ran Q,

    ‖(Id−P_m)v‖²_π ≤ [δ²/(4c)] (‖A⁻¹v‖²_π−‖v‖²_π)
                    ≤ [δ²/(4c)] exp(2aE) D(v),

where D(v)=‖v‖²−‖Av‖². The first right side is also ≤[δ²/(4c)](exp(2aE)−1)‖v‖². To prove it write f=A⁻¹v. Given x set R=dJ_m/dJ, b=E[R|x]. The approximation error A_m f−Af is Cov(R,f(y)|x)/b. Since c≤R≤1, Var(R|x)≤(1−b)(b−c), and (1−b)(b−c)/b²≤δ²/(4c) by completing the square. Integrate conditional Cauchy and center in π. The last inequality follows by spectral calculus. In particular the norm error is O(δ√a) for fixed E and δ≤1/2. Unlike an absolute transfer error this bound adapts to the actual dissipation of the input.

## 1508. Multiplicative gap comparison

Let g and g_m denote the Rayleigh gaps of Id−A and Id−A_m on the respective mean-zero subspaces. For each nonconstant real observable, use numerator ½∫|f(x)−f(y)|² dJ and denominator inf_t∫|f−t|²dπ, with the same formulas for J_m and π_m. Both forms are between c and 1 times the original. The common normalization cancels and the function spaces agree by density comparison. Therefore

    c g_m ≤ g ≤ g_m/c.

The comparison is relative even for a gap tending to zero. All nonzero A_m eigenvectors lie in the finite dictionary. Equivalently write q(x,y)=Φ(x)·Φ(y) with finitely many real polynomial features. The nonzero spectrum is that of ∫ΦΦᵀ/Z_m dν, by factoring A_m in L²(π_m) using features Φ/Z_m. Remove the constant eigenvector and include zero for the orthogonal kernel. Controlling this finite matrix at physical scale g_m≥c₀ a would suffice, with fixed δ. The bridge holds without a small absolute eigenvalue error.

The cost is extensive degree and a generally huge dictionary. ν still requires the stationary ground state, and the common denominator couples spatial regions. No bounded-support approximation or compatibility with the square-free grid estimate of §1500 follows. Sections 1248 and 1349 used weighted polynomial ranges. Here row normalization permits a dissipation-relative error and direct gap comparison. Neither supplies a lower bound on g_m or an unconditional continuum construction.


# §§1509–1510 | Simultaneous contraction with unequal coverage

## §1509. Spectral-edge certificate

Use the finite stationary Wilson theory of §1500 with a nonzero centered physical sector and positive compact self-adjoint transfer A. Write S=Id−A², D(g)=⟨g,Sg⟩. Fix E>0, x=1−exp(−2aE), Q the spectral projector of S on [0,x]. Index a finite family of orthogonal dictionary projections P_i and exceptional projections Π_i≤P_i on this common sector. Assume

    ‖(Id−Π_i)g‖² ≤ L_i D(g) for g in ran P_i,     L_i>0.

This is the §1500 conclusion on each eligible dictionary separately. Let positive weights w_i sum to one. Put

    γ=1−‖∑ w_i Π_i‖,     W=∑ w_i L_i,
    B=‖Q [∑ w_i (1+L_i)(Id−P_i)] Q‖.

Then the transfer deficit d=1−‖A‖² satisfies

    d ≥ min{x, (γ−B)/W}.

If d>x the claim holds. Otherwise take a unit eigenvector f of S at d, available by finite-volume compactness of A. Write e_i=‖(Id−P_i)f‖² and m_i=1−e_i. Decompose P_i f=m_i f+h_i with h_i orthogonal to f. Since S f=d f and S≤Id,

    D(P_i f) ≤ d m_i² + ‖h_i‖² = d m_i² + e_i m_i.

By orthogonality, ‖(Id−Π_i)f‖² ≤ e_i+L_i D(P_i f). Summing yields the more precise bound

    γ ≤ d ∑ w_i L_i m_i² + ∑ w_i [(1+L_i)e_i−L_i e_i²] ≤ d W + B.

This estimate avoids a square-root cross term by testing at the extremal eigenvector. The proof needs coverage only in weighted mean square on that eigenspace. In particular separate upper bounds η_i on ‖(Id−P_i)Q‖ suffice with B replaced by ∑ w_i(1+L_i)η_i². Estimates using Q must come from independent approximation arguments to avoid assuming the gap. Substituting Q=0 would be circular. One may replace Q by a known larger space.

## §1510. Measuring exceptional angles

Write U_i for the isometric inclusion of ran Π_i. The synthesis map from the direct sum of these spaces sends (v_i) to ∑ √w_i U_i v_i. Its squared norm equals ‖∑ w_i Π_i‖ and also equals the norm of its block Gram matrix. This gives a finite moment calculation for finite dictionaries. A scalar majorant has diagonal w_i and off-diagonal √(w_i w_j) ‖U_i*U_j‖. Bound the Gram quadratic form by this matrix applied to the component norms. Its top eigenvalue therefore supplies an upper bound on 1−γ. For two equal weights, with q=‖Π₁Π₂‖, this yields γ≥(1−q)/2.

Even without computing the Gram matrix, for two equal weights this gives

    d ≥ min{x, [1−q−(1+L₁)η₁²−(1+L₂)η₂²]/(L₁+L₂)}.

With exact coverage the numerator is linear in 1−q. For comparison, telescoping the ordered product gives the weaker quadratic deficit (1−q)²/(√L₁+√L₂)². If γ−B≥c a W uniformly for c>0 then d≥min{x,ca}. For sufficiently small a, x≥aE. The physical spectral edge −log ‖A‖/a is at least min{E,c}/2 by −log(1−d)≥d, including the zero-transfer case by convention.

A projected angle alone is insufficient. For instance orthogonal dictionaries can have q=0 while ∑ η_i²≥1 on any nonempty slow sector. Also a common nonzero exceptional vector forces γ=0 for every positive choice of weights. No uniform positive γ−B or continuum passage has been established. E1512.lean checks five scalar steps. Projection geometry, compactness and Wilson estimates remain paper arguments or hypotheses.


# §§1511–1512 | Audit of the mixed-order argument and a stress test

## §1511. What the conditional moment operator certifies

I found no fatal error in §1500 under its grid and moment assumptions. Conditional independence applies after freezing the full spacetime exterior. The centered fresh-slice identity is valid for each shift, since the empty term disappears and the nonempty family is downward closed. Scalar Cauchy across all subsets and the exterior probability law gives the full bilinear bound. In applying Bessel one fixes the shift for every basis vector simultaneously. The rank fraction and growth claims require a nonempty dictionary, and the limit uses positive errors approaching zero.

Let P be this finite polynomial span and M its compression of Id−A². The energy is strictly positive on nonzero vectors by the conditional bound. The bilinear inequality of §1500 is equivalent to R ≥ M⁻¹ on P. In one direction set f=M⁻¹g. The other direction is weighted Cauchy. This inverse is formed after compression. Replacing it with the compression of the full inverse could strengthen the conclusion without justification. For the residual, take s=‖(Id−Π)f‖² and g=(Id−Π)f in the bilinear inequality. Then s²≤D(f)⟨g,Rg⟩≤D(f)Ls.

For several dictionaries the same input f must be controlled at every step. Projecting first onto P incurs an energy error since the polynomial projection need not commute with A. Specifically √D(Pf)≤√D(f)+‖(Id−P)f‖ by applying (Id−A²)^(1/2). Moreover, conjugation by a gauge change acting trivially on invariant observables cannot create a new angle between their subspaces.

## §1512. Distinct exceptional lines with full dual estimates

This abstract finite-dimensional example tests whether the obtained inequalities alone force physical contraction. It is not a Wilson model. For integers n≥2 take the centered space of dimension n² and set

    M = diag(n⁻²,1,…,1),    A=(Id−M)^(1/2),    D(f)=⟨f,Mf⟩,
    v± = n e₁ ± e₂,          R± = 4 Id + 2 v± v±ᵀ.

Both operators have trace 6n²+2 and dominate M⁻¹. Indeed on coordinates u,v the excess quadratic form is (nu±2v)²+4u²+v², with an additional 3 times the remaining squared norm. Thus the full dual inequalities hold simultaneously on the entire space.

At threshold 4 the exceptional projectors select the two distinct lines through v±. Each rank fraction is n⁻² and the exact intersection is zero. Nevertheless

    q = ‖Π₊ Π₋‖ = (n²−1)/(n²+1),
    1−q = 2/(n²+1).

The worst unit vector e₁ has squared leakage 1/(n²+1) into each complement. Even the exact minimum of the sum of squared leakages equals 2/(n²+1), by diagonalizing 2 Id−Π₊−Π₋. Thus improving a telescoping argument to a sharp sum of squared leakages does not provide a physical rate here. Repeating the alternating projectors m times as m individual factors gives q^(m−1) and costs m thresholds. No choice of thresholds or repetitions can certify a stronger true energy floor than the minimum n⁻². Taking a=1/n gives physical spectral edge −log(1−n⁻²)/(2a) tending to zero.

A viable Wilson proof must exploit additional structure to estimate simultaneous leakage on the scale of a after all costs. Rank fractions tending to zero and a trivial common intersection permit one persistently slow direction.

F1512.lean checks scalar residual extraction, the two-coordinate dominance inequality, weighted Cauchy in two coordinates and the rational gap identity. Operator realization, angle computation and the physical limit remain paper steps.



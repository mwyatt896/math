# Yang–Mills 944–950 | Conditional refresh and worst-case posterior oscillation

19 December 2026. Research derivations following §§839–943. Unit-coupling SU(2), even cubic spatial tori of side at least four. Fix an interior strip l to b with m=b−l steps, one reflected seam and horizon. Let A at l and B at b be the §933 threshold events. Use δ=Pr(A Δ B), π=Pr(B), p_j=Pr(B|X_j), p_b=1_B. The martingale identity of §937 gives
    Σ E Var(p_{j+1}|X_j)=E p_l(1−p_l)≤δ,   E|p_j−1_A|=δ.
All departure sums run over l≤j<b. No formal verification or uniform gap claim.

## 944. Remove gauge fluctuations from the boundary estimate

Let S be the outgoing temporal action score in X_j before gauge integration, Γ⁺=Cov(S|X_j) (the superscript means outgoing), G=Cov(E[S|X_j,X_{j+1}]|X_j). Differentiation gives ∇p_j=Cov(p_{j+1},E[S|X_j,X_{j+1}]|X_j). The gradient lies in the range of G and its squared norm in the Moore–Penrose inverse metric is at most Var(p_{j+1}|X_j).

In fact Γ⁺−G ≥ 0.002916 Id. Fix both slices and a tangent vector w. The clean temporal gauges form a bipartite spin system. Orient every spatial edge from black to white, transposing the interaction matrix where needed. The score contraction is Σ U_bᵀ M_bw V_w with black and white unit quaternions. By quaternion multiplication each derivative matrix is orthogonal times the corresponding tangent speed. Conditional on whites the black variables are independent tilts with field lengths ≤6. By §861 the conditional variance is at least 0.027 Σ_b |Σ_w M_bw V_w|². Average this expression by conditioning instead on blacks. The independent white variables have covariance ≥0.027 Id, so the result is at least 0.027² Σ ‖M_bw‖²_F =4(0.027)²‖w‖². Apply total covariance given X_j. This is a lower bound on noise removed, not on G.

For weighted perimeter use the inverse metric of G on its range. The proof by coarea in §937 still gives an integral over thresholds in [1/4,3/4] of summed perimeters at most 2√m δ. Equivalently regularize with G+ε Id and pass to the limit on the gradient range. No uniform positive perimeter follows.

## 945. Sweep all colors with renewed hidden variables

At one slice let J lift slice readings to full path readings. Let H_C condition on all variables except slice color C, and K_C=J*H_C J. This Markov operator draws the exterior given the current slice afresh before redrawing C. Its indicator disagreement at stationarity is exactly F_{j,C}(t) of §938. Since H_C is an orthogonal projection, a fixed reading of K_C must be measurable outside C in the full law. Strictly positive density implies that on the slice it depends only on the other colors. Thus the simultaneous fixed functions are constants.

Let d count all spatial links updated on this record. For one complete deterministic sweep S, the affinity between its output laws from any two starting states is at least Z(6)^(−d). Indeed single-link conditional tilt densities with fields h,k have affinity Z(|h+k|/2)/√(Z(|h|)Z(|k|)) ≥ 1/Z(6). Product affinities multiply within a color, mixtures preserve the bound by concavity, and successive conditional integrations yield the product over colors. A complete sweep replaces every coordinate exactly once. Hence its TV diameter is at most ρ=√(1−Z(6)^(−2d)). The forward-reverse kernel S* S has oscillation contraction at most ρ and the same upper bound on centered L² norm by self-adjointness and compactness of the finite-volume continuous sweep kernel. For an event E of mass a, after r forward-reverse sweeps,
    2(1−ρ^r)a(1−a) ≤ 2r Σ_C F_{j,C}(t).
The right side follows by a union bound on changes at stationarity. Finite-volume mixing is explicit, but the bound deteriorates exponentially in d.

## 946. Spatial resampling without any temporal pins

Fix at most k links at each departure and let R be the rest of the spatial record only. The conditional channel from those links to X_{j+1}, given R, has log cross-ratio diameter ≤D=2.61k by §943. Both conditional directions therefore contract oscillation by tanh(D/4), by the bounded likelihood ratio argument of §854. As in §863 their composition has centered norm ≤tanh²(D/4). Thus
    Var(p_j|R) ≤ tanh²(D/4) Var(p_{j+1}|R).
Splitting the right variance into the retained prediction variance and the step loss gives
    Σ E Var(p_j|R) ≤ sinh²(D/4) δ.
The erased subset may vary with radius, but the record must not disclose hidden values by its choice of subset. Section 950 treats changes selected after observing the input.

## 947. Entropy estimate without a rarity logarithm

For 0<τ<1/2 let h be binary entropy in nats on [τ,1−τ], extended by its two tangent lines and shifted to vanish at 0 and 1. Its Lipschitz constant is log((1−τ)/τ). At arrivals l<j≤b retain any record R_j containing X_{j−1} and let q_j=E[p_j|R_j]. The concave tangent remainder h(q)+h'(q)(p−q)−h(p) dominates the KL divergence of the Bernoulli laws with p and q clipped to [τ,1−τ]. Integrate the curvature 1/(t(1−t)) along the intervening segment, restricting to the central interval. The linear term averages to zero. Conditional Jensen gives E h(q_j)≤E h(p_{j−1}). Consequently the sum of expected clipped divergences is at most
    E h(p_l) ≤ log((1−τ)/τ) δ.
At τ=1/4 the summed expected squared differences of clipped probabilities are ≤(log 3)δ/2 by the curvature lower bound 4. This deliberately ignores differences confined to extreme tails.

## 948. Improved one-bond transmission estimate

For one cubic temporal bond write V for its number of spatial vertices, N=3V, q=N/(V−1) and K for the gauge integral with spatial weights removed. Integrate the black gauges first. At each black vertex the field H is a sum of six rotated white quaternions. Under the remaining product Haar reference E|H|²=6 since the neighbors are distinct. Jensen, Z(t)≥1+t²/8 and concavity of log(1+x/8) on [0,36] give
    log K ≥ Σ_black E log Z(|H|) ≥ V log(11/2)/12.
Together with §941 the bound on the two-active-endpoint likelihood diameter becomes
    R=Z(q)^{4(V−1)} (11/2)^{−V/3}.
Then Pr(B|A)≤Rπ on that active path. This improves the exponential constant but cannot exclude events of subexponential mass.

## 949. Audit of unrestricted stationary exclusion

For a stationary physical transfer with centered norm s=1−g, positive spectrum, let E have mass π≤1/2. Then the disagreement of its labels m steps apart is at least 2π(1−π)(1−s^m) by spectral contraction. Conversely if g→0, take a centered unit leading eigenfunction with correlation s across one edge. The simultaneous median threshold argument of §933 before imposing its probability cutoff gives a set E of mass at most 1/2 with one-step relative disagreement ≤2√(2g). The same threshold is used at both ends because the eigenfunction and stationary law agree. Thus m=floor(g^(−1/4)) gives relative mismatch tending to zero by the union bound. The posterior perimeter and refresh bounds then follow automatically. This equivalence omits the seam origin, nonstationarity and the lower mass restriction of §936. Proving unconditional stationary exclusion would require a gap argument.

## 950. Reapply the boundary test to the largest posterior change

Let r_j(x) be the supremum of |p_j(x')−p_j(x)| over arbitrary changes to at most k links of x. The supremum is measurable by continuity and finite union of compact sets. Put D=2.61k and β=sinh²(D/2). The §943 integrated transition comparison implies that for next-slice laws Q_x and Q_{x'}, the ratio of the maximum to minimum of dQ_{x'}/dQ_x is at most exp(D). Indeed the unnormalized log kernel changes by at most D/2 in either direction and the normalization cancels in the range. For a mean-one likelihood ratio in [a,b], its variance is ≤(b−1)(1−a)≤(b/a−1)²/(4b/a)≤β. Cauchy against p_{j+1} centered under Q_x gives, pointwise,
    r_j(x)² ≤ β Var(p_{j+1}|X_j=x).
The right side does not depend on the alternative x'. Therefore
    Σ E r_j² ≤ β δ.
There is no multiplicity factor for locations, possible edits or number of layers. The edits change classifier inputs on the original path.

For a threshold t let M_j(t) be the probability that some k-link edit flips the label 1_{p_j>t} relative to the original input. Integrating over central thresholds gives the expected range of the clipped posterior across the edit ball. It is ≤2r_j and is zero off the band [1/8,7/8] unless r_j≥1/8. The band has probability ≤8δ by comparison with 1_A. Thus
    ∫ Σ M_j(t) dt ≤ 2√(8mβ)δ +16βδ
over [1/4,3/4]. By summing the three nonnegative quantities after normalizing by their integral bounds there is one regular threshold t with each at most six times its own bound. In particular the average over departures satisfies
    mean M_j(t) ≤ 12√(8β/m)δ +96(β/m)δ,
    mean Per_j(t) ≤ 12δ/√m,
    mean of the six color-refresh probabilities ≤ 6√32 δ/√m.
Use the color average in §938 and the improved metric in §944. If a normalization is zero drop that term since it vanishes almost everywhere. The same t obeys the unedited simultaneous agreement bound 5δ of §943.

For k=floor(c log m) with c<1/2.61, β/m→0. The worst-edit boundary at this threshold is therefore o(δ) on average, even without a prescribed rate for δ/π. This is an average of probabilities over time. It does not imply a vanishing probability of any edited failure anywhere on the strip; use §943 for that separate assertion.

A sufficient next obstruction to prove is a lower bound for one of these normalized quantities for actual Wilson seam posteriors of subexponential terminal mass. The section 942 median example and the stationary audit preclude drawing that conclusion from spatial robustness or finite-volume mixing alone. No uniform mass gap or continuum construction has been established.

## Controls

Wilson-944-950.py checks the likelihood-ratio variance bound, the worst-edit squared oscillation sum and the integrated threshold inequality on 162 rational binary count-chain cases. It also checks the arithmetic of the gauge-noise coefficient. These finite controls do not simulate the gauge field or prove the analytic bounds formally.

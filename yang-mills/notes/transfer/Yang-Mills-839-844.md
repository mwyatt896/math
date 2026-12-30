# Learning a reflected Wilson prediction and testing a swap
19 December 2026 · SU(2) research checkpoint · sequel to §§833–838

At unit coupling on the even spatial tori of §834 let N count spatial links, K be the positive physical transfer with temporal gauge links integrated, Z_m=tr K^m, s=λ₁/λ₀ and Δ=−log s. Choose m=4h+2 asymptotic to cN. All asymptotic equivalences below allow choosing a sufficiently large fixed c. The original curvature C_m is distinct from the swap statistic below.

## 839 · The seven-variable learning problem

Use Draft 18 PDF pp. 8–14. The discovery policy D is the rule used by the learner. The Wilson law enters the puzzle and the observation model.

| Variable | Specification |
|---|---|
| P | Worlds are the allowed reflected laws. A query names one seam step. Answer with coefficients a of degree ≤k=floor((h−1)/2), sum one and ℓ¹ norm ≤R, R≥1. Loss is excess over the best such variance divided by B²R², with B=e. Require the guarantee for each allowed query. |
| I₀ | Public geometry, update rules, reflection, k and R. No equilibrium moments, vacuum or unknown mean supplied. |
| O | One oracle tick gives two independent copies of the paired experiment below. Charge initialization and conditional sampling separately in a physical implementation. |
| M | Streaming Gram accumulation uses O((k+1)²) real registers and O(k) temporary readings. No claim that a real register is one bit. |
| D | Minimize the empirical quadratic form on the compact feasible set, or submit an approximate minimizer with its optimization tolerance added. |
| ε | Normalized allowed excess. Absolute tolerance is η=εB²R². |
| δ | Probability of missing the deadline or loss target. Divide by number of queries for simultaneous guarantees. |

Use the old time circle and T=PQP of §833, now on the doubled system of §841. Let U be the uncentered next factor, bounded by B, and f its conditional expectation on even records minus its mean. For a stationary even record start two independent T trajectories from that same record. At each time j=0,…,k read U with an independent conditional completion, giving V_j,W_j. A fresh independent repeat gives primes. Then

    E[(V_i−V′_i)(W_j−W′_j)/2] = H_ij = ⟨T^i f,T^j f⟩.

This follows by conditioning on the shared starting record and using the duplicate to remove the mean. No label for the optimal predictor is needed. The true objective is aᵀHa. Each product is bounded in absolute value by 2B². For n independent ticks, Hoeffding and a union bound give entry error at most

    u=2B²√(2 log(2(k+1)²/δ)/n).

Every feasible polynomial, including one selected on these data, has objective error ≤R²u. Empirical minimization loses at most 2R²u. Thus n≥32B⁴R⁴ log(2(k+1)²/δ)/η² suffices for absolute excess η. This is a sample deadline with free optimization, not a runtime bound. Rounding each product to within ξ adds 2R²ξ to the excess with exact accumulation of rounded integers. A frozen polynomial can instead be validated by accumulating its two weighted readings without storing the Gram matrix.

At fixed absolute accuracy doubling R multiplies the sufficient sample count by 16. Halving η multiplies it by four. A larger k enlarges the feasible class but costs longer trajectories. Taking η exponentially small makes this sufficient budget exponential. Even perfect minimization does not show the minimum is small. Independent equilibrium starts cannot be replaced by one unverified chain.

## 840 · The loss of information across a bridge

Let Q=K⊗K. For a central modified bond A_i and the next one A_{i+1} of §841, define F_r=Q^r A_i Q^r, G_r similarly and q_r=G_r/F_r pointwise. Treat kernels as functions on their two endpoints and let P act by Q on both endpoints. Fix outer radius h. The correct law at radius r has density

    ν_r=F_r F_{2h−r}/‖F_h‖²_HS.

For r<t the joint density is F_r(x) P^{t−r}(x,y) F_{2h−t}(y)/‖F_h‖². Composition proves both marginals and E[q_r(X)|Y]=q_t(Y). Thus for I_r=Var_{ν_r}(q_r),

    I_{r+1}=I_r−E Var(q_r(X)|Y).

Only the final law is proportional to F_h². Define l_r as the fraction of variance lost in that step until the first zero. Since q_r lies between e⁻¹ and e, I_h≤e² exp(−Σ l_r). Consequently Σ l_r≥αN for some fixed α>0 on every seam would suffice by §841. A single step with complete extinction suffices independently.

For a possible local estimate expand every clean crossing weight exp(x·y)=e⁻¹+[exp(x·y)−e⁻¹], conditioning on crossing gauges. Given both endpoints, marks selecting the first term are independent and each has probability at least e⁻². Reveal the marks, gauges and retained inner coordinates in addition to Y. Expected conditional variance after this revelation lower-bounds the variance lost. The erased inner coordinates then see only the inner weight and spatial half weights, with retained coordinates fixed. Their distribution can remain correlated. The mark probabilities alone give no uniform fraction of variance lost.

## 841 · Replacing a time insertion by a replica swap

Take two copies and let S exchange their destinations. At a central bond change Q to QS by removing the 2N straight temporal plaquettes and adding the 2N crossed ones, one signed action term at a time. Use independent Haar temporal links for each routing, shared by incident plaquettes within that routing. Unused links integrate to one. Keep all spatial weights. Each change multiplies the integrand by U_i in [e⁻¹,e]. There are L=4N changes.

Set X_i=Q^h A_i Q^h. Reflect the arc to form its other half, using the adjoint even when the partial kernel is asymmetric. For a=m/2, X₀=Q^a and X_L=Q^a S. Their normalized Hilbert–Schmidt overlap is

    A = tr[(K^m⊗K^m)S]/Z_m² = Z_{2m}/Z_m².

For neighbors the endpoint density is proportional to X_i² pointwise. The conditional mean of U_i is X_{i+1}/X_i. The angle θ_i between X_i and X_{i+1} obeys tan²θ_i=I_h/(E U_i)². Reflection identifies I_h with the covariance of the two copies of U_i on opposite arcs. By §833, applied to whole doubled slices, I_h≤J_i for any admissible filter loss, including the learned one. The arc angle inequality gives

    1−A ≤ ½(e Σ_i √I_{h,i})² ≤ 8e² N² max_i J_i.

With t_j=λ_j/λ₀, Σ t_j^{2m}≤Σ t_j^m, so s^m≤A⁻¹−1. Any bound max J_i≤exp(−ρN) with ρ>0 therefore yields liminf Δ≥ρ/c. The same implication holds for the I_h directly. This removes the 0.3084 threshold for this new statistic.

Conversely if Δ≥d>0 uniformly, write Λ=λ₀². The vacuum matrix element of A_i is at least e^(−4N)Λ by pointwise comparison to Q and positivity of the vacuum. Its Hilbert–Schmidt norm is at most e^(4N)‖Q‖_HS. In the eigenbasis of Q all entries of X_i except the vacuum pair acquire a factor ≤Λ^(2h)s^h. Their combined norm relative to the vacuum entry is ≤e^(8N)s^h ‖Q‖_HS/Λ≤e^(8.18N)s^h by §834. For c sufficiently large this is exponentially small. Thus adjacent angles and I_h decay exponentially. This converse concerns the actual reflected variance, not necessarily the polynomial upper certificate J_i.

## 842 · A learning problem with an exact converse

Draw two independent pairs from p(x,y)=K^a(x,y)²/Z_m, a=m/2. The hidden fair bit says whether the two y labels were swapped. Let P be the original four-endpoint law and P′ the swapped law. Multiplying square roots and composing kernels gives affinity ∫√(PP′)=A of §841. For n iid four-endpoint records sharing one bit, the unrestricted optimal error satisfies

    (1−√(1−A^(2n)))/2 ≤ error_n ≤ A^n/2.

These follow from total variation and Cauchy–Schwarz. For fixed target error in (0,1/2), the optimal sample count grows as Θ(1/(1−A)) when A tends to one. This presumes access to the optimal test and the full observations. Making one particular learner fail is insufficient.

There is also a one-copy formulation. Let I be the mutual information in nats between x and y under p and let r be the product of its marginals. Then

    1−A ≤ 4 I,                 I ≤ (2+4N)(1−A).

For the first bound use the triangle inequality for square roots through r⊗r, invariant under swap. Squared Hellinger distance in the convention 1−affinity is at most half the relative entropy, by Jensen. Since D(P‖r⊗r)=2I the claim follows. For the second, expansion gives D(P‖P′)=2[I+D(r‖p)]. In the ratio P/P′ the spatial endpoint weights cancel. Varying the last endpoint in K^a after removing its spatial half weight costs at most exp(2N) by the last crossing kernel. Two ratios and the squares yield |log(P/P′)|≤8N. For t=|log(P/P′)|, t coth(t/4)≤4+t. Integrate (P−P′)log(P/P′)≤(4+8N)(√P−√P′)² and use symmetry under swap. This proves both bounds.

Thus exponentially small mutual information of the two entire opposite spatial slices for some fixed c is equivalent to a uniform gap. In the forward gap-to-information direction use Σ_{j>0} t_j^m≤e^(0.09N)s^(m−1) from §834. The information estimate still requires independent proof.

## 843 · Revisiting the failed four-link test

Use §§828 and 835 with σ=0.49, t=0.05221, r=h_Yi u and w=k_i²≤1/16. Instead of freezing transverse transporters, update all twelve other X links in the four spatial faces incident to X_i, each once by its single-link conditional expectation. Use any fixed order. Let T be the resulting Markov operator on functions and set λ=σ/2. A sufficient pointwise test is

    T[λ/(λ+t−w)] ≤ 1.

Indeed let r₀,r₁ be readings before and after a stationary sweep. Complete the square in (λ+t−w₁)r₁²−2λr₀r₁+λr₀². Its expectation is nonnegative under the test by conditioning on the initial state. Therefore E[w r²]≤t E[r²]+λ E[(r₁−r₀)²].

For the sweep cost apply the projections in operator application order. Write z₀=r, z_j=P_j z_{j−1}, z_L=Tr and d=⟨r,r−Tr⟩. With B=Σ‖(I−P_j)r‖², orthogonality gives

    d²≤B Σ‖z_j−z_{j−1}‖²=B(‖r‖²−‖Tr‖²)≤2Bd.

Hence E[(r₁−r₀)²]=2d≤4B. Multiplication by λ charges at most 2σB as allowed in §828. Each ordered mixed residual is used once when summing over i. This avoids a separate pinned-slice gap for the sweep. The new pointwise test and the original single-slice bound remain open.

## 844 · Next target and audit

The learner in §839 seeks a small certificate. The learner in §842 seeks the correct pairing. High difficulty of the second task must hold even for the best rule. It cannot be inferred from poor performance of a fitted filter. A possible independent next estimate is to prove a positive average erased conditional variance fraction in §840 for the specific ratios G_r/F_r, allowing some radii to lose nothing. This would bypass absolute-error sampling at exponentially small scales.

Wilson-839-844.py checks the swap affinity and bridge moments with exact fractions on nine finite positive transfer examples and checks information inequalities with floating-point logs. Those examples do not test the Wilson volume limit. These are research arguments, without formal proof verification. No unit-coupling uniform gap, continuum scaling or continuum construction is established.

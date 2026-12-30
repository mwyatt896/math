# Wilson fields, prediction and strip estimates
19 December 2026 · SU(2) · Research checkpoint following Yang-Mills-731-766.md

Ranges identify six work packages, not sixty independent theorems. Results below inherit the finite-volume hypotheses of the cited sections. We use unit coefficients unless stated otherwise. No volume-uniform unit gap or continuum construction is claimed.

## D · 797–806 · Reducing the cost of strong opposite fields

Keep the geometry, disjoint ordered charges and four independent spherical tilts of §§736–740. Write z for the deficit from 5, A for the event |e+ΣXᵢ|≥5−z. For 0<z≤0.2 put a=2z−z²/2, b=5z−z²/2. Each xᵢ=1−e·Xᵢ≤a by the triangle inequality. The five-vector pairwise squared distance sum gives Σxᵢ≤b. Since 2a≤b≤3a, moving mass to the largest coordinates minimizes the product by concavity of log(1−x). Thus ∏(1−xᵢ)≥P=(1−a)²(1−b+2a).

The projected coordinates in §739 lie in the ellipsoid with quadratic matrix (5I−11ᵀ)⊗I₃ and squared radius 10z−z². The product Haar Jacobian is at most 1/[(2π²)⁴P]. Hence the Haar volume is bounded by

    v = (10z−z²)⁶ / (720 · 5^(9/2) · 16π² P).

For a set of this volume or less, we can upper-bound its tilted probability by allowing all four tilt lengths to equal six. Indeed replace each fiber in one coordinate with a cap of equal Haar measure facing its tilt. This maximizes that conditional integral. Increasing the length to six then increases cap probability by monotone likelihood ratio. Repeat in each coordinate, preserving total Haar measure but allowing the set to change.

With S the sum of four deficits relative to the four tilt axes, the resulting density is at most 20⁴ exp(−6S) by §738. Each Haar deficit has density (2/π)√(2x−x²) on [0,2]. The simplex integral of the product of four upper bounds (2√2/π)√x gives Pr(S≤s)≤Ks⁶, K=1/(180π²). Integrate 6 exp(−6s) min(v,Ks⁶) from zero to infinity. Integration by parts gives the conditional probability bound

    q = min(1,20⁴ v · 6 ∫₀¹ u⁵ exp(−6tu) du),  t=(v/K)^(1/6).

For the quadruple conditional expectation P₀, c1_A ≤ I−P₀+λI as quadratic forms exactly when the conditional mean of (1+λ−c1_A)⁻¹ is at most one. This follows from weighted Cauchy–Schwarz with equality tested by the reciprocal. Thus take

    λ(c) = [√((1−c)²+4cq)−(1−c)]/2.

Apply to each hᵢf with c=3/4 for faces and 1/4 for pairs. Each I−P₀ uses at most its four commuting residuals. The disjoint assignment of §738 prevents double counting. With E=⟨f,Hf⟩ and D_rem as in §740,

    ‖Hf‖² ≥ (1−ℓ) E − Σᵢ E_measure[D_rem,i |hᵢ f|²],
    ℓ = 4λ(3/4)+2λ(1/4).

| Threshold | Certified upper bound for ℓ |
|---|---:|
|4.90|0.00900|
|4.88|0.02465|
|4.85|0.08024|
|4.80|0.31232|

These are alternative cutoffs. Never add the savings. Retain the open-strip boundary exceptions of §740. At 4.88 a sufficient remaining bound is a coefficient strictly below 0.97535 uniformly. This has not been established.

Next calculation: replace c1_A by an actual bounded charge V<1 and bound E[(1+λ−V)⁻¹ | complement] directly. This can integrate multiple field ranges in one use of the same commuting terms.

## A · 767–776 · Where strip width loses its gain

Use §§741–745. At j≥2 compress the updates of the penultimate and last slices to readings of those two slices, calling the resulting sums L,R. R is already uncompressed there. Write s for a uniform single-slice pinned bound, a=1/4, σ for the previous one-sided bound. Conditional on the other slice, L²≥σL and R²≥sR by the corresponding variance inequalities. All inversions here are centered at fixed finite volume with positive bounded density.

Solve (L+R)u=f for a centered unit final-slice reading. Since Lf=0, ‖Lu‖²=−⟨Lu,Ru⟩. Unmatched updates commute, giving nonnegative cross terms. On matched conditional pair fibers the negative inner product is bounded by maximal correlation kᵢ≤a times the two residual norms (remove the common residual subspace first). Thus with E_R=⟨u,Ru⟩ and W=Σ E_measure[kᵢ² |h_Yᵢ u|²],

    ‖Lu‖² ≤ √(⟨u,Lu⟩ W) ≤ ‖Lu‖ √(W/σ).
    s E_R ≤ ‖Ru‖² = 1+‖Lu‖².
    1 = ⟨f,Ru⟩ ≤ √(⟨f,Rf⟩ E_R).

Consequently σ_j≥s−a²/σ whenever this lower bound is positive. More precisely ⟨f,Rf⟩ equals s−a²/σ plus

    (‖Ru‖²−s E_R + a² E_R/σ−‖Lu‖²)/E_R
    + ⟨f−u/E_R,R(f−u/E_R)⟩.

Both terms are nonnegative. At s=2a the baseline recursion gives σ_j=a(j+1)/j. Starting at b_m=σ_m−a and using §743 gives b_j=a/j by substitution, so b₁=a for every width. Width alone in this certificate yields no strict gain. Appendix F.4 controls only one inverse factor, whereas §741 requires two.

Conditional four-layer target: if s≥0.49 and W/E_R≤0.05221 for j=2 uniformly in pins, sizes, directions and these solutions, then σ₂≥0.49−0.05221/0.49. Hence b₁≥[1/s+(a/s)²/(σ₂−a)]⁻¹>0.250536 and Δ≥log(b₁/a)>0.00214329. Neither input is established. The energy weighting is essential.

## B · 777–786 · Physical block decomposition

Use Draft 18 PDF pp. 541–543 with b≥2 and compatible tori in the stationary vacuum. Embed centered physical slice functions by J and put Df=((I−Π_c)Jf) over eight colors. For λ=inf spec D*D, λ≤p₈≤4λ. Each projection leaves endpoint slices visible, so the endpoint regression in I.6 gives λ≤8 tanh(bΔ) by testing transfer eigenfunctions.

For each physical unit h seek color functions u_c with Π_c u_c=0, squared cost at most C in sum and ‖h−ΣJ*u_c‖≤ε<1. Pair with h to obtain λ≥(1−ε)²/C. For exact recovery the optimal worst cost is 1/λ by the minimum-norm solution D(D*D)⁻¹h when λ>0. The converse inequality also rules out finite uniform cost at λ=0.

Assign each slice link to one covering color and split a smooth tangent field V accordingly. At fixed other times let ρ denote the conditional Wilson density of the slice. Take u_c=−div V_c−V_c·∇log ρ. Integration by parts in the assigned links kills the conditional mean given the exterior. Summing and conditioning on the slice yields −div_p V after physical projection, p the marginal, by differentiation under the integral.

On the product of unit three-spheres, integrated weighted divergence squared equals the integral of tr((∇V_c)²)+(Ric−Hess log ρ)(V_c,V_c), by two integrations by parts and the Ricci commutator. Ric=2g. Along product geodesics the second derivative of each normalized plaquette trace is bounded by (Σ|v_i|)²≤4Σ|v_i|² by the quaternion product rule. Each link occurs six times. Using tr(A²)≤‖A‖²_HS and the orthogonal splitting gives

    Σ‖u_c‖² ≤ ∫(‖∇V‖²_HS+26|V|²)p.

Thus uniform squared H¹ cost K with residual ε implies Δ≥atanh((1−ε)²/(208K))/b. The missing estimate is a uniform lifting for the marginal law. Its log Hessian contains a conditional score covariance, so the full-density curvature calculation alone does not give that lifting.

## C · 787–796 · A cancellation and a smaller target

In §§746–748 write A=−div_p, q(h)=inf over AJ=h of ‖C^(1/2)J‖₂ and B₀=sup q(h) over smooth centered physical unit readings. At fixed volume B₀ is finite by solving the ordinary product Poisson equation with source ph and dividing the corresponding signed gradient by p. The density is smooth and bounded away from zero at this volume. Gauge averaging preserves physical targets, decreases the cost by equivariance and convexity and contracts residuals.

For any such averaged trial, q(h)≤‖C^(1/2)J‖+B₀‖h−AJ‖. Take the infimum over residuals at most ε, then the supremum over h. Scaling exact fields by 1−ε proves the reverse inequality, hence

    B_L(ε)=(1−ε)B_L(0).

This argument also applies to B's uniform H¹ cost in norm units. Approximation may simplify construction, but varying ε cannot improve the optimized worst-case ratio.

Instead set M_k=sup q(T^k f) over centered physical unit f for fixed k≥1, using the physical transfer T of §746. For a top centered eigenfunction with eigenvalue s=e^(−Δ), pair the field for T^k f with Tf. Integration by parts and §746 give

    s^(2k+2) ≤ M_k²(1−s²).

Bernoulli's inequality then yields Δ≥½ log(1+1/(k+M_k²)). Uniform M_k remains open. No inversion of singular C is required.

## E · 807–816 · A two-sided multiscale test

Here T is the auxiliary sweep of §757, distinct from the physical transfer. Write δ=1−x, σ²=μ([0,1]), n=r2^j≤L, L≥r≥1 integers. Define

    M=∫min(L³,δ^(−3/2))dμ,  I_j=∫p_n² dμ,  S=Σ n³ I_j.

For x=(1+cos θ)/2 use p_n=|Σ exp(iaθ)/n|² with 0≤a<n. The geometric sum and §757 give S≤4M. Also 1−p_n≤2δ mean(a−b)²≤n²δ/3 by the multiple-angle sine inequality for independent uniform indices. For δ≤r⁻² take the largest dyadic n≤min(L,δ^(−1/2)). Then p_n≥2/3 and n³ is at least one eighth the truncated weight. Integrating and bounding the rest by r³σ² gives

    M ≤ r³σ²+18S.

The identity p_(2n)=p_n(1+cos(nθ))/2 makes I_j nonincreasing. Thus Study 00.2 applies to these particular readings via the exact locality identity of §757. Even I_j≤Cr⁻⁸8^(−j)/(1+j)^(1+η), η>0, suffices for S=O(r⁻⁵). At the bare endpoint the abstract distribution μ(δ≤u)=r⁻⁸(r²u)^(3/2) up to r⁻² gives M=r⁻⁵[1+3 log(L/r)] by integration. This is a test measure, not a Wilson counterexample.

A constructive alternative uses A=I−T and trials g for each n and reading F_y. Sum n³ mean_y ‖F_y−Ag‖²+n⁻¹ mean_y ‖g‖² over n to obtain Q. Completing squares gives spectral cost at least n³/(1+n⁴δ²), hence M≤r³σ²+16Q. Taking g=[(1−p_n)/ (1−x)](T)F_y by polynomial division costs at most 2n³ min(1,n⁻⁴δ⁻²) per spectral unit, so Q≤8M by the same dyadic sum. The actual large-coupling decay remains unproved, and this test sees only the selected observations.

## F · 817–826 · A positive two-trace criterion

For the positive semidefinite matrix of §766 let Z_m=tr T_hat^m and R_m=Z_m²/Z_(2m)−1. This equals twice the trace of the mth power of the exterior square divided by Z_(2m), by expanding eigenvalue products. Write x_i=(λ_i/λ₀)^m for i>0, A=Σx_i and B=Σx_i²≤A. Then

    ŝ^m ≤ A ≤ R_m=(1+A)²/(1+B)−1 ≤ 2A+A².

The dimension bound gives A≤5·9^N ŝ^m. A uniform physical gap on the specified even tori is therefore equivalent to R_m≤exp(−am) for some fixed a,c>0, m=ceil(cN), for all sufficiently large N. Indeed §766 transfers uniform separation to ŝ. Take c>log(9)/(−log sup ŝ) when the supremum is positive. Conversely the trace estimate gives 1−s≥(1−exp(−a))/1.0015, with the finitely many smaller sizes covered by §749. A constant bound below one gives only order 1/N by this inference. This criterion still needs exponential decay and does not reduce the exponential matrix size.

## Audit and next calculation

Prior inputs are Draft 18, Study 00.2 and Appendices F, H, I, plus the previous checkpoint §§736–766 and its cited strip comparisons. Wilson-767-826.py checks only the local enclosures and conditional strip arithmetic. It uses lower rational bounds on π and √5, a degree-ten upper Taylor polynomial for exp(−x), and bisection from below. In the volume formula first enlarge v using the lower bound on √5, since the layer integral increases with v. Then lower-bound t for that enlarged volume. No numerical test establishes a uniform spectral inequality.

The sharpest immediate follow-up is the conditional reciprocal test in D with the actual charge rather than a binary cutoff. Independently test the weighted correlation in A on solutions of the strip equation. Neither a small Haar volume alone nor an unweighted correlation average suffices. A unit fixed-mesh result would still leave continuum scaling and nontrivial existence separate.

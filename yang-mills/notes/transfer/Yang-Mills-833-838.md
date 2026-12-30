# Temporal filters for two Wilson seams
19 December 2026 · SU(2) at unit coupling · Research draft following §§827–832

Let N be the number of spatial links on even spatial tori of periods at least four. Use the exact positive physical transfer K with unnormalized temporal exponential and equal spatial half weights. Put Z_m=tr K^m, s=λ₁/λ₀, Δ=−log s and C_m=Z_m Z_{m+2}/Z_{m+1}²−1. Work with m=4h+2 asymptotic to cN for fixed c>0. This subsequence suffices. No volume-uniform gap is assumed.

## 833 · Combining 831 and 832 in time

Insert one extra slice into each of two opposite temporal bonds. As in §832 replace old temporal links by products of two Haar links. Put the new centers at odd times on the enlarged circle of length m+2, distance d=2h+2 apart. Each defect may use any subset of the old six-edge rectangles, new temporal plaquettes and new spatial plaquettes with arbitrary fixed coefficients. Every rectangle skips only an odd center.

Let E and O denote orthogonal conditional expectations onto even and odd spatial slices respectively, integrating away temporal links. Given even slices the odd-centered blocks (odd slice and its two incident temporal layers) are independent. Given odd slices the rectangles directly couple even neighbors. **Consequently naive alternation of E and O on this enlarged lattice can fail.** We use the following repair.

Group each inserted two-step interval into one decorated bond, integrating its interior. On the old circle of m sites we have a nearest-neighbor law on whole spatial slices with two modified edge kernels. Conditional on the old slices, the bond interiors are independent. A centered local seam factor U projects to f=E[U | old slices], supported on its edge endpoints. The opposite factor similarly gives g and Cov(U,V)=⟨f,g⟩. Here and below use centered factors in covariance pairings.

On the OLD circle let P,Q be conditional expectations onto even and odd spatial records. A seam with endpoints 0,1 projects under P to the two sites 0,2. The opposite endpoints 2h+1,2h+2 project to 2h,2h+2. Conditional independence of distinct odd sites preserves the pairing. Set f₀=Pf, g₀=Pg and T=PQP on even records. Each power expands support by at most two time units. At step j≥1 the support of T^(j−1) f₀ is disjoint from that of g₀ whenever 2(j−1)<2h−2. Given odd sites the even sites are independent, so

    ⟨T^(j−1) f₀,g₀⟩=⟨Q T^(j−1) f₀,Qg₀⟩=⟨T^j f₀,g₀⟩.

Thus for polynomials p,q equal to one at one and degrees summing to at most h−1,

    Cov(U,V)=⟨p(T)f₀,q(T)g₀⟩.

For a reflection interchanging the two arcs while fixing their common endpoints, choose those endpoints at sites 0 and 2h+1 and position the two modified edges centrally in their arcs (edges h and 3h+1, indexed by starting site). Reflection t↦−t preserves parity and the two projected norms agree. The preceding distance calculation is unchanged by this placement, as the two opposite edges have opposite starting parities.

Set k=floor((h−1)/2). For a reflected pair with identical factors define J=min ‖p(T)f₀‖² over deg p≤k, p(1)=1. Then Cov(U,V)≤J. The §831 Gram formula uses v_j=(I−T)T^j f₀, 0≤j<k, giving J=‖f₀‖²−bᵀG†b with b_j=⟨v_j,f₀⟩ and G the Gram matrix. Trial polynomials give upper bounds without inverting G. These are whole-slice updates. Locality in time does not make their evaluation inexpensive.

## 834 · Lowering the sufficient decay exponent

Write K=M K₀ M, with K₀ the gauge-averaged crossing exponential of §749 and M the spatial half weight. Its constant eigenvalue before spatial weighting is z(1)^N, where z(t)=Σ(t²/4)^j/[j!(j+1)!]. Positivity of K₀ and the trial M give λ₀≥z(1)^N∫M². By the §749 diagonal bound tr K≤exp(0.212N)∫M². Since z(1)>exp(0.122), tr K/λ₀≤exp(0.09N). The companion script rechecks the sixfold moment upper bound 2062 used there.

Write t_i=λ_i/λ₀ and A=Σ_{i>0} t_i^m. In the positive pair formula of §832 retain every pair involving the vacuum. Using 1−s≥exp(−0.1092N) from §749 gives

    C_m ≥ (1−s)² A/(1+A)²
        ≥ ¼ exp(−0.2184N) min(s^m, exp(−0.09N)).

Indeed s^m≤A≤exp(0.09N), and split at A=1. If C_m≤exp(−κN) eventually with κ>0.3084, the second alternative is impossible for large N. Therefore

    Δ ≥ [(κ−0.2184)N−log 4]/m.

The finite exceptional sizes are covered by §749. This improves the sufficient exponent 4.2184 for the same curvature quantity. It supplies no upper estimate on C_m.

## 835 · Four-site strip absorption fails a stress test

In §828 use σ=0.49, t=0.05221, λ=2σ. For each Y_i resample the four parallel links opposite X_i in its spatial plaquettes, conditional on their exterior. They do not interact. Let P denote their conditional average and r=h_Yi u. The inequality

    E[k_i² r²] ≤ t E[r²]+λ‖(I−P)r‖²

on unrestricted fibers holds exactly when the conditional mean of λ/(λ+t−k_i²) is at most one by weighted Cauchy–Schwarz. The commuting residuals in §828 would pay for I−P. But this sufficient test fails.

On periods at least six take X_i=1, its pin −1 and the transverse transporters of the four faces equal to identity. Give the four opposite links conditional fields +6,+6,+6,−4. To realize these, take all neighboring parallel links positive, and set the three other staples of the fourth opposite link negative by changing one transverse edge of each outward face away from the central faces. Such transverse edges on the two lateral faces can be chosen on the fourth link's side, separate from those on the other selected links. Give its Y neighbor and pin negative signs, others positive. The shared central staple stays positive. On Y choose the transverse transporters so the four staples and its pin sum to zero (five equally spaced unit phases, each staple independently adjustable).

With F=−1+Σ X_j for the four draws and m_t=z′(t)/z(t),

    E|F|²=4−3m₆²−m₄²+(3m₆−m₄−1)²<2.5.

Here .76<m₆<.77 and .65<m₄<.66. At Y field zero the matched pair has X tilted by F and E[Y|X]=m₁X. For a perpendicular coordinate, Var X=v=m_|F|/|F| with continuous limit at zero. Conditional Y has second moment matrix m₁I+(1−4m₁)XXᵀ by rotational symmetry and trace. Hence

    k_i² ≥ m₁² v/[m₁+(1−4m₁)v] ≥ m₁²/(1+m₁|F|²/6).

The last step follows by comparing series z′(t)/t≥z(t)/(4+t²/6), coefficient by coefficient. Jensen and m₁>.24 give mean k_i²>0.05236. By continuity the test fails on an open neighborhood. This refutes unrestricted four-site absorption only. The solution-space estimate with all mixed residuals is still open.

## 836 · Endpoint identity

For m=2a let p₀,p₁ be the normalized densities on two separating spatial slices proportional to K^a(x,y)² and K^(a+1)(x,y)². By symmetry and composition their Hellinger affinity is

    ∫√(p₀p₁)=Z_{m+1}/√(Z_m Z_{m+2})=(1+C_m)^(−1/2).

Consequently C_m≤(1−TV(p₀,p₁))^(−2)−1. Only these two endpoint laws are needed in this criterion. Exponential closeness remains unproved.

## 837 · A finite sequence of reflected tests

Move from F₀=K^a to F_L=K^(a+1) as kernels on the two separator slices. On the central bond use the auxiliary variables of §833. Remove the N old rectangles and add 2N temporal and N spatial plaquettes one at a time, multiplying by U_i=exp(±normalized trace) at each step. Thus L=4N and e⁻¹≤U_i≤e. Normalize Haar measures so endpoint kernels are exact.

Reflect each intermediate arc onto the second arc. The endpoint law ν_i has density proportional to F_i². The ratio F_(i+1)/F_i equals the conditional expectation of U_i given the endpoints. Given those endpoints the arcs are independent copies. Therefore the variance I_i of this ratio under ν_i equals the covariance of the two reflected factors. It is bounded by J_i of §833 using centered factors.

The angle θ_i between consecutive kernels in real Hilbert–Schmidt space satisfies tan² θ_i=I_i/(E U_i)². The endpoint angle is arctan√C_m by §836. The spherical triangle inequality proves

    arctan√C_m ≤ Σ θ_i ≤ e Σ √J_i ≤ 4eN √(max_i J_i).

Thus max J_i ≤ exp(−ρN) with ρ>0.3084 would imply a uniform physical gap by §834, absorbing the polynomial prefactor and taking κ strictly between 0.3084 and ρ. An averaged estimate suffices too, by Cauchy–Schwarz. The missing input is decay of these actual Wilson prediction errors. There are O(N) tests, but their individual state spaces grow with volume.

## 838 · Adaptive spherical bound

For the four independent conditional tilts of §827, enlarge the admissible laws by allowing the next tilt to depend on the previous draws. At current resultant length a, future success probability increases with length on the relevant range: below the reachable threshold it is zero, and for a≥1 each new length is increasing in a for fixed direction cosine. On paths reaching 5−z, z≤0.30, the initial length is one and subsequent pre-step lengths are at least k−z at step k≥2. Backward induction therefore permits aligning the next tilt with the resultant and increasing its length to six. Indeed every increasing function of the new length has cap superlevel sets. Centering the tilt there maximizes each cap integral by nested level sets, and increasing strength then increases every cap probability.

Let b be the next length, x=1+a−b and y the directional deficit. Then y=x(1+(1−x/2)/a), dy/dx=b/a. The angular Haar density is (2/π)√(2y−y²). Since (a+1−x/2)(a−x/2)≤ab, the density in x is bounded by

    19.74 exp(−6y) (2√2/π) √x (b/a)^(3/2) √(1−x/2).

Here exp(6)/z(6)<19.74. The ratios telescope and Σx≤z. Bound the final length factor by 5^(3/2) exp(−0.3Σx), and each square root by exp(−x/4). Since a≤k, put d_k=6.55+6(1−z/2)/k. Integrating the simplex yields the probability upper bound

    19.74⁴ 5^(3/2) (2/π)² z⁶/720 · E exp(−z Σ d_k B_k),

where B has Dirichlet parameters (3/2,3/2,3/2,3/2,1), last coordinate slack. The script uses the degree-32 exponential upper polynomial. Its expected value is the sum through j=32 of coefficients of ∏(1+zd_k t)^(−3/2) divided by (7)_j, the rising factorial. Applying the §827 reciprocal test gives alternative upper bounds on the charged energy fraction:

| Cutoff | Bound |
|---|---:|
|4.90|0.00538|
|4.875|0.01671|
|4.86|0.02905|
|4.85|0.04031|
|4.80|0.14295|
|4.70|0.59269|

The simultaneous half-weight from 4.85 and full weight from 4.875 costs below 0.02186. Lower fields still require control. The script checks constants and numerical enclosures, not the analytic proofs. No continuum result follows here.

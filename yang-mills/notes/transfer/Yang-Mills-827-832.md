# Wilson charges and two distant time layers
19 December 2026 · SU(2) research draft · sequel to Yang-Mills-767-826.md

The six calculations below use the notation and finite-volume hypotheses of §§731–766 and the previous checkpoint. The new estimates concern unit coupling except for the general observation filter. A volume-independent mass gap at unit coupling remains open.

## 827 · Spherical convolution and a simultaneous charge

Use the four independent conditional spherical tilts of §§738–740. First bound the Haar volume v of the event that the five unit vectors sum to length R≥r=5−z, 0<z≤0.30. By rotation invariance one may randomize the fixed vector uniformly for this volume calculation. The resultant of five independent uniform vectors is isotropic in four dimensions. Its first coordinate has density

    f(y)=(2/π) E[√((R²−y²)₊)/R²].

Differentiating the component densities and integrating the nonnegative negative derivative for y>0 gives

    ∫ᵣ⁵ −f′(y) dy/√(y²−r²) = E[1_{R>r}/R²].

Indeed the substitution y²=r²+(R²−r²)t gives the beta integral π for each R>r after the prefactors cancel. The law has no atom here by conditioning on the last vector. Multiply by 25 for an upper bound on v.

At y=5−s the density is a fivefold convolution of w(x)=(2/π)√(2x−x²). Write a=2√2/π. For 0<x≤0.30,

    w(x)≤a√x exp(−x/4),   w′(x)≤a exp(−x/4)/(2√x).

The derivative estimate follows from 1−x≤1−x/2. Differentiate one factor (w(0)=0). Integrating the powers over the simplex gives

    −f′(5−s) ≤ (2/π)^(5/2) s^(11/2) exp(−s/4)/Γ(13/2).

Use exp(−s/4)≤1−s/5 by the quadratic Taylor bound and y+r≥2r. The beta integral in s/z has parameters 13/2 and 1/2, hence mean 13/14. This yields

    v ≤ 100 z⁶ (1−13z/70)/(720 π² √r).

Now apply D of the previous checkpoint. For clarity, fiberwise cap rearrangement allows raising all four tilt lengths to six without decreasing the upper bound. The resulting density is at most 20⁴ exp(−6S) for summed directional deficits S. Under Haar, Pr(S≤s)≤s⁶/(180π²) by integrating the four bounds a√x. Layer integration therefore bounds conditional event probability by

    q(z)=min(1,20⁴ v · 6 ∫₀¹ u⁵ exp(−6tu) du), t=(180π²v)^(1/6),

using the displayed upper volume, since the layer integral is increasing with volume.

For field length R, choose a step function w increasing through weights w_j at increasing thresholds r_j, starting at zero. Put c=3/4 for faces, 1/4 for pairs. To absorb w(R)d_B use d_B≤c and choose λ≥0 satisfying

    1/(1+λ) + Σ_j q(5−r_j)[1/(1+λ−cw_j)−1/(1+λ−cw_{j−1})] ≤ 1.

This bounds the conditional reciprocal mean. Weighted Cauchy–Schwarz gives cw≤I−P+λI for the quadruple conditional projection P. The disjoint ordered assignment of §738 thus spends each commuting term at most once. Writing ℓ=4λ_face+2λ_pair, the result is

    ‖Hf‖² ≥ (1−ℓ)⟨f,Hf⟩ − Σ_{i,B∋i} E[(1−w(R_iB))d_B |h_i f|²].

| Full weight above | Upper bound on ℓ |
|---|---:|
|4.900|0.00588|
|4.875|0.01833|
|4.865|0.02676|
|4.850|0.04429|
|4.800|0.15618|
|4.700|0.63083|

An alternative single simultaneous estimate takes half weight from 4.85 up to 4.875 and full weight from 4.875 onward. It costs less than 0.02401. Thus a uniform remaining coefficient below 0.97599 with strict margin suffices for this resampling gap. The estimates are alternatives. Keep the pinned boundary exceptions of §740. No estimate here covers the entire remaining charge.

Wilson-827-832.py uses rational bisection, the lower bound 3.1415926535 for π, and the degree-24 exponential Taylor upper bound. It first enlarges the volume by rounding √r down, then rounds t down for that volume. These checks cover the numerical enclosures only.

## 828 · A counterexample and a correction for the strip

Use the two free slices X,Y between fixed pins in A of the preceding checkpoint. The simplified inequality W≤0.05221 E_R fails for arbitrary u. On spatial tori of period n choose commuting quaternion links U_j(x)=exp(iφ Σ_{l<j} x_l) with φ=2πk/n tending to arccos(1/4). Set both slices to U and both pins to −U. The oriented abelian plaquette fluxes are ±φ, hence four spatial staples give 4 cos(φ)U on each link. Adding the pin leaves both external fields of every matched pair tending to zero.

At zero external fields, the pair density is proportional to exp(X·Y). Coordinate correlation is Z₄′(1)/Z₄(1)>0.24 by the series Z₄(t)=Σ (t²/4)^j/(j!(j+1)!). For example the derivative terms through j=3 exceed 0.2714, and the denominator is below 1.131 by a geometric tail. Thus by continuity choose finite n and a small product neighborhood on which every matched conditional maximal correlation exceeds 0.235. For the centered indicator u, h_Yi u vanishes unless all coordinates except Y_i lie in their neighborhoods. The pair correlation depends on neither member. Consequently W/E_R≥0.235²>0.05221. This does not test the constrained equation (L+R)u=f(Y).

Retain the common residual projection P_i onto ran h_Xi ∩ ran h_Yi and the commuting mixed terms. Put

    M=Σ‖P_i u‖²+Σ_{i≠j}‖h_Xi h_Yj u‖².

For solutions, the matched-angle estimate after removing common residuals gives ‖Lu‖²+M≤√(E_L W). Since σ E_L≤‖Lu‖², squaring gives ‖Lu‖²≤W/σ−2M when ‖Lu‖>0, and the zero case follows directly. Therefore at σ=0.49 it suffices to show

    W−0.98M ≤ 0.05221 E_R

on solutions, together with the previous single-slice hypothesis. For shrinking indicator boxes at fixed volume, each single-site conditional expectation has squared norm o(box probability) by bounded conditional densities. Hence each unmatched double residual has squared norm asymptotic to box probability, and M/E_R≥N−1−o(1) for N links per slice. The correction removes the specific concentration obstruction. The uniform inequality remains unproved.

## 829 · What the physical lifting requires

Let p be the slice marginal and κ the centered physical Poincaré gap for −div_p∇. An approximate divergence lift of every unit physical h with residual ε and squared H¹ cost K forces κ≥(1−ε)²/K by pairing with h. Thus the lifting method needs genuine marginal control.

Let Γ be covariance of the full conditional score given the slice. The log marginal Hessian equals the averaged log-density Hessian plus Γ. The unit plaquette estimate in B bounds the first part above by 24 times the metric. If

    ∫Γ(∇φ,∇φ)p ≤ a‖Hess φ‖²+B‖∇φ‖²,  a<1,

solve −div_p∇φ=h. Integrated Bochner with Ricci 2 gives (1−a)‖Hess φ‖²≤1+(22+B)/κ. Thus B's split cost is at most [1+(22+B)/κ]/(1−a)+26/κ. Neither uniform input follows from finite-volume solvability.

## 830 · Smoothing alone cannot guarantee cheap fields

An abstract countermodel, not a Wilson configuration. On the uniform circle normalize tanh(n sin x) to a unit function h_n. The kernel 1+a h_n(x)h_n(y), a=1/4, is smooth, strictly positive for large n, reversible and positive semidefinite with centered norm a. Its conditional score variance satisfies C_n≥a²(h_n′)²/2 by integrating the squared score against the kernel. Choose a normalized smooth sign approximation g_n constant off |sin x|≤1/n, odd under translation by π, with derivative O(n). On those transitions |h_n′| is bounded below by a constant times n. Hence ∫(g_n′)²/C_n=O(1/n), taking zero where the numerator vanishes. Pairing −div J=T^k h_n=a^k h_n with g_n and applying weighted Cauchy–Schwarz gives M_k≥const·a^k√n since ⟨g_n,h_n⟩→1. Even a uniform gap does not imply the smoothed field criterion in general. A Wilson proof needs further structure.

## 831 · Optimize the observation filter

For the auxiliary sweep T in §756 set v_i=(I−T)T^i F_y for 0≤i<n−1. Form G_ij=⟨v_i,v_j⟩ and b_i=⟨F_y,v_i⟩. Projection onto their span gives

    J_n,y = min_{deg q<n, q(1)=1} ‖q(T)F_y‖² = σ²−bᵀG†b.

Indeed every admissible polynomial is 1−(1−x) times a polynomial in the sense q(x)=1−(1−x)p(x), deg p≤n−2. The pseudoinverse is valid since b annihilates ker G. Only moments through 2n−2 enter. For n=1 take q=1. By §756 at distance greater than 2r+48(n−1), the product of two such polynomials has value one at one and gives exactly the original covariance after applying one filter to each reading. Cauchy–Schwarz and spatial averaging now allow the shell bound of §757 with mean J_n,y instead of I_j. The minima decrease with n. Any trial supplies an upper certificate.

For an abstract single spectral atom x<1, q(t)=(t−x)/(1−x) gives zero at n=2 even when the negative spectral moment is large. This illustrates why the old moment need not be the best target. The moments for the actual Wilson law still require uniform control.

## 832 · Two distant seams of gauge-invariant loops

Use the exact physical transfer at unit coupling on the even spatial tori of §749 with N links. Let Z_m be the trace of its mth power and t_i the eigenvalues divided by the leading eigenvalue, t₀=1, t₁=s. Then Σt_i≤exp(2N): the raw Haar kernel has diagonal at most exp(2N) from N temporal and N spatial factors, physical compression reduces the positive trace, and the constant trial gives leading eigenvalue at least one by Jensen in the unnormalized convention. Define

    C_m=Z_m Z_{m+2}/Z_{m+1}²−1
       = Σ_{i<j}(t_i t_j)^m(t_i−t_j)² / (Σ t_i^{m+1})².

By §749, 1−s≥exp(−0.1092N). Keeping the first pair below and using t_i t_j≤s above gives

    s^m exp(−4.2184N) ≤ C_m ≤ exp(4N)s^(m−1).

Hence for m=ceil(cN), an estimate C_m≤exp(−κN) with fixed κ>4.2184 and c>0 for all large sizes implies Δ≥(κ−4.2184)N/m. Conversely a uniform gap allows choosing c sufficiently large for such a bound.

Represent the periodic trace by the Wilson integral with temporal links integrated (gauge projection at each step). Choose two seams about m/2 steps apart. At each, adjoin an independent Haar spatial slice and represent each old temporal link as a product of two independent Haar half-links. With normalized real traces in the exponent, interpolate the seam action from the old N temporal loops to the two new temporal layers plus the new spatial layer. The old loops are now six-edge rectangles. The difference D_i is a signed sum of at most 4N gauge-invariant loops bounded individually by one. At zero interpolation the spare slice integrates to one and the product links are Haar. At one interpolation a full time slice has been inserted.

The four corner partitions are Z_m, Z_{m+1}, Z_{m+1}, Z_{m+2} up to geometric normalization factors that cancel. Differentiating the log partition in the two interpolation variables gives exactly

    log(1+C_m)=∫₀¹∫₀¹ Cov_{u,v}(D₁,D₂) du dv.

Thus a bound A exp(−ρm) on every cross-seam loop covariance uniformly in u,v gives log(1+C_m)≤16N² A exp(−ρm). Taking cρ>4.2184 suffices, absorbing the polynomial factor at large N. Only the signed integrated sum is necessary for the identity. No exponential mixing of these interpolated measures was proved.

## Status

The numerical script checks §827. The other arguments are analytic research derivations without formal verification. The next concrete targets are the remaining field charge in §827, the corrected solution-space inequality in §828 and the integrated two-seam covariance in §832. A fixed-lattice gap would still leave continuum scaling and nontrivial construction separate.

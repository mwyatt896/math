# Yang–Mills 986–992 | Six updates and a strong-coupling estimate

19 December 2026. Continue §§910, 917, 952–953 and 979–985. On the finite four-dimensional periodic SU(2) Wilson lattice use density proportional to exp(β Σ_p Re Tr(U_p)/2), β≥0. Periods are even and at least four. Take the periodic time length to infinity at fixed finite spatial volume using the stationary positive transfer construction of Draft 22, Appendix I. Spatial periods for the additional eight-history conclusion satisfy Appendix I's block compatibility. The small-β result below is in the strong-coupling lattice regime. No novelty claim or continuum estimate is made.

## 986. What a surviving sweep would mean

Write H_i for full-exterior conditional expectation erasing time-zero spatial color i (direction and transverse spatial parity). J lifts a slice reading to the path. A_i=J* H_i J are positive contractions preserving the centered physical space by gauge symmetry. Let S=A₆⋯A₁, D=1−‖S‖² on that space, γ₆=inf Σ_i ⟨f,(I−A_i)f⟩ over centered unit physical tests, C=2+√3. Then

    γ₆/[C+(1+C/6)γ₆] ≤ D ≤ 4γ₆.

For unit x₀ put x_i=A_i x_{i−1}, v_i=⟨x_{i−1},(A_i−A_i²)x_{i−1}⟩. The loss d=1−‖x₆‖² equals Σ(‖x_i−x_{i−1}‖²+2v_i). Let z be the average of x₁,…,x₆. Completing the square gives ⟨z,(I−A_i)z⟩≤‖z−x_i‖²+v_i. The six-vertex path Laplacian has first positive eigenvalue 2−√3 by the cosine basis cos((i−1/2)jπ/6), j=0,…,5. Thus Σ‖z−x_i‖²≤C Σ_{i=2}^6 ‖x_i−x_{i−1}‖². Consequently γ₆‖z‖²≤Cd and ‖z‖²≥1−d−Cd/6. Take the infimum of d. For the other direction, telescope ⟨x₀,x₀−Sx₀⟩ and use Cauchy in the six defect forms as in §953. The result lies between d/2 and √(d Σ_i⟨x₀,(I−A_i)x₀⟩).

The small-γ slope 2−√3 cannot improve for general positive contractions. Take planar projections onto lines at angles ε cos((i−1/2)π/6). To leading order γ₆ is the sum of squared angles and D the sum of squared successive differences. This is an abstract sharpness check.

## 987. An independent estimate at small β

Color all spacetime links by direction and parity of the sum of the three transverse coordinates. For each of the eight colors let P_i condition on its full complement and Q_i=I−P_i. A face has four distinct colors. Per link the opposite parallel color occurs in six incident plaquettes. Each perpendicular direction contributes two neighbors of each parity, from the two faces in the corresponding plane. Thus the row of conflict counts consists of one 6 and six 2s.

Condition on the complement of two colors. Their variables U,V have a bilinear interaction UᵀMV plus linear fields, with each incident face contributing β times an orthogonal quaternion block. Absolute block row and column sums imply ‖M‖≤β d_ij for the stated conflict count d_ij. The following recalls the §952 proof to specify the constants. For maximal correlation r>0 take centered unit singular readings f(U),h(V) with E[f|V]=rh and E[h|U]=rf. Existence and r<1 follow from the smooth positive finite-volume kernel on compact spaces. Differentiate the first relation. Given V the U variables are independent spherical tilts whose covariance is ≤I/4 by §917. Directional Cauchy then gives

    r² E|∇h|² ≤ β² d_ij² (1−r²)/4.

Given U the product tilt has Poincaré gap at least 3 by §910 and variance tensorization. Hence E|∇h|²≥3(1−r²). This proves r≤β d_ij/√12. The zero case is immediate.

On a fixed exterior remove the conditional constant from the test. The sum P_i+P_j on that centered fiber has norm at most 1+r by the norm of the addition map on the two spaces. Thus Q_i+Q_j has spectrum ≥1−r there and vanishes on constants. Squaring and integrating yields

    Q_i Q_j + Q_j Q_i ≥ −(β d_ij/√12)(Q_i+Q_j).

Consequently L=Σ Q_i obeys L²≥gL with g=1−3√3 β. The kernel contains only constants because the law is equivalent to finite product Haar and simultaneous exterior measurability removes every link. Spectral calculus gives L≥gI on centered functions for β<1/(3√3), independent of every period. This estimate charges conflict magnitudes separately and becomes vacuous at β=1.

## 988. Reapply the comparison to surviving directions

Split K=Σ(I−A_i)=F+B where B contains the last k colors. Let P be the spectral projection of F onto [0,τ) on centered physical readings, Q=I−P, τ>0. If P is zero then γ₆≥τ. Otherwise set α=inf ⟨x,Bx⟩ over unit x in P. Eliminating the Q component gives the Schur complement PKP−PBQ(QKQ)⁻¹QBP on P. More directly, for x in P and y in Q,

    ⟨x+y,K(x+y)⟩ ≥ (τ/2)‖y‖² + [τ/(τ+2k)]⟨x,Bx⟩.

Indeed reserve half the Q energy and apply the triangle inequality to B^{1/2}x with ‖B^{1/2}y‖≤√k‖y‖, then weighted Cauchy. Hence

    min(τ/2,τα/(τ+2k)) ≤ γ₆ ≤ τ+α.

This controls cancellation by the eliminated component. It does not establish the lower bound on α. For a uniform γ₆ the converse holds with α≥γ₆−τ.

## 989. From the full spacetime estimate to the physical sweep

On a single slice reading the two temporal Q_i vanish. Within each spatial spacetime color, conditional independence of all its links implies that the conditional prediction only averages its time-zero members. The other same-color links do not enter their fields. Thus the sum of its eight full-spacetime errors equals the six pinned errors. First use continuous slice tests and take even time periods to infinity. Each conditional update is local in time and the resulting bounded continuous integrals converge by the vacuum limit. Extend by L² density. Therefore γ₆≥g. By §§979, 986,

    p₈ ≥ g/6,       1−‖S‖² ≥ g/[C+(1+C/6)g].

Here p₈ uses the eight block histories of the manuscript. They differ from the eight spacetime link colors in §987.

## 990. A conditional route through larger blocks

For a separate test use blocks centered on b times the integer lattice in all four directions with coordinate radius b−1 and compatible periodic lengths. Color by 16 parities. A block conflicts with at most 3⁴−1=80 neighbors since centers separated by 2b in one coordinate cannot touch a common plaquette. For block exterior projections let η be the largest row sum of pairwise Friedrichs cosines (remove intersections, and use zero for commuting pairs). If η<1 the same two-projection argument on the complement of the common fixed space yields a gap ≥1−η for the sum of block defects.

Sweep the blocks by color. For centered input f and output h let Δ_j be the change in step j. The defect at block i vanishes just after its update. Later commuting updates cannot increase that defect norm, and each conflicting update adds at most ‖Δ_j‖. Cauchy and the two degree counts give

    (1−η)‖h‖² ≤ 80² Σ_j ‖Δ_j‖² = 80²(‖f‖²−‖h‖²).

For an initial time-zero reading only the eight time-zero block colors have nonzero initial error. Group commuting updates and use the upper sweep-loss argument of §986, valid for any number of factors. Under a uniform periodic-time η<1 this gives p₈≥(1−η)/[4(80²+1−η)] in the vacuum limit. No such block-angle bound has been established here.

## 991. A common signal can survive the individual updates

Choose 3n link-disjoint spatial plaquettes on growing tori, n in each spatial plane. Mix equally over a hidden sign S with conditional density proportional to exp(τ S Σ_p Z_p) relative to Haar, where Z_p is normalized real trace and 0<τ≤1. The conditional traces are independent with means Sμ, μ>0 by Haar symmetry and strict tilt monotonicity. Given the sign, each color update factors into independent bounded tilts. Every exterior retains n perpendicular plaquettes. Their empirical sign estimates S with squared error at most 4 exp(−nμ²/2) by the bounded independent sum inequality.

The centered gauge-invariant f=E[S|X] has variance ≥1−4 exp(−nμ²/2). Each exterior error for f is at most the same sign-estimation error by conditional projection. Thus D≤96 exp(−nμ²/2)/(1−4 exp(−nμ²/2)) when the denominator is positive. The bound also holds if S is retained in the conditioning record. This example has a shared random coupling. It is not the fixed Wilson law, and the independent tilt statement is conditional on the sign.

## 992. Sum the signal across physical time

A stronger transfer comparison follows from the full spacetime estimate. Let f be a centered unit physical transfer eigenfunction in the vacuum law with eigenvalue s=exp(−E) in (0,1). Test L on F_N=Σ_{t=1}^N f(X_t). First take periodic time length to infinity for fixed N as in §989. Within each spacetime color the centered residuals at distinct times are conditionally orthogonal because they use disjoint members of its conditionally independent family. Thus the total energy is exactly N E₆(f), with E₆ the six-color pinned energy. The spatial parity labels may swap with time but their sum is unchanged. For each pinned color at time t both adjacent slices are visible. Regression on f(X_{t−1})+f(X_{t+1}) leaves error (1−s²)/(1+s²) by stationarity and the eigenrelation. Therefore

    g Var(F_N)/N ≤ E₆(f) ≤ 6(1−s²)/(1+s²).

Now let N grow. The left variance factor tends to (1+s)/(1−s) by summing s^|t−u|. Rearrangement gives g≤6(1−sech E). Taking the spectral infimum for the compact positive transfer gives

    Δ ≥ arcosh(6/(6−g)),      g=1−3√3 β>0.

If only zero eigenvalues remain off the vacuum use the infinite-gap convention. This comparison requires the full spacetime bound, not just a pinned slice bound. The gain comes from summing in physical time before comparing to the auxiliary dynamics.

At β=0.1 the bound is approximately 0.41424 in lattice units. This is a lower bound, not an estimate of the actual energy. At β=1 the row-sum argument fails. A next test is to quantify negative cross terms of the eight defects on actual low-energy readings without replacing every pair by its worst conditional angle. A positive full-spacetime bound would suffice but is stronger than needed for the slice. The continuum limit and a physical mass gap along its scaling trajectory remain open.

## Controls

Wilson-986-992.py checks conflict counts on periodic lattices of side 4, 6 and 8, 1,000 exact temporal variance sums and 500 numerical planar sweeps. These checks do not formally verify the analytic proof or establish priority over existing strong-coupling results.

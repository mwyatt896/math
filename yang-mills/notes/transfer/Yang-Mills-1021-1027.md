# Yang–Mills 1021–1027 | Concentration near negative holonomy

19 December 2026. Companion to the reconstructed §§1014–1020 and §§993–1013. Four-dimensional SU(2) Wilson weight exp(β Re Tr U_p/2), even spatial tori of periods ≥4, open temporal gauge and fixed-volume stationary transfer limit. This is a working strong-coupling derivation. It uses the earlier weighted integration and transfer argument, with a sufficient endpoint b=0.418. No continuum or priority claim is made.

## 1021. Gradient-weighted anti-concentration

For smooth f let G=Σ_i E|∇_i f|²>0, H the ordered spatial mixed derivative energy over distinct links sharing a plaquette, w_p the normalized trace, and D=Σ_{p,i∈p} E[(1+w_p)|∇_i f|²] over spatial faces. Each spatial link occurs four times. Then

    D ≥ 4G [1−B/√(9+B²)],   B=5β+√(H/(3G)).

Indeed for each i in a face average over the three siblings k≠i. The spherical Laplacian in k gives Δ_k w_p=−3w_p, |∇_k w_p|²=1−w_p². Integrate against the Wilson law and |∇_i f|². In the upper bound on −3 E w_p |∇_i f|² the score of that face contributes −β E(1−w_p²)|∇_i f|². Discard it. The five other terms have total score norm ≤5β. Cauchy bounds the score sum by 5β√[D(8G−D)]. For the derivative of |∇_i f|² use Σ E(1−w_p²)|∇_i f|²≤D(8G−D)/(4G) by weighted Jensen, and a factor H/3 by the sibling average. This yields

    3(4G−D) ≤ B√[D(8G−D)].

Solving on D≤4G proves the claim, and larger D is automatic. In particular if D/(4G)≤ε<1, then H/G≥3[3(1−ε)/√(ε(2−ε))−5β]₊². By §1014 the spatial cross term is at most β(12G−D/2). This is a separate estimate. Its H budget is already used in the numerical route and the two gains are not added.

## 1022. Improve the product comparison by duality

Use the §1019 product ν of the external tilts and let μ be the interacting pair law, c=U·V and p=dμ/dν. For retained unit y put D₁ equal to Ty double-centered under ν, L=E_ν|D₁|²≥L₀. Then D₁/p annihilates every additive reading in the μ inner product. Its pairing with Ry is at least (L−ε√L)/(z²−1) by the affine approximation of §1019. Its squared norm in μ is

    E_ν exp(βc) E_ν[|D₁|² exp(−βc)].

For a separate tilted vector U with mean a define N=E|U−a|² UUᵀ. We have tr N≤1 and N≤I/4 here. Write t≤5b for the tilt length, z₀ for its axial coordinate and m=E z₀. The transverse entry is (1+m²−2m m₆(t)) c₄(t)≤1/4, as m₆(t)≥t/(6+t²/8)≥t/8≥m/2. This formula follows by reweighting by a squared transverse coordinate, which shifts dimension by two. The axial entry is (1+m²)E z₀²−2m E z₀³. For t>0 the ratio E z₀³/m is at least 1/2 by reweighting the Haar z₀² law with the increasing function sinh(t|z₀|)/|z₀|. Use E z₀²=1−3m/t, m≥t/(4+t²/6), and (4+t²/6)²≤24 to bound the entry by 1/4. At zero use isotropy.

By bilinearity |D₁|²≤|U−EU|²|V−EV|², hence E_ν|D₁|² c²≤tr(N_U N_V)≤1/4. The endpoint chord of exp(−βc) and Cauchy bound the second factor above by L[cosh b+q sinh b] with q=min(1,1/(2√L₀)). Keep the first factor estimate from §1019. Thus replace the factor exp(b) in the denominator of its gain by cosh b+q sinh b. No additional mixed derivatives are charged.

## 1023. Keep the opposite-link alignment in both numerator and denominator

Retain the shifted six-dimensional law and constants p,D of §1017. In this paragraph write P=p for the bound on the mean length, q=c₄(|w|)w for the conditional mean with w=k+β times the projected hidden vector, and a=E'q. For traceless orthogonal M the exact conditional contraction is c₄ c₆ wᵀMw by 1−4c₄=|w|²c₄c₆. The ratio c₆/c₄ lies between 2/3 and (4+|w|²/6)/6 by the continued fraction and decreasing dimension ratios (c₆≥c₈ follows from the axial tilt ordering). The relative excess over 2/3 is at most |w|²/(24+|w|²). Also E'|q−a|²≤β²/16 by the Lipschitz tilt mean. Therefore

    |E' VᵀMV−(2/3)aᵀMa| ≤ R=b²/24+[36b²/(24+36b²)]².

The numerator after the first tilt integration is bounded by P|h+(2β/3)a|+βR. Use the denominator from §1017 for the first term and four for the remainder. With y=|h|/β and v=h·a/β the squared norm factor is at most y²+4P²/9+4v/3. Its square root divided by 4+β²(y²+1+2v)/D increases with v: the derivative has sign 4D+β²(y²+1+2v)−3β²(y²+4P²/9+4v/3)>0 for y≤5, P≤1/2, b≤0.418. Maximize at v=yP then y=5 by differentiation as in §1017. Thus one may take the lesser of the previous m_O and

    bP(5+2P/3)/[4+b²(26+10P)/D]+bR/4.

The §1017 monotonicity inequalities remain valid at b=0.418 (P<1/2 and 4D≥24). At y=5 the expression increases with β when the other constants are frozen.

## 1024. Average the resolvent remainder

Condition first on the second unused link V. The actual first field length t=|h+βV| obeys Et²≤b²(26+10A) from §1000. The Haar remainder used in §1016 is independent of V. As x↦exp(−√x−x/8) is convex and decreasing, Jensen permits replacing 6b in the minorization exp(−6b−(6b)²/8) by b√(26+10A). This does not alter the penalty for nonadditive readings.

## 1025. Exact worst temporal orientation

For unit e perpendicular to U the infimum of E_H[(e·V)²/(1+|U·V|)] over fields |H|≤6b is attained at H=6b U. Choose axes beginning with U,e. Average the exponential over independent coordinate signs. At each even degree 2j the squared coordinates have a mixture of Dirichlet laws with parameters 1/2+k_i, Σ k_i=j, by the normalized Gaussian representation of spherical Haar. The total weight at that degree depends only on |H| by rotation invariance. Couple with independent base gamma variables of shape 1/2 and j independent exponential increments. Moving all increments to the first coordinate keeps the denominator sum unchanged, increases the first squared coordinate and cannot increase the second. This minimizes the integrand. At axial tilt the conditional angular average is (1−|U·V|)/3, decreasing in the tilt magnitude by the monotone cosh likelihood ratio.

Hence §1018 may use λ=(1−E_{6bU}|U·V|)/3. The script bounds the mean by the ratio of odd absolute to even moments in the cosh expansion. For Haar coordinate Z the initial moments are 1 and 4/(3π), and E|Z|^{k+2}/E|Z|^k=(k+1)/(k+4). Positive tails use geometric upper bounds.

## 1026. A simultaneous obstruction

On a three-dimensional even torus choose central links U₁=1, U₂=U₃=(−1)^x₁. Take left gradients (−a,b',b') times (−1)^(x₁+x₂+x₃) times a fixed unit imaginary quaternion. The 12 and 13 faces have trace −1, the 23 faces +1. Summing signed mixed insertions gives 4a²+16ab'+8b'² per site against a²+2b'². At a=√2 b' the ratio is 4+4√2. These first derivatives are realizable at a point for smooth unrestricted readings. This example does not construct a physical slow eigenfunction. It explains why the derivative dependence in §1021 matters.

## 1027. Combined calculation

Use the §1020 comparison with §§1022–1025 substituted. Its weighted spatial term uses the spatial mixed squares and the temporal term uses the two ordered temporal mixed squares per edge. The zero-weight cost at b=0.418 is below 2.995683. Because the bounds use the endpoint for all field lengths and penalties, they cover the smaller positive interval. In §1022 the moment upper bound and density upper factors can all be frozen at b. The axial and transverse inequalities there hold since (4+25b²/6)²<24. As in §1005 take the open-strip vacuum limit before the separation limit. This gives the following volume-independent lower bounds on the lattice transfer gap.

| β | Δ at least |
|---|---:|
| 0.350 | 1.521 |
| 0.392 | 0.963 |
| 0.400 | 0.807 |
| 0.404 | 0.716 |
| 0.410 | 0.548 |
| 0.415 | 0.347 |
| 0.416 | 0.290 |
| 0.417 | 0.219 |
| 0.418 | 0.107 |

Wilson-1021-1027.py checks nine sufficient estimates with rational arithmetic and eighteen spatial examples. The same cost calculation returned about 3.00921 at 0.419. That is a limitation of the certificate and says nothing about an actual transition. These derivations have not been formally verified. Neither unit coupling nor the continuum problem is resolved.

Next question: isolate the unused part of the spatial derivative energy after §1015, or derive a joint inequality for its two uses, before combining §1021 with the resolvent comparison. Summing the two separate savings without doing so would double-count.

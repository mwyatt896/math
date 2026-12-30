# Yang–Mills 1000–1006 | Joint plaquette errors and weighted time decay

19 December 2026. Working derivation following §§993–999. Four-dimensional SU(2) Wilson lattice with plaquette weight exp(β Re Tr U_p/2), even spatial periods at least four. Take open strips in time and the vacuum limit at fixed spatial volume. Lattice units throughout. The sufficient range derived here is 0<β≤0.392. This is a strong-coupling calculation. Neither priority nor a continuum claim is intended.

In the temporal gauge of §998, spatial plaquettes retain their Wilson terms and time neighbors have log interaction β U·V. Use the product unit-sphere metric. Let W be log density, L_i the positive weighted Laplacian in spatial link i and L their sum. Use the six spacetime colors defined by direction and parity of transverse spatial coordinates plus time. With smooth f let G=Σ E|∇_i f|² and H be the sum of squared mixed derivative norms over ordered pairs of different colors. Link indices include time. We use the single-tilt gap 3 (§910), covariance bound I/4 (§917), and the two-link Poincaré bound 1/[3(1−r)] of §993 with r=0.289β, rounded upward from β/√12.

## 1000. Bound the mean of the two unused links more closely

For an ordered spatial plaquette pair i,j fix everything except the other two links U,V. Their conditional log density is h·U+k·V+β U·O V plus a constant, O orthogonal, |h|,|k|≤5β. Write F(t)=t(48+t²)/(192+12t²), the upper mean bound in §993. It is increasing and concave up to √48 by differentiation. Set

    A₀=F(6β),    A_{n+1}=F(β√(26+10 A_n)),    A=A₄.

These bound both conditional marginal mean lengths. Indeed, average the conditional mean given the opposite link and apply Jensen first to F then to the square root of the squared field. The result uses E|h+β O V|²≤β²(26+10 A_n) and its reverse.

Put h₀=4.8, B=F(β√(h₀²+1+2h₀ A)), c=F((h₀−1)β)/(h₀−1). For every matrix M of norm at most one,

    |E U·M V| ≤ m=max{ B²+(β/4)(1−B²), A²+c(1−A²) }.

If both external fields are ≤h₀β, both means are ≤B and the conditional mean map is β/4-Lipschitz. Otherwise orient h as the larger field. All chords h+β O v with |v|≤1 stay at length ≥(h₀−1)β. By §917 the derivative norm of the tilt mean is at most F(t)/t, decreasing, so the conditional mean map is c-Lipschitz. In either case let D denote the common mean bound and l the Lipschitz bound. With b=|EV|, independent-copy symmetrization bounds the centered term by l(1−b²). Add Db and maximize at b=D since 2l≤1.

## 1001. Treat the two gradients together

Stack X_ij=∇_i f over all ordered pairs of distinct links in a spatial plaquette, including all time slices. Work in the direct sum of L² tangent fields. Then ‖X‖²=12G. Let P be the componentwise conditional projection averaging over the unused links. The mixed Hessian of the normalized spatial trace defines T, interchanging the ij and ji components and applying the corresponding tangent map. Mixed derivative symmetry makes T self-adjoint. Quaternion norm multiplication shows ‖T‖≤1. The sum of spatial cross terms in §994 is β⟨X,TX⟩. For retained tangent arguments the bilinear coefficient in U,V has norm bounded by the product of the argument lengths. Hence §1000 gives PTP≤mP.

For each ordered i,k sharing a spatial plaquette there are two choices of j leaving k unused. Applying §993 to each conditional projection therefore gives

    ‖(I−P)X‖² ≤ 2H/[3(1−r)].

This counts repeated derivatives but never assumes independent errors. Set s=3(1−r)/(2β). It suffices to bound T−s(I−P) from above by dI, since then β⟨X,TX⟩≤H+12βdG.

## 1002. Eliminate the residual space

For z=s+d>1 the desired operator inequality is equivalent to

    sP(zI−T)⁻¹P ≤ P.

Indeed sP≤zI−T is equivalent after conjugation to the squared norm bound on √s P(zI−T)^(−1/2). As a first pass, the chord of 1/(z−x) on [−1,1] gives P(zI−T)⁻¹P≤(z+m)P/(z²−1). This yields d=(√(s²+4+4sm)−s)/2. The reflection matrix with diagonal entries m,−m and off-diagonal √(1−m²), projected onto the first coordinate, attains the bound for this abstract information. A further improvement must use extra structure.

## 1003. The tangent projection supplies a second moment

Before projection to the tangent at link i, the mixed derivative applied to a retained vector y at j is a scaled orthogonal image of U when V and the exterior are fixed. Indeed quaternion multiplication, inversion on the sphere (linear conjugation), and the real trace pairing give this property in each individual argument. The normal component along the unit link i has mean square at least v|y|², where

    v=1/(4+6β²),    a=1−v.

For a tilt of length t≤6β the smallest uncentered second moment is the transverse moment m₄(t)/t. The axial second moment increases from 1/4 by the cosh reweighting of the absolute axial coordinate. The continued fraction of §973 gives m₄(t)/t≥1/(4+t²/6). This proves the claim even at zero field by continuity. Subtracting the normal component and summing gives PT²P≤aP. In particular the reflection saturating §1002 cannot saturate this stronger comparison.

## 1004. Audit of cancellations and overlap

Sequentially replacing both gradients by conditional means gives the older, looser control. With S=12G and V=‖(I−P)X‖² the retained term is ≤m(S−V) and the errors are ≤√V(√S+√(S−V)) by two applications of Cauchy. This verifies the direction of the penalty in §1001. In particular the full mixed-derivative energy H can be spent once. We never charge it separately to the first and second moments. The unused-link conditional projections for different plaquettes need not commute on the original reading space. They act on separate components of the direct sum. The repeated use of a derivative is paid for by the factor two in §1001.

## 1005. Weighted physical-time estimate

Let w_i=exp(2α t_i) at time t_i and G_w=Σ_i w_i E|∇_i f|². For a smooth centered slice reading v₀ at time zero solve Lf=v₀ on the finite open strip. Compact ellipticity and positive density suffice, with no uniform inverse hypothesis. Expand Σ_i w_i E⟨∇_i f,∇_i Lf⟩ by integration by parts as in §994. Within a color the contribution is at least 3 times its weighted gradient energy: each diagonal term is w_i‖L_i f‖² and the same-color cross terms are nonnegative mixed squares. For the different-color terms the spatial bound of §1001 applies with X_ij multiplied by √w_i, because spatial pairs and both unused links have equal time. Its derivative cost is bounded by the corresponding weighted mixed squares. Each temporal pair costs at most

    β(w_i+w_j)|∇_i f| |∇_j f| ≤ β cosh(α)(w_i|∇_i f|²+w_j|∇_j f|²).

There are at most two temporal neighbors. Therefore

    (3−12βd−2β cosh α)G_w ≤ √G_w ‖∇v₀‖₂.

For a reading h at positive time n, covariance is the Dirichlet pairing of f with h, bounded by exp(−αn)√G_w ‖∇h‖₂. For positive left coefficient this is uniform in strip length. At each fixed spatial volume first take the vacuum limit for fixed n, then let n grow. A nonzero transfer eigenvalue has smooth physical eigenfunctions by the smooth compact kernel and positive ground state. For a centered normalized eigenfunction the covariance with its translate is exp(−nE). Consequently E≥α. Take the supremum over admissible α and the spectral infimum to get

    Δ ≥ arcosh(1+(3−C)/(2β)),    C=2β+12βd<3.

The constants multiplying the exponential may depend on the eigenfunction and spatial volume. The decay exponent does not. Open temporal gauge preserves physical slice readings as in §998. No temporal periodic holonomy has been set to identity.

## 1006. Reapply the resolvent argument using both moments

Let u=(m−a)/(1−m). In the range used here −1<u<0, m²<a<1. For z>1 and −1≤x≤1,

    1/(z−x) ≤ 1/(z−u)+(x−u)/(z−u)²+(x−u)²/[(z−u)²(z−1)].

The difference is (x−u)²(1−x)/[(z−u)²(z−1)(z−x)]. Both nonconstant coefficients in the expanded polynomial are positive. Compress by P, apply §§1001 and 1003, and substitute a=m(1+u)−u. This bounds the compressed resolvent by

    [(z−1−u+m)/((z−1)(z−u))] P.

With z=s+d the test becomes d²+(s−1−u)d+u−sm≥0. Choose

    d=[1+u−s+√((s−1−u)²+4(sm−u))]/2.

The companion script rounds roots upward in rational arithmetic and checks the resolvent inequality directly. At β=0.392 it gives m<0.282610, a<0.796830, d<0.468316 and C<2.986955. This endpoint proves the whole interval: freeze the endpoint upper moment bounds m,a and lower penalty s there. They remain valid for smaller positive β by the increasing tilt bounds, the two cases of §1000 and the decreasing penalty. The same d then works and the cost decreases linearly. Recomputing at each smaller endpoint gives better values.

| β | Conservative lower bound on Δ in lattice units |
|---|---:|
| 0.300 | 1.724 |
| 0.350 | 1.184 |
| 0.354 | 1.129 |
| 0.380 | 0.658 |
| 0.390 | 0.316 |
| 0.392 | 0.182 |

By §995 the unweighted calculation also gives a simultaneous update gap ≥1−C/3 and the pinned predictions and Appendix I bounds under the earlier compatibility hypotheses.

The number 0.392 is a sufficient endpoint, not a phase transition. The quadratic comparison is tight for a scalar spectral law on {u,1} with the specified moments. A next test is to bound the positive remainder in the resolvent identity using the actual tangent map, or exploit that all components X_ij with the same i come from the same gradient. Neither unit coupling nor the continuum limit is covered.

Wilson-1000-1006.py checks 392 rational cost bounds, 1,001 resolvent identities and six conservative roundings via the cosh series. This verifies arithmetic, not the full analytical argument.

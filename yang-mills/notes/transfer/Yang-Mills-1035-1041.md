# Yang–Mills 1035–1041 | Conditional field strength and paired time gradients

19 December 2026. Working strong-coupling calculation using §§993–1034. SU(2) Wilson plaquette weight exp(β Re Tr U_p/2), even spatial periods ≥4, open temporal gauge, fixed-volume vacuum limit as in §998. The range derived below is 0<β≤0.428. The numbers are lower bounds in lattice units under the preceding analytical assumptions. No continuum or priority claim.

## 1035. The shared-gradient correction

Use the directed-pair stack and projections of §§1015–1016. P averages the two unused links, B removes the closed span of their additive readings, T is the mixed tangent operator, and J averages the twelve copies at each link. For common z>1 put R_t=(zI−T+tB)⁻¹. The §1031 compression correction on retained y is at least (z−1)‖(I−J)R_t y‖². For two copies a,b write Z=R_t y and let D_a average out the retained part, i.e. D_a=I−P_a. Then

    ‖Z_a−Z_b‖ ≥ [‖D_a Z_a‖−‖D_a Z_b‖]₊.

This follows by contraction and the triangle inequality. A second copy can depend on the first pair through its data or external fields. Its second term cannot be discarded just because two erased groups are disjoint. We do not count any shared-copy gain below. Instead we separate fibers by their external fields in §1041.

## 1036. Stronger conditional gap and diagonal budget

In §1030 take d=0.024 and h=1/5 or 2/5. For t≤2.6 and |z|≤1 the lower bound for the coefficient of t² is

    5d z² + (1−z²)[0.16−d−0.6d·2.6|z|−d²·2.6²z²] ≥ 0.11.

The companion script certifies this by bounding each nonnegative factor on 1,000 closed intervals. Applying §910's positive-function transformation as in §1030 gives single-link gap ≥3+0.11t².

Let G be the exponentially weighted gradient energy, H_* the ordered spatial and temporal neighbor mixed derivative energy weighted by the first link, and Q the weighted mean of |S_i|² under squared gradients as in §1033. Each spatial link has n_i=1 or 2 temporal neighbors on the free strip. Write n for the gradient-weighted average. In §1033 also differentiate |S_i|²/2 in each temporal neighbor. Use coefficient 1 for these and 1/3 for the twelve spatial siblings. The summed Laplacian is 3(4+n_i)−3|S_i|², since each staple now occurs once. The score has norm ≤6β. Using (4+n_i)²≤16+10n_i and the squared coefficient sum 4/3+n_i, Cauchy gives

    3(4+n) ≤ 3Q+[6β√(16+10n)+2√((4/3+n)H_*/G)]√Q.

For β≤0.429 and H_*≤4G this forces Q>0.47. The script verifies the contradiction at Q=0.47 on 1,000 intervals covering [1,2]. Hence the diagonal gain is ≥0.0517β²G. When H_*>4G use the raw estimate of §1034 with all neighbor squares and x=β cosh α≤0.87. Its margin is at least 7−12·0.429−2·0.87>0. This is a case split, so no mixed square is charged twice.

## 1037. Stronger subtraction in the spatial resolvent

On a fiber put R=(zI−T)⁻¹, M=1/(z−1), l=1/(z+1), and D=BRy for retained unit y. Since By=0, Cauchy for MI−R gives

    ⟨D,(MI−R)D⟩ ≥ ‖D‖⁴/(M−l).

Indeed the cross pairing with y is −‖D‖² and ⟨y,(MI−R)y⟩≤M−l. The exact subtraction in §1016 is t⟨D,(I+tBRB)⁻¹D⟩ on the range of B. Testing the inverse against D and applying the preceding inequality gives the lower bound

    tL/[1+tM−tL/(M−l)]

for any 0≤L≤‖D‖², by monotonicity. Use zero if D=0. The denominator stays positive by the spectral bounds.

## 1038. Center the affine approximation error

Keep the product ν of the two external tilts in §1019. For E=(I−T²)/(zI−T), one has 0≤E≤2εI, ε=z−√(z²−1). The identity (z²−1)R=zI+T−E allows any scalar multiple of y to be removed in the product double-centered pairing. We bound the mean of E on retained unit y.

For each tangent component I−T² is a rank-one normal loss with nonzero eigenvalue 1−w², where w is the normalized face trace. This follows by writing the ambient orthogonal map between the two normal/tangent bases in blocks. Thus T²(I−T²)=w²(I−T²). The loss for a unit input has form (UᵀOV)² for orthogonal O. Both uncentered moment matrices have trace one and eigenvalues ≥v₀=1/(4+25b²/6). By the matrix Cauchy inequality their rotated product trace is ≤N=(1−3v₀)²+3v₀².

At fixed V the trace w and the signed normal component are orthogonal coordinates of U by quaternion norm multiplication. Given the normal coordinate the remaining sphere has ambient dimension three, radius ≤1 and rescaled tilt length ≤5b. Its greatest uncentered moment is axial and at most p₀=1−2/(3+5b²), by the continued fraction in §973. Consequently E_ν⟨y,T²(I−T²)y⟩≤p₀N. Spectral Cauchy bounds the absolute first weighted moment by N√p₀. Using the endpoint chord of the inverse gives E_ν⟨y,Ey⟩≤N(z+√p₀)/(z²−1).

Set h=min(ε,N(z+√p₀)/(z²−1)). Since E²≤2εE, the product mean square of (E−hI)y is ≤h(2ε−h), including when h=ε. Replace ε in the §1019 dual numerator by √[h(2ε−h)]. Keep the §1029 denominator and the §1024 remainder. The resulting lower bound on ‖BRy‖² is L in §1037.

## 1039. Stress test

At a fixed link take twelve identical copies of a unit reading depending only on that link, zero elsewhere, then normalize the stack to obtain y. It satisfies Py=y, By=0 and Jy=y. By the resolvent identity,

    ‖(I−J)R_t y‖ ≤ 1/[z(z−1)].

Thus the guaranteed disagreement correction from §1031 can be as small as order z⁻³ as β tends to zero and z grows. This test concerns the ambient stack. It does not exclude a positive correction on near-extremizers at a fixed coupling. The factor 1/12 in §1031 counts unordered pairs of copies.

## 1040. Joint temporal contraction

Condition on all links except a temporal pair U,V. On pairs of tangent fields use the self-adjoint contraction S(X,Y)=(Π_U Y,Π_V X), with Π denoting orthogonal tangent projection. Let P average X given U and Y given V. The ordered temporal derivative squares pay at least 3‖(I−P)(X,Y)‖² by the single-link gap, for the time-weighted gradients of §1012. Set r=0.289b and v=1/(4+6b²).

For a unit vector in the range of P the estimates are ⟨S⟩≤1−(1−r)v and ⟨S²⟩≤1−v. Indeed |EX|² is at most (1−v)E|X|² by projecting each constant test vector onto the tangent at U and using the unconditional normal second moment lower bound. The analogous estimate holds for Y. Bound their centered pairing by conditional maximal correlation r (§993), then use twice-product ≤ sum of squares separately on means and centered parts. For S² the lost normal components use the conditional moment lower bound v with the other link fixed.

Let κ=3/x, x=b cosh α, and Z=κ+1−c>1. For D=1−⟨S⟩, spectral Cauchy yields

    ⟨(I−S)/(ZI−S)⟩ ≥ D²/[(Z+1)D−v] ≥ (1−r)v/[Z−r/(1−r)]

when (Z+1)(1−r)≥2. The second step uses monotonicity on D≥(1−r)v. Hence κ P(ZI−S)⁻¹P≤P whenever c[κ+1−r/(1−r)−c]≤κ(1−r)v. By conjugation I−S+κ(I−P)≥cI. Use the smaller root rounded down, or the previous §1032 bound if larger, never both savings together. The total temporal cost is 2x(1−c).

## 1041. Reapply the bound on each external-field interval

For the unused pair of §§1007–1008 orient the smaller external field as h and set y=|h|/β. Swapping the two quaternion variables transposes the mixed matrix, preserving both types. Partition [0,5] at 4, 4.5, 4.75 and 4.9. In a cell [l,u], each conditional field length is at least β(l−1)₊. Hence in §1015 multiply both penalties s,t evaluated at b by

    1+0.11 b²(l−1)₊²/3.

This is uniform for β≤b because (3+0.11β²(l−1)₊²)/β decreases in this interval, and the angle bound r can be frozen at 0.289b. The cell is determined by the exterior. The two increased derivative penalties use derivatives in the unused links of the stacked gradients. They are distinct from the diagonal diffusion terms in §1036.

Keep p,D,R of §§1017,1023 frozen at b. Replacing 5 by u in the conditional first moment maxima gives

    m_A=b(up+1)/[4+b²(u²+1+2up)/D],
    m_O=bp(u+2p/3)/[4+b²(u²+1+2up)/D]+bR/4.

Here up means u times p. The monotonicity checks in §§1017,1023 still hold through b=0.429 since b/2≤p≤1/2 and 4D≥24. All other moments are bounded as before. Solve the sufficient resolvent inequality of §1020 separately on each cell with §§1037–1038. Take the largest feasible cost among cells for each type, i.e. the maximum of the five individually certified upper bounds, denoted d_A,d_O. Neither cell frequencies nor independence are assumed.

For H_*≤4G the sufficient net cost is

    C=b(8d_A+4d_O)+2x(1−c)−0.0517b².

The script checks that the spatial term exceeds twice the diagonal gain, ensuring monotonicity after freezing constants for smaller β. The condition H_*>4G was handled in §1036. Hence C<3 yields strict weighted coercivity in both cases. Apply §1005, first passing to the stationary process at fixed separation and finite spatial volume, then increasing separation on each physical transfer eigenfunction. The following exponents are uniform in spatial volume.

| β | Lower bound on lattice Δ |
|---|---:|
| 0.350 | 1.560 |
| 0.392 | 1.116 |
| 0.400 | 0.989 |
| 0.410 | 0.800 |
| 0.418 | 0.604 |
| 0.420 | 0.543 |
| 0.425 | 0.345 |
| 0.426 | 0.290 |
| 0.427 | 0.220 |
| 0.428 | 0.113 |

Wilson-1035-1041.py uses rational interval checks for §1036 and ten decay-rate certificates. The computed zero-weight upper cost at 0.428 is below 2.995255. At 0.429 this particular upper estimate is about 3.00841. That does not prove a transition. The checks do not formally verify the analysis or establish novelty.

The shared-copy saving is excluded from the table. A next question is whether a reading nearly saturating the worst field cells can have all its repeated gradients agree after transformation. This would require joint spatial information beyond the separate conditional bounds here. Neither β=1 nor the continuum problem is covered.

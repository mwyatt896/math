# Yang–Mills 1028–1034 | A derivative budget with two cases

19 December 2026. Working derivation continuing §§993–1027. Use the SU(2) Wilson weight exp(β Re Tr U_p/2), spatial even periods ≥4, open temporal gauge and the fixed-volume transfer limit of §998. All numbers are in lattice units. This note changes the earlier estimates in three places. It relies on the retained assumptions and definitions of §§1005, 1014–1020 and 1021–1027.

## 1028. What the scalar relaxation cannot prove

Let G be the sum of spatial-link gradient squares in expectation, H the sum of ordered spatial mixed squares over links sharing a face, and D the gradient-weighted sum of 1+w_p in §1021. These can all be weighted by exp(2α time) since all spatial siblings have the same weight. Assume G>0. Let e be the spatial mixed interaction divided by G and h=H/G. The resolvent argument bounds e≤C_sp+q with 0≤q≤h, where q is its charged penalty. The face calculation gives e≤β(12−D/(2G)) and §1021 gives a lower bound on D. At β=0.418, h=q=0, D=4G and e=C_sp satisfy these scalar inequalities since C_sp<10β. Thus using just these inequalities cannot lower the supremum of e−h. This is a statement about the relaxation. It is not a claim that an actual reading realizes these values.

## 1029. Use the first moment in the two-link test

Keep the notation D₁,L,L₀,ν from §1022 and write C=U·V after rotating the pair. For unit retained data, double-centering the bilinear map amounts to replacing U,V by U−a,V−d, where a,d are the respective product means. Its squared norm before tangent projection is |U−a|² |V−d|². The normal loss N is a convex combination of terms [(U−a)ᵀO(V−d)]² with orthogonal O. Indeed taking the normal component of the quaternion output paired with a fixed tangent input gives a bilinear scalar from fixed unit multipliers and conjugations. For a stacked pair sum the two contributions with weights given by squared input lengths.

By independence the absolute first C-moment of the unprojected square is at most 4(1−2j)³/27, with j the axial variance lower bound of §1019. In fact E[|U−a|²U]=(1−|a|²−2 Var_ax)a. Its scalar prefactor is nonnegative here, since |a|≤F(5b)<1/2 and Var_ax≤1/4. Maximize x(1−2j−x²) and square.

For the normal term use the third-order tensor K=E[(U−a)⊗(U−a)⊗U]. Orthogonal invariance of the Frobenius norm and Cauchy give |E NC|≤‖K_U‖_F ‖K_V‖_F. With axial index 1 and transverse indices i, the only possible nonzero entries are

    |K_111| ≤ Var_ax ≤ 1/4,
    K_ii1 = c₄(t) m₆(t) ≤ t/24,
    K_1ii = K_i1i = c₄(t)(m₆(t)−m₄(t)).

These follow from reflection and reweighting by the squared transverse coordinate, as in §1022. The last magnitude is at most t[1/4−1/(6+t²/8)]/4 by tilt ordering and the continued fraction. With T=5b put

    J=1/16+3(T/24)²+6{T[1/4−1/(6+T²/8)]/4}²,
    q₁=[J+4(1−2j)³/27]/L₀,     q=min(1,1/(2√L₀)).

Thus −E[|D₁|²C]≤q₁ L. Section 1022 already bounds the normalized second moment by q². For |C|≤1 the exponential series gives exp(−βC)≤1−βC+(exp b−1−b)C². Use the smaller of the §1022 multiplier and 1+b q₁+(exp b−1−b)q². This changes only the denominator of the dual test.

## 1030. Keep the diagonal tilt gain

In the notation of §910, set a=1−z², h=c/5 for c=1,2, and d=41/2000. For the positive test function B=exp(−htz+dt²z²/2) the scalar operator Q_c from that section gives

    Q_c B/B = 3+t²{5dz²+a[h(1−h)−d−d(1−2h)tz−d²t²z²]}.

For t≤2.6 the square bracket is at least 5d for both c by substitution of the worst bounds. The same positive-function integration as in §910 (radial derivative for c=2, first angular sector for c=1, higher sectors by the angular potential) gives a single-link Poincaré gap at least 3+0.1025 t². On the open strip write S_i for the sum of all staples at spatial link i, including its temporal neighbors. The tilt field is β S_i. Thus the diagonal terms of the weighted integration by parts in §1005 are at least

    (3+0.1025 β² Q)G,      Q=Σ_i w_i E[|S_i|² |∇_i f|²]/G,

where the time weight w_i is included in G. Off-diagonal energies are still available in full. This improvement uses the diagonal diffusion, not an extra claim on the spatial mixed squares.

## 1031. Exact correction from sharing gradients

For a common scalar shift z let J₀ project onto stacks in which the twelve copies of each gradient agree, Q₀=I−J₀, and R_t=(zI−T+tB)⁻¹ in the §1016 notation. The inverse of the quadratic form restricted to shared stacks, extended by zero, equals

    R_t − R_t Q₀ (Q₀ R_t Q₀ | ran Q₀)⁻¹ Q₀ R_t.

This follows by block inversion. Since R_t≤I/(z−1), compression by P improves the upper bound by at least (z−1)P R_t Q₀ R_t P. Its quadratic form is (z−1)/12 times the sum of squared pairwise differences of copies of R_t P y at each link. The identity extends to different shifts by using the smallest shift in this last bound. It provides no fixed numerical gain unless one proves a positive disagreement estimate on the relevant inputs. No such gain is used below.

## 1032. Temporal inverse before averaging

Use x=b cosh α, κ=3/x and a=κ−c≥2. With Z=|U·V| the temporal normal loss M on U-perpendicular vectors is rank one with nonzero eigenvalue 1−Z away from collinearity. For a unit e perpendicular to U,

    eᵀ(aI+M)⁻¹ e = [1−(e·V)²/((1+Z)(a+1−Z))]/a.

The denominator increases in Z since a−2Z≥0. The sign-averaged Dirichlet argument of §1025 therefore applies: the smallest subtracted average occurs at axial field of length 6b. In that law the conditional average of (e·V)² at Z is (1−Z²)/3. The Schur condition is satisfied if

    c ≤ κ E[(1−Z)/(κ−c+1−Z)]/3.

For a rational lower estimate let L≤E(1−Z) and r≤E[Z(1−Z)]/E(1−Z). Jensen with weights 1−Z allows c≤κ L/[3(κ−c+1−r)]. Starting at zero iterate the right side five times rounding down, retaining a subsolution by monotonicity. The script computes L from the cosh series of §1025, and uses a lower first moment zlo and upper second moment 1−3/(4+6b²) to set r=(zlo−z2hi)/(1−zlo). The emitted candidates obey κ−c≥2. For any smaller x the same c still works by the operator form M+κ(I−P₀)≥cI. The temporal cost is 2x(1−c).

## 1033. Link the field to the derivative budget

Write S_i=P₁+…+P₄+T_i with four spatial staples and |T_i|≤2. For a sibling k in the face for P_l, the other staples are fixed when varying k, and P_l is an orthogonal quaternion image of that link. Consequently

    Δ_k |S_i|²/2 = 3−3S_i·P_l,     |∇_k |S_i|²/2|≤|S_i|.

Average over the three siblings of each face, then sum over the four faces. Integrate by parts against |∇_i f|² times the Wilson weight and the time weight. The log-density derivative has norm ≤6β. The term 3 S_i·(S_i−T_i) is bounded after normalization by 3Q+6√Q. The score term costs ≤24β√Q. For the differentiated gradient square, Cauchy gives (2/3)√(12 Q H/G) after normalization since each i has twelve siblings. Therefore

    12 ≤ 3Q + [6+24β+4√(H/(3G))]√Q.

A preliminary estimate had 2 in place of 4. All checks use 4. The earlier §1021 anti-concentration bound concerns a different statistic and is not used here.

If H≤4G and β≤0.420, then Q>1/4 by substitution. In this case the resolvent estimate can use the whole spatial budget and the diagonal gains at least 0.1025β²G/4. The upper bound on H is a case hypothesis, not a second use of H. If H>4G use the raw spatial and temporal bounds 12βG and 2xG instead. For x≤0.9 the weighted coercivity is then at least (7−12·0.420−1.8)G=0.16G. This split also works for the unweighted calculation.

## 1034. Combine

Use b as a fixed endpoint in the previous comparisons. Let S=b(8d_A+4d_O) be the spatial cost from §§1016–1027 with the §1029 denominator. For the low-H case the net sufficient cost is

    C=S+2x(1−c)−0.1025 b²/4.

A value below three gives strict weighted coercivity, using the smaller margin of the two cases. For β≤b freeze the endpoint parameters. The spatial charge scales as (β/b)S and the diagonal gain as β². Their difference increases on [0,b] since S>2·0.1025 b²/4 at each checked endpoint. The temporal charge can only decrease at fixed α. Thus the endpoint covers the continuous interval. By §1005 solve the finite-strip equation, pair with translated smooth observables, take the stationary limit at fixed separation, then the separation limit on physical eigenfunctions. This bounds the lattice gap below by α uniformly over compatible volumes. The cost at b=0.420 and α=0 is below 2.995208.

| β | Conservative Δ lower bound |
|---|---:|
| 0.350 | 1.551 |
| 0.392 | 1.004 |
| 0.400 | 0.855 |
| 0.410 | 0.613 |
| 0.415 | 0.442 |
| 0.418 | 0.294 |
| 0.419 | 0.223 |
| 0.420 | 0.114 |

Wilson-1028-1034.py verifies the sufficient constants, including rational lower roundings for eight decay rates. Decimal diagnostics are floating point. The same test at 0.421 returns 3.00878 and gives no positive conclusion there. These calculations are not formal verification of the analytical proof. The direct shared-copy correction of §1031 and the negative-holonomy estimate of §1021 remain outside the numerical bound. The next question is whether near saturation of the resolvent forces disagreement between its copies, even when the original gradients agree. Neither unit coupling nor continuum existence and scaling are covered.

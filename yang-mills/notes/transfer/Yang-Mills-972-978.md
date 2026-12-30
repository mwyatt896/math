# Yang–Mills 972–978 | Integrating both gauge colors

19 December 2026. Finite unit-coupling SU(2) reflected Wilson strip, even cubic spatial periods ≥4. Continue §§910, 917, 963, 971. Work at clean interior radii l<j<b with separate temporal sides given the complete slice. For endpoint events A,B at l,b let δ=Pr(A Δ B), p_j=Pr(B|X_j), d_j=E(p_{j+1}−p_j)², m=b−l. The posterior martingale gives Σ d_j≤δ. Retain spatial remainder R outside at most k prespecified links of one color, and write V_j=E Var(p_j|R). All bounds below concern this finite lattice.

## 972. Integrate both sides before comparing

For neighboring slices x,y and erased coordinates z, integrate every temporal gauge on each adjacent bond. Given R the two-neighbor density up to one-sided factors is

    K(x,y)=∫ F_x(z) G_y(z) dμ(z).

Here μ is the normalized spatial action conditional on R alone, before including the two temporal factors. It is a product of single-link spherical tilts because no spatial plaquette contains two selected links. Each positive side function is the full integral of the temporal Boltzmann weight with the corresponding neighbor fixed. Adjacent groups may share gauge variables. The side functions need not factorize over z.

## 973. Constants for the single-link response

For a spherical tilt in dimension d let m_d(t) be its axial mean and c_d(t)=m_d(t)/t with c_d(0)=1/d. For the normalized partition function Z_d(t) the coefficient of t^(2n) is 1/[4^n n! (d/2)_n], with rising factorial. Comparing coefficients gives Z_d'=t Z_{d+2}/d and Z_d=Z_{d+2}+t²Z_{d+4}/[d(d+2)]. Hence

    c_d(t)=1/(d+t² c_{d+2}(t)).

Starting with c_22 replaced by zero and iterating down to 4 gives an upper bound U after nine decreasing steps. In dimension four c_4 decreases by §917 and m_4 increases by positivity of variance. The companion script checks in rational arithmetic

    6U(6)<0.763,
    max_{0≤i<5000} [(i+1)/1000] U(max(i/1000−1,0)) < 0.823.

The intervals include both endpoints. Thus for 0≤a≤5, a c_4(max(a−1,0))≤0.823. These constants use the tilt conventions of §910.

## 974. Use the actual neighboring predictions

Suppose the conditional maximal correlation of X_{j−1},X_{j+1} given R is at most ρ uniformly in R. Let W=E Var(E[p_{j+1}|X_{j−1},R]|R). Then

    V_j−d_{j−1} ≤ W ≤ ρ²(V_j+d_j).

For the first bound the inner expectation equals E[p_j|X_{j−1},R] by the Markov property. The error in predicting p_j from these data is at most d_{j−1} by using p_{j−1}. For the second, conditional maximal correlation bounds explained variance, and E Var(p_{j+1}|R)=V_j+d_j by conditioning on X_j. Summing yields

    Σ_{l<j<b} V_j ≤ [(1+ρ²)/(1−ρ²)] δ.

In particular a log cross-ratio diameter 2λk gives ρ≤tanh(λk/2) and the multiplier cosh(λk). Indeed a row likelihood ratio with range [a,b] of ratio b/a≤exp(2λk) has TV distance at most (b−1)(1−a)/(b−a)≤tanh(λk/2) by convexity and optimization, with equal rows trivial. The two conditional directions therefore contract oscillation by this factor. Their composition has centered norm at most its square by oscillation on the continuous eigenfunctions of the compact positive kernel. This norm is squared maximal correlation.

## 975. Iteration without independence of the gauges

Suppose each side function has log gradient of norm ≤L in each single unit-sphere coordinate separately. Fix all other coordinates. By §910 the tilt μ_i has gap ≥3, so

    Var_i F ≤ (L²/3) E_i F² ≤ q (E_i F)²,   q=L²/(3−L²),

where the second inequality uses rearrangement of the first. The same applies to G. By covariance Cauchy, E_i(FG) lies between (1±q) E_i F E_i G. The positive functions E_i F, E_i G inherit the same log gradient bounds in every remaining coordinate by differentiation and the triangle inequality, since μ is product. Iterating these two inequalities gives

    (1−q)^k ≤ K(x,y)/[(∫F_x dμ)(∫G_y dμ)] ≤ (1+q)^k

for q<1. Consequently the log rectangle diameter is at most 2k log[(1+q)/(1−q)]. Correlations within either side function have been retained throughout.

## 976. Why an extensive rectangle can mislead

In the partially integrated geometry of §971 keep white gauges and unselected spatial links at identity. Use one selected link per participating black vertex and put common signs σ and τ on the two neighboring slices' selected links. One star then contributes

    K_{στ}=∫ exp(4e·z) Z_4(|5e+σz|) Z_4(|5e+τz|) dz,

where e is the identity quaternion and conjugation of z does not change its real part. This is a Gram matrix of two nonproportional functions, by evaluation at z=±e. Its diagonal product divided by the squared off-diagonal is strictly greater than one. The rectangle ratio for k stars is its kth power. This example keeps whites pinned. It does not establish the same lower bound after full integration. More generally independent binary pairs with positive nontrivial correlation have extensive log rectangles but their product maximal correlation equals the single-pair value by tensoring singular functions. A large rectangle alone cannot establish slow mixing.

## 977. Two-endpoint derivative for a fully integrated bond

Fix one selected spatial link z, all other spatial links and all temporal gauges except its endpoints U,V. The conditional integral has integrand

    exp(h·U + b·V + U·O_z V),     |h|,|b|≤5.

The other five bonds at each end produce h,b independently of z. O_z is orthogonal and linear in the unit quaternion z up to fixed orthogonal factors and conjugation. Along a unit tangent direction its derivative O' is orthogonal and O_zᵀ O' is skew by differentiation. This follows from multiplicativity of quaternion norm. Integrate U first. Put a=|h|, t=|h+O_z V|, and for a>0 write u=O_zᵀh/a and w=(O')ᵀh/a. These are perpendicular unit vectors since O' O_zᵀ is skew. The directional log derivative is

    a E[c_4(t) w·V],

where V has density proportional to exp(b·V) Z_4(t). Indeed the extra derivative term (O_z V)·O' V vanishes. For a=0 the derivative is zero.

The crucial sign step is to condition on u·V. Then t is fixed and the perpendicular component of V has a spherical tilt along the perpendicular component of b. Hence E[w·V | u·V] has the same weak sign as w·b for every axial coordinate, including the zero case. Thus the absolute derivative is bounded by

    a c_4(max(a−1,0)) |E[w·V]| ≤ 0.823 × 0.763.

Here t≥max(a−1,0), and the unconditional mean of V has norm ≤m_4(6) by conditioning instead on U. The full log derivative averages these conditional log derivatives with positive weights. This is a separate estimate per coordinate. It never requires distinct selected links to have disjoint endpoints.

## 978. Combined bound and next obstruction

By §§973–977 take L=0.627949 and

    λ=−log(1−2L²/3)=0.305004529499… < 0.305005.
    Σ_{l<j<b} E Var(p_j|R_j) ≤ cosh(0.305005 k) δ.

For k=floor(c log m), c<1/0.305005, the average is bounded by a vanishing multiplier of δ. In particular c=3.27 works. Compare §971's previous sufficient threshold about 2.543. This conclusion uses prespecified single-color erasures on clean interior slices. A block proportional to volume still incurs exponential cost.

The next independent question is whether the centered two-neighbor conditional expectation operator contracts on the relevant posterior readings with a bound stable under products. The scalar rectangle discards this property. An estimate via fluctuations of the integrated side functions would need to control their joint dependence across spatial coordinates. No uniform lattice gap or continuum construction follows.

## Checks

Wilson-972-978.py uses exact fractions for the continued-fraction intervals, the mean bound and the logarithm upper tail. It also checks 6,084 floating-point single-coordinate tilt comparisons on axial and perpendicular fields. These tests are not a simulation of the full Wilson strip or a formal verification of the argument.

# From a conditional boundary sweep to one reference law

**Yang–Mills · 705–712 · 18 December 2026**  
Analytical research draft for review. Unit coupling, raw periodic time, stride one.

There are two results. The first replaces the uniform conditional failure hypothesis of 693 by a sufficient tail estimate under independent Haar boundary data. The exponential cost is still large. The second lets a box that falls below the chosen threshold contribute part of its gap. The numerical work checks the implications, not the unknown distribution of the side-32 gap.

### Main implications

Let λ be the conditional heat-bath gap of the side-32 box with the sum normalization. Let ν be product Haar measure on the effective pins of 703. Write γ_raw for the global periodic sum gap. Either row is sufficient on its own.

| Input still to prove | Consequence |
|---|---|
| ν{λ<0.010} ≤ exp(−862200) | γ_raw > 0.000169 |
| The conditional weighted mean specified in 711 of min(λ,0.010) is at least 0.00825 | γ_raw > 0.000028 |

The first test uses a tiny unconditional probability. The second uses an ordinary-sized conditional mean with a uniform quantifier on the starting configuration. Neither input follows from the other by dropping a conditioning variable.

## 705 · Select private pins in six groups

Use a box with free starting vertices in {0,…,31}⁴ and the three positive spatial orientations. The surrounding periods exceed 68. Write x for a starting vertex with time coordinate x₄ and i for the orientation. Each interaction that crosses the box boundary contributes one effective pin. For a spatial crossing the pin is the ordered product of the consecutive exterior links in that face. For a temporal crossing it is the exterior spatial link. As in 703, choose one private tangential link per crossing: its variation changes no other effective pin. Fix all the other exterior links. The map from each private link to its effective pin is an isometry preserving Haar, even when it includes inversion.

Here is a precise convention. For each face with normal axis j and exterior coordinate −1 or 32, take every tangential spatial link starting on the face with its other coordinates in the free range. If j is spatial and the exterior coordinate is 32, omit orientation i when i>j and x_i=31. This selects the smaller tangential orientation when two upper faces describe the same crossing. The resulting set has
$$M=18L^3-3L^2=586752,\qquad L=32.$$
Color links by orientation and parity of time plus the two transverse coordinates. Use orientations in increasing order, even then odd within each orientation, in box coordinates. No two sites of a group share an interaction. In the **chronological sampling order**, refresh these six groups once, leaving all other variables fixed. This is a sweep in the sense of 693, using the adjoint convention there for the failure probability.

For later use let k be the number of neighbors in the immediately preceding group, zero for the first group. The counts below include all boundary edges and corners.

| k | 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
| Sites | 164608 | 4576 | 125338 | 34380 | 257850 |

## 706 · Change the sampling law exactly

For any deterministic starting field let L_s denote the likelihood ratio of the sampled private pins with respect to product Haar. Write Z(t) for the normalized integral of exp(tx₁) on S³. At step i the field h_i is a function of the already sampled groups and the still-fixed data. Its norm t_i is at most six. Set p=257/256. Then
$$\int L_s^p\,d\nu=E_{tilt}\prod_i B(t_i),\qquad
B(t)=Z(pt)/Z(t)^p.$$
Indeed raising each conditional density to p changes the sampling field to p h_i and contributes B(t_i) to its normalizer. In the tilted process the conditional steps are still taken in the same order. The effective pins need not be independent under either sweep. Their independence under ν follows from the private-link parametrization.

## 707 · Gain from a smaller conditional field

Put m(t)=(log Z)'(t). On [0,6p] we use m(t)<0.764 and m′(t)>0.036. Here is a verification of the monotonicity needed to check only the upper endpoint. Integration by parts in the first-coordinate density proportional to exp(tz)√(1−z²) gives
$$m'=1-m^2-3m/t.$$
The variance m′ is positive, and m/t is decreasing by the shifted series of 654. Near zero m=t/4−t³/96+O(t⁵), so m″<0 for small positive t. At any zero of m″,
$$m'''=-2(m')^2+6m'/t^2-6m/t^3<0.$$
Thus m″ cannot first reach zero from below. The series Z(t)=Σ(t²/4)^j/[j!(j+1)!] gives m(6p)<0.763588 and the stated variance bound. The code also checks 256 log B(6)<1.5611 by comparing positive series directly.

Differentiate log B with respect to t². Its derivative is p/2 times the integral of m′(st) over s from 1 to p, at least 0.018/256. Consequently
$$B(t)^6\le B(6)^6[1-(6/256)\,0.0178(36-t^2)].$$
For this last step use exp(−x)≤1−x+x²/2 with 0≤x≤6·0.018·36/256.

## 708 · Charge the dependence between consecutive groups

Condition on everything drawn before the preceding group. Its private variables are independent under the tilted law. For the field of a site in the current group, each of the k preceding neighbors enters a distinct staple as a rotated or inverted quaternion. Each such random unit vector has mean of norm ≤u=0.764. The remaining 6−k vectors are fixed at this step. Expanding the squared sum, bounding fixed–random inner products by u and random–random inner products by u² gives
$$E_{tilt}(36-t_i^2\mid\text{earlier groups})\ge
D(k)=36-(6-k+ku)^2-k(1-u^2).$$
The field of a later site has not been made independent of other fields. Each preceding variable enters at most six current fields, because it touches six factors and a factor cannot contain two current sites. For functions of independent variables in which each variable occurs at most six times,
$$E\prod_i F_i\le\prod_i(E F_i^6)^{1/6}\quad(F_i\ge0).$$
Apply Hölder in one variable to its incident functions, adding factors of one if necessary, then repeat. The sixth powers cancel the sixth roots from the earlier integrations.

Integrate the product in 706 backwards. The last group's draws have no effect on the product. Integrating the preceding group's draws controls all B factors of the last group by 707, the displayed Hölder inequality and 1−z≤exp(−z). All earlier B factors are independent of those draws conditionally on the past. Repeat through the first group. Uniformly over every starting field this yields
$$256\log\int L_s^p\,d\nu\le1.5611 M-0.0178\sum_i D(k_i)<861117.$$
In particular for any measurable event A involving the effective pins,
$$\boxed{P_{sweep}(A)\le [e^{861117}\nu(A)]^{1/257}.}$$
This is an unconditional comparison of measures. The exponent on the right limits its strength. It becomes useful for very small ν(A).

## 709 · Avoid the unswept boundary problem

For each site a and translated box B containing it, use the six-group sweep if a is at least two vertex steps in sup-distance from the exterior. Otherwise use the empty sweep and charge that box a failure probability of one. No probability comparison is needed for these latter boxes.

The two profiles in 685 have transverse and time sequence q=u(33²−du), u=k(33−k), d=0,2, for k=1,…,32. Their axial sequence is p_k=q_k+q_{k+1} for k<32 and p₃₂=0. The mixture weights are 1 and 12. The ratio of the interior sum to the full sum of each product profile is
$$\frac{\sum_{k=2}^{31}p_k}{\sum p_k}
\left(\frac{\sum_{k=2}^{31}q_k}{\sum q_k}\right)^3\ge0.939.$$
Thus at most 0.061 of the profile weight is discarded for every a.

Suppose ν{λ<0.010}≤exp(−862200). Section 708 gives conditional probability below 0.015 on every swept box. The weighted conditional failure bound of 693 therefore holds at radius two with p_bad=0.076. With the exact profile sums of 685 write α≈0.9948737083, ρ≈0.6523067714 and
$$c=\min\{(\alpha-0.991)54/4,(\alpha-0.974)21/4\}.$$
Set y=0.010ρ and z=2y(1−p_bad). The 694 comparison gives
$$\gamma_{raw}\ge
[y(1-p_{bad})^2-z^2p_{bad}/(c-z)-(1-\alpha)]/\alpha>0.000169.$$
Only the input Haar tail is missing from this implication. That input is a substantive spectral estimate, not a consequence of small cell size.

## 710 · Return to the filter without resolving every boundary

The clipped test of 701 uses the compression G at parameter 1/10, a six-class internal sweep D, and the Chebyshev polynomial
$$q_m(x)=T_m(1+2(0.015-x)/(60-0.015)).$$
Let W_m=‖∧²(q_m(G)D)‖²_HS/q_m(0)² and B_m(s)=((1−s)/(1+s))²q_m(s)². Use s=0.010 and define
$$I_m=\int\min(1,W_m/B_m(s))\,d\nu.$$
The integrand majorizes the failure indicator by 700–701. Thus I_m≤exp(−862200) suffices for 709. The older worst-case test in 704 required a bound below exp(−31M)/40. The new implication concerns the global raw gap and does not imply every pinned box passes.

For m=287,000,000 the separation check in 702 gives I_m<exp(−862200) **if** all pinned gaps are at least 0.020. Indeed B_m(s)>exp(2m·0.018)/5 and K=exp(3N) bounds the centered squared Hilbert–Schmidt norm in that regime, N=3·32⁴. Use W_m≤K+K²/(2q_m(0)²) and q_m(0)²≥B_m(s). The exponent slack 2m·0.018−3N−862200 exceeds 100. This only checks the response on the good side of a promise interval. It does not establish a 0.020 gap or evaluate the integral. Polynomial degree is not runtime.

## 711 · Give partial credit for every positive gap

This route avoids the change of reference law. It uses a different hypothesis on the actual conditional sweeps. Write V=32⁴, W_{Ba}=V w_{Ba}/S for the normalized profile of 685 with sum S before normalization, and t=0.95. Set
$$h_{Ba}=(2tW_{Ba}-t^2)_+,\qquad H_0=V^{-1}\sum_{B\ni a}h_{Ba}.$$
Here h_{Ba} is a scalar weight, distinct from the residual projection h_a. By symmetry H₀ is independent of a. The exact profile sums give H₀<1.132 and h_{Ba}≤K W_{Ba} with K=1.609.

For each pair B,a choose the 693 sweep of distinct exterior sites at distance at least four, with fixed order independent of the initial field. Write D_{Ba}* for its action on a function of the resulting field. Use s=0.010. A sufficient input for every a and almost every starting field is
$$\boxed{\frac1{VH_0}\sum_{B\ni a}h_{Ba} D_{Ba}^*\min(\lambda_B,s)\ge0.00825.}$$
The weights, distances and quantifiers are part of the claim. A mean over a random starting field would be weaker.

To prove sufficiency let f be a global test, g_a=h_a f its site residuals, E=Σ‖g_a‖²>0. Retain the commuting remainder x≥0 of 692 so that
$$\alpha\|H_{global} f\|^2/E+1-\alpha=\langle f,L_{op}f\rangle/E+x.$$
On one box fiber let e_a be the conditional mean square of g_a. Set A=Σ W_{Ba} e_a and B₀=Σ e_a over its sites. The local projection inequality of 698 gives a contribution proportional to λ_B A²/B₀ with zero convention at B₀=0. Precisely, after summing and integrating the prefactor is ρ/(VE). Put F_B=(1−λ_B/s)₊. The tangent inequality yields
$$\lambda_B A^2/B_0\ge s\left[2tA-t^2 B_0-F_B\sum_a h_{Ba}e_a\right].$$
Indeed first clip λ_B to s, apply A²/B₀≥2tA−t²B₀, then replace the coefficient of the subtracted deficit by its positive part site by site. Thus
$$\langle f,L_{op} f\rangle/E\ge y(2t-t^2-b),\quad
b=(VE)^{-1}\sum_{B,a}h_{Ba} E_\mu[F_B|g_a|^2],\quad y=\rho s.$$

The hypothesis bounds the normalized sweep deficit by p=0.175. Split g_a into D_{Ba}g_a plus the change, as in 693. Apply Jensen to the first part with weight F_B and use F_B≤1 for the second. Since h_{Ba}≤KW_{Ba}, the radius-four charging argument gives
$$\sqrt b\le\sqrt{H_0p}+\sqrt{Kx/c_4},\qquad c_4=(\alpha-0.950)21/4.$$
Minimize x−y(√(H₀p)+√(Kx/c₄))² over x≥0. The result is −yH₀p/(1−Ky/c₄). Hence
$$\boxed{\gamma_{raw}\ge
\frac{y[2t-t^2-H_0p/(1-Ky/c_4)]-(1-\alpha)}{\alpha}>0.000028.}$$
This uses the actual H₀ from the finite sum. It allows individual nearly gapless boxes. The condition concerns the weighted amount of lost gap.

## 712 · A lower reading of the gap from one filtered quantity

The two routes can use the same filter with different boundary laws. For a fixed m consider W_m in 710. On [0,s] the function B_m(v) is continuous and strictly decreasing. Define
$$\ell_m(W)=\sup(\{0\}\cup\{v\in[0,s]:W<B_m(v)\}).$$
Then ℓ_m(W_m)≤min(λ,s), because every comparison passed excludes λ<v. Equivalently use s below B_m(s), zero at or above B_m(0), and the inverse of B_m in between, with endpoints assigned by continuity. Several valid readings can be combined by taking their maximum. A lower bound for 711's conditional average of these readings would suffice. The same conclusion holds for rigorously rounded upper bounds on W_m, since ℓ_m decreases.

A single scale need not resolve the actual gap. Even if λ=0.020 at many exteriors, exceptional configurations may still dominate a conditional average. The remaining problem is to prove the weighted inequality for the true interacting law or to exhibit a starting field that rules out the proposed test. The full physical comparison would then use 679 and 663. The present argument does not settle the unit-coupling gap, continuum scaling or existence of the continuum theory. It does not remove the exceptional physical directions of 681 directly.

### Verification and dependencies

The accompanying script checks the normalizer bounds with rational remainders, explicitly generates all private pins, counts preceding-group neighbors, and tests the overlap bounds, profile weights and numerical implications. It does not evaluate any Wilson gap distribution. The analytical proof is proposed for review and has not been formally verified.

Internal references: Yang-Mills-654-669.md §654, Yang-Mills-675-681.md §679, Yang-Mills-682-689.md §§685–686, Yang-Mills-690-696.md §§692–694, and Yang-Mills-697-704.md §§698–704.

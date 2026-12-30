# A four-link comparison for the Wilson heat bath

**Yang–Mills · 713–720 · 18 December 2026 · Research draft for review**

We obtain a lower bound on the actual gap of the raw stride-one resampling sum, uniform in the box, the exterior and the number of sites, for a range of couplings. For equal Wilson coefficients β≤0.455 this proves the numerical capped-mean inequality of 711 in that range. At β=1 the same comparison does not work. We give a separate, much smaller positive floor for the side-32 box there.

| Equal coefficient upper limit | Raw sum gap above | Physical energy above, lattice time units |
|---:|---:|---:|
| 0.455 | 0.008672 | 0.09279 |
| 0.458 | 0.000256 | 0.01586 |

The physical bounds use the positive Wilson transfer setting at fixed spatial volume described below. They are uniform over compatible even tori. The proposal uses the one-link estimates of 654 and 675–677. It is not a priority claim, a formally verified proof, or a continuum result.

## 713 · Keep one spatial square intact

Use unit quaternions, product Haar reference and raw temporal gauge. Each spatial square contributes β_s Re U_p to the log density. Two consecutive copies of the same spatial link contribute β_t x·y. All couplings here are nonnegative. Use cubic spatial periods and time period at least four, and allow any subset of the link-time sites to be fixed to arbitrary values. The gap of the empty system is not needed. Each residual h_i=I−E_i erases the prediction given all sites except i. Write H=Σ_i h_i on the free sites, with rate one per site.

In the full lattice two spatial links sharing a square at a given time share exactly one. After conditioning on everything outside a particular square, and orienting or inverting variables around it, the law of its k free sites therefore has density proportional to
$$\exp\left[x\operatorname{Re}(U_1\cdots U_k)+\sum_i a_i\cdot U_i\right],\quad
x=\beta_s,\quad |a_i|\le B=3\beta_s+2\beta_t.$$
Fixed factors can be absorbed by multiplication into neighboring free variables. Quaternion multiplication by a fixed unit and inversion are orthogonal in four real coordinates. The three other spatial squares and two temporal edges account for B. The same description holds after pinning further sites of the square. Local single-site updates within this law are the original updates.

We will bound the maximal correlation of **two single sites in the marginal with the other k−2 integrated**. The estimate obtained by freezing all other sites would miss the improvement.

## 714 · Integrating a link leaves a smaller interaction and a bounded error

For a uniform point on the unit sphere in d real dimensions set
$$Z_d(t)=\sum_{j\ge0}\frac{(t^2/4)^j}{j!(d/2)_j},\qquad
v_d(t)=\frac{Z_{d+2}(t)}{d Z_d(t)},\qquad m(t)=t v_4(t).$$
The rising factorial is used here. Z_d is the one-coordinate exponential moment. Expanding the exponential and integrating the even moments gives this series. Differentiation and coefficient comparison give Z'_d=t Z_{d+2}/d and 1/v_d=d+t²v_{d+2}. The series for v_d is an expectation of 1/(d+2j) under the normalized terms of Z_d, so it decreases with t≥0. We use m increasing and concave. For completeness, m′ is the tilted variance and integration by parts gives m′=1−m²−3m/t. Near zero m=t/4−t³/96+O(t⁵). At any positive zero of m″, differentiating twice gives
$$m'''=-2(m')^2+6m'/t^2-6m/t^3<0\quad\text{when }m''=0,$$
since m/t decreases. Hence m″ cannot first reach zero from below.

Integrating a site of field length a against interaction strength x gives a log factor
$$F(z)=\log Z_4(\sqrt{a^2+x^2+2axz}),\qquad -1\le z\le1.$$
Indeed the other part of the product supplies a unit vector in the integrated variable's linear field. Its dot product with the normalized external field is z, the real part of a rotated product of the remaining variables. The rotation is absorbed into one of them without changing field lengths. When a or x vanishes this factor is constant.

Let the secant line between the endpoints have slope x′. Then
$$0\le x'=\frac12\int_{|a-x|}^{a+x}m(t)dt\le x m(a)\le x m(B).$$
If a≥x use concavity around a. Otherwise use concavity around x to get a m(x), and then monotonicity of m(t)/t.

For s=t², differentiation of the recurrence gives
$$0\le-\partial_s v_d(\sqrt s)\le v_d(\sqrt s)^2 v_{d+2}(\sqrt s).$$
As F′(z)=ax v₄(√(a²+x²+2axz)), F is concave and its second derivative has absolute value at most 2a²x² v₄(|a−x|)² v₆(|a−x|). The deviation above the secant is bounded by half that curvature bound on [−1,1], by comparison with a multiple of 1−z².

For 5B²/48<1 define
$$E_B(x)=(Bx)^2 v_4((B-x)_+)^2 v_6((B-x)_+).$$
This bounds the deviation for every a≤B. First replace |a−x| by (a−x)₊. The logarithmic derivative of v₄(t)²v₆(t) is at least −5t/24 by the preceding derivative bound and v_d≤1/d. Thus a²v₄((a−x)₊)²v₆((a−x)₊) is nondecreasing: for a>x the logarithmic derivative is ≥2/a−5(a−x)/24. Also E_B(x) increases in x at fixed B. This justifies using upper bounds on both field and interaction throughout.

## 715 · What the log error costs in maximal correlation

If two positive joint laws have log likelihood ratio of oscillation at most D, their variances of each reading compare between the minimum and maximum likelihood ratios by minimizing over constants. For readings f,g of the respective coordinates normalize both to have unit variance in the new law, with covariance nonnegative. The new variance ratio of f+g to f−g is (1+r)/(1−r) where r is that covariance. In the old law it is at most (1+c)/(1−c) if the old maximal correlation is c, even when the individual variances differ. This follows by bounding twice their geometric mean by their sum. Thus the new maximal correlation is at most
$$\tanh(\operatorname{artanh}c+D/2)\le c+D/2.$$
Constants added to either reading are immaterial.

After an integration in 714 discard its additive constant, retain interaction x′, and bound the remaining multiplicative correction between 1 and exp(E_B(x)). Integrating another coordinate preserves those two bounds relative to the corresponding approximate integral by positivity. Hence the log errors add, with no extra factor of two. Write u=m(B). For the final two-link law use 677: any two external fields and a cross term of strength y give maximal correlation ≤y/4. This follows from the chord-Lipschitz covariance inequality in 675–676, differentiating the conditional expectation along the chord of fields, and applying both conditional maps to a leading singular function. Compact smooth positive kernels justify using smooth singular functions at nonzero singular value.

We have proved the following upper bounds for any two sites in a k-site face law:
$$c_2=x/4,\quad c_3=xu/4+E_B(x)/2,\quad
c_4=xu^2/4+[E_B(x)+E_B(xu)]/2.$$
In particular the estimate for four sites includes the cost of both integrations. We use these formulas only with each c_k below one.

## 716 · Conditional variance recursion

Let g₁=1 and g_k=∏_{j=2}^k(1−c_j). We claim the k-site face resampling sum has gap at least g_k. For a centered reading f, summing the squared norms of its one-site predictions gives
$$\sum_i\|E[f|U_i]\|^2\le[1+(k-1)c_k]\|f\|^2.$$
Indeed the addition map from the direct sum of centered one-coordinate spaces has this squared norm bound by expanding its Gram form and bounding each pair by c_k. Apply the adjoint. It follows that
$$\sum_i E\operatorname{Var}(f|U_i)\ge(k-1)(1-c_k)\operatorname{Var}(f).$$
On the other hand, freeze U_i and apply the preceding gap g_{k−1} to the other variables. Summing over i counts each residual square k−1 times. This proves the claim by induction. The estimates apply uniformly to all intermediate pin values.

## 717 · Return to the whole lattice

Let H_p be the sum of residuals on the free links in square p. The preceding fiberwise comparison implies H_p²≥g₄ H_p, including squares with fewer free links because g_k≥g₄. Expand H². Every unordered spatial neighbor pair appears in exactly one spatial square, and each site belongs to four. Thus the sum of spatial anticommutators is at least −4(1−g₄)H. Temporal pairs cost at most β_t/4 times the sum of their two residual projections by the pair comparison of 677 and the two-projection inequality in 683. There are at most two temporal edges per site. Every remaining pair commutes with nonnegative product. Therefore
$$\boxed{H^2\ge\gamma H,\qquad \gamma=4g_4-3-\beta_t/2.}$$
On a finite product with positive continuous density the joint kernel is constant. For positive γ this is a spectral gap bound including all arbitrary pinned subdomains. The formula uses no conjectural boundary probabilities.

The following evaluations are lower bounds except for the last row, which reports an inconclusive comparison. Equal coefficients mean β_s=β_t=β. The same positive estimates hold for both coefficients bounded by the row value by using those upper envelopes in 714–715.

| β | c₂ ceiling | c₃ ceiling | c₄ ceiling | Lower bound on γ |
|---:|---:|---:|---:|---:|
| 0.400 | 0.10000 | 0.045926 | 0.021832 | 0.159685 |
| 0.440 | 0.11000 | 0.054746 | 0.028118 | 0.050487 |
| 0.450 | 0.11250 | 0.057044 | 0.029824 | 0.022660 |
| 0.455 | 0.11375 | 0.058206 | 0.030698 | 0.008672 |
| 0.458 | 0.11450 | 0.058908 | 0.031228 | 0.000256 |
| 0.459 | 0.11475 | 0.059143 | 0.031406 | Inconclusive |

The gap column uses the unrounded rational bounds. In particular, at 0.455 every side-32 pinned box has min(λ,0.010)>0.008672. Every normalized weighted mean of those values, including 711's post-sweep mean, clears 0.00825 in this regime. The direct global comparison already suffices. At 0.458 the direct gap remains positive even though this lower bound does not prove the capped-mean target.

Anisotropic checks give γ>0.04581 at (β_s,β_t)=(0.25,1), and γ>0.00574 at (0.27,1). These results do not include (1,1).

## 718 · The ordered sweep

On an even periodic torus order all even times before all odd times. Within each part use six groups, ordered by spatial orientation, then parity of the sum of the two transverse spatial coordinates. Each group consists of mutually commuting independent updates. Use any order inside a group. Let D be the sweep product in order of application.

With all couplings ≤b, define the six-by-six strictly upper triangular matrix T with T_{ij}=4 for j>i of the same orientation and 2 for other j>i, indexing the two parity classes of each orientation consecutively. Put
$$U=\begin{pmatrix} T&2I_6\\0&T\end{pmatrix},\qquad C=8.81b/4.$$
Each link has four parallel spatial neighbors of opposite transverse parity, two neighbors in each parity of either other orientation, and two temporal neighbors of the same spatial class. In the ordered site matrix of later neighbors each nonzero rectangular block has row and column sums equal to the corresponding entry of U. Its norm is at most that entry. Taking Euclidean norms by class thus bounds the site matrix norm by ‖U‖. The accompanying rational elimination verifies (8.81)²I−UᵀU positive definite.

For completeness, let P_i=I−h_i and let d_j be the norm removed at update j. A residual vanishes at its own update. For a neighboring later update the conditional two-projection estimate is
$$\|h_iP_j v\|\le\|h_i v\|+(b/4)\|h_jv\|.$$
On each pair fiber restrict to the centered span of the two retained single-site spaces. There the norm of h_i h_j on that span is at most their maximal correlation by the two-projection decomposition (equivalently diagonalize the conditional correlation operator into principal two-planes). Expand h_iP_j=h_i−h_i h_j there. The orthogonal complement of the span and constants is killed by P_j. Fiber integration gives the bound. Commuting updates cannot increase the residual. Summing the squared final residuals by the ordered matrix estimate gives, for centered f,
$$\gamma\|Df\|^2\le C^2(\|f\|^2-\|Df\|^2),\qquad
\|D\|_{1^\perp}\le q=C/\sqrt{C^2+\gamma}.$$

## 719 · Physical time and prediction loss

Work at fixed finite spatial volume with the positive raw Wilson transfer, normalized by its largest eigenvalue. Its strictly positive continuous kernel gives a simple positive vacuum. It is gauge invariant by uniqueness. Restrict to the physical gauge-invariant sector with the usual vacuum transform. This is the setting of Draft 18 pp. 304 and 318 and Volume XXIX pp. 36–39.

Let a centered unit physical eigenfunction have normalized transfer eigenvalue s=exp(−E) in (0,1). On a long time ring sum its values separately on K odd and K even alternating slices. Center each sum in the ring law. The odd-slice sum is fixed by the first half of the sweep and the even-slice sum by the adjoint of the second half. Their normalized correlation is therefore bounded by q. First let the ring length tend to infinity with K fixed, using the positive vacuum limit. Then let K grow. The two limiting variances per summand are (1+s²)/(1−s²) and the cross covariance per summand tends to 2s/(1−s²), by summing the stationary correlations s^{|i−j|}. Thus sech E≤q, giving
$$\boxed{\Delta\ge\operatorname{arsinh}(\sqrt\gamma/C)}$$
for the bottom of the excitation spectrum in lattice time units. For C=0 the transfer has no positive nonvacuum eigenvalues. No identification of finite raw rings with finite holonomy-averaged rings is required.

The separate bound of 679 also applies with this q:
$$d_8\ge(1-q)/[6(1+q)].$$
For this comparison split each commuting even-time group into its off-slice and assigned time-zero color pieces. This leaves the product unchanged. Only the time-zero pieces have nonzero initial residual on a slice reading. The telescoping and vacuum-limit argument of 679 charges each full color at most six times. In particular the raw and gauge-averaged limits on a fixed central time window agree after gauge fixing, because the gauge projection at a remote seam preserves the simple raw vacuum. This estimate is on the full family of physical readings defined in 662.

| Equal coefficient upper limit | Ordered-sweep energy above | Eight-color loss above |
|---:|---:|---:|
| 0.455 | 0.09279 | 0.000358 |
| 0.458 | 0.01586 | 0.000010 |

The first column of results uses the direct time-slice comparison, which is stronger here than converting the eight-color estimate back into energy. Spatial periods must be compatible with the specified colors. These bounds at fixed mesh say nothing by themselves about existence of a nontrivial continuum limit.

## 720 · A bound on the mean at unit coupling, and its limitation

The following argument treats β_s=β_t=1 separately. Split a pinned rectangle into two children with M factors touching free sites of both. We improve the overlap estimate of 678. Fix two boundary choices on the other child. In the log density of the sampled child interpolate linearly between the two lists of crossing interactions, with parameter t from −1 to 1. Let Z(t) be the normalizer of this interpolation, with factors constant on the sampled child omitted. The Hellinger affinity of the two conditional rows is Z(0)/√(Z(1)Z(−1)).

In each crossing term choose a free link on the sampled side. Condition on all the other sampled variables. For that term the two field vectors are C+A and C−A, of unit norm. Hence C·A=0 and |A|≤1. The remaining five incident fields sum to a vector of norm at most five even during the interpolation, since each interpolated factor is a convex combination. The conditional contribution to the log-normalizer derivative is
$$v_4(|h|)A\cdot h,\qquad h=h_{other}+C+tA.$$
For 0≤t≤1 this is at most m(5+t). If |h|≤5+t use monotonicity of m and |A|≤1. Otherwise use A·h≤5+t and decreasing v₄. For the other half of the interpolation reverse A. Conditional expectations are taken separately for each derivative summand, so no independence of the chosen links is used.

Integrating gives affinity at least [Z₄(5)/Z₄(6)]^M. Total variation is at most the square root of one minus squared affinity by Cauchy–Schwarz. Apply the contraction estimate in both directions, as in 683, to bound the two-child maximal correlation by that same square root. Therefore the two-block heat-bath gap is at least half the squared affinity. The sum of single-site residuals dominates this block sum multiplied by the smaller child gap uniform in pins.

Bisect the three spatial axes then time, repeating for five scales. At side l the crossing counts are bounded by 2l³, l³, l³/2 and 3l³/8. For a spatial cut the two transverse choices of square give at most two crossings per point of the cut. A face with transverse base just below the box has only one internal link and cannot join children. For a time cut there are three electric factors per remaining spatial site. Thus along any branch the crossing sum is at most (31/8)(32³+16³+8³+4³+2³)=145111. The terminal vertex has three links, with conditional gap ≥1−2/4 by 677. There are twenty cuts. Hence
$$\boxed{\lambda_{32}\ge2^{-21}[Z_4(5)/Z_4(6)]^{290222}>\exp(-215418).}$$
This applies to every pinned exterior, so it is also a lower bound on the capped weighted mean of 711 at unit coupling. It improves the exponent −290222 in 678 but is overwhelmingly smaller than 0.00825. The open task is to avoid paying separately for each crossing interaction. The four-link calculation avoids this loss within a face, yet the step to a large interface is missing.

### Checks and scope

Wilson-713-720-Checks.py uses rational series enclosures, a positive-definiteness test for the sweep matrix and a periodic incidence enumeration. It checks 5,376 distinct neighboring pairs on a side-four torus and the unit-coupling exponent. It does not formally verify the analysis. No claim of a new best published range is made.

Dependencies: Yang-Mills-654-669.md §654, Yang-Mills-675-681.md §§675–679, Yang-Mills-682-689.md §683, Yang-Mills-705-712.md §711, Periodic Wilson Time XXIX pp. 36–39 and Draft 18 pp. 303–306, 318.

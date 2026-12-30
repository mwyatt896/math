# Separating vacuum detail from the box gap

**Yang–Mills · 682–689 · 18 December 2026 · Research draft**

At unit coupling and stride one the sufficient side-32 pinned box threshold falls from 0.020571 to **0.007859**. We assign the same overlap to every neighboring pair, retaining their signed contributions together. We also reduce the continuous box test to finitely many discrete tests with a sufficient threshold of **0.008370**. The discrete gaps remain unproved.

## 682 · A fixed cutoff can lose a local observation

In the full Euclidean Wilson vacuum let p be the spatial slice density relative to product Haar, β_s>0 and β_t finite. Let f be a unit physical reading on a fixed region, for example a centered normalized plaquette trace. Let P truncate each quaternion to SU(2) degrees through n as in 672. Choose m edge-disjoint spatial squares avoiding that region. On growing cubic tori m can grow proportionally to spatial volume.

**Claim.** For some r_n<1 independent of m and volume,
$$\|P(\sqrt p f)\|\le r_n^m.$$

Consider the law p|f|². After integrating out some selected squares, condition on all remaining spatial links except the next square. Its four oriented links x_j have density proportional to
$$e^{\beta_s\operatorname{Re}(x_1x_2x_3x_4)}
\int\exp\left(\sum_j h_j\cdot x_j\right)d\nu(h),\qquad |h_j|\le3\beta_s+2\beta_t.$$
Every other face touches at most one of these links, and f uses none. Orient reversed links by inversion. Integrating the unobserved variables gives the mixing probability ν after scalar normalization. This argument uses only the local conditional law. The normalized family is compact in continuous densities by compactness of the field set, uniform continuity and a positive normalization bound.

None is polynomial on the four spheres. Put all four x_j equal to exp(Jθ) for a unit imaginary quaternion J. The restriction continues to an entire function. At θ=π/4+it its modulus is bounded by a constant times exp(−β_s cosh(4t)+O(exp(t))). A nonzero trigonometric polynomial cannot decay this rapidly, by its first nonzero Laurent term. Equality on the real circle would extend analytically.

For a unit vector a in the product cutoff, analogous conditional densities of |a|² are nonnegative normalized polynomials of degree at most 2n per link. Integration preserves this property. They form a compact family by finite dimensionality and fixed L¹ norm. The two compact families are disjoint, so their Hellinger affinity (integral of the square root of the product) has maximum r_n<1. Integrate one square at a time, factoring joint densities into marginals times conditionals. Each step costs a factor r_n, with zero marginal sets contributing nothing. The total affinity bounds the absolute inner product with a. Take the supremum to prove the claim.

This explains why 672 used growing degree. Much of the detail in the Haar vector can come from the vacuum itself. We next change to the raw auxiliary dynamics of 675–679 and keep the conditional law within each cell.

## 683 · Uniform control within cells

Take the raw periodic stride-one law or an arbitrary pinned subdomain. Write X for the N free link-time variables. A site has at most 14 neighbors, with conditional cross term βx·Ry for an orthogonal R. Use the sum of heat-bath residuals, with quadratic form
$$D(f)=\sum_i E\operatorname{Var}(f|X_{-i}).$$
Partition each sphere into finitely many positive-Haar cells of chord diameter at most h, and write η for their labels. Let D_fine be the same sum with η also given. Put
$$a=\tanh(\beta h^2/4),\quad \gamma=1-14a,\quad t=\tanh(\beta h).$$
Assume γ>14t². For unequal couplings use the larger one.

At fixed labels the cross log ratio of two neighboring coordinates is at most βh² by bilinearity in the two differences. Thus the maximal correlation is at most a. Indeed a log likelihood ratio of oscillation b gives total variation at most tanh(b/4), by extremizing over two endpoint likelihoods with mean one. The two conditional kernels contract oscillations by that factor. Composing with the adjoint and iterating on bounded centered functions bounds the positive composition in spectral norm by a² via density and the spectral theorem.

For residual projections h_i in this conditional law the two-projection estimate gives {h_i,h_j}≥−a(h_i+h_j) for neighbors. On the fiber with the pair free the retained centered spaces have maximal correlation at most a, so the sum of their projections has norm at most 1+a on the centered space. Square the complementary sum to obtain the estimate. Nonneighbors commute. Squaring the full sum gives a gap at least γ, since positive density on the product of cells makes the common kernel constant. Hence
$$E\operatorname{Var}(f|\eta)\le D_{fine}(f)/\gamma.$$

## 684 · Pay for correlations introduced by the labels

Let λ_bin denote the gap of the single-label resampling sum for the exact label marginal. Its interactions can be nonlocal. Set g=E[f|η], g_{−i}=E[f|η_{−i}] and
$$W_i=\frac{P(\eta_i|\eta_{-i})}{P(\eta_i|X_{-i})}.$$
These are masses of the realized label. Under E_η, expectation at fixed labels, W_i has mean one and reweights X_{−i} to its law given only η_{−i}. It depends on at most 14 neighbors when labels are fixed. Varying one neighbor within its cell changes the log denominator by at most 2βh by comparing the full and restricted integrals. A positive variable of range ratio at most exp(2βh) has variance at most t² times its second moment: for endpoints l,u maximize the ratio using the second moment bound (u+l) times the mean minus ul.

Apply the conditional gap to W_i, then to Σ_i v_i W_i. For the latter use that changing coordinate j affects at most 14 summands, and apply Cauchy–Schwarz to their centered differences. This gives
$$E_\eta W_i^2\le K=\gamma/(\gamma-14t^2),\qquad
\operatorname{Var}_\eta(\sum_i v_iW_i)\le196t^2K\|v\|^2/\gamma.$$
Thus the squared norm of the vector of covariances with f is at most 196t²K Var_η(f)/γ.

Write f_i=E[f|X_{−i}], b_i=E[f|X_{−i},η]. Then
$$g-g_{-i}=E_\eta[W_i(b_i-f_i)]-\operatorname{Cov}_\eta(W_i,f).$$
Indeed E_η W_i f_i=g_{−i} and E_η W_i b_i=E_η W_i f. Orthogonality gives Σ E|b_i−f_i|²=D−D_fine. Minkowski over labels and sites gives
$$\sqrt{D_{bin}(g)}\le\sqrt K\left(\sqrt{D-D_{fine}}+\frac{14t}{\gamma}\sqrt{D_{fine}}\right).$$
Cauchy–Schwarz and variance decomposition yield
$$\boxed{(\gamma^{-1}+C/\lambda_{bin})^{-1}\le\lambda_{raw}\le\lambda_{bin},\qquad C=K[1+(14t/\gamma)^2].}$$
For the upper bound test label functions and condition on the finer raw exterior. Thus at any fixed finite coupling a sufficiently small fixed cell diameter gives an equivalence of uniform positivity in the raw and exact label models. This does not justify evaluating the energy at one representative per cell.

## 685 · Match the pair overlaps

Use the ordinary pinned gap λ_L of 656 for an L⁴ box of vertices including all three outgoing spatial orientations. Periods exceed 2L+4. Write H=Σ_a h_a for the full raw sum. For k=1,…,L put n=L+1, u_k=k(n−k). For d=0,2 set
$$q^{(d)}_k=u_k(n^2-du_k),\quad p^{(d)}_k=q^{(d)}_k+q^{(d)}_{k+1}\ (k<L),\quad p^{(d)}_L=0.$$
Use zero extension. For a link of orientation i put p along axis i and q on the other three axes, multiplying the four factors. The scalar profile w_i is the sum of these two products with weights 1 and 12 respectively. Write S and Q for its sum and squared norm.

Let A be its overlap with itself shifted one step along a transverse axis or time. Let B be its unshifted overlap with a perpendicular profile. For each displayed L the script verifies 0<A≤B, every distinct parallel overlap ≤A, and every perpendicular overlap ≤B with equality at displacements 0, e_i, −e_j, e_i−e_j for orientations i,j. To see why the check is exhaustive, expand into four pairs of separable products. Denote a one-dimensional correlation by [a,b]_k=Σ_x a(x)b(x+k). For each ordered profile pair p,q and p′,q′ the script checks all shifts. Autocross overlaps [p,p′] and [q,q′] peak at zero. Away from zero the relative p,p′ overlap is at most [q,q′]₁/[q,q′]₀, also the maximum relative nonzero q,q′ overlap. Mixed [p,q′] peaks at both zero and one, and [q,p′] at zero and minus one. Multiply the four independent bounds and sum with positive coefficients. The zero at the last entry of p is important.

Choose unit vectors v_i with pairwise inner product r=A/B (their Gram matrix is positive semidefinite). Assign vector weights w_i v_i. Sum the squares of the resulting operators component by component over all translations and divide by Q. Call this sum L_op. Diagonal coefficients are one and every neighboring anticommutator has coefficient α=A/Q. All other distinct coefficients are ≤α. Only commuting pairs can have a deficit relative to α, and their anticommutators are positive. Thus
$$L_{op}\le\alpha H^2+(1-\alpha)H.$$

## 686 · Keep the ordinary local gap

Project each vector-weighted operator onto the unit direction of v₁+v₂+v₃. Every profile acquires the same factor √((1+2r)/3). The sum of squared norms dominates that component. Let R_box project off the kernel of the ordinary box sum. It fixes the range of the projected weighted operator. The inequality Σ R_box≤L⁴H/λ_L and the projected operator sum S√((1+2r)/3)H give by Cauchy–Schwarz over translations as in 657
$$L_{op}\ge\rho\lambda_L H,\qquad \rho=\frac{S^2}{L^4Q}\frac{1+2r}{3}.$$
Consequently the global raw gap is at least [ρλ_L−(1−α)]/α when positive. No angle estimate for a neighboring pair was needed here.

| Side | Strictly rounded-up sufficient ordinary gap |
|---:|---:|
| 4 | 0.287347 |
| 8 | 0.091092 |
| 12 | 0.045680 |
| 16 | 0.027624 |
| 24 | 0.013340 |
| 32 | 0.007859 |
| 48 | 0.003673 |
| 64 | 0.002122 |

These are upper bounds on (1−α)/ρ, not estimates of the actual gaps. The script also checks an earlier single-product variant using q=u(20n²−29u), giving 0.007882 at side 32.

## 687 · A finite local action with controlled integration error

To avoid computing the exact nonlocal label law, fix a box and exterior. Take a positive degree-six integration rule in each cell for normalized restricted Haar. Such a rule exists on its compact closure with at most 140 nodes. The restricted polynomial space on S³ has dimension at most Σ_{k=0}^6(k+1)²=140 by the spherical harmonic decomposition. The moment vector belongs to the convex hull of evaluations in the affine hyperplane fixing the constant. Use cell mass times the quadrature weights as the reference measure. Label boundary nodes by their source cell even for repeated positions. The existence argument does not specify the tables.

At β=1 the one-link log density up to an additive constant is linear with field norm ≤6. On one cell its range is at most 6h. Expand the exponential about the midpoint of that range through degree six. Both averages integrate the polynomial identically and each remainder is bounded by exp(3h)(3h)^7/7! after dividing out the midpoint exponential. Each average in these units is at least exp(−3h). Thus the log discrepancy is at most
$$b=2e^{6h}(3h)^7/7!.$$
Replacing one variable at a time bounds each unnormalized label configuration mass ratio between exp(−Nb) and exp(Nb). For two laws whose density ratio has maximum divided by minimum at most R, their heat-bath gaps compare within factor R. Each expected conditional variance is an infimum of squared distances to functions of the exterior, and total variance uses the same argument with constants. Thus λ_bin≥exp(−2Nb) times the quadrature label marginal gap. That gap dominates the full discrete node gap λ_node by restriction to label functions. The node law uses the original local Wilson action on the quadrature support.

## 688 · Discretize pinned exteriors too

At most 6N factors involve free sites, each with at most three pinned entries. Approximate each pinned quaternion to chord error d by a finite net. Telescoping products of unit quaternions gives log-weight error ≤18Nd. The same variance comparison costs exp(−36Nd) when transferring a pinned gap from the net to an arbitrary exterior. This overcounts interior factors deliberately.

Take L=32, N=3L⁴, h=1/64 and d=10⁻¹¹. Suppose at every net exterior the degree-six discrete node gap is at least 0.008370. By 684 and 687 the ordinary continuous gap for every exterior satisfies
$$\lambda_{32}\ge e^{-36Nd}\left[\gamma^{-1}+C e^{2Nb}/0.008370\right]^{-1}>0.0078879>0.007859.$$
The script uses tanh x≤x, exp(x)≤1/(1−x) for 0≤x<1 and exp(−x)≥1−x to verify the last inequalities with rationals. This gives a finite sufficient condition at fixed coupling. There are 3,145,728 free variables before discretizing. No exterior enumeration or discrete spectral calculation is claimed.

## 689 · Return to physical readings

If the discrete lower bound in 688 were established, 686 would give a positive uniform raw gap. The sweep and vacuum comparison of 679 would then give positive eight-color loss on all centered physical readings, and 663 would convert it to positive energy in lattice units. This route avoids assuming that a fixed Haar cutoff captures a local reading. The obstruction in 682 concerns one representation, not a failure of physical prediction.

The unresolved estimate is the pinned discrete node gap or an independent bound on the ordinary box gap above the threshold of 686. A useful next comparison would handle families of boundaries simultaneously while preserving signed interactions across adjacent pieces. Uniform physical scaling and existence of a nontrivial continuum field remain separate open obligations. The exceptional directions in 681 have not been shown harmless.

### Verification

The companion Python script tests one-dimensional shifts and evaluates the thresholds and conditional margin using exact rational arithmetic. The displayed floating-point columns are for inspection only. Multidimensional comparisons use separability. These proposed proofs have not been formally or externally verified.

Internal references: Yang-Mills-654-669.md §§656–659 and 662–663, Yang-Mills-670-674.md §§670–673, Yang-Mills-675-681.md §§677–681.

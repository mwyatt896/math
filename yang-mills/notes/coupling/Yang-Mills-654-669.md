# A smaller box threshold and a test on physical observations

**Yang–Mills · Periodic Wilson time XXXI · 654–669**  
18 December 2026 · Research draft for review

The signed-box test of 653 at unit coupling and stride one now asks for an ordinary conditional gap above **0.023754** at side 32. The previous sufficient threshold was 223/512. We obtain the smaller number by using the geometry of a two-link conditional law and averaging over translations before discarding any overlap between neighboring updates. No numerical estimate of the actual box gap is used or obtained.

The second result concerns the eight physical histories of Draft 18. For arbitrary signed plaquette sums the lost variance has an explicit lower bound in coefficient norm. For side-two block energy patterns the reciprocal normalized loss is bounded in coupling average independently of spatial volume. This leaves uncontrolled observations and exceptional couplings.

**Two spaces.** Sections 654–661 use raw temporal gauge, a periodic time ring and three spatial link orientations per vertex. Sections 662–668 use the full four-dimensional Euclidean law with temporal links, then its stationary vacuum limit at fixed spatial volume. We do not equate the two auxiliary dynamics. All link variables are unit quaternions, with normalized Haar reference. Use magnetic log weight β_s Re U_p per spatial square and electric log weight β_t Re U_p per temporal square. In raw gauge the latter becomes β_t x·y on consecutive copies of a link. Set β_s=β_t=β in the box calculation. Periods are large enough that the neighborhoods have no accidental identifications.

## 654 · The one-link inequality

For a field of magnitude t on the unit sphere S³ rotate the field to the first axis z. Write δ=1−z². The marginal density is proportional to exp(tz)√δ. We claim
$$3\operatorname{Var}_t f\le E_t|\nabla f|^2.$$
Here the metric is the unit sphere metric. The radial generator is
$$L_d=\delta\partial_z^2+(t\delta-dz)\partial_z,\qquad d=3.$$
On spherical harmonics of degree l in the remaining S² angle the positive operator is −L₃+l(l+1)/δ, by the spherical metric. For l≥1 the smallest potential is at l=1. Dividing the profile by √δ conjugates that l=1 operator to −L₅+3+tz in the measure with density exp(tz)δ^{3/2}. For the radial sector differentiate the equation −L₃u=λu for a nonconstant eigenfunction. Its derivative satisfies the eigenvalue equation for −L₅+3+2tz.

In either case put k=1 or 2 respectively. The positive trial v=exp(−ktz/5) gives
$$(-L_5+3+ktz)v/v=3+k(5-k)t^2\delta/25\ge3.$$
Indeed the quadratic form on g equals the integral of this quotient times g² plus the integral of δv² times the squared derivative of g/v in the transformed measure. This follows by integration by parts. Smooth radial eigenfunctions have bounded derivatives at the poles and smooth degree-one profiles vanish there as √δ. Higher degrees can be compared first on interior cutoffs and then by form closure (the cutoff cost vanishes for profiles vanishing at least as √δ). Compact ellipticity on the sphere gives the spectral decomposition. This proves the claim.

The covariance of the ambient quaternion is bounded above by I/4. In the notation of 650, the mean in field h is v₀(t)h with v₀=E[1/(4+2K)], where probabilities of K are proportional to (t²/4)^k/(k!(k+1)!). Thus v₀ decreases from 1/4 by monotone likelihood ratios. The transverse and radial eigenvalues are v₀ and v₀+tv₀′ by differentiation. The zero-field case follows by continuity.

## 655 · From a derivative to a two-link angle

At stride one a neighboring pair conditioned on everything else has density proportional to exp(A·x+B·y+βx·y) after an orthogonal change of variable. This applies to both spatial and temporal neighbors. Write c for its maximal correlation. The kernel is smooth and positive on a compact space. For c>0 choose a centered unit singular function f(x) with g(y)=E[f|y], so E[g|x]=c²f and E g²=c². Strict positivity gives c<1.

Differentiate under the integral. The gradient of g is β times the tangent projection of Cov(x,f|y). The covariance bound in 654 and Cauchy–Schwarz give
$$E|\nabla g|^2\le (\beta^2/4)(1-c^2).$$
Apply 654 to g under y given x. The left side of its variance comparison is 3(c²−c⁴). Cancel 1−c². Combining with Volume XXIX p. 38 gives
$$c\le a(\beta)=\min(\tanh\beta,\beta/\sqrt{12}).$$
This bound is uniform in both exterior fields. In particular the unweighted row argument alone gives H²≥(1−14β/√12)H for β<√12/14. That range does not include β=1.

## 656 · Why the direct weighted gap can fail

Let h_a be the residual of conditional expectation off a single link-time site. Put H=Σh_a and H_B=Σ_{a in B}h_a for an L-by-L-by-L-by-L box of vertices including all three spatial orientations. Use the sum normalization. Let λ_L be a common gap for H_B above its full kernel, uniformly over admissible exteriors. The box contains 3L⁴ sites.

For weights w>0 the gap of A_B=Σw_a h_a is at most the smallest weight. Take any nonconstant function of that site alone and center conditionally off the box. Other residuals vanish and the selected residual has norm at most the trial norm. Product equivalence identifies the box kernel with exterior functions. Thus simply substituting λ_L for the gap of A_B is unjustified. For product sine weights the minimum falls as L⁻⁴.

## 657 · Average before taking a gap

Take a profile w_i(x) on the box for each orientation i, zero outside, equivariant under simultaneous spatial axis and orientation permutations. Let S=Σ_x w_i(x), Q=Σ_x w_i(x)², the same for each i, with S positive. Sum over all periodic translates B, with periods greater than 2L+4. Let R_B project off ker H_B. Then R_B A_B=A_B. For every vector u,
$$
S^2\langle H\rangle_u^2
=\left|\sum_B\langle R_Bu,A_Bu\rangle\right|^2
\le \frac{L^4}{\lambda_L}\langle H\rangle_u\sum_B\|A_Bu\|^2.
$$
Here ⟨H⟩_u=⟨u,Hu⟩ and we used Σ_B H_B=L⁴H. Hence
$$Q^{-1}\sum_B A_B^2\ge \rho\lambda_L H,\qquad \rho=S^2/(L^4 Q).$$
Only the ordinary box gap appears. No lower bound on each weighted square is needed.

## 658 · The graph governing the overlap penalty

For centers of orientations i,j displaced by d the anticommutator in the normalized sum has coefficient Σ_x w_i(x)w_j(x+d)/Q ≤1. In H² the coefficient is one. Missing commuting terms are positive. For neighbors use
$$\{h_a,h_b\}\ge -a(\beta)(h_a+h_b),$$
by the two-projection comparison on the conditional pair (Volume XXIX p. 38 and 655). The diagonal coefficients agree exactly. Let A be adjacency of the induced box graph of the fourteen neighbors and M=14I−A. The missing neighbor coefficient sum per row is the same across orientations after translation averaging. Summing over orientations gives
$$D=w^T M w/(3Q),\qquad H^2\ge[\rho\lambda_L-a(\beta)D]H.$$
In particular a sufficient threshold for λ_L is a(β) D/ρ. A strict margin is required. Under the hypotheses of Volume XXIX pp. 36–39 this implies a fixed-mesh energy bound by the projection sweep, for example arsinh(√margin/14) in lattice time units at stride one.

The optimal profile within this comparison is proportional to M⁻¹1. Indeed D/ρ=3L⁴(wᵀMw)/(1ᵀw)². The Dirichlet form is positive definite because every component reaches a missing edge. Cauchy–Schwarz gives the optimum 3L⁴/(1ᵀM⁻¹1). The minimizing vector is positive by the killed walk expansion and symmetric by uniqueness. We use explicit weights below so the certificate requires no large numerical linear solve.

## 659 · Integer profiles for displaced links

For k=1,…,L put n=L+1, u=k(n−k), q_k=u(5n²−6u), r_k=u(25n²−42u), p_k=q_k+q_{k+1}, extending q by zero. Use p along the oriented link axis, q along both transverse spatial axes and r in time. Set
$$C(v)=\sum_k v_k v_{k+1}/\|v\|^2,\qquad R(v)=(\sum_k v_k)^2/(L\|v\|^2).$$
Then
$$D=14-4C(q)-2C(r)-2\|p\|^2/\|q\|^2,\qquad
\rho=R(q)^2 R(p) R(r).$$
There are four parallel spatial neighbors and two temporal ones. For each transverse orientation j the perpendicular displacements are 0, e_i, −e_j, e_i−e_j. Their summed overlap separates into two copies of the inner product of p with q+q shifted forward, giving the stated norm ratio. All shifts use zero extension. For the asymptotic order, normalized smooth one-dimensional samples have squared first differences O(L⁻²) relative to squared norm, including the endpoints. Also ‖p‖²=2‖q‖²(1+C(q))−q₁² and q₁²/‖q‖²=O(L⁻³). The R factors tend to positive constants by Riemann sums. Thus D/ρ=O(L⁻²).

At β=1 the following numbers are rounded strictly upward by exact integer comparison with D/(ρ√12).

| L | Sufficient ordinary gap threshold |
|---:|---:|
| 4 | 0.791864 |
| 8 | 0.276662 |
| 12 | 0.140402 |
| 16 | 0.084809 |
| 24 | 0.040621 |
| 32 | 0.023754 |
| 48 | 0.010985 |
| 64 | 0.006306 |

Changing L changes the unknown λ_L. These are thresholds, not measured gaps. At L=32, D≈0.053280047 and ρ≈0.647523137. The new threshold is over 18 times smaller than 223/512. The accompanying Python file checks the formulas independently by enumerating the neighbor graph for L=2 through 6.

## 660 · Uniformity under pinning near the pointwise crossing

A separate small-coupling result uses 652. Let M₀=max D_a for the exact fourteen-correlation row of 650, not the graph matrix M. Let c₀=β/(2+√(4+36β²)) be a uniform lower bound per neighbor. Let η denote the strict three-update margin from 652. At a positive crossing M₀=1 that result gives η>0. For clarity, it uses the three auxiliary parallel links at offsets 2y, y+z, y−z from an x-link. These are nonneighbors of the center, and their conditional averaging improves the maximum. The argument below depends on that strict margin.

Pin any subset of sites. Let k_i be distance to a pinned site, infinity if none, and s=c₀/2. Give pinned sites weight zero, sites at distance one weight 1−s, sites at distance two weight 1−s² and all others weight one. For unpinned neighbors use the conditional pair bound with coefficients c_ij w_j/w_i and c_ij w_i/w_j on the two residual squares. To see this, on the centered sum of the two retained subspaces the residual ranges have angle bounded by c_ij (the same two-projection decomposition as XXIX p. 38). Apply weighted Young there. On its orthogonal complement both residuals are the identity and the cross term is positive.

The remaining coefficient at i is 1−Σ_j c_ij w_j/w_i, where a pinned neighbor contributes zero. At distance one its numerator after multiplying by w_i is at least 1−M₀+c₀−s. At distance two it is at least 1−M₀+c₀s−s². At larger distance it dominates 1−D_i and all three auxiliary sites are available. The positive commuting terms in H² supply their ordered residual costs as in XXIX p. 62. Thus every pinned domain has gap at least
$$\gamma=\min(\eta,1-M_0+c_0^2/4)$$
whenever positive. This extends by continuity to a neighborhood of the crossing, including some M₀>1. It gives no such assertion at β=1.

## 661 · From pinning to a spatial shell estimate

For bounded f,g in such a domain with supports separated by graph distance l≥1 and P_t=exp(−tH), integrate the derivative of Cov(f,P_tg). The remainder is bounded by exp(−γt) osc(f)osc(g)/4. Each integrand term is ⟨h_i f,h_i P_s g⟩, with i in the support of f. A discrepancy initially at i can influence g only through a time-ordered path of updates. Couple the rate-one clocks and use identical draws when the incident data agree. A prescribed path of k updates has expected ordered occurrence count s^k/k!, and there are at most 14^k paths from i. Thus the oscillation at i of P_s g is at most
$$\operatorname{osc}(g)\sum_{k\ge l}(14s)^k/k!\le\operatorname{osc}(g)e^{14es-l}.$$
With t=l/(28e) this gives
$$\frac{|\operatorname{Cov}(f,g)|}{\operatorname{osc}(f)\operatorname{osc}(g)}
\le |\operatorname{supp} f|e^{-l/2}/(14e)+e^{-\gamma l/(28e)}/4.$$
For a fixed local reading f pin the exterior of a graph ball of radius R around its support. Move pinned values along geodesics of length ≤π. The derivative of the conditional mean is covariance with the log-density derivative. Each crossing incidence costs oscillation at most 2πβ, with support at distance at least R from f. Only polynomially many incidences occur for fixed support on the four-dimensional grid. Integrating shows that the range of exterior predictions decays exponentially up to that polynomial, hence so does their centered squared norm. This suffices for summability of dyadic shells for fixed local readings in this regime. It does not give the required uniform starting amplitude for a scale-dependent family on p. 14l.

## 662 · What the two endpoints explain

Now use Draft 18, Appendix I.6. Work at fixed spatial volume in the stationary Wilson vacuum. A centered gauge-invariant unit reading f on the middle spatial slice defines F=f(X₀). Let Z=(X_{−b},X_b) and G=F−E[F|Z]. At time zero centers have spatial coordinates bk and eight colors given by the three parities of k. Each spacetime block contains all links beginning within coordinate distance b−1 of the center. Use compatible periods as on p. 303. Let Π_c be conditional expectation off the whole color and Q_c=I−Π_c. Both endpoints are preserved, so
$$r_8(f)=\sum_c\|Q_c F\|^2=\sum_c\|Q_c G\|^2,\qquad d_8=\inf_f r_8(f).$$
Define κ as the norm of f↦E[F|Z] on this centered physical space and λ_mid as the infimum of r₈(f)/‖G‖² for nonzero G. Then
$$\lambda_{mid}(1-\kappa^2)\le d_8\le8(1-\kappa^2),\qquad \lambda_{mid}\ge d_8.$$
The inequalities follow by contraction and taking infima. If a nonzero reading is exactly determined by Z then d₈=0. On the compact fixed lattice full support rules out that degeneracy. Thus two distinct uniform estimates are needed in this factorization.

## 663 · The nonlinear part of endpoint prediction

Write T for the reversible physical vacuum transition at stride b. The orthogonal projection JF onto additive endpoint readings is
$$JF=h(X_{-b})+h(X_b),\qquad h=T(I+T^2)^{-1}f.$$
Condition on either endpoint to check the normal equations h+T²h=Tf. Gauge invariance makes the endpoint predictions physical. Write Nf=E[F|Z]−JF. Orthogonality yields
$$\|G\|^2=\langle f,(I-T^2)(I+T^2)^{-1} f\rangle-\|Nf\|^2.$$
For an eigenfunction with stride eigenvalue exp(−bE) the first term is tanh(bE). Consequently d₈≤8 tanh(bΔ) at the spectral threshold, or
$$\Delta\ge b^{-1}\operatorname{artanh}(d_8/8).$$
The sign of the nonlinear correction matters. Dropping it gives an upper bound on the residual and cannot supply the lower bound required in 662. Controlling only T would also risk assuming the very gap under investigation.

## 664 · A recursive certificate for discarded modes

Let U embed the centered physical slice into spacetime, Af=(Q_c Uf)_c and K=A* A≤8I. The desired d₈ is the bottom of K. Let D_i be orthogonal differences of nested observation spaces, including the terminal retained space, summing to I. For each g in the i-th space seek z=(z_c) with Q_c z_c=z_c,
$$\|g-A^*z\|\le r_i\|g\|,\qquad \sum_c\|z_c\|^2\le B_i\|g\|^2.$$
Duality gives ‖D_i f‖≤√B_i ‖Af‖+r_i‖f‖. Sum in the Euclidean norm over i. If Σr_i²<1, then
$$d_8\ge(1-\sqrt{\sum r_i^2})^2/\sum B_i.$$
No inversion or prior gap is assumed. If each error stays in its own space with r_i<1, recursively lift that error. Summing the geometric series gives exact lifts of cost B_i/(1−r_i)². With exact lifts and a finite total cost, K is invertible and the minimum lift cost of g is ⟨g,K⁻¹g⟩, attained by AK⁻¹g. This is the inverse compression of Appendix F.4.

For a finite orthogonal splitting into nonzero spaces one can subtract the common baseline. Put a_i=‖D_iK⁻¹D_i‖. Apply the triangle inequality to (K⁻¹−I/8)^{1/2}ΣD_i f and Cauchy–Schwarz to its sum of norms. Then
$$1/d_8\le1/8+\sum_i(a_i-1/8).$$
This formula requires an inverse. The preceding approximate-lift test is the independent route to positivity.

## 665 · One whole patch of nonlinear observations

Let x consist of k spatial links on the central slice covered by one color. Write s for all remaining links of the slice and y for everything off the slice, including temporal links. In the law conditional on s only the 2k incident temporal plaquettes couple x with y. The log cross-ratio between two x values and two y values is at most 8β_t k. Thus the conditional maximal correlation is at most tanh(2β_t k). Indeed two rows with log ratio oscillation D have total variation at most tanh(D/4) by optimizing the likelihood ratio with mean one at its two extrema. Apply this in both directions and iterate the composed conditional operator on bounded centered functions, then use the spectral theorem and density. It suffices to keep the finitely many y links entering those interactions.

The exterior of the color is contained in (s,y). Consequently
$$\|Q_c Uf\|^2\ge E\operatorname{Var}(f|s,y)\ge\operatorname{sech}^2(2\beta_t k)E\operatorname{Var}(f|s).$$
For physical g with E[g|s]=0 this supplies an exact lift of cost at most cosh²(2β_t k)‖g‖². Define the linear functional Af↦⟨g,f⟩, bounded by the displayed estimate, and use Hilbert space representation on the closure of the range. The constant depends on patch size, which prevents naive iteration over an entire volume.

## 666 · Signed plaquettes without a volume factor

Fix b=2, spatial periods divisible by four and at least eight. Assign each positive spatial link of slice zero to the block centered at the lower even corner of its starting vertex. At most 24 links are assigned per block. For arbitrary real weights set
$$f_a=\sum_p a_p(v_p-Ev_p),\qquad v_p=1-\operatorname{Re} U_p$$
over spatial squares at time zero. Define μ=e^{−2(4β_s+2β_t)}/4. Conditional on all other links, a quaternion has covariance at least μI by density minorization against Haar and the variational formula for variance.

Fix a spatial link x. The part of f_a varying with x is linear with coefficient, up to sign, Σ_{p containing x} a_p v_{p,x}, where each v_{p,x} is a unit staple vector. Freeze all links except the four parallel links opposite x in these squares. No pair of them shares a square. The conditional law is a product, and the staples are their orthogonal transforms. Each has covariance trace at least 4μ. Therefore
$$E\operatorname{Var}_x f_a\ge4\mu^2\sum_{p\ni x} a_p^2,\qquad
\sum_x E\operatorname{Var}_x f_a\ge16\mu^2\sum_p a_p^2.$$
Here Var_x conditions on everything except x. The two successive conditionings are applied to a variance and then to its coefficient norm, not identified with each other.

For a fixed color condition on its exterior. Blocks have a product law. Distinct blocks in the color are separated by at least two coordinate steps along some axis, whereas the starting vertices of the links in a plaquette differ by at most one in every coordinate. Thus each plaquette touches at most one block of this color. Conditionally, f_a is a constant plus a sum of independent one-block functions. The sum over all blocks of the expected individual conditional variances is therefore exactly r₈(f_a). The variance of each individual block dominates that of each assigned link after expectation. Combining gives
$$\boxed{r_8(f_a)\ge (16\mu^2/24)\sum_p a_p^2.}$$
This holds for signed coefficients with no assumption on cancellations. The normalization is coefficient norm, not the variance of f_a.

## 667 · Normalize all side-two patterns in coupling average

Use a periodic spatial torus of dyadic side at least eight. Partition it into M cubes of side two. Define X_j as the sum of v_p inside cube j with half weight on shared faces. Write V=Σ_j X_j and f_c the centered sum with coefficients c_j. The number of squares per slice is 24M. There are twelve strictly internal squares per cube, so Σ a_p²≥12Σ c_j². Hence
$$r_8(f_c)\ge (2\mu^2)\|c\|^2.$$

Here is the spatial reflection step in this Euclidean model. Begin at finite even time period with the entire spacetime Wilson measure. Reflection through opposite spatial vertex planes fixes the tangential links there and inverts reflected normal links as their orientation reverses. Conditional on those planes, the two halves are independent mirrored laws. No elementary square has vertices strictly on both sides. Cauchy–Schwarz for the two half sums of c_j X_j at time zero bounds their exponential moment by the geometric mean of the two moments obtained by copying either half across the planes. Shared plane contributions retain their half weights.

For completeness, fix real t and take the log moment of exp(tΣ c_j X_j) minus the average of the log moments for the M constant patterns c_j. This difference is at most the mean of its two reflected values, since the subtracted terms average exactly. Maximize it over patterns from the finite alphabet of input coefficients. Both reflections of a maximizing pattern are maximizers. Starting with one cube, reflect an already constant rectangular region across its end face to double its length in one direction, choosing the copied half that contains the region. On the dyadic torus iterate to fill every direction. A constant maximizer has difference zero. Differentiating the resulting inequality twice at zero gives
$$\operatorname{Var}(f_c)\le \|c\|^2\operatorname{Var}(V)/M.$$

Let W be V summed over T time slices. By positivity of the Wilson transfer matrix, correlations of V with its time translates are nonnegative after centering. In the finite trace they are sums of squared matrix elements of the centered multiplication operator with nonnegative transfer eigenvalue factors. Hence Var V≤Var W/T. Use the positive Wilson transfer setting of Draft 18, pp. 304 and 318. At fixed β_t the derivative of E W in β_s is −Var W. For 0≤u<v, W lies in [0,48MT], so
$$\int_u^v \frac{\operatorname{Var}(V)}{M}\,d\beta_s\le48.$$
Write μ_* for μ at β_s=v. Passing to the stationary vacuum at fixed spatial volume by the transfer limit and Fatou on the last inequality gives
$$\boxed{\int_u^v\sup_{c\ne0}
\frac{\operatorname{Var}(f_c)}{r_8(f_c)}\,d\beta_s
\le24/\mu_*^2.}$$
The spatial variance inequality passes at fixed coefficients by the same limit and then for all coefficients by continuity. The loss bound 666 applies directly to the vacuum Gibbs conditionals. All constants are independent of the spatial volume. The normalization v_p here is half that of F.10. Both variance and loss scale quadratically.

## 668 · What this result cannot exclude

For each volume the set where the restricted normalized loss is below ε has length at most 24ε/μ_*². This estimate does not furnish a common good set across infinitely many volumes, nor a result at a specified coupling. A slow state can also lie orthogonal to the entire observation family. For example a positive diagonal form with entries 1 and η on two orthogonal components has unit loss on the first and bottom η on the whole space. Letting η decrease defeats any unrestricted inference. This is an abstract check on the implication, not a Wilson counterexample.

## 669 · Next comparisons and independent checks

1. For the raw box branch the target is λ_L>a(β)D/ρ at some L uniformly in the exterior. A single carefully bounded low Rayleigh quotient can invalidate a particular size. Even decisive failure for that size leaves other sizes open.
2. For physical observations a concrete next target is to construct the lifts of 664 on the orthogonal complement of the block readings. The bound of 667 alone controls the direct form on the retained span. Estimating its effective inverse also requires controlling mixed terms. The exact lift in 665 works for a patch but its cost grows with k.
3. For spatial scaling the constants in 660–661 must survive changing parameters, with the required initial amplitudes. The strong-coupling result does not establish that.

The attached script tests integer profiles, neighbor offsets, interval rounding and side-two block geometry. The proofs are analytical proposals, without formal verification or external review. The raw fixed-spacing comparison, the stationary physical-slice test and construction of a nontrivial continuum field are separate obligations. No continuum mass gap is asserted.

### Internal references

- A Mathematical Theory of Puzzles and Intelligence, Draft 18, revision 50, printed pp. 14l, 14u, 225, 276–282, 301–306a, 318 and 326.
- Periodic Wilson Time XXIX, Wilson Influences, pp. 36–39, 61–66.
- Yang–Mills 650–653, sections 650, 652 and 653. The pinning argument in 660 inherits the three-update lemma from 652. The finite-size threshold in 659 is independent of it.

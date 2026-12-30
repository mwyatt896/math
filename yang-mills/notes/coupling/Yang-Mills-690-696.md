# How often can a Wilson box fail?

**Yang–Mills · 690–696 · 18 December 2026**  
Analytical research draft for review, continuing 682–689

At unit coupling and stride one we give two alternatives to enumerating all pinned configurations. In the first, bad exterior data are allowed if a single sweep of distant exterior sites makes them sufficiently rare. In the second, a trace of a closed sequence of updates tests a whole distribution of boundaries. We also improve the mesh used in the previous deterministic comparison.

**Status.** The criteria and their numerical implications are derived here. We have not proved the required probability or trace bounds for the interacting unit-coupling model. In particular the lower bounds in the table are conditional.

## 690 · Round the exterior without a first-order loss

Use the raw periodic model of 677 with all spatial and temporal couplings one. Every free site is one oriented spatial link at one time. The auxiliary operator is the sum H of heat-bath residual projections h_i, with rate one per site. In a pinned box let λ(ω) be its gap above constants when the exterior is ω. All gaps use the same sum normalization.

Conjugate by the square root of the normalized box density to product Haar space. Each h_i is I minus a fiberwise rank-one projection P(h) with unit vector
$$\phi_h(x)=\exp(h\cdot x/2)/\sqrt{Z(h)},\qquad Z(h)=\int\exp(h\cdot x)dx.$$
Here h is the sum of six unit field vectors. The one-link covariance bound of 654 is Cov_h(X)≤I/4. For a unit direction u put Y=u·(X−E_h X). Differentiation gives
$$\phi'=Y\phi/2,\qquad \phi''=(Y^2/4-E_hY^2/2)\phi.$$
Consequently ‖φ′‖≤1/4 and ‖φ″‖²=E_h Y⁴/16≤1/16 since |Y|≤2. Thus ‖P′‖≤1/4 by orthogonality and ‖P″‖≤2/4+2/16=5/8. The norm of a projection change is at most the field displacement divided by four. This also proves continuity of λ by the second min–max value in a common Hilbert space.

For a chord d-net on the unit sphere let c=1−d²/2, 0<d<1. The convex hull of the net contains the ball of radius c, since its support in each unit direction is at least c. Independently round each pinned quaternion x to net values with mean cx. The sampled point need not be the nearest one. Its mean squared displacement is d².

For fixed values of the other free links, write Δ for the change of the field at site i and k_i for the number of pinned incidences in its six incident factors. A pinned link occurs at most once in that list. A staple with j pins has mean equal to c^j times its old value by independence and real multilinearity, including inversion on unit quaternions. Distinct staples have disjoint pins. Hence
$$|E\Delta|\le k_i d^2/2,\qquad E|\Delta|^2\le k_i d^2+k_i^2d^4/4.$$
The variance estimate uses 1−c^{2j}≤jd². These bounds are uniform over the free variables.

Take the original normalized vacuum vector and an orthogonal unit approximate gap vector. The second min–max value after rounding is bounded by the trace on this two-plane because the operator is positive. On the original vacuum each residual costs at most E|Δ|²/16 by the squared projection difference. On the other vector the expected increase is at most |EΔ|/4+5E|Δ|²/16 by Taylor expansion fiberwise. Taking the approximation error to zero gives
$$\boxed{\lambda(\omega)\ge\min_{\nu\text{ on net}}\lambda(\nu)
-\tfrac12 d^2\sum_i k_i-\tfrac3{32}d^4\sum_i k_i^2.}$$
The direction follows because the expected rounded gap is at least the net minimum. The two-plane argument handles the change of vacuum without dividing by a small gap.

## 691 · Boundary counts and the net target

For an i-oriented link starting at x∈{1,…,L}⁴ put I=1{x_i=L} and t=1{x₄=1 or L}. In each transverse direction j the forward and backward squares contribute I+1{x_j=L} and 3·1{x_j=1}+I·1{x_j>1}. Summing these and t yields
$$\sum k_i=3(14L^3-2L^2),\quad \sum k_i^2=3(38L^3+118L^2-22L).$$
For L=32 the sums are 1,370,112 and 4,095,936. Use h=1/64 for the interior cells and degree-six quadrature as in 687. If the discrete node gaps at the net exteriors are at least 0.008370, then 684 and 687 give continuous gaps above 0.00789690 on the net. With **d=0.000007**, the new rounding loss is below 0.000033568 and every pinned gap exceeds 0.0078633. This clears 686's sufficient threshold 0.007859. The allowed net radius is 700,000 times the conservative value in 688. This comparison does not make the full enumeration practical.

## 692 · Keep the positive terms discarded in 685

Here is an alternative that uses no boundary net. Work on a periodic lattice with periods greater than 2L+4 and L=32. Use the two-product profiles of 685. In brief, on coordinates k=1,…,32 set u=k(33−k), q_d=u(33²−du) for d=0,2 and p_d(k)=q_d(k)+q_d(k+1) for k<32, p_d(32)=0. For each orientation multiply p_d in its direction and q_d in the other three coordinates. Add the products with weights 1 and 12. Write w_{Ba} for the resulting scalar weight of site a in translate B, S for the sum per orientation and Q for the sum of squares. Multiply by unit orientation vectors with the common inner product chosen in 685 to make all neighboring normalized overlaps α. Denote all normalized overlaps by k_ab (distinct from the pin counts in 690). Let L_op be the sum of translated vector operator squares divided by Q. As in 685–686,
$$\alpha\simeq0.9948737083,\qquad \rho\simeq0.6523067714.$$
For a real test function f put g_a=h_a f and E=⟨f,Hf⟩=Σ_a‖g_a‖²>0. Keep every commuting term:
$$\alpha\|Hf\|^2+(1-\alpha)E=\langle f,L_{op}f\rangle+T,$$
$$T=\sum_{a\ne j,\ a\not\sim j}(\alpha-k_{aj})\|h_jg_a\|^2\ge0.$$
This is an ordered sum, since commuting residual projections have inner product equal to the squared norm of their product. Set x=T/E.

Call a box good when its pinned gap, given the actual exterior, is at least s. Let χ_B be the indicator of failure. Define
$$b=\frac1{SE}\sum_{B,a}w_{Ba}\,E_\mu[\chi_B|g_a|^2].$$
Here μ is the periodic Gibbs law. This weights failures by the energy of the particular test. It cannot be replaced by their unconditional frequency.

In the Cauchy–Schwarz argument of 686 insert the good-box indicator, which commutes with every update in the box. The scalar product sum in the common vector direction retains the fraction 1−b, because ⟨f,(1−χ_B)h_a f⟩=E_μ[(1−χ_B)|g_a|²]. The squared norms of the good-box kernel-complement projections on f sum to at most L⁴E/s. The weighted-square side can only decrease with the indicator. Thus
$$\langle f,L_{op} f\rangle/E\ge\rho s(1-b)^2.$$

## 693 · Resample the distant part of the exterior

For each pair B,a with positive weight choose a deterministic ordered list of distinct exterior sites touching B at periodic vertex sup-distance at least R from a. Only sites in factors meeting B are needed. The list may include all such sites. Use any fixed order independent of the field. Let D_{Ba} be the product of their heat-bath expectations, in the convention that D_{Ba}*χ_B is the failure probability for the chosen sweep. No mixing assumption on that sweep is made.

**Probability hypothesis.** For each a, almost surely,
$$\frac1S\sum_B w_{Ba}D_{Ba}^*\chi_B\le p.$$
It is sufficient, but stronger, to require each sweep to fail with probability at most p for every starting field. The averaged version permits some translations to fail identically.

For any product D of orthogonal projections P_j and any g,
$$\|g-Dg\|^2\le\sum_j\|(I-P_j)g\|^2.$$
Indeed with successive iterates g_j, put L₀=‖g‖²−‖Dg‖²=Σ‖g_{j−1}−g_j‖². Telescope ⟨g,g−Dg⟩, projecting g onto each residual range in its summand. Cauchy–Schwarz gives 2 Re⟨g,g−Dg⟩−L₀≤2√(L₀Σ‖(I−P_j)g‖²)−L₀. Complete the square. The projections need not commute.

Use the triangle inequality in the weighted direct sum to split g_a into D_{Ba}g_a and its change. Jensen's inequality for the Markov kernel bounds the first piece after restriction to bad boxes by √p in normalized norm. The second is controlled by the residual sum above. For each ordered pair a,j let m_aj be the sum of w_{Ba}/S over boxes whose list uses j. If α−k_aj≥c m_aj on all used pairs, then
$$\boxed{\sqrt b\le\sqrt p+\sqrt{x/c}.}$$
All used pairs commute for R≥2. This argument is why the condition can involve a full ordered boundary sweep instead of a single independent class.

## 694 · Charge each boundary site only where it occurs

For a fixed pair of vertices the exterior site j must be exactly one step outside at least one coordinate interval of the translated box. For each axis the sign of displacement fixes the possible end. At most four coordinate events suffice. Within each separable product the maximum one-coordinate mass is at most 1/21. If distance is exactly two, that coordinate must be among the two extreme positions at either end and has mass at most 1/54. These bounds persist in the positive mixture. Therefore m_aj≤4/21 generally and ≤4/54 at distance two.

At distances ≥2,3,4,8 the respective normalized overlap bounds are 0.991, 0.974, 0.950, 0.810. The script checks the one-dimensional correlation at all shifts divided by its zero-shift value for each ordered profile pair. In the other axes zero shift maximizes the correlation. Sum the products with positive coefficients and use the orientation factor ≤1 and zero-shift overlap ≤1. For R=2 take c to be the smaller of (α−0.991)54/4 and (α−0.974)21/4. For larger R take (α−cap)21/4.

Write y=ρs and z=2y(1−p). The tangent inequality for (1−b)² at p and 693 give
$$x+y(1-b)^2\ge y(1-p)^2+(c-z)v^2-2z\sqrt p\,v,
\qquad v=\sqrt{x/c}.$$
If c>z, complete the square to obtain the conditional global gap
$$\boxed{\gamma_{raw}\ge\frac{y(1-p)^2-z^2p/(c-z)-(1-\alpha)}{\alpha}.}$$
Use the spectral theorem on H²≥γ_raw H and the constant kernel. With s=0.010 the following are alternative sufficient hypotheses, each giving the listed consequence.

| Minimum sweep distance R | Allowed weighted failure probability p | Guaranteed raw gap above |
|---:|---:|---:|
| 2 | 0.08 | 0.000109 |
| 3 | 0.10 | 0.000016 |
| 4 | 0.10 | 0.000096 |
| 8 | 0.11 | 0.000025 |

A larger R leaves more sites unrefreshed. The hypotheses in the different rows are not interchangeable. The table establishes no actual failure probability.

## 695 · A scalar test for failure

A box has N=3L⁴ sites. At fixed boundary ω write H_ω for the pinned sum, P=I−H_ω/N for one uniform random-site update, and D for one full ordered sweep inside the box. For an integer m≥0 define
$$Z_m(\omega)=\operatorname{Tr}(D^*P^{2m}D)-1.$$
This is the squared Hilbert–Schmidt norm of P^mD on centered functions. It is nonnegative. The full sweep has a bounded density against product Haar since each site is drawn exactly once, with conditional density at most exp(12) at unit coupling. The pinned stationary density is bounded above and away from zero uniformly in ω at fixed N. Therefore D is Hilbert–Schmidt with a uniform finite bound. The trace can be computed by integrating the diagonal of the closed update kernel against product Haar: in the composition of the two square-integrable kernels the stationary density factors cancel. Equivalently average over the 2m random-site choices between the two opposite sweeps, integrating all intermediate draws with the final state identified with the initial state. There is no unknown stationary normalizer in these update densities.

For 0<s<1/2,
$$\lambda(\omega)<s\quad\Longrightarrow\quad
Z_m(\omega)\ge (1-2s)^2(1-s/N)^{2m}=:B_m(s).$$
Choose a centered unit vector f in the nonzero spectral subspace of H_ω below s. The telescoping estimate from 693 gives 1−Re⟨f,Df⟩≤√s √(1−‖Df‖²). Writing a=Re⟨f,Df⟩ and using ‖Df‖≥|a| gives a≥(1−s)/(1+s)≥1−2s. Thus the projection of Df back to that subspace has norm at least 1−2s. P^m acts there with eigenvalues at least (1−s/N)^m in spectral order. The Hilbert–Schmidt norm dominates this test. No gap eigenvector need be assumed.

Consequently in 693 one may replace χ_B by min(1,Z_m/B_m(s)) evaluated on the exterior. This is a sufficient scalar comparison for the sweep hypothesis. The clipping matters when a few bad boundaries have very large traces. Neither sampling a few fields nor computing an unconditional mean proves that hypothesis.

## 696 · A single averaged trace can also test the worst boundary

Let ν be independent normalized Haar measure on the finitely many relevant pinned links. Let λ_* be the minimum pinned gap. For L=32 it suffices to resolve the gap below 1/2. Define
$$J_m=\int Z_m(\omega)d\nu(\omega).$$
Then
$$\boxed{\min(\lambda_*,1/2)=
N\left[1-\lim_{m\to\infty}\left(J_m+(1-1/(2N))^{2m}\right)^{1/(2m)}\right].}$$
Indeed P is positive and has centered norm 1−λ(ω)/N. The uniform sweep bound gives J_m≤C_N(1−λ_*/N)^{2m}. If λ_*<1/2 then for any s strictly between λ_* and 1/2 continuity gives a positive Haar measure of boundaries with λ<s. Apply 695 there, take roots, then decrease s to λ_*. If λ_*≥1/2 the added term gives the limit directly. This is an exponential-rate identity at fixed N. It is not an interchange of temporal and spatial limits.

There is also a finite sufficient test. Let M be the number of pinned coordinates. In a chord ball of radius d in every coordinate about a minimizing boundary,
$$\sqrt{\lambda(\omega)}\le\sqrt{\lambda_*}+d\sqrt{\sum k_i^2}/4.$$
Stack the conjugated residuals as a single operator. Its second variational singular value is the square root of the gap. Apply the norm triangle inequality on trial two-planes and the projection difference estimate in 690. The product ball has mass
$$v_d=[(\theta-\sin\theta\cos\theta)/\pi]^M,\quad \theta=2\arcsin(d/2),$$
by integrating the spherical angle density. Thus for 0<q<s<1/2 with √q+d√(Σk_i²)/4≤√s,
$$J_m<v_d B_m(s)\quad\Longrightarrow\quad\lambda_*\ge q.$$
For example one can take q=0.007859 and s=0.010 with d=0.00002 at L=32. This removes the explicit exterior list but the small volume factor and subtraction of one from the trace can demand extreme precision.

### Remaining work and scope

The most permissive route need not establish the worst-boundary estimate. It can instead bound the weighted probability in 693. Either successful route would supply the raw comparison for 679 at fixed lattice spacing. Uniform scaling, continuum existence and the physical continuum gap remain open. No unconditional success at unit coupling is claimed.

The companion script verifies the shifts, charge bounds, incidence sums, rounding and conditional constants with rational arithmetic and tests the sweep trace on a finite binary model. The analytical proofs have not been formally verified. Internal references are Yang-Mills-654-669.md §654, Yang-Mills-675-681.md §§677–679, and Yang-Mills-682-689.md §§684–688.

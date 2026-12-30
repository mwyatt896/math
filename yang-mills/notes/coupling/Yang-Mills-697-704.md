# When the trace is too small to use

**Yang–Mills · 697–704 · 18 December 2026**  
Research draft for review · Raw periodic Wilson time, unit coupling and stride one

The finite test in 696 at its stated numerical parameters cannot pass with 10¹³ or fewer random single-site updates in each half of the trace. That is a limitation of the test. We give a different comparison in which two conditional failure probabilities can contribute together, and a filter whose spectral interval has length at most 60 even though the box contains 3,145,728 sites. In the last section a single scalar integral separates two hypotheses about the worst gap. We do not evaluate that integral or prove the failure probabilities.

### Notation

Use the raw SU(2) lattice of 675–696 with positive orientations, temporal gauge, fixed exterior ω and L=32. There are N=3L⁴ free spatial link-time sites. For the conditional Gibbs probability π, let Q_i be conditional expectation off site i, h_i=I−Q_i, H=Σ h_i, λ=gap H and P=I−H/N. The gap is for a sum with unit rate at each site. Write D for an ordered product of the Q_i, each used exactly once. All operator norms and orthogonality in a box use L²(π). The one-link density is proportional to exp(h·x) on unit quaternions, with |h|≤6. Distinct sites sharing no interaction have commuting updates.

## 697 · A lower bound on the cost of the old test

For the trace Z_m=‖P^mD‖² on the centered space in Hilbert–Schmidt norm, choose i whose factor Q_i acts last on functions. All earlier factors fix a centered, normalized linear coordinate f of X_i. Thus Df=Q_i f=(I−H)f. Write δ=‖Q_i f‖², so ⟨f,Hf⟩=1−δ. On [0,N] the function (1−x)₊²(1−x/N)^{2m} is convex: on [0,1] the factors are nonnegative, decreasing and convex, and the continuation has matching derivative at one. Spectral Jensen gives
$$Z_m\ge\|P^m Df\|^2\ge\delta^2 (1-(1-\delta)/N)^{2m}.$$

**Uniform floor.** Choose a free temporal neighbor Y of i. Before centering and normalizing, the conditional mean of u·X_i for a unit vector u is a function of Y of the form g(Y)=u·∇log Z(A+Y) with |A|≤5 and Z the one-link normalizer. Hold everything except Y fixed. Along a chord in direction u its derivative is a tilted variance, at least exp(−12)/4 because every tilted density in question dominates exp(−12) times Haar. Under Haar, reflecting y across u-perpendicular gives |g(y)−g(Ry)|≥2|u·y| exp(−12)/4. The mean squared difference is at most four times the variance, and the Haar second moment of u·y is 1/4. Thus the Haar variance is at least exp(−24)/64. The actual conditional law of Y costs at most another exp(−12) by the same minorization. Total variance and normalization of the original coordinate give δ≥exp(−36)/64.

Consequently the Haar boundary average J_m satisfies
$$J_m\ge e^{-72}(1-1/N)^{2m}/4096.$$
The certificate in 696 asks for J_m below the product cap mass times a number at most one. Even the two time faces contain 6L³ independent Haar pins in this reference average. A single cap of chord radius d=1/50000 has mass at most d³. Therefore it is necessary that
$$m>\frac{18L^3\log(50000)-72-\log(4096)}{-2\log(1-1/N)}>10^{13}.$$
For the last inequality use log(50000)>10.819, log(4096)<9 and −log(1−1/N)≤1/(N−1). This applies to that finite certificate and sweep length only. It is not a lower bound on all algorithms or on the physical relaxation time.

## 698 · Use several gap thresholds together

We recall just the inputs from 685–694. On the surrounding periodic system put E=⟨f,H_global f⟩>0. The matched overlaps of the side-32 profiles give constants α≈0.9948737083 and ρ≈0.6523067714 and an exact identity
$$\alpha\|H_{global}f\|^2/E+1-\alpha=\langle f,L_{op}f\rangle/E+x,$$
where x≥0 is the normalized sum of the unused commuting terms. For distance at least four the charge constant c=(α−0.950)21/4 exceeds 0.2355. In each translate B let λ_B be its gap given the actual exterior. For each center a use one deterministic sweep of distinct exterior sites at distance ≥4 from a, as in 693. Let p_i bound, almost surely for every a, the normalized profile-weighted average over translates of the post-sweep probability of λ_B<s_i. These bounds are conditional on starting data. An unconditional average will not suffice.

For 0=s₀<s₁<⋯<s_k let b_i be the residual-energy fraction on failing boxes, as in 692. Then √b_i≤√p_i+√(x/c) by 693. Define
$$y_i=\rho(s_i-s_{i-1}),\qquad z_i=2y_i(1-p_i).$$
The crucial point is to split the pinned gap **before** Cauchy–Schwarz. On a fixed exterior let E_B be the ordinary local energy of f and E_{w,B} its profile-weighted energy. Project the vector-weighted operator along the common bisector as in 686. The squared norm on that fiber is at least the squared bisector factor times λ_B E_{w,B}²/E_B, taking zero when E_B vanishes. Indeed the operator annihilates constants on the fiber and the variance there is at most E_B/λ_B. Now insert
$$\lambda_B\ge\sum_i(s_i-s_{i-1})1_{\lambda_B\ge s_i}.$$
For each term Cauchy–Schwarz over translates and exteriors bounds the sum of E_{w,B}²/E_B on passing boxes from below by [SE(1−b_i)]²/(L⁴E), with S the profile sum. After normalization this gives ⟨f,L_op f⟩/E≥Σ y_i(1−b_i)². The positive remainder x enters only once.

Use the tangent inequality for (1−b_i)² at p_i. Set v=√(x/c). The resulting quadratic has constant Σ y_i(1−p_i)², linear coefficient −2Σ z_i√p_i and leading coefficient c−Σ z_i. Completing the square when this last coefficient is positive gives
$$\boxed{\gamma_{raw}\ge
\frac{\sum_i y_i(1-p_i)^2-
(\sum_i z_i\sqrt{p_i})^2/(c-\sum_i z_i)-(1-\alpha)}{\alpha}.}$$

**Example of sufficient inputs.**

| Pinned threshold | Allowed weighted conditional failure |
|---:|---:|
| 0.0075 | 0.02 |
| 0.0120 | 0.40 |

Together these imply γ_raw>0.000574. Separately even the expressions ρs_i(1−p_i)² fall below 1−α for both rows. This example demonstrates a gain from combining conditions. It provides no empirical or analytical estimate of the two actual failure rates.

## 699 · Compress the spectral interval with six update groups

Partition the free sites by orientation and parity of the sum of time and the two transverse coordinates. In each of the six classes j no two sites share a face or electric edge, so their projections commute. Write H_j=Σ_{i in j} h_i. For 0<t≤1 set
$$F_t(0)=0,\quad F_t(k)=\frac{k}{1+t(k-1)}\ (k\ge1),\qquad G_t=\sum_{j=1}^6 F_t(H_j).$$
The class spectra are nonnegative integers. Thus G₁≤G_t≤H and G_t≤(6/t)I. Each F₁(H_j) is the residual of the entire class update. For 0<t<1, I−tF_t(H_j) is itself Markov: its eigenvalue at k is (1−t)/(1−t+tk), obtained by averaging u^k with density ((1−t)/t)u^{(1−t)/t−1} on [0,1]. Given u, independently keep each site with probability u and update the rest of the class.

The important reverse estimate is
$$\boxed{\frac{\lambda}{1+t(5/2+\lambda)}\le\operatorname{gap}(G_t)\le\lambda.}$$
To prove it, use 677: each neighboring anticommutator is at least −(h_i+h_j)/4. With at most fourteen neighbors per site, positivity of the remaining commuting products gives Σ H_j²≤H²+(7/2)H. For arbitrary vectors f,g use Cauchy–Schwarz over the classes and on the range of each F_t(H_j):
$$|\langle g,H f\rangle|^2\le\langle g,G_t g\rangle
\langle f,[(1-t)H+t\sum_j H_j^2] f\rangle.$$
This uses k²/F_t(k)=(1−t)k+tk² on nonzero eigenvalues. For centered g take f=H⁻¹g. At fixed box size positivity and bounded density relative to product Haar ensure a strictly positive gap by ordinary density comparison. The second factor is at most [(1+5t/2)/λ+t]‖g‖². This proves the bound without commutation across classes.

At t=1/10 the spectrum lies in [0,60]. If λ≥0.020 then gap(G_t)>0.015. If λ<0.012 then gap(G_t)<0.012. This comparison deliberately leaves a transition interval.

## 700 · A filter for slow excitations

Fix t=1/10, r=0.015 and let T_m be the Chebyshev polynomial characterized by T_m(cos θ)=cos(mθ). Put
$$q_m(x)=T_m(1+2(r-x)/(60-r)),\quad A_m=q_m(0),\quad F=q_m(G_t)D.$$
Choose D as a product of the six whole-class projections, each used once. This is a full sweep. On [r,60] the filter has magnitude at most one. Below r its value is cosh of m times the inverse hyperbolic cosine of the argument.

If λ<s<r there is a centered unit f in the spectral subspace of G_t below s. Its sum of initial class residual squares is ⟨f,G₁f⟩≤s. As in 695 telescoping yields Re⟨f,Df⟩≥(1−s)/(1+s). The projection of Df back onto the same low-energy subspace therefore has norm at least this value. In particular for the centered restriction F₀,
$$\|F_0\|_{HS}^2\ge B_m(s):=\left(\frac{1-s}{1+s}\right)^2 q_m(s)^2.$$
The initial sweep is essential: it gives a square-integrable kernel even though the identity on continuous spins is not Hilbert–Schmidt.

## 701 · Eliminate the subtraction of the vacuum trace

Use the exterior square of F on antisymmetric pairs and define
$$W_m=\|\wedge^2 F\|_{HS}^2/A_m^2.$$
Since F is block diagonal with blocks A_m on constants and F₀ on the centered subspace, summing products of squared singular values gives
$$\|F_0\|_{HS}^2\le W_m\le\|F_0\|_{HS}^2+\|F_0\|_{HS}^4/(2A_m^2).$$
The lower contribution pairs each centered singular direction with the vacuum. This is a positive two-copy test. If k(x,y) is the real kernel of F against product Haar, the unnormalized squared norm is
$$\frac14\int [k(x,y)k(x',y')-k(x,y')k(x',y)]^2
\frac{\pi(x)\pi(x')}{\pi(y)\pi(y')}\,dx\,dx'\,dy\,dy'.$$
Indeed the antisymmetric projection on the tensor square is half the identity minus half the swap. Conjugating to Haar supplies the density ratio, whose normalization cancels. The determinant and the polynomial can still suffer numerical cancellation. The identity does not guarantee a stable numerical estimator.

For both thresholds of 698 the same W_m may be used. Replace each failure indicator by min(1,W_m/B_m(s_i)) in the sweep hypothesis. The replacement is pointwise larger, so passing both tests is sufficient.

## 702 · What the filter separates at finite degree

For a single site the maximum density is e^u/Z(u) at field magnitude u≤6. This ratio increases since the derivative of log Z is a coordinate mean below one. The first six terms of the positive series Z(6)=Σ_{k≥0}9^k/(k!(k+1)!) give e⁶/Z(6)<20. A full sweep has Haar transition density at most 20^N by multiplying the conditional densities. For the adjoint sweep the reverse update order has the same bound. Therefore
$$\|D\|_{HS}^2=\int k_D(x,y)k_{D^*}(y,x)\,dx\,dy\le20^N<e^{3N}.$$
Here we bounded one kernel and integrated the other. If λ≥0.020, then the filter on the centered spectrum has norm at most one by 699. Thus W_m≤e^{3N}+e^{6N}/(2A_m²).

For s=0.012 the inverse hyperbolic cosine in 700 exceeds 0.014, and for s=0.010 it exceeds 0.018. Accordingly B_m(s)>exp(2ma)/5 for these respective lower bounds a. Since A_m²≥B_m(s), at m=350,000,000 both clipped ratios for 698 are less than exp(−100) wherever λ≥0.020. Wherever λ<s_i the corresponding clipped ratio equals one. These are implications at each exterior. They leave intermediate gaps unrestricted. Degree is not a count of single-site operations: a class step can touch a macroscopic part of the box. This result is a bound on spectral separation, not a measured runtime speedup.

## 703 · Reduce the independent boundary variables

For the separate worst-boundary route, each crossing spatial square uses its pinned links through one ordered product, with inversion as needed. Each such string contains a private pinned tangential link. To see it, in the plane i,j use coordinates 1 through L. At a lower crossing the base has one coordinate zero and the other in the box. The tangential link along the lower face is private and the other two pinned links multiply it on either side. At an upper crossing one coordinate of the base is L and the other lies in the box. A single upper face has one tangential pin, and the upper corner has two consecutive tangential pins. In each case an outside tangential link occurs in no other crossing square: only an inward step along its outside coordinate reaches a free site. Temporal boundary links are private as well. Squares entirely outside cancel in the pinned law.

Condition on all pins other than one private choice per crossing factor. The selected private links are independent Haar in the reference average, so the ordered products remain independent Haar. The map is also onto. This reduction concerns the product Haar boundary reference in 696. It does not make the conditional Gibbs sweep of 693 independent.

There are 6L³ electric and 3(4L−1)L² spatial effective pins, or M=18L³−3L²=586752. For a free link in direction i starting at x put I=1{x_i=L}, t₀=1{x₄=1 or L}, and J_j=1{x_j=1 or L}. The number of crossing interactions at that site is
$$k'=t_0+\sum_{j\ne i,\ j\le3}[2I+(1-I)J_j].$$
Counting indicators gives Σk′=30L³−12L²=970752, Σ(k′)²=3(22L³+36L²−24L)=2270976.

Take independent Haar caps of chord radius d around a minimizing effective boundary. Their mean squared displacement u satisfies u≤3d²/5 because the radial density is proportional to x²√(1−x²/4) for 0≤x≤d, which tilts the x² density downwards at larger x. The cap mean is (1−u/2) times its center. Apply the two-plane argument of 690 with these independent effective pins. At each site the mean field displacement has magnitude at most k′u/2 and mean squared displacement at most k′u+(k′)²u²/4. Consequently
$$E_{cap}\lambda\le\lambda_*+\tfrac12u\sum k'+\tfrac3{32}u^2\sum(k')^2.$$
For d=0.00008 and λ_*≤0.007859 this is less than 0.00975. At least 1/40 of the cap product probability then has λ<0.010 by Markov's inequality. One cap has normalized Haar mass at least d³/6>exp(−31) by integrating (2/π)x²√(1−x²/4).

## 704 · A scalar integral with an explicit separation interval

Set m=780,000,000. With the effective Haar boundary law ν of 703 define
$$I=\int \min(1,W_m(\omega)/B_m(0.010))\,d\nu(\omega).$$

**If λ_*≤0.007859**, then I≥exp(−31M)/40 by 703 and the lower filter test.  
**If λ_*≥0.020**, then I<exp(−31M)/40 by 702: 2m·0.018−3N−31M=453504, more than sufficient for the factors in that estimate.

Hence an upper certificate strictly below exp(−31M)/40 would suffice for the side-32 condition of 686. It is not known here whether I passes. The tiny threshold still makes direct statistical estimation problematic. The more promising next target is the conditional two-threshold test of 698, where the required probabilities are not exponentially small in boundary size. Its quantifiers are stronger than those of a single unconditional average.

### Scope and checks

The accompanying Python program checks the rational implications, overlap constants, small-volume pin counts, and exponential bounds. Eight additional rational matrix tests on three interacting binary sites check the compressed form comparison and the two-copy determinant formula with noncommuting groups. It does not simulate a 32-box, estimate I or verify the analytical arguments formally. The two routes have different inputs: the conditional route uses the dynamic surrounding field, while the worst-case route samples independent Haar effective pins. Neither proves the continuum construction or mass gap.

Internal references: Yang-Mills-654-669.md §§654, 657; Yang-Mills-675-681.md §§677, 679; Yang-Mills-682-689.md §§685–686; Yang-Mills-690-696.md §§690–696.

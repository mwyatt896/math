# Collective correlations across Wilson time layers

**Yang–Mills · Operators 721–730 · 18 December 2026**  
Research draft for review, with rational checks in Wilson-721-730-Checks.py

We obtain a bound on maximal correlation across a cut that is independent of its area when the two sides control their boundary fluctuations. Combining it with a sharpened four-link calculation gives a positive fixed-mesh transfer gap through equal Wilson coefficient 0.556. At 0.553 the cap test of 711 clears its numerical target even before any exterior averaging. At unit coefficient a realizable exterior rules out the separate uniform face and edge estimate of 717. A different comparison gives an improved but still very small pinned-box bound there.

## Setting and results

Use SU(2) as unit quaternions, raw temporal gauge, stride one, and Haar reference on every free spatial link at every time. The log density is the sum of terms β_s Re U_p on oriented spatial squares and β_t x·y on successive copies of a spatial link. Coefficients are nonnegative. Spatial tori and any time rings have periods at least four. For pinned estimates allow any subset of variables to be fixed. For transfer use a full spatial torus and take the time limit first. Write Q_i for expectation conditional on all coordinates except i, h_i=I−Q_i, H_A=Σ_{i∈A}h_i and H for the full sum. Rates are one per site. All variances, inner products and projections refer to the relevant joint measure. Work with real functions.

| β_s upper limit | β_t upper limit | Raw sum gap at least | Physical energy above, lattice time units |
|---:|---:|---:|---:|
| 0.455 | 0.455 | 0.24818 | 1.367 |
| 0.500 | 0.500 | 0.15028 | 1.047 |
| 0.520 | 0.520 | 0.09732 | 0.840 |
| 0.540 | 0.540 | 0.04388 | 0.562 |
| 0.550 | 0.550 | 0.01704 | 0.350 |
| 0.553 | 0.553 | 0.00898 | 0.254 |
| 0.555 | 0.555 | 0.00358 | 0.160 |
| 0.556 | 0.556 | 0.00088 | 0.079 |
| 0.350 | 1.000 | 0.06732 | 0.513 |
| 0.380 | 1.000 | 0.01640 | 0.255 |

The energy bounds are uniform over the specified finite spatial volumes. The physical sector is the gauge-invariant sector of the positive transfer in 719. No claim about a continuum limit or priority over published estimates is intended.

## 721 · From a boundary inequality to a maximal correlation

Split a finite system into two sets A,B. Suppose for all u,
$$
\langle H_Au,H_Bu\rangle\ge-r\|H_Au\|\|H_Bu\|,\qquad 0\le r<1.
$$
Then the maximal correlation of arbitrary functions on opposite sides is at most r.

Indeed take centered unit readings f(A), g(B), with c=⟨f,g⟩≥0. We have c<1 by positive density relative to a product. Solve Hu=f+g. In finite volume the density has positive lower and finite upper bounds, so the product variance inequality compared by minimizing squared errors gives a positive gap, however small. Thus this equation has a centered solution. H_Au is perpendicular to every reading of B and H_Bu to every reading of A. In particular
$$
1+c=\langle H_Au,f-cg\rangle\le\|H_Au\|\sqrt{1-c^2}.
$$
The same estimate holds for H_Bu. Hence
$$
2(1+c)\ge(1-r)(\|H_Au\|^2+\|H_Bu\|^2)\ge2(1-r)(1+c)/(1-c),
$$
as required. The plus sign in the Poisson equation matters.

For disjoint sets of sites with no interaction the corresponding projections commute and have nonnegative cross inner product on the same vector. For a neighboring pair the conditional two-projection estimate of 677 gives
$$
\langle h_i u,h_j u\rangle\ge -(\beta/4)\|h_i u\|\|h_j u\|.
$$
On the conditional pair fiber, remove the common range of the residual projections, which contributes positively. On the two-dimensional principal-angle spaces the remaining cosine equals the correlation cosine of the two one-site prediction spaces. Integrate by Cauchy–Schwarz. The pair law has arbitrary fields and an orthogonally rotated bilinear interaction of strength β.

At a single time cut every interacting pair across it is in a matching. Put a=β_t/4. For a set D write E_D(u)=⟨u,H_Du⟩. If each side satisfies
$$
\|H_Au\|^2\ge b_A E_{\partial A}(u),\qquad
\|H_Bu\|^2\ge b_B E_{\partial B}(u)
$$
on the two facing layers, then r=a/√(b_A b_B) works by summing the pair inequality and applying Cauchy–Schwarz once. The constants concern only the energy on the facing layers. No count of crossing links appears.

## 722 · Sum the interior layers before cutting

Assume a conditional spatial-slice sum gap at least s for every slice with both neighbors fixed, also allowing the fixed endpoint data in an open time interval. Set x_j=√E_j(u) for the energy of slice j. Inside any consecutive run of n slices on an open chain,
$$
\|H_{[1,n]}u\|^2\ge s\sum_j x_j^2-2a\sum_{j=1}^{n-1}x_jx_{j+1}.
$$
This follows by expanding the square, applying the conditional gap to each diagonal, and using 721. On a ring include the closing pair with the same estimate. On either geometry this gives a raw gap at least s−2a by the spectral theorem, since the only common invariants are constants.

When s>2a, completing squares successively from the far end gives coefficients b₁=s, b_{j+1}=s−a²/b_j, all at least
$$
b_*=(s+\sqrt{s^2-4a^2})/2.
$$
Therefore 721 bounds each cut correlation by a/b_*, independently of the lengths to either side. Take an open time chain with fixed endpoint slices. Send both endpoints to infinity at fixed spatial volume. The positive continuous transfer kernel has a simple positive vacuum, and the interior joint law converges to the stationary vacuum law by the spectral expansion. This passes the bound for bounded continuous readings of adjacent slices to the limit and then to square-integrable readings by density. In the vacuum representation the one-step correlation operator is the transfer normalized by its top eigenvalue and conjugated by the vacuum. The vacuum is gauge invariant by uniqueness. Restricting to the physical sector cannot enlarge the centered operator norm. Consequently
$$
\boxed{\Delta\ge -\log(a/b_*)=\operatorname{arcosh}(2s/\beta_t).}
$$
At β_t=0 the transfer is rank one. For β_t>0 this proof uses a single cut on an open chain. A split of a ring into two arcs would have two cuts.

A useful alternative is to group consecutive layers into strips of width m≥2. If each strip D given its two exterior neighbors satisfies
$$
\|H_Du\|^2\ge b(E_{\rm first}(u)+E_{\rm last}(u)),\qquad b>a,
$$
then a run of strips satisfies the same outer boundary bound. Each internal cut subtracts at most a times the sum of its two facing energies. Take open chains of complete strips with a cut at the observed bond. Equation 721 now gives Δ≥log(b/a). There is no division by m since the two adjacent observations can sit immediately across the cut.

## 723 · A realizable obstruction at unit coupling

A uniform estimate on isolated spatial squares has a limitation. At β_s=β_t=1 put all outside links at the identity except the two temporal neighbors of one selected link and one private off-square link on each of its three other spatial squares. Set these five links to −1. Each off-square staple can be changed separately since no other square contains two of the four selected links. Inverting as needed and changing the sign of the selected variable gives the four-site law
$$
\exp\{5\textstyle\sum_i \operatorname{Re} U_i-\operatorname{Re}(U_1U_2U_3U_4)\}.
$$
For X_i the same imaginary coordinate of each U_i write v=Var X_i and c=Cov(X_i,X_j) for i≠j. To compute these quantities introduce fields h_i X_i. Define
$$
\alpha_k(t)=\sum_{j\ge0}\frac{(t/2)^{k-1+2j}}{j!(j+k)!},\quad
w_k=(-1)^{k-1}k^2\alpha_k(1)\alpha_k(5)^4.
$$
With b_i=√(25+h_i²), θ_i=arctan(h_i/5) and θ=Σθ_i, the partition function is
$$
\sum_{k\ge1}(-1)^{k-1} k^2 \alpha_k(1)\prod_i\alpha_k(b_i)\frac{\sin(k\theta)}{k\sin\theta}.
$$
Indeed the central character χ_k(φ)=sin(kφ)/sinφ has coefficient kα_k(t) in exp(t cos φ), by integrating against 2 sin²φ/π and expanding the exponential. The convolution of two equal characters yields χ_k/k and distinct degrees vanish by orthogonality. Rotations of the four fields are in the same circle and central factors commute with translations. The minus sign contributes the central character parity. This also shows the equality of all off-diagonal covariances.

Let Z=Σw_k, L=Σw_k[(k−1)+5α_{k+1}(5)/α_k(5)], Q=Σw_k(k²−1)/3. Differentiating at zero gives v=(L−Q)/(25Z), c=−Q/(25Z), using tα′_k=(k−1)α_k+tα_{k+1}. For the reading ΣX_i predict X_i from the other three by their sum times c/(v+2c). Conditional expectation has no greater mean-square error. The face gap is therefore at most
$$
\frac{v-3c^2/(v+2c)}{v+3c}=\frac{L}{L-3Q}<0.795.
$$
The checks enclose 26699<L<26700 and −2309<Q<−2308. For k≥13 use α_k(t)≤2(t/2)^{k−1}/k! at t≤5 by summing the exponential majorant, and α_{k+1}/α_k≤2.5/(k+1). The common absolute tail is bounded by the sum of 32k⁴[(5/2)^{k−1}/k!]⁵. Continuity of the trial quotient makes the obstruction relevant to essential extrema.

Separately a temporal pair can have both remaining fields zero. For each endpoint choose its four spatial staples and remaining temporal neighbor to sum to zero using five equally spaced unit circle values. Private opposite links realize the four staples. A coordinate trial gives pair correlation m(1)>0.24 in the notation of 724. Thus 717 with separate best uniform face and edge constants could give at most 4(0.795)−3−2(0.24)=−0.30. This excludes that proof strategy, even with exact local constants. It gives no upper bound on the true global gap.

## 724 · Retain the benefit of strong external fields

Use the spherical functions of 714
$$
Z_d(t)=\sum_{j\ge0}\frac{(t^2/4)^j}{j!(d/2)_j},\qquad
v_d(t)=\frac{Z_{d+2}(t)}{dZ_d(t)},\qquad m(t)=t v_4(t).
$$
Here (d/2)_j is a rising factorial. We use 1/v_d=d+t²v_{d+2}, decreasing v_d, and increasing concave m, as proved there. For t≤7/2 we strengthen the covariance estimate of 675–676 to
$$
|\operatorname{Cov}_t(X,g)|\le v_4(t)\operatorname{Lip}_{\rm chord}(g).
$$
For clarity, recall the flux calculation. On the four-ball tilted by exp(tz), z=x₁, the mean of z is μ=t v₆(t). Let
$$
\tau(z)=\frac{\int_{-1}^z(\mu-s)(1-s^2)^{3/2}e^{ts}\,ds}{(1-z^2)^{5/2}e^{tz}},\quad
Y=x+t\tau(z)(e_1-zx).
$$
The derivative comparison of 676 gives 0≤τ≤C=(1+μ)/5 and |Y|²≤1+t²C². For any unit vector d the divergence-free field exp(tz)(d−m d₁Y) has normal flux exp(tz)(d·x−m d₁) on the sphere. Extend g to the ball with the same chord Lipschitz constant and integrate by parts. The ratio of tilted volume to tilted area is v₄, leaving the extra factor
$$
\sqrt{1+d_1^2[m^2(1+t^2 C^2)-2m E Y_1]}.
$$
The improvement is to keep E Y₁=μ+tμ′. Indeed integrating the derivative of the numerator of τ against z gives E[τ(1−z²)]=Var(z)=μ′ in the ball. From the recurrence μ′≥v₆−t²v₆²/4. Put T=7/2, l=1/(6+T²/8), C₀=(1+T/6)/5. Since l≤v₆≤1/6 and the quadratic below increases on this range,
$$
2 E Y_1/t\ge4l-T^2l^2/2>0.42,\qquad
(m/t)(1+t^2 C^2)\le(1+T^2 C_0^2)/(4+T^2l)<0.40.
$$
The second rational envelope increases in t². This proves the bound including t=0 by continuity.

For two retained sites of field lengths a_i,a_j and bilinear coupling y′≤y, with a_i+y,a_j+y≤T, the chord interpolation of 677 in each direction now gives maximal correlation at most
$$
y'\sqrt{v_4((a_i-y)_+)v_4((a_j-y)_+)}.
$$
The field norms throughout the straight chords are at least the respective positive parts. Apply the two conditional Lipschitz estimates to a nonconstant singular function and take a square root. Positive smooth kernels on the compact spheres justify that choice.

## 725 · Average the first integration error in the second integral

Fix upper bounds b on β_s, t on β_t, and put B=3b+2t, u=m(B). Assume 0<B≤3.2 and B+bu≤3.5. As in 713, given all off-square links the k free links of a spatial square have an interaction x Re(product) with 0≤x≤b and separate linear fields of lengths a_i≤B. Fixed links can be absorbed into rotations. Each of the other three spatial squares and the two time neighbors contributes to only one field.

For one integrated site of field length a the logarithmic factor is
$$
F(z)=\log Z_4(\sqrt{a^2+x^2+2axz}),\quad -1\le z\le1,
$$
where z is the real part of a rotated product. Its secant has nonnegative slope at most x m(a) by concavity of m when a≥x, or the bound a m(x)≤x m(a) otherwise. Write R for F minus its secant. Put
$$
w(s)=-\frac{d}{ds}v_4(\sqrt s),\qquad
w(t^2)=\frac{4v_4(t)+t^2v_4(t)^2-1}{2t^2},\quad w(0)=1/96.
$$
The identity follows from m′=1−m²−3m/t. Function w is nonnegative, decreasing and convex. Here is one justification. Truncate the recurrence for v₄ at dimension 2n with last value 1/(2n). This gives the first diagonal entry of the inverse of D+i√s A, where D=diag(4,6,…,2n) and A is the path adjacency. Schur complementation gives exactly the recurrence. Diagonalizing the real symmetric matrix D^{-1/2}AD^{-1/2} and taking real parts gives a positive combination of 1/(1+sλ²). These truncations converge pointwise by the error multipliers at most s/d² at successive recurrence steps. The forward difference quotients [v(√s)−v(√(s+h))]/h for the approximants are nonnegative decreasing convex functions of s. Take the truncation limit and then h down to zero.

Because −F″=2(ax)²w(a²+x²+2axz), comparison with parabolas gives
$$
(ax)^2 w((a+x)^2)(1-z^2)\le R(z)\le
(ax)^2 \frac{2w((a-x)^2)+w(a^2)}3(1-z^2).
$$
For the upper bound majorize the curvature by its endpoint chord and enlarge the right endpoint to w(a²). For endpoint values L≥P of w, integrating that affine majorant twice with zero boundary values gives the factor (L+P)/2−(L−P)z/6, bounded by (2L+P)/3.

For an interaction ceiling X and a field interval [l,r] define
$$
E=(rX)^2[2w((l-X)_+^2)+w(l^2)]/3,\qquad
e=(lX)^2 w((r+X)^2).
$$
Thus the two coefficients bracketing R are bounded above by E and below by e when x=X. At smaller x both bounds scale by (x/X)², using the same endpoints and curvature envelopes. The zero case is exact.

When another link is integrated, keep the first error inside the integral. Relative to the first secant approximation the extra log factor is the logarithm of the expectation of exp R(z) in the second link's tilted law with field length at most B+bu. Here z is one unit coordinate of that link, up to rotation. Put v=v₄(B+bu). Its second moment lies between v and 1−3v. Indeed the three transverse second moments are v₄ of the field length, and the longitudinal second moment is one minus their sum. By Jensen for the lower bound and the bounded-variable log moment bound for the upper, the oscillation of this log factor over the remaining sites is at most
$$
D=(1-v)E+E^2/8-3ve.
$$
The upper correction E²/8 follows by integrating the tilted variance at most E²/4 twice. The linear part is nonnegative so this holds also for smaller x by the common scaling. Here a and x are fixed as the two remaining links vary.

Use 400 equal intervals covering [0,B]. Denote the largest E for ceiling X by E_X and the largest D for the first ceiling b by D_b. After the second integration add the second secant error. For k=3,4 define
$$
y_k=b u^{k-2},\qquad R_3=E_b,\quad R_4=D_b+E_{bu},\qquad
c_k=y_k/4+R_k/2,\quad c_2=b/4.
$$
These c_k bound pair correlations after integrating all other free sites. Indeed the final coupling is at most y_k. Two laws whose log ratio has oscillation R differ in maximal correlation by at most R/2, by comparing the variance ratio of the sum and difference of normalized readings as in 715. This also applies after further pinning with the corresponding smaller k.

## 726 · Bound the sum of pair correlations with the field lengths kept together

For any centered one-site readings f_i in the k-site law, k=3 or 4, we obtain
$$
\|\textstyle\sum_i f_i\|^2\le [1+(k-1)J_k]\sum_i\|f_i\|^2,\qquad
J_k=y_k v_4(B-y_k)+R_k/2.
$$
This is a bound on the sum. Continue to use c_k for individual pairs.

Set p_i²=4v₄((a_i−y_k)₊) and r_i=m(a_i)/u. The secant slopes retain a product of r's over all integrated sites, so 724 bounds the main part of each pair correlation by
$$
(y_k/4)p_i p_j\prod_{\ell\ne i,j} r_\ell.
$$
The remaining error matrix has row sum at most (k−1)R_k/2. For the main symmetric nonnegative matrix take the weighted row sums using the positive vector p. After removing y_k/4 the sum in row i is
$$
\sum_{j\ne i} p_j^2\prod_{\ell\ne i,j}r_\ell.
$$
It increases as each other field length increases. To see this, differentiate in a_j. Its negative term has magnitude at most 0.111 times the product excluding i,j, since |(p²)′|=8z w(z²) for z=(a_j−y_k)₊ on the active interval. The script bounds this on 400 intervals up to 3.2. At least one other term has derivative at least that same product times 4v₄(B)m′(B)/u=4m′(B)/B>0.126, using concavity and r≤1. Thus the maximum is at all a_j=B. The weighted row bound on the spectral radius proves the inequality.

## 727 · Test a possible slow mode of the face

Let g₂=1−c₂, the two-site gap bound. For k=3,4 suppose g_{k−1} is already proved. Define
$$
c=c_2,\quad W=1-\prod_{j=3}^k(1-c_j^2),\quad V=W+(1-W)c^2,\quad
D=1+(k-1)J_k,\quad M=V+(k-1)[c^2 J_k+(1-c^2)W].
$$
Assume (k−1)c≤1. A proposed lower bound 0<s<1 on the k-site gap passes if for some t≥0
$$
\boxed{(1-s+t)^2[k-(k-1)s/g_{k-1}]>M+2t(D-1+V)+t^2D.}
$$

To prove this, take centered unit approximate eigenvectors f at the spectral bottom λ on constants' orthogonal complement, writing vanishing errors as o(1). Put f_i=E[f|U_i], X=Σ f_i, G=Σ Q_i f_i, S=Σ‖f_i‖². Freeze one link at a time and sum the (k−1)-site inequalities. Each residual appears k−1 times, giving
$$
S\ge k-(k-1)\lambda/g_{k-1}+o(1).
$$
Also H f_i=f_i−Q_i f_i on this face, so ⟨f,G⟩=(1−λ)S+o(1) and ⟨f,X⟩=S.

Predict f_i by revealing other sites in order. With j free sites the next reveal explains at most c_j² of the current conditional variance by the marginal correlation bound. Iteration shows that conditioning on all but i,j explains at most W‖f_i‖², and Q_i explains at most V‖f_i‖². Thus ‖X‖²≤DS by 726, and
$$
\langle X,G\rangle=\|X\|^2-S+\sum_i\|Q_i f_i\|^2\le(D-1+V)S.
$$

For the remaining estimate put δ_i=V‖f_i‖²−‖Q_i f_i‖²≥0. Condition off i,j and denote the conditional means of f_i,f_j by u_i,u_j. On the centered conditional pair the singular factors in the cross inner products of the original readings and of the two predictions are respectively q and q³, with 0≤q≤c. In fact each prediction applies the conditional correlation map in one direction, adding two factors. For signed coefficients use
$$
|q^3-c^2q|\le c(c^2-q^2).
$$
Cauchy–Schwarz applied to the resulting weighted singular coordinates, then over the conditioning data, bounds the error by c√(δ_iδ_j). Indeed the integrated squared defect for i is
$$
c^2\|f_i\|^2+(1-c^2)\|u_i\|^2-\|Q_i f_i\|^2\le\delta_i.
$$
Restoring the means gives
$$
\langle Q_i f_i,Q_j f_j\rangle\le c^2\langle f_i,f_j\rangle+
(1-c^2)\langle u_i,u_j\rangle+c\sqrt{\delta_i\delta_j}.
$$
Sum ordered pairs. The last term costs at most (k−1)c Σδ_i, absorbed by the unused diagonal variance. The first term uses the signed sum in 726 and the second uses W. This proves ‖G‖²≤MS. If λ≤s, the test guarantees S is bounded away from zero. Applying Cauchy–Schwarz to ⟨f,G+tX⟩, dividing by S and passing to the limit contradicts the strict test.


## 728 · Return to the lattice

These are the inputs to the strict test. The two t columns are auxiliary test parameters. The coefficients in the first two columns are simultaneous upper bounds.

| β_s | β_t | g₃ | t₃ | g₄ | t₄ |
|---:|---:|---:|---:|---:|---:|
| .455 | .455 | .868920 | .320 | .873660 | .404 |
| .500 | .500 | .850420 | .356 | .850070 | .450 |
| .520 | .520 | .842150 | .373 | .839330 | .473 |
| .540 | .540 | .833870 | .393 | .828470 | .497 |
| .550 | .550 | .829730 | .403 | .823010 | .509 |
| .553 | .553 | .828490 | .406 | .821370 | .513 |
| .555 | .555 | .827660 | .408 | .820270 | .516 |
| .556 | .556 | .827250 | .409 | .819720 | .517 |
| .350 | 1 | .895120 | .340 | .891830 | .430 |
| .380 | 1 | .884460 | .365 | .879100 | .462 |

For one fixed time slice let g=min(g₂,g₃,g₄). Every spatial pair sharing a square belongs to exactly one such square, and every site belongs to four. Sum the inequalities H_p²≥g H_p over squares p, using the correct number of free sites on each square, with one-site gap one. Subtract three copies of the diagonal and restore commuting terms to obtain the slice gap s=4g−3. The minimum matters for pinned subdomains. Now apply 722.

At β_s=β_t=0.553, s=0.28548 and s−2a=0.00898. Every nonempty pinned side-32 box therefore has min(λ,0.010)≥0.00898 in this range. The normalized weighted mean in 711 preserves this lower bound for every initial configuration. This only clears the numerical target at the indicated coefficients. The original unit-coefficient hypothesis remains open.

## 729 · A coupled return comparison at unit coefficient

Return to β_s=β_t=1 and the side-32 pinned box of 720. For a flat bisection write A for the lower child and B for the upper. Each of the M crossing interactions contains a distinct single link on B and the remaining factors on A or pinned. For spatial normal j the upper link is tangential, based one step in direction j above the lower corner of the crossing square. The lower tangential link and any free normal links are on A. At an outer transverse corner with lower base outside the rectangle only one site is internal, so it does not add a crossing. For time cuts the matching property is immediate.

Given two choices of the B links, write r_i for half the chord distance of the two values of upper link i. The conditional A rows have Hellinger affinity (the integral of the square root of the product of their densities) at least
$$
\prod_{i=1}^M b(r_i),\qquad b(r)=Z_4(5)/Z_4(5+r).
$$
Indeed, in the midpoint interpolation of 720 each pair of unit fields from one crossing interaction has the form C±D with C perpendicular to D and |D|=r_i. In the derivative for that term, condition on all but one participating lower link. Its full interpolated field h=h_other+C+tD has |h_other|≤5. For 0≤t≤1,
$$
v_4(|h|)D\cdot h\le r_i m(5+t r_i).
$$
For |h|≤5+t r_i use increasing m. Otherwise use decreasing v₄ and D·h≤r_i(5+t r_i). Integrate and repeat with D reversed. The affinity is the midpoint normalizer divided by the geometric mean of the two endpoint normalizers, proving the product bound.

Next start from two arbitrary A configurations and integrate out the upper links in two A→B→A return rows. Each upper crossing link, given any prefix of earlier draws, is a mixture of spherical laws with fields of norm ≤6. This follows by first conditioning on all other sites. Each such law is itself a mixture of laws with fields 6u, |u|=1. To see this, the integral of any continuous test against the unnormalized law at h solves Δ_h F=F. Its ratio to Z₄(|h|) solves the drifted Laplace equation with drift 2∇ log Z₄. The maximum principle bounds every test by its largest boundary value. Separation of the compact convex hull of boundary probability laws then proves the mixture claim.

For two radius-six rows with directions u,w, couple the common mass identically and reflect the surplus in the plane perpendicular to d=(u−w)/|u−w|. For equal rows use identical values. Reflection exchanges the densities, and on the surplus the half-chord is d·X>0. Consequently the expected loss 1−b(r) equals the expectation under the first row of the increasing odd function sign(d·X)[1−b(|d·X|)]. This is maximized at u=d. Indeed after adding a constant, integrate level sets of the test and the density. Each cap intersection has measure at most the smaller cap's measure, attained at aligned directions. Thus the expected b(r) is at least
$$
B_0=1-\frac4{\pi Z_4(6)}\int_0^1(1-b(z))\sinh(6z)\sqrt{1-z^2}\,dz>0.575.
$$
The estimate extends to arbitrary mixtures by mixing the couplings.

For precision, average the lower-row affinity bound backwards over the upper draws, starting at the last crossing link. At each pair of prefixes, joint concavity of affinity allows any coupling of the next two draws, since the two future return laws are mixtures. The estimate just proved removes a single factor at cost B₀. Only the upper crossing links affect the final A conditional law. This proves return-row affinity at least B₀^M, without assuming the upper draws independent or requiring a simultaneous selection of optimal couplings.

The total variation distance of return rows is at most √(1−B₀^{2M}) by Cauchy–Schwarz. The return operator contracts oscillation by that factor. Its largest centered eigenvalue is the square of the two-child maximal correlation c, and nonzero eigenfunctions are continuous by compact positive kernels. Hence 1−c≥B₀^{2M}/4. This bounds the two-block resampling gap from below by the two-projection formula. The parent single-site gap is at least this factor times the smaller uniform pinned child gap.

Bisect spatial axes in order and then time, repeating at five scales. At side l the four crossing counts are at most 2l³, l³, l³/2, 3l³/8. The sum on any branch is at most 145111. At one vertex the three outgoing links have gap at least 1−2/4 by 677. With twenty cuts this gives
$$
\boxed{\lambda_{32}\ge 2^{-41} B_0^{290222}>\exp(-160634).}
$$
This improves the floor exp(−215418) of 720. It still decays exponentially in the area accumulated over the cuts. The script bounds the integral using 8192 subintervals, the increasing factors at right endpoints and the decreasing square root at left endpoints.

## 730 · A different unit-coefficient test using overlapping strips

The following test avoids multiplying affinities at large cuts. It requires a gap inside each time strip spanning the entire spatial torus, uniformly in the two fixed exterior slices and spatial size. This is a different input from the pinned four-dimensional box gap.

Suppose each length-L time strip has conditional sum gap at least g_L. Work on long time rings of period greater than 2L+2. For a translate starting at j put
$$
A_j=\sum_{i=1}^L q_i H_{j+i},\qquad q_i=i(L+1-i),\qquad
S=\sum q_i,\quad Q=\sum q_i^2,\quad R=\sum_{i=1}^{L-1}q_iq_{i+1},
$$
where subscripts on H refer to entire time slices. Project off each strip kernel with P_j. Then P_j A_j=A_j and ΣP_j≤L H/g_L. Apply Cauchy–Schwarz to Σ⟨P_j f,A_j f⟩=S⟨f,Hf⟩ to obtain
$$
\sum_j A_j^2\ge (S^2g_L/L)H
$$
as a quadratic form. In comparing Σ A_j²/Q with H² the same-slice coefficients match. All nonadjacent deficits are nonnegative by commutation and the autocorrelation bound. Adjacent coefficients leave a deficit 1−R/Q. By 721 this costs at most 2a(1−R/Q)H. Since q_i−(q_{i−1}+q_{i+1})/2=1 with zero endpoints, Q−R=S=L(L+1)(L+2)/6. Hence
$$
\boxed{\gamma_{\rm raw}\ge \frac{S^2}{LQ}
\left[g_L-\frac{3\beta_t}{(L+1)(L+2)}\right]}
$$
whenever the bracket is positive. This uses only full length-L strips.

At unit coefficient and L=32 the required strict threshold is 1/374. For example, a uniform g₃₂≥0.003 would give γ_raw≥61/218000, hence physical energy above 0.00759 on compatible even tori by 718–719. This is an implication. Neither 729 nor the lower-coefficient results establish its premise. The side-32 cube of 729 and the 32-layer strip have different boundary conditions and different spatial extents.

**Next question.** Can one bound the two boundary energies in 722 directly, or prove the ordinary strip inequality of 730, while retaining the signed interactions of adjacent faces? The obstruction in 723 explains why improving four-link constants alone will not suffice.

### Verification and dependencies

The companion Python program uses rational inequalities for the field derivative, the integration errors, the two face tests, the energy comparisons, the trial quotient, the return integral and the strip example. The proof uses the one-link and pair results in Yang-Mills-675-681.md, the secant and transfer arguments in Yang-Mills-713-720.md, and the conditional mean definition in Yang-Mills-705-712.md. The numerical checks are not a formal verification of the analytic arguments. The unit-coefficient uniform gap and the continuum construction and gap remain unresolved.


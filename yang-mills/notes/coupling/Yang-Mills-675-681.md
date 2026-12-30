# A sharper two-link estimate and recovery of nonlinear readings

Yang–Mills · 675–681 · Research draft for review · 18 December 2026

Continue the notation of 654–669. Sections 675–678 concern the raw stride-one dynamics. Section 679 connects them to the full Wilson vacuum at fixed spatial volume. Sections 680–681 work on the physical slice. All couplings are nonnegative.

## 675 · A covariance estimate on the sphere

Let X on S³ have density proportional to exp(tz), z=X₁, t≥0. We claim for Euclidean chord distance and any real Lipschitz g,
$$|\operatorname{Cov}(X,g)|\le\operatorname{Lip}(g)/4.$$
Write m for the tilted spherical mean of z and μ for its tilted mean on the solid unit four-ball. By integrating the derivative of exp(tz) and the divergence of x exp(tz) on the ball, its weighted volume divided by weighted sphere area is
$$v=m/t=1/(4+t\mu)$$
with the continuous convention at zero. A coordinate of a uniform four-ball has the same law as the first coordinate of the unit sphere in six ambient dimensions. For t>0,
$$1/(6+t^2/8)\le\mu/t\le1/6.$$
Indeed for ambient dimension d put Z_d=Σ_{k≥0}(t²/4)^k/(k!(d/2)_k), with rising factorial. This follows by integrating the spherical coordinate density. Then v_d=Z'_d/(tZ_d)=Z_{d+2}/(d Z_d), and comparing coefficients gives 1/v_d=d+t²v_{d+2}. Apply this at d=6,8.

For t²≥10 we have tμ≥10/(6+10/8)>4/3. Hence v≤3/16. Section 654 gives covariance matrix ≤vI and variance of g at most Lip(g)²/3. Cauchy–Schwarz in each unit direction proves the claim here.

## 676 · Why the small fields also work

For t²≤10 set δ=1−z², C=(1+μ)/5. On the ball define
$$\tau(z)=\frac{\int_{-1}^z(\mu-s)(1-s^2)^{3/2}e^{ts}ds}{\delta^{5/2}e^{tz}},\qquad
w=-\tau(z)(e_1-zx).$$
The numerator vanishes at both ends and is nonnegative. Also τ≤C. To see this subtract the numerator from C times the denominator. The derivative divided by δ^{3/2} exp(tz) is (1+z)[Ct(1−z)−μ]. It changes from positive to negative at most once, and the difference vanishes at both ends. At t=0 equality holds. The endpoint ratios have removable one-sided limits by expansion.

On the unit sphere w is tangent. In the ball div(exp(tz)w)=exp(tz)(z−μ) by differentiation. For a unit vector d set
$$J=e^{tz}[d-md_1(x-tw)].$$
Then div J=0 because m(4+tμ)=t. Its outward flux is exp(tz)(d·x−md₁). Extend g to the ball with unchanged chord Lipschitz constant (the infimum of g(y)+Lip(g)|x−y| over boundary y works). Integrate by parts, using smooth approximation of the Lipschitz extension. The absolute directional covariance is at most v Lip(g) times
$$\sqrt{1+d_1^2[m^2(1+t^2C^2)-2m\mu]}.$$
Indeed for Y=x−tw one has E_ball Y₁≥μ in the tilted ball and |Y|²≤1+t²C². For the latter use Y=(1−tτz)x+tτe₁, maximize the transverse length at fixed z on the sphere and use tangency there.

Since μ≤t/6, 1+t²C²≤1+10(1+√10/6)²/25<2. For t>0,
$$(2m\mu+t\mu/2)/m^2\ge16\mu/t\ge16/(6+10/8)>2$$
by m≤t/4. The square inside the root is thus at most 1+tμ/2≤(1+tμ/4)². Multiplying by v proves 675. Zero field follows directly by constant flux.

## 677 · Consequence for the actual conditional pair

After rotation the pair log density is A·x+B·y+βx·y. Interpolate the conditional field B+βx along the straight chord between two x values. Differentiating conditional expectations in that field gives the covariance in 675. Thus conditional expectation contracts the chord Lipschitz seminorm by β/4 in both directions. For nonzero maximal correlation c a top centered singular function is smooth by the positive smooth compact kernel. Applying the composed operator multiplies that function by c², so
$$c\le\min(\beta/4,\tanh\beta).$$
At A=B=0 the linear coordinates give correlation m(β)=β/4+O(β³), verifying the first-order coefficient. This improves 655. It gives a direct uniform raw gap at least 1−14β/4 for β<2/7 by the pair-square expansion.

At β=1 the ordinary box comparison of 657–659 now needs λ_L>D/(4ρ). The integer profile there gives the following sufficient thresholds rounded up.

| Side L | Sufficient λ_L |
|---:|---:|
| 8 | 0.239597 |
| 12 | 0.121592 |
| 16 | 0.073447 |
| 24 | 0.035179 |
| 32 | 0.020571 |
| 48 | 0.009514 |
| 64 | 0.005461 |

## 678 · Bound the actual box and test the recursion

At β=1, a single vertex with its three outgoing links has conditional gap at least 1−2/4=1/2. Bisect an L⁴ box first along the three spatial axes and then time. Repeat with each child down to one vertex. For a split with m incident factors involving both children, the conditional maximal correlation is at most tanh m by the cross-ratio comparison of 665. The sum of the two complementary block residuals has gap at least 1−tanh m by the two-projection identity. Each child's internal sum dominates its own block residual times its pinned gap, so the parent gap is at least exp(−2m) times the smaller child gap.

The four successive cut counts are bounded by 2L³, L³, L³/2, 3L³/8. A spatial cut counts a plaquette at its lower corner on the cut, one for each transverse orientation. A transverse coordinate just below the box can leave only one internal link and cannot connect two children. A time cut has three electric factors per remaining spatial site. Thus a rigorous, extremely small lower bound is
$$\lambda_{32}\ge\tfrac12\exp(-290222),\qquad
145111=(31/8)\sum_{L=2,4,8,16,32} L^3.$$
It does not certify 677.

A second obstruction concerns replacing each off-diagonal interaction by its absolute adjacency cost. With induced adjacency A the best Rayleigh penalty from that matrix is its spectral radius divided by four. Even on L=2 the constant vector gives average degree 14−14/L+2/L²=7.5>4. A recursive two-by-two norm comparison cannot help: if A is partitioned into diagonal blocks B,C and off-diagonal K, then its top eigenvalue is at most that of the two-by-two matrix with entries ρ(B),ρ(C),‖K‖ off diagonal, by testing component norms. Recursing on those upper bounds can only enlarge the penalty. Stronger local input or signed cancellation is necessary for this route.

## 679 · A conditional bridge to all physical readings

Suppose the raw sum of one-link residuals has gap γ>0 uniformly on sufficiently long compatible even time rings. Put C=12 min(β_s/4,tanh β_s)+2 min(β_t/4,tanh β_t), q=C/√(C²+γ). We claim
$$d_8\ge(1-q)/(6(1+q)).$$
Use even spatial periods. Partition the link-time sites into six independent classes by orientation and parity of time plus the two transverse coordinates. Separate time zero and split those classes further by assigning each site to one covering spatial block color. Within a group the conditional law factors. Sweep each group once, with group expectation P_j and product D in application order. The estimate of Volume XXIX p. 39 gives ‖D‖≤q on centered functions. Indeed each one-site residual vanishes just after its update and increases by at most the pair angle times the norm removed at a later neighboring update. Row and column sums at most C give γ‖Du‖²≤C²(‖u‖²−‖Du‖²).

For u_j=P_j u_{j−1}, u₀=u of centered unit norm, telescope
$$1-\langle u,Du\rangle=\sum_j\langle(I-P_j)u,u_{j-1}-u_j\rangle.$$
Cauchy–Schwarz and the squared step sum 1−‖Du‖² imply Σ‖(I−P_j)u‖²≥(1−q)/(1+q). For a time-zero function the initial residuals from every off-slice group vanish.

To compare laws take the vacuum limit at fixed spatial volume. The raw periodic measure has no holonomy insertion. The full law can be gauged to identity on temporal links except at a remote cut, leaving a Haar average of residual spatial gauge transformations there. Successive Haar changes of spatial variables along the temporal lines give this representation. In transfer notation the insertion is the gauge projection commuting with the raw transfer. The positive continuous raw kernel has a simple positive leading eigenfunction, invariant by uniqueness. Thus both long-time limits on a fixed central window coincide for the gauge-fixed observables here: all other eigenvalues decay relative to the top one and the insertion fixes that vector. Each squared group loss is a local expectation since its kernel uses only the neighboring slices and spatial data. A gauge transformation carries the spatial conditional integral into that in raw gauge by Haar invariance and leaves the physical input unchanged. Pass first for bounded continuous physical readings, then by L² density. In the full law erasing a whole color dominates erasing each assigned group, and each color is charged at most six times. This proves the claim. The comparison makes no finite-ring identification of the two measures.

## 680 · Arbitrary single-plaquette functions

Use the physical space of 670. Let N_p be the number of spatial plaquettes on the slice, and φ_p any real Haar-mean-zero square-integrable class functions. Let F be the centered sum of φ_p(U_p), and B=Σ‖φ_p‖²_Haar. Write Q_e for the one-link spacetime residual at a slice link e, J=Σ_e U*Q_e U, E=⟨F,JF⟩. Here U embeds the physical slice and U* projects back. With T=4β_s+2β_t,
$$E\ge4e^{-4T}B.$$
Indeed given everything except x=e the density lies between exp(−2T) and exp(2T) relative to Haar. Lower bound the variance by exp(−2T) times the Haar variance. Each incident summand is Haar centered as a function of x. In the resulting Haar integral hold the dummy x fixed and condition the actual law on everything except the four parallel opposite links. These links have independent conditional laws, because no two share a face. Each summand uses its own opposite link by an isometry, so the second moment of their sum is at least exp(−2T) times the sum of the four Haar squared norms. Summing over x counts every plaquette four times. The color additivity argument of 666 therefore gives r₈(F)≥E/24 at b=2.

## 681 · Recover corrected nonlinear readings with few exceptions

Set K=A* A as in 664. For the corrected reading g=JF assign each link to one covering color and put z_c=Σ_{e assigned to c}Q_e UF. Every z_c has conditional mean zero off its color, so A*z=g. For distinct non-neighboring slice links e,h, Q_h UF is independent of the coordinate e as a function: only plaquettes through h survive, and its conditional kernel uses neighbors of h. Hence these two residuals are orthogonal. There are at most twelve spatial neighbors, so by twice-product bounds Σ‖z_c‖²≤13E. Equivalently the minimum squared norm for lifting g through A* is at most 13E. This formulation works even without assuming K invertible.

To control ‖F‖ choose one link e(p) per square and split the uncentered sum into Z=Σ Q_{e(p)}φ_p and the remaining conditional means Rφ. By the same neighbor count and at most four squares per chosen link, ‖Z‖²≤52 exp(2T)B. The map R on the orthogonal direct sum of coefficient spaces is Hilbert–Schmidt. For each p the conditional mean integrates φ_p against a rotated density bounded by exp(2T). Subtracting one from the density gives squared Haar norm at most exp(2T)−1. Parseval on the centered class functions and summation over plaquettes give
$$\|R\|_{HS}^2\le N_p(e^{2T}-1).$$
For 0<η<1 remove the right singular directions of R with squared singular value greater than (exp(2T)−1)/η. There are at most ηN_p such directions, regardless of the number of characters used. At T=0 the map R vanishes. For every remaining coefficient vector,
$$\|F\|^2\le C_\eta B,\qquad C_\eta=(\sqrt{52e^{2T}}+\sqrt{(e^{2T}-1)/\eta})^2.$$
Centering is contractive. Since E≤‖F‖‖g‖, the lift satisfies
$$\boxed{\sum_c\|z_c\|^2\le (13/4)e^{4T} C_\eta\|g\|^2.}$$
This bound is uniform in spatial volume at fixed couplings. The exception count is in coefficient space. The readings are JF, not F. The missing directions can contain the slowest signals, and sums of single-plaquette functions need not span observations involving many plaquettes. The all-observation reduction in 670–674 is independent of these restrictions.

### Status

The finite calculations certify the rounded thresholds and elementary counts only. These proposed proofs have not been formally verified. The small actual lower bound in 678 leaves the unit-coupling test open. Neither the infinite-volume continuum limit nor the continuum physical gap follows here.

Internal references: Yang-Mills-654-669.md §§654–659, 662–666, Volume XXIX pp. 36–39 and Draft 18 pp. 303–306a.

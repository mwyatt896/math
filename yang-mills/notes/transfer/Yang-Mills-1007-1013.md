# Yang–Mills 1007–1013 | Opposite links and temporal derivatives

19 December 2026. Working mathematical derivation following §§993–1006. Use the same four-dimensional SU(2) Wilson weight exp(β Re Tr U_p/2) per plaquette, even spatial periods ≥4, open temporal gauge and stationary physical transfer limit. All numbers below are lattice bounds. The endpoint 0.404 is sufficient under these assumptions. No priority or continuum claim is made.

## 1007. Opposite links have a traceless interaction

For a spatial plaquette retain an ordered pair of links i,j and condition on the exterior of the two unused links. Absorb the fixed quaternion factors and any inversions into orthogonal changes of the unused variables U,V. Their law is proportional to

    exp(h·U+k·V+β U·V),   |h|,|k|≤5β.

For opposite retained links the two tangent insertions are separated by U and V. Explicitly write the oriented plaquette word as I U₀ J V₀, with I,J fixed. Set U=I U₀, V=conjugate(J V₀). Unit variations of I,J are xI,yJ with imaginary unit x,y. The mixed derivative is Re(x U y conjugate(V)), so its matrix is left multiplication by x and right multiplication by y. It is orthogonal and traceless since tr(L_x R_y)=4 Re(x) Re(y), checked on the quaternion basis. The same statement holds for its transpose. Adjacent insertions do not have the traceless guarantee.

## 1008. Reweight the unused-link law

Use normalized spherical partition Z_d in ambient dimension d, c_d(t)=Z_d'(t)/(t Z_d(t)), and F(t)=t(48+t²)/(192+12t²). By §§917,973, c₄(t)≤D(t)=F(t)/t with D(0)=1/4. For t≤6β the single-link uncentered second moment is at least v I, v=1/(4+6β²). Write A₀=F(6β), A_{j+1}=F(β√(26+10 A_j)), A=A₄ as in §1000.

For a traceless orthogonal M integrate U first. With l=|h|, t=|h+βV|,

    E[U·M V] = E[c₄(t)] (h·M E'V + β E'[V·M V]),

where the prime weights the marginal V-density by c₄(t). Since c₄ Z₄=Z₆/4, this is the V marginal of a hidden six-dimensional unit vector with first four coordinates coupled to V and field h in those coordinates. The projected hidden vector has length ≤1. Its mean given V is bounded by F(t): the six-dimensional axial mean is smaller than the four-dimensional one since the law of the absolute axial coordinate is reweighted by the decreasing factor 1−z², and the signed mean is the expectation of z tanh(tz) for z≥0. Therefore the same Jensen iteration for both marginal means applies, giving |E'V|≤A.

Given that hidden vector, V is a tilt of length ≤6β. Its second moment is c₄ I+(1−4c₄)eeᵀ for axial unit e. Tracelessness removes the isotropic part. This gives |E' V·M V|≤1−4v. Also E c₄(t)≤D(max(l−β,0)). The function l D(max(l−β,0)) increases for 0≤l≤5β here. For t=l−β≥0 the sign of its derivative is that of 768+t⁴−64βt, positive for β≤0.404 and t≤4β. Hence the opposite-pair first moment is bounded by

    m_O = (5/4)F(4β) A + (β/4)(1−4v).

For adjacent links retain §1000's estimate. With h₀=4.8, B=F(β√(h₀²+1+2h₀A)), c=F((h₀−1)β)/(h₀−1), it is

    m_A = max{ B²+(β/4)(1−B²), A²+c(1−A²) }.

## 1009. Average the normal loss

As in §1001 stack the gradients X_ij=∇_i f for each ordered spatial plaquette pair. Let P average its unused links componentwise, and T be the self-adjoint contraction swapping ij with ji via the mixed tangent Hessian. On each pair type PTP≤mP. For a retained unit tangent vector the normal component discarded by tangent projection has conditional second moment ≥1/(4+|h+βV|²/6) given V by §1003. Jensen on the reciprocal and |EV|≤A improve the uniform second moment bound to

    PT²P ≤ aP,     a=1−1/[4+β²(26+10A)/6].

This holds on both types. At each spatial link eight ordered partners are adjacent and four are opposite. Their squared stacked norms are 8G and 4G respectively, where G is the sum of link gradient energies. Only spatial mixed derivatives H_sp are needed for the total penalty:

    ‖(I−P)X‖² ≤ 2 H_sp /[3(1−0.289β)].

Indeed each derivative in an unused spatial link is counted twice by §1001. This bound concerns the sum across types. It is never applied twice to the full derivative budget.

## 1010. The two-point extremal law is excluded

For the §1006 resolvent argument put u=(m−a)/(1−m), z>1. The difference between its quadratic majorant and the resolvent at x is

    (x−u)²(1−x)/[(z−u)²(z−1)(z−x)].

Fix V and the retained data. As a function of Haar U the tangent map T is odd and the mean of T² is 3I/4 by isotropy of the ambient quaternion image followed by a rank-three projection. Thus the Haar mean of (T−uI)²(I−T) equals [(u+3/4)²+3/16] I. The conditional tilt density is ≥η=exp(−6β)/Z₄(6β) relative to Haar. Spectral calculus gives the following lower bound on the compressed remainder on the retained subspace:

    η [(u+3/4)²+3/16] / [(z−u)²(z−1)(z+1)].

It is strictly positive. Thus the abstract two-point extremizer cannot be realized on a nonzero retained reading here. We leave this extra margin unused in the numerical certificate.

## 1011. Verify the spatial cost

Set s=3(1−0.289β)/(2β). For m=m_A,m_O separately set

    d(m)=[1+u−s+√((s−1−u)²+4(sm−u))]/2,    z=s+d(m).

The quadratic majorant from §1006 bounds P(zI−T)⁻¹P by (z−1−u+m)P/[(z−1)(z−u)]. Its two nonconstant coefficients are positive for u<0. The chosen d makes this bound ≤P/s, equivalent to T−s(I−P)≤dI. Apply the two inequalities on the respective direct summands and sum. Paying βs‖(I−P)X‖² once gives spatial cost

    C_sp = β [8d(m_A)+4d(m_O)]

multiplying G, in addition to H_sp. The same comparison holds with positive time weights w_i since spatial plaquettes have equal time throughout. One can freeze the moment upper bounds at any larger certified endpoint and use its smaller penalty s, so the endpoint estimate applies on the entire interval below it.

## 1012. Use the temporal mixed derivatives separately

Take the weighted integration by parts of §1005 with w_i=exp(2α t_i). For a temporal edge write U,V for the two unit quaternions, X=√w_i ∇_i f, Y=√w_j ∇_j f, and t=β cosh α. The temporal interaction in the cross term is 2t X·Y. Since X⊥U and Y⊥V,

    2X·Y ≤ |X|²+|Y|²−[(X·V)²+(Y·U)²]/2.

Indeed |X−Y|² dominates each of the two normal squares. Average X over V given all other links to obtain X₀. For 0<ε<1, the scalar Young inequality and the conditional second moment bound v give

    E(X·V)² ≥ (1−ε)v E|X|² − (1−ε)(v+1/ε) E|X−X₀|².

The last variance is at most w_i E‖∇_j∇_i f‖²/3 by the single-tilt gap. Choose ε=t/6 for t<6. Then (1−ε)(v+1/ε)≤1/ε. After multiplication by t/2, this consumes at most the one ordered temporal mixed square. The other endpoint uses the reverse ordered square. Neither was charged in §1011. Each time link has at most two temporal partners, giving total cost

    C(β,t)=C_sp + 2t [1−(1−t/6)v/2].

## 1013. Uniform endpoint and transfer estimate

For a smooth centered time-zero reading solve Lf=v₀ on the finite open strip with the weighted Laplacian of §1005. Its diagonal estimate and the preceding two disjoint mixed-square bounds give

    [3−C(β,β cosh α)] √G_w ≤ ‖∇v₀‖₂

when G_w>0. A translated observable at time n has covariance bounded by exp(−α n)√G_w times its gradient norm. As in §1005 take free ends to infinity for fixed n, then use the stationary transfer eigenfunction and let n increase. Thus Δ≥α whenever t=β cosh α<6 and C(β,t)<3. At α=0 the unweighted heat-bath comparison §995 also gives a simultaneous update gap ≥1−C(β,β)/3.

At β=0.404, the upper cost is below 2.992529. The same endpoint moments and penalty are valid below that β, and the temporal term increases with t and decreases with v for t<6. This covers the interval continuously, independently of the grid checks. The following are conservative lower roundings in lattice units.

| β | Δ at least |
|---|---:|
| 0.350 | 1.365 |
| 0.392 | 0.668 |
| 0.400 | 0.404 |
| 0.403 | 0.237 |
| 0.404 | 0.142 |

The script Wilson-1007-1013.py rounds roots outward using integer arithmetic. It tests 404 endpoint costs, five gap roundings by upper cosh series, nine quaternion basis traces and 1,000 temporal penalty values. These checks do not formally verify the analysis. The endpoint is sufficient, not an optimal threshold.

The remaining estimate treats repeated gradients on distinct plaquettes as free to vary independently after the spatial penalty has been charged. The next question is how much of the worst resolvent direction is compatible with a common slice gradient. The explicit positive remainder in §1010 gives a baseline for that comparison. This work does not reach β=1, continuum scaling or a continuum construction.

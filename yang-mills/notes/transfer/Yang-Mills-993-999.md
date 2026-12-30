# Yang–Mills 993–999 | Two unused links in a plaquette

19 December 2026. Research derivation in four-dimensional SU(2) lattice gauge theory. Normalize the Wilson weight as exp(β Σ_p Re Tr(U_p)/2). Spatial tori have even periods at least four. The estimate below is for 0≤β≤0.354 in lattice units. It uses the finite-volume positive stationary transfer construction of Appendix I and the single-tilt and two-color lemmas in §§910, 917, 952, 973, 987. It makes no claim about priority, weak coupling or construction of a continuum theory.

## 993. What has to improve

The spacetime link argument of §987 bounds the sum of eighteen adverse terms by their absolute operator norms. For two links sharing one plaquette, conditional on all other links their joint law is proportional to

    exp(h·U + k·V + β U·O V)

with U,V on the unit three-sphere and O orthogonal. Either conditional law is a spherical tilt. Recall three estimates. A tilt has Poincaré gap ≥3, covariance ≤I/4, and at field length ≤t its mean length is ≤κ(t)=t/[4+t²/(6+t²/8)]. The last inequality follows by three steps of the positive continued fraction in §973, using monotonicity of mean length. In particular the mean map has Lipschitz constant 1/4.

The two-link maximal correlation is ≤r=β/√12. Indeed for centered unit singular functions with correlation σ, differentiate the conditional mean of the U reading given V. Covariance Cauchy and the tilt covariance bound imply σ² E|∇g(V)|²≤β²(1−σ²)/4. The conditional gap for V given U gives 3(1−σ²)≤E|∇g|². Smooth positive compact kernels justify using the leading singular pair when σ>0. The same proof holds for a matching of such links with arbitrary fixed linear fields, using product gaps. For a scalar or vector reading w of a pair this gives

    Var(w) ≤ [E|∇_U w|²+E|∇_V w|²]/[3(1−r)].

Indeed the two centered conditional projections have sum of norm ≤1+r by the addition map, and both conditional variances are bounded by their respective derivative energies divided by three.

## 994. Retain the mixed derivative energy

On a compact finite product let W be the log density and L_i the positive weighted Laplacian in link i, L=Σ L_i. Group noninteracting links in colors c and put L_c=Σ_{i in c} L_i. For smooth real f set G=E Σ_i |∇_i f|². Write H for the sum of E‖∇_k∇_i f‖² over ordered pairs in distinct colors. Integration by parts gives

    ‖Lf‖² = Σ_c ‖L_c f‖² + H
               − Σ_{i,j of different colors} E Hess_ij W(∇_i f,∇_j f).

For i≠j, differentiate L_j f in variable i. The weighted Laplacian in j applied to ∇_i f gives the positive mixed square and differentiation of the drift gives the negative Hessian term. Distinct factors introduce no cross curvature. Conditional on the other colors, each color is a product of tilts, hence Σ_c‖L_c f‖²≥3G by conditional spectral calculus.

The point of the next transformation is to pay for fluctuations in a plaquette coefficient out of H. Discarding H first would prevent this.

## 995. From diffusion to simultaneous updates

Suppose the mixed Hessian sum above is ≤H+CG with C<3. Then

    ‖Lf‖² ≥ (1−C/3) Σ_c ‖L_c f‖².

For a smooth centered reading v solve Lf=v on the finite connected compact product. Positive density and ellipticity give a smooth solution modulo constants, with no uniform inverse assumed. If Q_c is the defect from conditioning on the exterior of c, L_c f has zero conditional mean. Therefore

    ‖v‖²=Σ_c ⟨Q_c v,L_c f⟩,
    Σ_c ‖Q_c v‖² ≥ (1−C/3) ‖v‖².

Extend by density. This conversion incurs no factor counting lattice sites. It applies to whole-color updates.

## 996. Alternating observations in time

Use the open temporal gauge construction in §998 and take its stationary limit. Let g be a common lower bound for the simultaneous color gap there. A centered physical transfer eigenfunction of unit variance has readings f_t with E f_t f_u=s^|t−u|, s=exp(−E) in (0,1). For a fixed spatial direction and transverse spatial parity let d_t be the residual after erasing just that group at time t, keeping everything else. Write e=E d_t². Then E d_t f_u=e times the indicator t=u. Also E d_t d_u=0 if |t−u|>1 by locality and exterior orthogonality.

For adjacent times condition on the complement of the two erased groups. Only matching temporal interactions remain between them. Each slice reading then depends on its own group alone. If two singular readings have correlation σ, their residuals after predicting each from the opposite group have squared norms 1−σ² and cross product −σ(1−σ²). Expanding in singular systems, including zero modes, and applying §993 and conditional Cauchy gives |E d_t d_{t+1}|≤r e.

Apply Cauchy to the two sums of (−1)^t d_t and (−1)^t f_t over N consecutive times. Divide by N² and take N to infinity. This gives

    e² ≤ (1+2r)e (1−s)/(1+s).

Meanwhile the ordinary nonalternating sum of f_t has variance per term tending to (1+s)/(1−s). For each spacetime color the residuals of its affected slice readings are conditionally independent and centered at fixed exterior, since all members of that color are conditionally independent. Its total squared loss is the sum of its time contributions. Summing colors thus costs N times the sum of the six values of e. Apply the gap first on finite strips with N fixed, send the free ends to infinity, then increase N. Hence

    g ≤ 6(1+2r) tanh²(E/2),
    Δ ≥ 2 artanh √[g/(6(1+2r))].

One can also use §992's ordinary regression comparison Δ≥arcosh[6/(6−g)]. Take the stronger of the two. Zero transfer eigenvalues give no finite-energy restriction.

## 997. Stress test on signs

At the identity background, for each pair of spacetime link colors fix the remaining links to the identity. All mixed quaternion blocks take the positive radial scalar direction to the same scalar direction because inversion preserves real part. Constant scalar vectors therefore attain all the ambient row norms on their respective pinned fibers. This neither gives an admissible radial tangent at identity nor constructs one gauge-invariant slow observable. It explains why a uniform improvement based solely on signs of the ambient blocks is suspect. The next step instead uses integration against the actual conditional law.

## 998. Open temporal gauge

Use a finite strip with free temporal ends and periodic space. Recursively choose site gauges starting at the first slice so that all temporal links become identity. At fixed temporal links this is a Haar-preserving change of each spatial variable. Temporal link integration then contributes one. Gauge-invariant slice readings are unchanged. The remaining action has the usual spatial plaquettes and temporal terms β U_{x,i,t}·U_{x,i,t+1}. Each spatial link has four spatial plaquettes and at most two temporal neighbors. Use six spacetime colors indexed by spatial direction and parity of the two transverse spatial coordinates plus time. No spatial plaquette or temporal pair repeats a color.

The open-strip transfer has kernel given by the exponential of temporal dot products with half the spatial weight on either side. It is continuous, strictly positive, symmetric and positive semidefinite by expansion of the exponential dot product. Its simple leading state is invariant under simultaneous spatial gauge transformations. On invariant readings the transfer agrees with the gauge-averaged physical transfer by changing the integration variables on one slice. Positive boundary weights give convergence to the ground-state process for fixed interior windows as the ends recede by the compact spectral decomposition. The update errors for continuous readings use only the slice and nearest neighbors. This establishes the limit used in §996 without setting temporal holonomy to identity on a periodic time circle.

The six pinned time-zero errors for physical readings agree with those in the unfixed representation: condition first on all temporal links and apply the same change of variables, which maps each spatial exterior bijectively onto its transformed exterior. Pass from free strips to the stationary vacuum for local tests. Thus §§986 and 979 apply to this g as well.

## 999. Reapply averaging to the unused pair

For each ordered pair i,j in a spatial plaquette, condition on everything except its other two links U,V. At fixed retained links the mixed Hessian of the normalized trace applied to fixed tangent vectors x,y is a bilinear form U·B V with ‖B‖≤|x||y| by multiplicativity of quaternion norm. Let κ=κ(6β) from §993 and define

    m=κ²+(β/4)(1−κ²).

For any norm-one matrix B the conditional mean of U·B V has magnitude at most m. Indeed write a=|EU|, b=|EV|, both ≤κ by conditioning once more. The conditional mean of U given V is β/4-Lipschitz. Independent-copy symmetrization bounds the centered cross term by (β/4)(1−b²), and reversing the roles also gives (β/4)(1−a²). Thus the total is at most ab+(β/4)(1−max(a,b)²)≤m for β≤4.

Set x=∇_i f, y=∇_j f, with bars denoting their conditional means over the unused pair. Their tangent spaces are fixed under this conditioning. In the mixed term first replace x by its mean, then y. The mean-mean contribution summed over ordered spatial pairs is at most 12mG before multiplying by β, since each link has twelve ordered partners. The error is bounded by sums of |x−x̄||y| and |x̄||y−ȳ|. By §993,

    Σ E|x−x̄|² ≤ 2H/[3(1−r)].

Indeed for each ordered i,k sharing a spatial plaquette there are two choices of j leaving k unused. Every such pair lies in distinct colors and shares just one plaquette. The same holds for y. Cauchy with Σ E|y|²=12G and Σ E|x̄|²≤12G bounds the total error by 2√[8HG/(1−r)]. Temporal pairs add at most 2βG. Using 2uv≤u²+v² proves the hypothesis of §995 with

    C(β)=2β+12βm+8β²/(1−β/√12).

For exact checks replace 1/√12 by the larger rational 289/1000 throughout this cost. At β=177/500 the resulting cost is below 2.995799, hence g=1−C/3 is positive. The upper bound is increasing on this interval. For example κ(t)=t(48+t²)/(192+12t²) has derivative with numerator 9216+12t⁴, and m increases there. Consequently the six-color sweep contracts uniformly over spatial volumes for 0≤β≤0.354. On compatible volumes p₈≥g/6. At β=0.35, g≥0.02276 and the alternating estimate gives Δ≥0.1124 in lattice units. At β=0.354 it gives Δ≥0.0278. These conservative endpoints are sufficient bounds, not a phase boundary.

The remaining bottleneck is paying for the full mixed-derivative fluctuation with worst-case conditional pair variance. A next test is to estimate the operator taking a link gradient to its collection of conditional residuals, retaining the overlaps between the two choices of unused pair. A sum of their separate norms loses the correlation structure. Neither β=1 nor continuum scaling is covered.

Wilson-993-999.py verifies the ordered multiplicities on three tori, the rational cost at 354 coupling values and 1,000 alternating-sum identities. These are finite checks of ingredients, not formal verification of the argument.

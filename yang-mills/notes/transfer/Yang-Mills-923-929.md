# Yang–Mills 923–929 | Transport between low-frequency subspaces

19 December 2026. Research derivations after §§839–922. No formal verification. Unit coupling SU(2), even spatial periods at least four. On a fixed seam and reflected horizon h use centered predictions f_r(X_r) with I_r=‖f_r‖², E[f_{r−1}|X_r]=f_r. Let p_r be the marginal and Γ_r the conditional covariance of the full action score including temporal gauge noise. On smooth physical readings L_r=D_{p_r}Γ_r⁻¹∇ is positive, with its self-adjoint realization on the compact product of unit spheres. The operator preserves physical readings by gauge symmetry. Use 2≤r<h, dropping subscripts locally. Stop at extinction. Section 922 gives k=⟨f,L(1+L)⁻¹f⟩/I. The new two-step test in §929 uses the uncapped energy instead.

## 923. Low modes are locally insensitive

Let Π_i average link i given all other X links. By §917 the conditional Poincaré cost is P₀=1+4(√e−1)/9. The two independent temporal scores conditional on X have lengths at most one per link, so Γ_ii≤2 Id. Pointwise dual Cauchy gives |∇_i g|²≤2∇g·Γ⁻¹∇g. Thus for functions in the spectral space [0,a] of L,
    ‖(1−Π_i)g‖² ≤ 2P₀ a ‖g‖².
For nonnegative weights w_i measurable outside i, with Σw_i≤1 pointwise, B=Σ w_i(1−Π_i) is a positive contraction and B≤2P₀L in quadratic form. Use the full space for this comparison if weights are not gauge invariant. Inverse order of positive resolvents gives
    k ≥ ⟨f,B(2P₀+B)⁻¹ f⟩/I ≥ Σ E[w_i Var(f|outside i)] / [(1+2P₀)I].
This permits a common pilot record avoiding the candidate pivots. No uniform positive selected variance has been established.

## 924. A degree-dependent covariance estimate independent of volume

For a gauge-invariant polynomial φ of total degree at most q≥1 in unit quaternion coordinates (equivalently, total SU(2) representation labels ≤q), write G=E|∇φ|² and H=E‖Hess φ‖². We obtain
    E[∇φ·Γ∇φ] ≤ [18+(531/2)q²]G.

Condition on all path variables except a single spatial link color of X. Its conditional law is a product of tilts exp(V), V=t·x with |t|≤6 per link. For one tilted sphere orthogonally split the polynomial filtration by degree in the tilted inner product. A reading h in the j-th layer has (−Δ−j(j+2))h of degree less than j by the harmonic decomposition on S³. The tilted energy is therefore
    E|∇h|² = j(j+2)E h² + (1/2) E[h²(ΔV+|∇V|²)].
This follows by integrating the drift term by parts in the tilted measure. Here ΔV+|∇V|²=−3V+|t|²−V²≤36+9/4. For j≥1 the energy is ≤(177/8)j² E h². The zero layer has zero energy.

The tilted generator maps degree j to at most j+1. By symmetry, layers with separation at least two have zero energy cross term. In the product basis, the sum of link generators has the same property for total degree, and distinct multi-indices of the same total degree have zero energy cross term because a single summand changes at most one index. The energy of one total layer is thus bounded by (177/8)q² times its norm squared, using Σ j_i²≤q². Split even and odd total layers and apply Cauchy to incur at most a factor two. Sum the six color estimates after averaging. This proves the gradient bound (531/2)q² times the norm squared for any such scalar polynomial.

Apply that bound to each component of the gradient in a left-invariant orthonormal frame. These derivatives preserve polynomial degree. The sum of their gradient energies equals H+2G: the connection in a unit quaternion frame has the antisymmetric cross-product coefficients, whose squared contribution is 2G, with zero cross term against the symmetric Hessian. Now E[∇φ·Γ∇φ]≤E(D_ρ∇φ)²≤H+20G by §895. This proves the claim. In particular the self-test applied to a degree-q predictor gives k≥G/[(18+(531/2)q²)I]. Low weighted frequency alone does not imply a degree bound, and the actual ratios are not assumed polynomial.

## 925. What recursion on the optimized residual can do

Put Q=(1+L)⁻¹ and a_j=Q^j f. The new optimized fraction for this input at the same radius is
    k_j=1−⟨f,Q^{2j+1}f⟩/⟨f,Q^{2j}f⟩ ≤ k.
It decreases by log-convexity of moments on [0,1]. The actual full-path least-squares residual is already orthogonal to all the divergence tests used to obtain it. Repeating the identical fit gives no extra projection energy. For j≥1,
    ‖f−a_j‖²≤jkI,      ⟨a_j,L a_j⟩/‖a_j‖²≤k/(1−k).
The first follows from (1−x^j)²≤j(1−x). The second is the ratio of consecutive moments minus one. Thus small k produces an explicit smooth low-energy approximation. The next step is to test whether these approximations can persist through different radii.

## 926. Remove hidden gauge noise with a certified approximation

Let Z,X,Y be successive records and let barρ be their marginal. Then D_barρ W=E[D_ρ W|Z,X,Y] for X-dependent fields. The projected scores from the two sides are independent given X, and preserve the two witness pairings of §905. Their conditional covariance barΓ satisfies 0≤barΓ≤Γ. Use C=barΓ+εΓ with ε>0 to retain ellipticity. For any smooth trial b put W=C⁻¹∇b, L_C=D_p C⁻¹∇, e=f−b−D_p W. Write
    F(W)=1−(‖f−D_p W‖²+E[W·C W])/I.
For the regularized optimum k_ε one has
    0≤k_ε−F(W)=⟨e,L_C(1+L_C)⁻¹e⟩/I≤‖e‖²/I.
This follows by expanding the quadratic objective around b_*=(1+L_C)⁻¹f. The upper error bound needs no spectral-gap factor. As ε decreases to zero the optimal values increase to the gauge-integrated supremum by testing each fixed W. The §920 ellipticity lower bound cannot simply be transferred to barΓ.

## 927. Put the low modes on one path space

Let P_j project onto the centered L_j modes of eigenvalue ≤a, a>0. Let U_j g=g(X_j) be the isometric embedding into the common path space. For radii l+1 through b, all interior, put m=b−l and
    B=‖Σ U_j P_j U_j*‖.
The Markov identity U_j*U_l f_l=f_j gives Σ ‖P_j f_j‖²≤B I_l. Only the chosen physical subspaces enter this comparison.

The incoming score derivative from §891 gives a stronger bound than the capped resolvent at each arrival. For any tangent vector w, w·∇f_j is the covariance of f_{j−1} with the inward temporal score along w conditional on X_j. Its squared value is ≤Var(f_{j−1}|X_j) w·Γ_j w, since the outward score adds positive covariance. Maximize pointwise and integrate:
    ⟨f_j,L_j f_j⟩ ≤ I_{j−1}−I_j.
Thus Σ ‖(1−P_j) f_j‖²≤(I_l−I_b)/a. Combining the two bounds and Σ I_j≥m I_b gives
    I_b/I_l ≤ (B+1/a)/(m+1/a).
This is informative only when the path-space norm is sufficiently below m. The estimate uses the same horizon and seam throughout.

## 928. Stationary comparison and circularity audit

For stationary physical transfer T with nonconstant norm s=exp(−Δ), let Tf=sf be a centered unit leading eigenfunction. Take f_{j−1}=f/s as a reading on the preceding slice. By reversibility the inward and outward conditional score covariances are identical when using the time-symmetric Wilson representation. Hence the previous energy bound sharpens to ⟨f,Lf⟩≤(s⁻²−1)/2. Equivalently §905 gives k≤tanh Δ by its two-sided denominator. Either shows concentration near zero when the transfer gap closes.

For the stationary low projection P at threshold a let c=‖PTP‖. Then
    s ≥ c ≥ s [1−(s⁻²−1)/(2a)]_+ .
Indeed ‖Pf‖² is at least the bracket by the spectral energy bound. The positive transfer dominates s times the rank-one projection onto f on centered readings, so evaluating on Pf gives c≥s‖Pf‖². Therefore a uniform deficit of c from one at fixed a is equivalent to a stationary transfer gap. Merely demanding this stationary bound would restate the target.

## 929. A two-radius contraction test for the actual seams

For consecutive interior radii r,r+1 define c_r=‖P_r U_r* U_{r+1} P_{r+1}‖. It is the maximal absolute correlation between unit readings from the two selected subspaces (zero if either is empty). The sum of the two path-space projections has norm ≤1+c_r by bounding the block Gram matrix of their embeddings. Section 927 with m=2 yields
    I_{r+1}/I_{r−1} ≤ 1− a(1−c_r)/(1+2a).
Even if each radius separately contains low modes, they must remain correlated across the bridge to obstruct this test. A weaker sufficient check uses only the actual projected readings P_j f_j. Replace each subspace by its span of that one reading. Projection of the path input onto that line is still P_j f_j. The same inequality holds with c_r replaced by their absolute normalized correlation (zero for a null reading). For example a=1 and correlation ≤0.9 force at least 1/30 loss across the pair.

For βN pairs with disjoint time steps per remaining seam and correlation ≤1−δ, the exponent in §851 is at least −β log(1−aδ/(1+2a)). If all interior pairs are used, log losses can be summed with a factor 1/2 to account for overlaps. The unresolved task is proving a correlation deficit on genuine nonstationary seam predictors, independently of a transfer-gap assumption. No uniform gap or continuum result follows yet.

## Checks

Wilson-923-929.py checks 720 finite nonstationary conditional chains with synthetic arrival generators, 396 scalar moment inequalities and the degree coefficient in exact fractions. It uses uniform three-state spaces, consecutive channels with different leading centered directions and prescribed positive singular values. The tests check the overlap algebra and do not simulate Wilson dynamics or verify the analytic lemmas formally.

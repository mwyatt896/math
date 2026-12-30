# Yang–Mills 902–908 | Ordered spatial divergence and finite correction

19 December 2026. Research derivations after §§839–901, without formal verification. Unit-coupling SU(2), even spatial periods at least four. Fix a seam, reflected horizon h and 2≤r<h. Let Z,X,Y be consecutive records, u=f_{r−1}, f=f_r and E[u|X]=f. Write J,I,K for the consecutive variances. The full bridge density is ρ and the X marginal p. Use unit S³ metrics and D_ρ W=−div_X(ρW)/ρ for a smooth tangent field depending only on X. Define D_p similarly. The full record has d=4N links.

## 902. Smooth local tests

For a centered smooth reading g of k fixed X links solve −Δ_{p_B} φ=g on the block marginal with mean zero, using Δ_p=Δ+∇log p·∇. The density ratio is ≤exp(12k) by varying the incident plaquettes. Comparison with the product Haar gap 3 yields G=E|∇φ|²≤exp(12k)‖g‖²/3. The marginal log Hessian equals an averaged full log Hessian plus a conditional covariance, hence is bounded above by (18+36k)Id by §895 and the score norm 6 per link. Integrated Bochner gives H+20G≤‖g‖²+(36+36k)G≤C_k‖g‖² for H the mean squared Hessian and C_k=1+12(1+k)exp(12k). For f=g the §901 ratio is at least 1/C_k. If ‖f−g‖≤ε√I, integration by parts and §895 give √k_r≥[(1−ε)/√C_k−ε]_+. The cost grows rapidly in k.

## 903. Ordered rotations

Order the links. Choose a left-invariant rotation at each i with coefficients depending only on earlier links. Its link divergence vanishes and the covariant derivative along its own flow is zero. For the combined field,
    E(D_ρ W)²=−E Hess_X logρ(W,W)≤18 E|W|².
For diagonal entries integrate by parts in that link. For i<j integrate the i,j product by parts in j. The earlier field has no dependence on j so only the mixed log Hessian remains. Choosing coefficients equal to the conditional left gradients of f given preceding links yields the §905 ratio at least their summed squared norms divided by 18I. Conditional means may vanish. Section 908 allows each coefficient to depend also on its own link.

## 904. Explicit plaquette probes

For normalized traces Z_p put v_p=E[f D_ρ∇Z_p]. The cost H+20G for φ=Σ a_p Z_p is ≤Σ a_p²(344−260 E Z_p²). Each of four gradient blocks has squared norm 1−Z_p², each diagonal Hessian block is −Z_p Id₃ and each of twelve mixed blocks has squared norm 2+Z_p² by restriction of an orthogonal quaternion map to tangent hyperplanes. Four squares meet one link but two distinct links determine at most one square. Cauchy gives 320(1−Z_p²)+48Z_p²+12(2+Z_p²). Optimizing the diagonal bound gives k_r≥Σ v_p²/(344−260 E Z_p²) divided by I. Uniform pairing strength remains open.

## 905. Two-sided estimate for vector fields

Set c=E[∇f·W], B=E(D_ρ W)². The conditional mean of D_ρ W given X is D_p W. Its fluctuations are the negatives of the inward and outward centered action scores contracted with W, independent given X. The centered inward score contraction pairs to c with u−f by differentiation. The projection of D_ρ W onto X and the outward path is centered given Y and pairs to c with f−f_{r+1}. The squared norms of these two witnesses sum to B. Thus
    c²[1/(J−I)+1/(I−K)] ≤ B.
As in §901, k_r=c²/(I B) gives log(I_1/I_h)≥2 Σ k_r. Omit null witnesses and stop at extinction. No gradient restriction on W is needed.

## 906. Joint projection on one edge

On edge r to r+1 use the outward witness T_r and centered inward score contraction U_{r+1} from the next test. Both are orthogonal to functions of X_{r+1} and pair to c_r,c_{r+1} with f_r−f_{r+1}. Hence I_r−I_{r+1} is at least the quadratic form of their Gram pseudoinverse on these two correlations. With crossing gauges retained the cross term is the expected contraction against the mixed temporal action Hessian by integrating T_r by parts in X_r. Each crossing is an orthogonal quaternion coupling, giving absolute cross term ≤‖W_r‖₂‖W_{r+1}‖₂. No strict improvement is assumed.

## 907. Limits of scalar optimization

The §901 denominator H+20G dominates both ‖−Δ_p φ‖² by conditional Jensen and 20G. Taking a convex combination and using spectral Cauchy gives, for the normalized spectral measure μ_f of −Δ_p,
    sup k_r(φ) ≤ ∫ λ/[(1−θ)λ+20θ] dμ_f(λ),   0<θ≤1.
A marginal eigenfunction at λ thus has upper bound min(1,λ/20). Uniform positivity for all readings requires a marginal Poincaré gap. This upper bound concerns the original scalar cost only.

## 908. Reapply the operator to the error of each ordered lift

Let F_i reveal the first i links. For smooth centered h' write
    d_i(h')=E[h'|F_i]−E[h'|F_{i−1}].
For each prefix solve on the current single sphere
    −Δ_{p_i} ψ_i=d_i(h'),    W_i(h')=∇_i ψ_i,
where p_i is the density given the predecessors. Choose conditional mean zero. Smooth dependence follows from elliptic inversion on a compact sphere, adding the conditional mean projector to remove the constant kernel. W_i has no dependence on later links. Each density ratio is ≤exp(12), so the single-link Haar gap and orthogonality give
    Σ E|W_i|² ≤ exp(12) ‖h'‖²/3.

Write A_i=D_{ρ,i} W_i. Differentiating the prefix marginal yields E[A_i|F_i]=d_i(h'). Given F_i the fluctuation is a centered full link score contracted with −W_i, with uncentered score norm ≤6. Thus Σ E A_i²≤‖h'‖²+36 Σ E|W_i|². For i<j integration by parts in j gives
    E[A_i A_j]=−E[Hess_{ji} logρ(W_j,W_i)].
Only links sharing a spatial square interact. Each mixed operator norm is ≤1 and the conflict degree ≤12. Bounding twice each product by the sum of squares gives
    ‖D_ρ W(h')‖² ≤ ‖h'‖²+48 Σ E|W_i|² ≤ C ‖h'‖²,
    C=1+16 exp(12).
This constant is independent of d and of derivatives with respect to the prefix.

Define R h'=h'−D_p W(h'). If E[h'|F_j]=0, all increments through j vanish. The i=j+1 divergence has conditional mean d_{j+1} given F_{j+1}. All later terms have conditional mean zero there by the tower property. Thus E[R h'|F_{j+1}]=0. Starting with a centered h' at j=0 proves R^d h'=0 exactly.

Take h_m=Σ_{j=0}^{m−1}R^j f. Then
    D_p W(h_m)=f−R^m f,    c_m=I−⟨f,R^m f⟩.
Thus k_r≥(I−⟨f,R^m f⟩)²/(C I ‖h_m‖²) when h_m is nonzero. At m=d the residual vanishes, giving
    k_r ≥ 1/(C P_r),    P_r=‖h_d‖²/I.
The ordering may be chosen separately for each radius. A sufficient target is Σ_r 1/P_r≥αN for each remaining seam. Then the exponent in §851 is at least 2α/C. No such bound is proved. Nilpotence permits large intermediate growth. The generic estimate ‖R‖≤1+√C gives only an exponential worst-case upper bound on the inverse cost.

An alternative is to optimize over W(f), W(Rf), … by §905 with the exact divergence Gram form. This avoids requiring the full inverse when a partial lift suffices. Conditional densities and Poisson solutions here are mathematical objects, not assumed efficient computations.

## Exact controls

Wilson-902-908.py tests an analogous triangular construction on positive binary laws. A latent fair bit is copied independently with accuracy p. The target is the posterior mean sign. The i-th discrete divergence is the martingale increment times the ratio of its prefix conditional mass to its conditional mass given all other bits. It has zero mean given all others and the required projection given the prefix. The code checks each residual prefix and exact recovery by rational arithmetic. At p=0.9 squared input amplification rises from 2.21 at two bits to 593.23 at ten. This tests the algebra outside the Wilson model. No uniform lattice gap or continuum construction is established.

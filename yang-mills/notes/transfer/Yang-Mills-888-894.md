# Yang–Mills 888–894 | Finite reverse probes at exponential accuracy

19 December 2026. Research derivations following §§839–887. Unit-coupling SU(2) on even spatial tori of side at least four. No formal verification. Fix a seam change and outer horizon h, m=4h+2 asymptotic to cN with N spatial links. Use the full four endpoint slices, d=4N links. Under §840 let Z=X_{r−1}, X=X_r for 2≤r≤h. Write u=f_{r−1}, f=f_r for the centered seam ratios, J=I_{r−1}, I=I_r for their squared norms. Stop at extinction. Let A be prediction from Z to X and R=A* the reverse, so f=Au. For centered probes g on X the §887 excess ratio is
    Q(g)=⟨f,g⟩²/(I ‖Rg‖²) ≤ J/I.
Omit zero denominators. All projections, norms and adjoints use the fixed bridge marginals unless specified otherwise.

## 888. The second reverse probe

Put C=AR, b=⟨f,Cf⟩/I, t=(C−b)f, v=‖t‖²/I, w=‖Rt‖²/I. The self-probe gives 1/b. If v>0, then ⟨Rf,Rt⟩=Iv implies w>0. Minimizing ‖R(f−a t)‖² at a=v/w yields
    Q(f−(v/w)t)=1/(b−v²/w).
The numerator inner product remains I. For v=0 keep the first probe. This enhancement measures spectral spread, which need not be appreciable.

## 889. Explicit dictionary on the genuine bridge

Use §840 with the clean transfer P on endpoint records rescaled by a scalar so P=M K M on physical functions. M multiplies the positive product of spatial half-weights, K is independent temporal convolution normalized to preserve constants. Integrated temporal gauges implement projection onto physical functions and can be dropped here by invariance. Rescale all F_j,G_j consistently. With H=F_{2h−r}, B=PH, the reverse conditional density gives
    Rg=P(Hg)/B.
For a finite gauge-invariant polynomial p in link quaternion coordinates, set
    g_p=(K⁻¹ p)/(M H),    Rg_p=M p/B.
In the link representation basis the inverse multiplies by the product of b_0(1)/b_j(1) from §873. Each factor is finite and nonzero. Subtracting the mean centers both sides. The polynomial degree refers to p (equivalently the deconvolved numerator), not to the entire divided probe.

Let E_D be the minimum squared distance of u to constants plus {M p/B : degree p≤D}. Finite least squares in the Z marginal computes this distance without applying the inverse. Projecting u onto that space gives
    sup Q(centered g_p)=(J−E_D)/I,
with a zero convention for empty centered spans. The result follows by adjointness. Optimizing the degree does not itself control J/I.

## 890. Aggregate residuals across scales

For probes g_j write G_ij=⟨Rg_i,Rg_j⟩, z_j=⟨f,g_j⟩, c_j=⟨Rf,Rg_j⟩. Since ⟨u,Rf⟩=I,
    J−I=I−‖Rf‖²+‖u−Rf‖²
       ≥I−‖Rf‖²+(z−c)ᵀG⁺(z−c).
This is a projection on the reverse images. If the correlation matrix of nonzero reverse images has largest eigenvalue at most L, the last term is at least Σ (z_j−c_j)²/G_jj divided by L. This follows by normalizing the vectors and bounding the frame operator. Omit null vectors. Include f among the probes to recover the optimized projection without losing its baseline.

## 891. Spatial derivative test

Let S be the tangent gradient in X of the incoming temporal action, keeping the temporal gauges before integration. Each link component is the tangent projection of a unit quaternion. Differentiating the conditional quotient cancels all X-only factors and gives
    ∇f = E[(u−f)(S−E[S|X])|X].
Let Γ=Cov(E[S|X,Z] | X). Conditional least squares against the centered conditional score gives
    J−I ≥ E[(∇f)ᵀ Γ⁺ ∇f].
The gradient lies in the covariance range by the displayed identity, and the conditional prediction error integrates to J−I. Restricting to any k links bounds the covariance trace by k, giving J−I≥E|∇_block f|²/k. This specializes the earlier score approach (§§767–829) to the nonstationary bridge. A uniform lower bound in units of I is missing.

## 892. One terminal probe across a strip

For a<b choose centered g_b and propagate it backwards by g_{j−1}=E[g_j|X_{j−1}]. Let β_j=‖g_{j−1}‖²/‖g_j‖² and γ_b=⟨f_b,g_b⟩²/(I_b ‖g_b‖²)>0. Adjointness conserves the cross inner product. Cauchy at a yields
    I_b/I_a ≤ (∏ β_j)/γ_b.
The capture cost occurs once. Sum the positive parts of Σ(−log β_j)+log γ_b over disjoint strips. A terminal capture exp(−σN) or larger suffices if the reverse product is at most exp(−ρN) with ρ>σ. The product still needs an independent estimate.

## 893. Audit against restating the gap

In the stationary physical process use normalized transfer T on centered functions, with norm s=exp(−Δ). Injectivity and self-adjointness give dense range. Thus
    inf_{u≠0} sup_g |⟨Tu,g⟩|²/(‖Tu‖² ‖Tg‖²) = 1/s².
Indeed the inner supremum is ‖u‖²/‖Tu‖². Requiring a uniform stationary bound over all inputs is gap-equivalent. A fixed finite dictionary instead has infimum zero by choosing u orthogonal to its reverse images. On the reflected seams §881 also implies that at least one seam has log(I_1/I_h)≤mΔ+O(log N). No automatic excess follows from optimizing.

## 894. Reapply the operator to the approximation error

The actual seam has more structure than an arbitrary input. The following bound removes an exponential degree cost for absolute accuracy. It leaves the number of coefficients and their conditioning open.

Normalize H and B by one common positive scalar so that B/M is a probability average of exp(Σ x_i·h_i), |h_i|=1, over the adjacent hidden record and gauges. This follows from B=PH. Similarly, since r−1≥1, u is a ratio of two such integrals with a centered insertion inside the numerator bounded in magnitude by 2e. Indeed the insertion is U−E U from §841 and the endpoint half-weight cancels. Put W=B/M and approximate the target W u.

Extend the d quaternion inputs to the real cube in 4d coordinates. With one coordinate in the complex Bernstein ellipse of parameter 2 the imaginary part is at most 3/4. Therefore the denominator of the ratio has real part at least cos(3/4) times the integral of the absolute integrand. The real parts of the quaternion vectors have lengths at most 3. Hence W u is separately analytic there with modulus at most
    L_d=2e exp(3d)/cos(3/4).
On the physical group W≥exp(−d).

For completeness, the degree-n Chebyshev truncation in one coordinate has error at most 2 L_d 2^(−n) by the Laurent expansion on radius 2. Instead average partial sums n through 2n−1. This operator reproduces degree n and has norm at most 3 since it equals twice the order-2n Fejér average minus the order-n average, each a positive normalized convolution. Its error is at most four times the truncation bound. Telescope the product of 4d such operators with norm growth 3 per previous coordinate. The resulting polynomial has degree at most 8dn and sup error ≤4 L_d 3^(4d) 2^(−n). Average over endpoint gauge transformations on the group to make p physical. This preserves the error bound and total degree because rotations act linearly and the target is invariant.

Consequently
    √E_{8dn} ≤ (8e/cos(3/4)) exp(4d) 3^(4d) 2^(−n).
Centering can only improve the error. Given any fixed ρ>0 and 0<ε<1, choose n as the ceiling of
    [log(8e/cos(3/4)) + (4+4 log 3)d + ρN/2 + log(1/ε)] / log 2.
Then either J≤exp(−ρN), which already suffices on that seam by monotonicity, or the degree-8dn dictionary attains at least (1−ε²)J/I. For fixed parameters this is O(N²) degree uniformly in the radius and seam. Taking ε=1/N retains that order and costs at most O(1/N) in cumulative log accuracy over O(N) steps for large N.

This is a finite approximation theorem. It provides no uniform lower bound on the optimized excess. The Gram data involve the preceding unknown predictor, and the inverse convolution can amplify high frequencies severely. A useful next test must certify excess from a smaller observable family or a direct covariance estimate independent of the desired variance decay.

## Checks

Wilson-888-894.py verifies nine positive three-state conditional laws in exact fractions. In these examples the second direction recovers the full ratio because the centered space has dimension two and the directions are independent. The script also verifies the residual identity and alternating conditional predictions. This does not test the asymptotic Wilson inequality or formally verify the analytic derivations.

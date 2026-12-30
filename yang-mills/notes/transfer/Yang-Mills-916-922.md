# Yang–Mills 916–922 | Conditional cancellation and the optimal divergence test

19 December 2026. Research derivations following §§839–915. Unit coupling, SU(2), even spatial tori of periods at least four. No formal verification. Fix a seam and 2≤r<h on its reflected bridge. Use full endpoint records Z,X,Y at successive radii. Let u=f_{r−1}, f=f_r, v=f_{r+1}, so E[u|X]=f and E[f|Y]=v. Write J,I,K for their variances. The full density ρ retains all gauges. Its X marginal is p. For an X-dependent tangent field W define D_ρ W=−div_X(ρW)/ρ, and similarly D_p. All metrics are unit S³ products. Section 905 gives k(W)=⟨f,D_ρ W⟩²/(I‖D_ρ W‖²) and log(I_1/I_h)≥2Σ k_r. Omit null tests, stopping at extinction.

## 916. Separate the temporal scores

For one link let S_i^- be the incoming temporal score, m_i^-=E[S_i^-|X] and g=E[v|X]. Given any X prefix F_i including i, the quotient derivative gives
    E[∇_i f|F_i] = Cov(u−v,S_i^-|F_i) − Cov(f−g,m_i^-|F_i).
Indeed v and the incoming variables are conditionally independent given X. The spatial action cancels in the derivative because it depends only on X. The second covariance has squared norm in expectation at most I−K by |m_i^-|≤1 and ‖f−g‖²≤E(f−v)². This is a per-link estimate. Summing it over all links need not be uniform.

## 917. Single-link comparison with the four spatial staples fixed

Given a prefix revealing all spatial neighbors of i, its conditional law is a mixture of tilts μ_H on S³ with H=S+h, |S|≤4 fixed by the observed staples and |h|≤2 from the temporal terms. Use §910's single-tilt Poincaré constant 1/3.

The tilt covariance is ≤Id/4. Indeed for axial coordinate z and field length t, the axial second moment increases with t since the tilt of |z| is proportional to cosh(t|z|). Integration by parts gives m(t)/t=(1−E z²)/3 where m=E z. This is the transverse variance, decreasing from 1/4. Thus the axial variance m'(t) is also ≤m(t)/t. The log normalizer has this covariance as Hessian.

For two component fields separated by l≤4 interpolate at time t in [0,1]. Log-normalizer interpolation and weighted AM–GM give
    μ_t ≤ exp(t(1−t)l²/8)[(1−t)μ_0+tμ_1].
The derivative of the mean of a reading a has magnitude at most (l/√12)√μ_t(|∇a|²) by covariance Cauchy and the single-tilt bound. Integrate, square, and use symmetry. The integral of exp(2t(1−t)) is ≤1+2(√e−1)/3 by the chord on [0,1/2]. Averaging the squared mean difference of two independent labels with factor 1/2 and adding within-label variance gives the mixture cost
    P₀=1+4(√e−1)/9 < 1.289.
This also applies to the last link given every other X link. The general prefix bound remains 35.

## 918. Final color and last-link costs

Reserve one of the six independent colors for last. Use only its prefix increments in §908. The conditional fluctuations of each divergence term now cost at most 4 times the field energy because only the sum of two temporal staples varies. Mixed terms vanish by ordered integration by parts because links of a color share no spatial square. Thus the cost constant for the retained increments is 1+4P₀<6.154.

For a single last link the conditioning record is all of X. The two temporal scores are independent given X, so their conditional variance in a unit direction is ≤2. The true squared divergence cost for a last-link lift with increment b is ≤(1+2P₀)‖b‖²<3.577‖b‖². Neither smaller constant applies to arbitrary full orders. In particular, taking b=f−E[f|X outside i] gives k≥E Var(f|X outside i)/(3.577 I).

## 919. Renew the residual with any last link

After a least-squares fit of f by D_ρ W, let e=f−D_ρ W, m=E[e|X], and Γ=Cov(∇_X logρ|X). Then
    E[∇_X e|X]=∇m−ΓW.
This follows by differentiating the conditional density, since e−m is the centered full score dotted with W. Dropping this term would optimize the wrong residual. Define z_i=L_i⁻¹ D_i[∇_i m−(ΓW)_i], with the weighted operators of §909 for i given all other links. A lift on i with input z_i pairs with e to ‖z_i‖². Appending that witness and refitting improves the captured fraction by at least ‖z_i‖²/(3.577 I). If all z_i vanish, every ordered gradient lift is orthogonal to the residual: each component of any such lift is the gradient in one link of a function allowed by the corresponding last-link test. This does not exclude additional nongradient fields.

## 920. Temporal noise on the actual bridge

For fields on one independent color whose rotation coefficients depend only on X outside that color, the full score contractions are conditionally independent and centered given the full path exterior. Each has variance ≤6 m(6) times its squared rotation speed, by integration by parts in a tilted link. Here m(t) is the axial mean, and 6m(6)<4.69 by §869. Therefore the averaged Γ cost of those fields is ≤4.69 times their mean squared norm by conditioning. This is not a pointwise upper bound for unrestricted fields.

A pointwise lower bound holds in every direction. Fix X and a tangent vector w. In the inward temporal score, reveal all variables except the adjacent Z links of one color, retaining the temporal gauges. These free links are independent clean tilts with covariance ≥0.027 Id by §861. Their linear coefficients in the contraction have lengths |w_i| because the crossings act by orthogonal rotations. Taking the best of six colors gives inward variance ≥0.027‖w‖²/6. The same argument applies outward at Y. Conditional independence adds the variances. Thus
    0.009 Id ≤ Γ ≤ 2d Id,
where d counts X links and the upper bound follows by Cauchy on each side. This uses the full scores before integrating the gauges. The lower bound need not hold for a gauge-averaged score.

## 921. All-order stress test

For every allowed ordering the §909 energies obey Σ‖z_i‖²≤35 E|∇f|² by conditional Jensen, the one-link energy inequality and visiting each link once. In a control outside the Wilson specification, take a fair sign S and tilt independent Haar on n disjoint plaquettes by exp(τSΣZ_i), 0<τ<1. With normalizer Z(τ)>1 per plaquette the posterior mean is f=tanh(τΣ Z_i). The marginal density is cosh(τΣ Z_i)/Z(τ)^n. Integration gives
    I≥1−Z(τ)^(−n),   E|∇f|²≤4nτ² Z(τ)^(−n)
using |∇Z_i|²≤4. Every order has exponentially small adjoint energy here, even if an independent temporal output erases everything. This limits norm-based certificates relying only on one-link controls. It does not identify an obstruction in the actual Wilson seam or rule out exact normalized fits.

## 922. Optimize the full divergence including the hidden score cost

Reapply the correction to the full-path residual. For every smooth X field, conditional variance gives the exact objective
    ‖f−D_ρ W‖² = ‖f−D_p W‖² + E[W·Γ W].
Define the positive operator L=D_p Γ⁻¹∇ on the X marginal. At fixed finite volume §920 and positive smooth bridge densities give ellipticity. Solve (1+L)a=f and take W*=Γ⁻¹∇a. Then D_p W*=f−a. For every test V, the cross term of the residual objective vanishes because ⟨a,D_p V⟩=⟨ΓW*,V⟩. The minimum squared residual equals ⟨f,a⟩. Optimizing the scale of each witness therefore gives
    sup_W k(W)=⟨f,L(1+L)⁻¹ f⟩/I = ∫ λ/(1+λ) dμ_f(λ),
where μ_f is the normalized spectral measure for this weighted operator. This formula is for the full divergence cost of §905. It is different from using the ordinary marginal Laplacian or replacing the Bochner bound by a resolvent with an incorrect sign. The full space contains all ordered lifts and need not consist of gradients.

One can now target the spectral weight of the specific predictor. If a fixed fraction θ lies above λ₀>0 on βN radii per remaining seam, then log(I_1/I_h)≥2βN θ λ₀/(1+λ₀). Conversely for any a>0 the optimized k is at most a/(1+a)+μ_f((a,∞)). Thus preventing low-frequency concentration on average is essential for this method. Uniform positivity for all readings would itself require a spectral gap for L. The pointwise lower bound on Γ controls its inverse from above, not below. No uniform predictor spectral weight, physical transfer gap or continuum construction is claimed.

## Verification scope

Wilson-916-922.py compares the normal equations with the resolvent in 125 exact rational matrix examples and checks the numerical cost constants. The examples test the algebra and do not sample the Wilson law. The analytic results rely on the preceding single-tilt and clean-link estimates and have not been formally verified.

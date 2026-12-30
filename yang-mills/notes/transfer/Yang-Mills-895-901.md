# Yang–Mills 895–901 | Two-sided gradient estimates on a reflected bridge

19 December 2026. Research derivations following §§839–894. No formal verification. Unit-coupling SU(2) Wilson law on even tori with periods at least four. Fix a seam and the reflected bridge horizon h. At 2≤r<h let Z,X,Y be the records at r−1,r,r+1. Use the full endpoint space with the product of unit S³ metrics. Write u=f_{r−1}, f=f_r for centered ratios, J=I_{r−1}, I=I_r, K=I_{r+1}. Section 840 gives E[u|X]=f and E[f|Y]=f_{r+1}. Stop if variance vanishes. At clean X each spatial link meets four spatial and two temporal action terms. Conditional on X the inner and outer paths are independent, including the temporal gauges on their respective sides.

## 895. A volume-independent differential cost

Write ρ for the full path density, p for the X marginal and L_ρ φ=−Δ_X φ−∇_X log ρ·∇φ, acting on a smooth X reading φ. Put G_φ=E|∇φ|² and H_φ=E‖Hess φ‖²_HS. Condition on the entire exterior of X and integrate the weighted Bochner identity on the product of spheres:
    E(L_ρ φ)² = H_φ + E[(2 Id−Hess_X log ρ)(∇φ,∇φ)] ≤ H_φ+20G_φ.
The Ricci term is 2. For a normalized plaquette trace, differentiating the four quaternion factors twice along product geodesics bounds the absolute second derivative by the square of the sum of the link speeds. For spatial plaquettes this is at most four times the sum of squared speeds. Counting incidences gives 16 per X link. Each temporal plaquette contains only one X link and adds at most its speed squared, adding 2 per link. The coefficient is therefore 20. No bound on the marginal log-density Hessian has been assumed.

With c_φ=E[∇f·∇φ], integration by parts gives c_φ=E[f L_ρ φ]. Since L_ρ φ has zero conditional mean given the exterior, I−K≥c_φ²/(H_φ+20G_φ). Choosing φ=f gives G_f²/(H_f+20G_f).

## 896. Corrected covariance estimate

Let S_− and S_+ be X gradients of the incoming and outgoing temporal actions prior to integrating their gauges. Define
    V_±=E Var(S_±·∇φ | X),    M=E(L_p φ)².
Subtract the conditional mean of L_ρ φ given X. The fluctuations are the negatives of the two centered score readings. Conditional independence therefore gives the exact decomposition
    M+V_−+V_+=E(L_ρ φ)² ≤ H_φ+20G_φ.
Equivalently the integrated marginal Bochner formula reads
    E Hess log p(∇φ,∇φ)=H_φ+2G_φ−M.
The sign of M matters. This argument gives no bound by M plus a constant times G_φ with H_φ removed. In particular a marginal resolvent estimate obtained by reversing this sign is invalid.

## 897. Orthogonalizing successive score orders

Let p_x(z) denote the normalized conditional density of Z given X=x. In normal coordinates let s=∇ log p_x and t=vec(p_x⁻¹ Hess p_x). Both are centered under this conditional law. Differentiating the conditional mean of u gives the conditional inner products of u−f with s,t as g=∇f and j=vec Hess f. Smooth positive kernels on compact spaces justify differentiation at finite volume. Write Γ=E[ssᵀ|X], B=E[tsᵀ|X], t*=t−BΓ⁺s and W=E[t*t*ᵀ|X]. Then
    J−I ≥ E[gᵀΓ⁺g + (j−BΓ⁺g)ᵀW⁺(j−BΓ⁺g)].
The second term is the exact gain from adding the orthogonalized Hessian scores. The pseudoinverses are on the covariance ranges. Higher normalized density derivatives can be adjoined after projecting off previous orders. They do not automatically supply a fixed additional fraction.

## 898. Local polynomial approximation with error scaled to actual loss

Freeze the exterior z of k selected X links. The incoming conditional law including gauges is a tilt exp(Σ x_i·h_i) with unit h_i against a positive reference independent of x. The incoming observable u is independent of x before taking its conditional mean. The ambient derivative of f in a block coordinate is the corresponding covariance of u and h. Continue one coordinate to the Bernstein ellipse of parameter 2 with all other coordinates in the real cube. The denominator modulus is at least cos(3/4) times the absolute-integrand integral. For any physical reference block ξ the absolute tilt normalized to a probability has density ≤exp(8k) relative to the tilt at ξ, since the real vectors have length ≤3 and reference vectors length one.

Subtract the mean of u at ξ before estimating the complex covariance. Cauchy and sec(3/4)+sec²(3/4)<4 bound each derivative by 4 exp(4k) times the conditional standard deviation at (ξ,z). The coordinate polynomial construction of §894 is independent of ξ. Apply it to the 4k ambient derivatives, project onto tangent spaces, and integrate over (ξ,z). For block degree ≤8kn+2 one obtains a vector polynomial P with
    ‖∇_block f−P‖₂ ≤ 32 √k exp(4k) 3^(4k) 2^(−n) √(J−I).
The degree for fixed k and fixed accuracy in units of √(J−I) is independent of volume. Exterior-dependent coefficients remain unrestricted. This is neither a global degree estimate nor a relative error bound in units of ‖∇f‖.

## 899. Integrate out intermediate slices

For a<b let S_b be the last incoming action score and define
    L_{a,b}=E[S_b|X_a,X_b]−E[S_b|X_b],    Γ_{a,b}=E[L_{a,b}L_{a,b}ᵀ|X_b].
Differentiating the terminal conditional quotient gives ∇f_b=E[(f_a−f_b)L_{a,b}|X_b]. Thus I_a−I_b ≥ E[(∇f_b)ᵀΓ_{a,b}⁺∇f_b]. For a+1<b, the Markov property gives L_{a,b}=E[L_{a+1,b}|X_a,X_b], hence Γ_{a,b}≤Γ_{a+1,b} by conditional projection. The difference equals the conditional second moment of the discarded score. This sharper terminal test is charged to the whole strip. Overlapping strip losses cannot simply be added.

## 900. Audit of uniformity

An all-reading lower bound on G_f²/[I(H_f+20G_f)] would be too strong. At fixed volume take a fixed smooth centered physical reading and add a degree-j plaquette character multiplied by j^(−3/2), then recenter. Its Haar L² norm before scaling is one. On the four links the character is a Laplacian eigenfunction of eigenvalue 4j(j+2) for the negative Laplacian. Its Haar gradient norm is of order j and Hessian norm of order j² by Bochner. The positive continuous marginal is bounded above and below relative to Haar at fixed volume. The scaled perturbation thus has vanishing gradient norm but diverging Hessian norm. The ratio tends to zero for a nonconstant baseline. This is a diagnostic for the self-test, not an example of a seam predictor. Smoother test functions φ can avoid this particular issue.

## 901. Split the two conditional errors before estimating either

The central improvement uses the same test φ in both time directions. Differentiating f=E[u|X] gives
    c_φ=E[(u−f)(S_−−E[S_−|X])·∇φ].
Therefore c_φ²≤(J−I)V_−. The score here may include gauge noise, which only weakens the bound.

Next remove the inward fluctuations from L_ρ φ by conditioning on X and the entire outward path. Call the resulting variable T. It equals L_p φ minus the centered outward score dotted with ∇φ, with E T²=M+V_+. Because Y belongs to the outward path and E[L_ρ φ|exterior]=0, E[T|Y]=0. Also E[fT]=c_φ. Thus c_φ²≤(I−K)(M+V_+). Adding the two inequalities after dividing by the corresponding losses and using §896 gives
    c_φ² (1/(J−I)+1/(I−K)) ≤ H_φ+20G_φ.

Define k_r=c_φ²/[I(H_φ+20G_φ)] for a nonconstant test. In particular the self-test uses G_f² in the numerator. For positive surviving variances let a=I/J, b=K/I. Then
    k_r [a/(1−a)+1/(1−b)] ≤ 1.
Zero losses force c_φ=0, handled by the trivial bound. For k_r>0, rewriting a/(1−a)=1/(1−a)−1 and applying the harmonic mean inequality gives
    √(ab) ≤ (a+b)/2 ≤ (1−k_r)/(1+k_r).
Consequently
    I_{r+1}/I_{r−1} ≤ [(1−k_r)/(1+k_r)]².
Take logs and sum over 2≤r<h. Every adjacent log loss appears at most twice. This proves
    log(I_1/I_h) ≥ 2 Σ_{r=2}^{h−1} artanh(k_r) ≥ 2 Σ k_r.
A linear lower bound Σ k_r≥αN per remaining seam would yield I_h≤I_1 exp(−2αN), hence liminf Δ≥2α/c by §841 for m~cN. No such α has been proved.

One can optimize over a finite span φ_j. Set v_j=E[∇f·∇φ_j] and A_ij=E[Hess φ_i : Hess φ_j+20∇φ_i·∇φ_j]. The optimum is vᵀA⁺v/I. Adding a new test after orthogonalizing in this derivative inner product improves the bound by its squared residual pairing divided by I times its residual squared norm. This gives a monotone recursion while keeping the curvature cost explicit. The unresolved task is to lower-bound those pairings for the actual predictors without assuming a gap.

## Checks

Wilson-895-901.py checks 576 rational retention pairs at their largest admissible k, 24 Gaussian autoregression identities at equality for the underlying conditional energy calculation, and 25 finite tilted distributions for the second-order projection. The Gaussian model uses its own conditional precision, not the Wilson curvature bound. These algebraic controls do not test Wilson volume scaling.

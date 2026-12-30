# Yang–Mills 909–915 | Optimizing the ordered lift without exact inversion

19 December 2026. Research derivations following §§839–908, without formal verification. Unit-coupling SU(2) Wilson bridge, even spatial periods ≥4, one seam, 2≤r<h. Let X be the current endpoint record, p its density, ρ the full path density, f the centered seam predictor and I=‖f‖²>0. All measures are probabilities. Recall §905: a tangent field W(X) supplies k=⟨f,D_ρ W⟩²/(I ‖D_ρ W‖²), with D_ρ the negative weighted divergence on X. Then log(I_1/I_h)≥2Σ k_r, stopping at extinction. Omit null tests.

## 909. Optimize the input before reconstructing

For a fixed ordering let F_i be the prefix and d_i h the conditional expectation increment of a centered input h. As in §908, on link i solve L_i ψ_i=d_i h for conditional mean-zero ψ_i, where L_i is the positive weighted Laplacian for the conditional density p_i given the preceding links. Write W_i(h)=∇_i ψ_i, T h=D_ρ W(h), A h=E[Th|X]. Then R=1−A is nilpotent of index at most the number of links. Section 910 gives ‖T‖²≤C=1681. Conditional integration by parts yields
    z_i=L_i⁻¹ D_{p_i} E[∇_i f | F_i],    A* f=Σ_i z_i.
Indeed pairing f with the i-th full divergence gives ⟨z_i,d_i h⟩. Each z_i is conditionally centered, hence these contributions are orthogonal. The final z_d is exactly d_d f. For h=A* f the pairing equals ‖A* f‖², giving
    k ≥ Σ ‖z_i‖²/(C I) ≥ 1/(C P),
where P=‖A⁻¹ f‖²/I, since ⟨A* f,A⁻¹ f⟩=I. If only an index subset is used, the corresponding partial sum still certifies a lower bound. This compares two norm-based guarantees, not the exact ratios of the two witnesses.

## 910. A quantitative one-link comparison

The §908 bound used exp(12)/3 for the conditional one-link Poincaré cost. Here is a replacement of 35. The prefix conditional law is a mixture of spherical tilts exp(H·x)/Z(|H|), |H|≤6: first condition on all other links and then average. No independence of the mixing variables is needed.

**Single tilt.** A tilt of length t on the unit S³ has gap at least 3. Set z to the axial coordinate, a=1−z². The radial diffusion is a∂²+(ta−3z)∂, with weight exp(tz)√a. For any nonconstant radial eigenfunction, differentiating gives an equation for its derivative with positive operator
    Q_c=−a∂²−(ta−5z)∂+3+ctz,    c=2.
For a first angular harmonic with radial factor √a times a function v, substitution into the positive operator gives √a Q_1 v, since the angular eigenvalue on S² is 2. Higher angular harmonics have at least this angular energy for the same radial factor. More explicitly on each angular degree l≥1 the extra potential is [l(l+1)−2]/a. Both Q_c are symmetric for weight exp(tz)a^(3/2). For b=exp(−ctz/5),
    Q_c b/b = 3+(c/5)(1−c/5)t²a ≥3.
Writing v=bw and integrating by parts gives the quadratic form as the integral of a b²|w'|²+(Q_c b/b)v² against that weight. Endpoint boundary terms vanish for smooth radial eigenfunctions and for angular coefficients after removing √a, by regularity at the poles. Equivalently apply the calculation on compactly supported interior tests and use cutoffs approaching the poles. Compact ellipticity and angular decomposition give the asserted gap, including t=0.

**Mixture.** Any two tilt densities share mass at least α=1/105. Indeed Z(6)<21 by the series in §873. Integrating the minimum of the two exponentials and averaging x and −x gives a factor cosh((H+H′)·x/2)≥1 times exp(−|(H−H′)·x|/2). Its integral is at least
    (4/π) ∫₀¹ (1−z²) exp(−6z) dz > (4/π)(1/6−2/216)>1/5.
The first strict inequality follows by extending the integral to infinity, adding a negative tail. Draw a tilt label from its posterior given x and then redraw x from this tilt. This reversible positive operator has continuous kernel relative to the mixture on compact S³. Every two rows are mixtures of the tilts and have TV distance ≤1−α by convexity. Oscillation contraction thus bounds every nonconstant eigenvalue by 1−α. Its Dirichlet form is the mean within-tilt variance. By the single-tilt estimate, Var(g)≤(3α)⁻¹ E|∇g|²=35 E|∇g|².

Consequently Σ E|W_i(h)|²≤35‖h‖². For completeness, E[D_{ρ,i}W_i|F_i]=d_i h, and conditional fluctuations cost ≤36E|W_i|² because the full link score has norm ≤6. Cross terms for i<j reduce by integration in j to the negative mixed action Hessian acting on W_i,W_j. Only neighbors sharing a spatial square contribute, with norm ≤1 and degree ≤12. Thus ‖Th‖²≤‖h‖²+48Σ E|W_i|²≤1681‖h‖².

## 911. Orthogonal correction instead of summing an inverse series

Fit f by least squares in a finite span of Th. With fitted input h and residual e=f−Th define v=T*e=A*f−T*Th. Adding v to the input span and refitting increases the captured fraction by at least ‖v‖²/(CI), by line search. The exact improvement is ‖v‖⁴ divided by I times the squared norm of Tv after projection off the old span, unless v=0. In particular use the true full-path Gram matrix. Replacing it by the Gram matrix of Ah drops a nonnegative covariance and may overstate the certificate.

## 912. Locate the residual in later score updates

Write S_i=∇_i logρ and S_{i,j}=E[S_i|F_j] for j≥i. Differentiation of prefix marginals and subtraction of the divergences gives
    d_j(Rh)=Σ_{i<j} W_i(h)·(S_{i,j}−S_{i,j−1}).
For v_i(h)=‖d_i h‖ this implies v(Rh)≤B v(h) componentwise with strictly lower triangular
    B_ji²=35 ess sup E[|S_{i,j}−S_{i,j−1}|² | F_i],  i<j.
The essential supremum is over the indicated prefix, so W_i can be taken outside the conditional expectation. Then ‖(1−B)⁻¹‖₂≤M would suffice for k≥1/(CM²) using §908. Once all spatial neighbors of i and i itself have been revealed at prefix j₀, only two temporal staples remain uncertain. Conditional orthogonality gives Σ_{j>j₀} E[|S_{i,j}−S_{i,j−1}|²|F_{j₀}]≤4. This does not control a sum of separate essential suprema.

## 913. Optimal order and partial observation

For S a predecessor set and i outside it, let w(S,i)=‖z_{S,i}‖² using §909 with precisely those predecessors. The best fixed order for the norm certificate has
    V(∅)=0, V(S)=max_{i in S} [V(S minus i)+w(S minus i,i)].
This has exponentially many subsets. For an adaptive policy use the recursion from each observed record (S,x_S), maximizing the conditional expectation of z_{S,i}² plus the value at the next record, with zero continuation after all links. A choice may depend only on previously observed values. Conditioning on that history imposes no further constraint on unobserved links. For the cross-term estimate condition on a partial history selecting j after i, up to the choice of j. Its indicator and the i-field are independent of the j coordinate as functions, so integration by parts in j does not differentiate the selector. The diagonal calculation uses the same argument before revealing i. These piecewise divergences are valid weakly since each component is differentiated only in its own coordinate. In particular this construction does not justify choosing an order by inspecting hidden link values first.

## 914. An obstruction to inexpensive exact inversion

Let L_p be the centered positive marginal Laplacian. For any exact lift D_p W(h)=f, pairing with L_p⁻¹ f gives
    ⟨f,L_p⁻¹ f⟩≤‖W(h)‖²≤35‖h‖².
Hence P≥⟨f,L_p⁻¹ f⟩/(35 I) for every order. A spectral fraction δ below λ forces P≥δ/(35λ). This tests exact reconstruction only. The seam-specific spectral distribution is unknown.

## 915. Apply the residual operator on the dual side

Since A*=1−R*, write z_i=d_i f−d_i(R* f). The future-feedback term is explicitly
    d_i(R* f)=L_i⁻¹ D_{p_i} E[(f−E[f|F_i])(S_i−S_{i,i}) | F_i].
Indeed differentiate E[f|F_i] in link i, obtaining the mean derivative plus the displayed conditional covariance, then apply L_i⁻¹D_{p_i} to the gradient. This sign agrees with §912. The pairing vanishes when the conditional derivative is completely canceled by the later information.

For a computable sufficient inequality define
    U=Σ_i E|Cov(f,S_i | F_i)|².
The one-link Poincaré inequality and the energy estimate for L_i⁻¹D_{p_i} give ‖R* f‖²≤35 U, and hence
    k ≥ (1−√(35 U/I))_+² /1681.
A sharper test retains the exact vector contributions from §909 or the residual fit of §911. For example, Σ_r ‖A_r* f_r‖²/I_r ≥ αN on each remaining seam would give log(I_1/I_h)≥2αN/1681. No positive uniform α has been proved. The principal open issue is bounding the cancellation between later score information and the current martingale increment for the actual Wilson predictor.

## Controls and scope

Wilson-909-915.py extends the §908 binary controls. It computes the exact inverse, the adjoint of the discrete lift, the first true projection and a second orthogonalized projection. These controls have no hidden path variables beyond X in the divergence calculation, so full and marginal divergence coincide in that model. It also checks rational bounds for the tilt normalizer and overlap. The scalar controls do not verify the full Wilson proof or simulate volume scaling. No uniform lattice gap or continuum construction is established.

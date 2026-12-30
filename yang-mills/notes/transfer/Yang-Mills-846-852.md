# Yang–Mills §§846–852 | Removing shared records from the Wilson prediction test

19 December 2026. Research derivations following §§839–845. Unit-coupling SU(2), even spatial tori, N spatial links, fixed reflected bridge horizon h, m=4h+2 ~ cN. Every estimate below uses one seam change i at a time. No formal verification or uniform gap claim.

## 846. Prediction

At radius r let X,Y be successive endpoint records, f the centered q_r(X), I_r=‖f‖², p=E[f|Y]. By §840 the loss D=I_r−I_{r+1}=‖f−p‖². For any supplementary records B_j let g_j=E[f|Y,B_j] and g their average. Then

    D = average ‖f−g_j‖² + average ‖g_j−g‖² + ‖g−p‖².

Indeed f−g_j is orthogonal to g_j−p. Expand the mean squared distance of the predictions to p. This charges their disagreement once. Using §845's records retains all shared pins.

## 847. Local updates with the pins removed

Instead let H_j condition on (Y,X outside color j) alone. All auxiliary slices and gauges are integrated under the actual bridge law. This operation can be expensive. In particular the updated sites need not be independent. The first loss for this record dominates that with the additional §845 pins by conditioning.

Start v_0=f and set v_k=H_j v_{k−1}, cycling through the six colors. All projections fix functions of Y. Orthogonality gives exactly

    D = Σ_{k=1}^M ‖v_k−v_{k−1}‖² + ‖v_M−p‖².

Thus updated losses add without a divisor. At finite volume the conditional density X given Y relative to product Haar is bounded above and below by positive constants by continuity, compactness and positivity. Each conditional color draw therefore dominates a positive multiple of that color's Haar law. A full sweep dominates a positive multiple of product Haar, contracting oscillation over X at fixed Y. It preserves the conditional mean. Hence v_M tends to p for bounded f. This proof has no volume-uniform rate.

## 848. A field restriction

At a clean interior slice choose n link-disjoint spatial plaquettes with normalized traces Z_i. Given all other links a pivot has density proportional to exp(H·x) on the unit quaternion sphere, |H|≤6 from its six unit plaquette terms. Each Z_i is a unit linear functional of the pivot. Here is a conservative self-contained constant. The density dominates δ=e^(−12) times Haar. Thus the conditional absolute mean (absolute value of the mean) is ≤1−δ and conditional variance ≥δ/4 by isotropy. These bounds on mean and variance persist given previously revealed traces, which omit the pivot. Conditional Hoeffding iteration gives

    Pr(|Σ Z_i|/n ≥ 1−δ+u) ≤ 2 exp(−nu²/2),  u>0.

This excludes the extreme sign replication of §845 in the large-n limit. It leaves weaker common signals possible. For a linear combination Σ a_i Z_i choose a pivot per plaquette, then one color carrying at least a sixth of Σ a_i². Reveal everything except the chosen pivots of this color. Their conditional laws factor by the color property, so max_C E Var(Σ a_i Z_i | R_C) ≥ δ Σ a_i²/24. This absolute bound does not control normalized nonlinear q_r.

## 849. Why the original pins can hide the loss

Let Z be the preceding slice record at radius r−1, r≥2. Every R_C contains Z. The covariance of q_r and q_{r−1} equals I_r by §840. Regressing f on the centered q_{r−1} yields

    b_r ≤ 1−I_r/I_{r−1},    Σ_{r=2}^{h−1} b_r ≤ log(I_1/I_{h−1}).

Stop at extinction. Thus the pinned criterion is limited by preceding decay, even on the actual bridge. It could still be established independently from local estimates. The projections of §847 omit Z.

## 850. Independent stationary transfer check

In the stationary vacuum process with normalized reversible transfer and first nonconstant eigenvalue s=e^(−Δ), let d₂ be the infimum over centered unit physical readings of the mean conditional variance at time 0 given slices at ±1. For a normalized s-eigenfunction the sum of its neighboring readings has variance 2(1+s²) and covariance 2s with the middle. Linear regression gives d₂≤(1−s²)/(1+s²)=tanh Δ. Thus positivity uniform in volume suffices. This is the endpoint comparison behind Appendix I.6, with unit time spacing.

A warning about the reverse implication. For even d take n=d^12 vertices on each side of a bipartite graph and A the average of d independent random permutation matrices. The two-half-step kernel P=AA* is reversible and positive semidefinite. On the centered space E tr(P^16) ≤ n·32^32 d^(−16). Indeed words of length 32 with any singleton index have zero expected trace by independence and zero mean of a restricted permutation. The rest use at most 16 labels and have absolute trace ≤n. Thus the nonconstant norm tends to zero in probability. A uniform root has a tree neighborhood to depth four except with probability O(d^8/n), by exposing O(d^4) matching entries with at most O(d^4) previously seen vertices at each draw. A walk of four half-steps immediately reverses with probability at most 3/d. Otherwise on the tree event its endpoints identify the midpoint by the unique shortest path. Select graphs with both exceptional fraction and nonconstant norm tending to zero by Markov's inequality. Mixing P with a vanishing positive fraction ε of the uniform kernel ensures strict entrywise positivity, adding at most 2ε failure probability. For any balanced sign test the midpoint estimator has squared error at most four times the failure probability in expectation. Hence d₂ can tend to zero even as s tends to zero. This example concerns general kernels only.

## 851. Scale audit

Let η_ir be any certified lower bound in [0,1] for D/I_r. Define L_i=Σ_{r=1}^{h−1} −log(1−η_ir), with extinction giving infinity. Then I_hi≤I_1i exp(−L_i). The §841 angle sum is bounded by

    Θ = Σ_i arctan(√I_1i exp(−L_i/2) / E U_i).

Since E U_i≥e^(−1), I_1i≤e² and there are 4N changes, L_i≥ρN uniformly suffices. Indeed 1−A≤Θ²/2 and s^m≤1/A−1 for A=Z_{2m}/Z_m², so liminf Δ≥ρ/c. With §845's inherited 15/16 constant and Σ b_r≥αN, Jensen gives liminf Δ≥−(1/4)log(1−15α/(4c)). No such α has been proved. The fixed-coupling argument supplies no continuum construction.

## 852. Reapply the operator to the surviving predictor

Let T=I−average H_j, a=⟨f,Tf⟩, b=‖Tf‖². Since Tf is orthogonal to functions of Y, Cauchy–Schwarz gives

    D ≥ a²/b ≥ a     (b>0).

The last inequality uses 0≤T≤I. Use zero for a null residual. More generally project f onto the span of Tf,…,T^k f. With m_j=⟨f,T^j f⟩, z_i=m_i and G_ij=m_{i+j} for 1≤i,j≤k, the lower bound is zᵀG⁺z by least squares with the Moore–Penrose inverse. These bounds increase to D since f−(I−T)^k f belongs to that span and tends to f−p by the spectral theorem. The kernel of T consists of common fixed functions by the sum of squared projection errors and §847.

An explicit next target is b>0 and I_r b≤C a² on at least βN radii per seam with C>1 and β>0 independent of volume, unless extinction occurs. This gives ρ=−β log(1−1/C) in §851. The missing step is control of residual directions under the Wilson measure. Neither finite convergence nor the field bound proves this.

## Reproducible controls

Wilson-846-852.py uses exact fractions. X consists of six conditionally independent signs of mean tS given a fair hidden sign S. Y is a noisy copy of the first reading with conditional mean uX₁. The observable is the sum of X. For t=2/3,u=3/4 the normalized mean single-color loss, moment bound, updated sweep and exact loss are 0.0291824, 0.3582807, 0.3441655 and 0.6979167. At t=19/20,u=0 the true loss is 1 while the ratio certifies only 0.0185573. These are checks of the identities and their limitations, not Wilson simulations.

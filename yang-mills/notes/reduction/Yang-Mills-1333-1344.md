# Yang–Mills 1333–1344 | Overlap and decay

Six branch notes follow the synthesis. Both extensions here are paper proofs.

## Periodic overlap at matched separations

Under Transfer.md's finite SU(2) hypotheses at positive coupling take 1 ≤ k ≤ m/3 on a circle of m slices. Write S_j for the two-slice conditional operator at lag j. On centered gauge invariants S_k is strictly positive definite with norm q < 1 by the same ground-state and minorization arguments as for one step. The eigenvalue pairing and reflection give 0 ≤ S_{2k} ≤ S_k since the shorter distance to 2k is at least k.

Minimize the squared innovation norm of a centered spatial rectangle minus a centered function of all spatial plaquettes on that slice, predicting from the full slice at k. This norm squared is the form of I−S_k², equivalent to squared L² norm by q < 1. Thus the minimizer exists and its residual r is nonzero by §1332. The innovation u = r(X_0) − (S_k r)(X_k) is orthogonal to all old plaquette innovations. For G = r(X_{−k}) and a = ⟨r,S_k r⟩ > 0,
$$
⟨G,u⟩ = a − ⟨S_{2k}r,S_k r⟩ ≥ (1−q)a > 0.
$$
Both squared norms in the subtracted pairing are at most qa by spectral calculus and the operator order. Circle1344 checks the scalar comparison. The incremental optimal score is the squared pairing divided by the squared norm of u. The source depends on the law and lag. Periodic overlap alone gives no Markov step-loss identity. Pair1344 verifies separate symmetric transfer algebra.

## A smaller exponent by changing charts

For the nonlinear score difference of §1332 the paper bound improves to
$$
c(1+|β|)^{-56} ∑_j b_j^2.
$$
Each determinant term of A uses one entry from each of twelve four-edge rows and a six-edge mixed row. Invariant differentiation replaces a quaternion by a linear function thereof, including inverse edges by real linearity of conjugation. A is therefore separately homogeneous in each link of degree d_e counting occurrences across these loops, with sum 54, before simplifying by unit relations.

Shift each patch link on the right by the unit quaternion (1,x)/√(1+|x|²). The common denominator is the product of (1+|x_e|²) raised to d_e/2. The numerator now has degree at most 54. At every base point it is nonzero as a polynomial because the chart covers an open set and A is nonzero analytic on a connected product of spheres. Thus the unscaled coefficient norm has positive minimum by compactness.

Set B = 1+|β| and t = B^(-1/2). Integrate over the half of the product of unit balls where the action's linear variation is nonnegative. Its Hessian is bounded by CB on the fixed patch so shifted density at tu is at least a constant times initial density there. Haar invariance after enlarging to the full domain bounds the averaged half-domain integral of shifted A² above by C E[A²]. The scaled numerator coefficient norm is at least c t^54. The denominator is bounded and the polynomial Gram matrix has uniformly positive least eigenvalue by compactness of half-space normals and nonempty interior. Hence E[A²] ≥ c t^108 = c B^(-54).

The same coefficient estimate controls derivatives at zero through order two by the integral norm. Reciprocal denominator derivatives there are bounded and undoing chart scaling costs at most t^(-1) per derivative. Thus Audit.md's integration by parts applies, giving squared witness cost at most C B²/E[A²] ≤ C B^56. Apply §1332's unchanged coloring argument. Uniform weak-coupling control remains open.

## Verification and next target

Twelve Lean theorem reports cover selected implications. Replay from the original project with bash YM1344/Env.sh Assembly1344 Audit1344 Circle1344 Pair1344 Physical1344 Ratio1344 and python3 YM1344/StarCheck.py. Existing compiled dependencies are required. Upstream rebuild paused. The next target is cumulative loss over fixed physical time relative to starting centered energy for a sufficiently rich family of physical words.


# §§1333–34 | Strict overlap even on a periodic time circle

This is a paper result for finite spatial SU(2) Wilson theory at β > 0, spatial periods at least five and time period m ≥ 4. Use the entire next spatial slice as prediction record. No uniform estimates are implicit.

## Transfer kernel

Use product Haar on spatial links X, represented as unit quaternions. Write w(X) for the exponential of half the spatial plaquette action (positive exponent β times normalized real trace). Integrating the temporal links between consecutive slices gives
$$
K(X,Y)=w(X)w(Y)\int\exp\left(\beta\sum_e X_e\cdot(gY)_e\right)dg
$$
with product Haar vertex gauges g. Indeed each normalized temporal plaquette trace is the quaternion dot product after transporting both endpoints. Before averaging, expand the exponential into tensor powers of the concatenated real coordinate vector. Every coefficient is positive and the quadratic form is a sum of squares of polynomial moments of wf. Vanishing forces wf zero by polynomial density. Simultaneous gauge action is orthogonal and preserves w, so averaging inserts the commuting orthogonal gauge projection. K is strictly positive definite on gauge invariants and zero on their orthogonal complement. It is continuous, pointwise strictly positive, compact, symmetric and trace class (the positive tensor expansion has finite integrated diagonal by compactness).

Let ρ be its top eigenvalue and φ its positive normalized eigenfunction. Compactness gives a maximizer, absolute values increase the form strictly for sign-changing maximizers, and the kernel makes the nonnegative eigenfunction continuous and strictly positive. This also proves simplicity by orthogonality. Gauge invariance follows from the range of K.

## Exact periodic prediction

Write X_t for the slice at time t. The periodic density is the cyclic product of K divided by Z = Tr K^m. Its marginal π has density K^m(x,x)/Z. Define S_k f(x) = E[f(X_k) | X_0=x]. These operators are self-adjoint on L²(π) by reversibility. For bounded real f, in the eigenbasis of K with eigenvalues d_i,
$$
\langle f,S_k f\rangle_\pi=Z^{-1}\sum_{i,j}d_i^{m-k}d_j^k |\langle e_i,f e_j\rangle|^2
\quad (1\le k<m).
$$
This follows by cutting the circle at both sites and expanding the trace of the product with multiplication by f. Pairing i,j shows S_k ≥ S_{k+1} ≥ 0 for k+1 ≤ m/2, since the paired difference has factor (d_i−d_j)(d_i^{m-k-1}−d_j^{m-k-1}) times nonnegative powers. Extend the inequalities by truncation. S_1 is strictly positive definite on gauge invariants since the terms with i the ground state alone detect φ f against the full invariant basis, also by truncation for each finite group of terms. Write q for the norm of S_1 on centered functions. Then q < 1 since the continuous joint density relative to π times π has a positive minimum ε, giving a mixture with weight ε of independent resampling and a stationary remainder.

Let R be one rectangle and P all elementary spatial plaquette traces. On centered slice functions use the equivalent inner product given by I−S_1². Subtract from centered R its orthogonal projection onto centered functions of P in this metric to obtain r. It is gauge invariant and nonzero by the prior mixed derivative certificate (the π and Haar densities are equivalent, so any exact plaquette representation would also hold under the previous finite Wilson law). Put
$$
u=r(X_0)-(S_1r)(X_1).
$$
This is precisely the rectangle innovation orthogonalized against all plaquette innovations since the innovation inner product is I−S_1². For the actual source G = r(X_{−1}), stationarity gives
$$
\langle G,u\rangle=\langle r,S_1r\rangle-\langle S_2r,S_1r\rangle
\ge(1-q)\langle r,S_1r\rangle>0.
$$
Indeed 0 ≤ S_2 ≤ S_1 on centered functions gives squared norms of both S_i r bounded by q times the first quadratic form. Apply Cauchy–Schwarz. No commutation or Markov assumption is needed. The same bound holds for G = (S_1r)(X_0), replacing S_2 by S_1² in the calculation. The two sources need not give identical pairings. The incremental optimal score over the old span is the squared pairing divided by the squared norm of u when only this rectangle is added. Strictness survives sufficiently accurate polynomial approximation of the source r in the rectangle and plaquette traces, by continuity. This is a selected gauge-invariant source, not a prescribed continuum word. On the circle the past and future need not be conditionally independent given the present, so interpreting that score as actual step loss requires a separate check.

## Stationary infinite time at fixed spatial volume

Use T f = K(φ f)/(ρ φ) on L²(φ² dX). This is a stationary reversible Markov transition with positive spectrum on invariants, injective there, and norm strictly below one on centered functions by compactness and simplicity. Recompute r and u in this law using T in place of S_1. Then for every finite n ≥ 0 the source r(X_{−n}) pairs with u as
$$
\langle r,T^n(I-T^2)r\rangle>0
$$
by the Markov property and spectral theorem. In this setting conditional independence gives the step-loss interpretation. Neither proof bounds the overlap below uniformly in volume or cutoff. At β = 0 independently sampled slices give zero past overlap. An arbitrary source can also be orthogonal to this single innovation.


# §§1335–36 | Relative persistence and the slow tail

Assume a positive self-adjoint contraction T in a stationary transfer representation, with spectral measure μ of a real residual r. Set Cₙ = ⟨r,Tⁿr⟩ and mₙ = Cₙ − Cₙ₊₂. Then mₙ integrates λⁿ against (1−λ²)dμ. For μ((0,1)) positive, mₙ is strictly positive and Cauchy–Schwarz gives mₙ₊₁² ≤ mₙ mₙ₊₂. Thus for any a ≥ 0 with m₁ ≥ a m₀,

$$
\eta_n=m_n/m_0\ge a^n.
$$

The bound is attained by a single spectral atom at a in (0,1). Four correlations C₀ through C₃ suffice. With spacing h and m₁/m₀ ≥ exp(−Kh) this guarantees persistence ≥ exp(−Kt) for n = floor(t/h). This is a hypothesis for a given family of signals. In the stationary reversible Markov chain, the innovation r(X₀) − Tr(X₁) has squared norm m₀ and pairing mₙ with r(X₋ₙ), by conditioning. Its optimized one-direction score is therefore ≥ m₀ a²ⁿ. Comparing to the best old span requires this innovation to be orthogonal to that span. A periodic time circle needs a separate argument.

## Two independent obstructions

The symmetric two-state stochastic matrix with diagonal (1+t)/2 and off-diagonal (1−t)/2 has the centered sign eigenfunction of eigenvalue t. For 0<t<1 this gives η₁=t arbitrarily small, even with strictly positive transition entries. Taking t→1 gives excellent persistence with arbitrarily slow relaxation. For fixed 0<a<1 take a product of two such chains with eigenvalues a/2 and b approaching 1, b>a. Weight the two sign functions in the residual with squared coefficients (b−a)/[(b−a/2)(1−a²/4)] and (a/2)/[(b−a/2)(1−b²)]. Then m₀=1 and m₁=a exactly while the slowest rate tends to zero. Even normalizing r changes no ratios. These examples test abstract transfer hypotheses, not Wilson dynamics.

## Next test

For spectral support with supremum s under the loss measure (1−λ²)dμ, the adjacent ratios mₙ₊₁/mₙ increase to s. They are bounded by s, and a smaller limiting bound would force exponential decay faster than the contribution of any positive mass above that bound. Thus an upper ratio bound at one lag cannot certify a gap. Target a uniform upper bound on ratios at unbounded lags or independent control of the high-λ tail. The loss measure ignores invariant vectors, so vacuum uniqueness requires its own argument.

Ratio1344.lean checks the sequence inequality and the scalar obstruction to a universal one-step floor. The operator realization and spectral deductions above are on paper.


# §§1337–38 | Five rectangles resolve the star

Fix the exterior of the six-spoke patch from YM1332, with directions 0 through 5 denoting +x, −x, +y, −y, +z, −z. Gauge fix the first outward spoke to 1. Read the normalized real trace of each rectangle going two steps in a, one in b, then returning along −a, −b. Use this ordered list of (a,b) pairs

$$
(0,3), (0,4), (0,5), (1,3), (1,2).
$$

StarCheck.py includes the previous construction and verifies by integer quaternion multiplication that each exterior connector is 1. On the 32 sign configurations the readings are the tree edge products $s_a s_b$. For readings $(u,v,w,x,y)$ the ordered spoke signs are

$$
(1,ux,uxy,u,v,w).
$$

After k readings every remaining class has exactly $2^{5-k}$ members. Under a uniform sign prior the residual entropy is exactly $5-k$ bits. These are combinatorial counts, independent of any assumption about Wilson conditional probabilities. Five readings are optimal for individual fundamental Wilson-loop traces, even adaptively. On these configurations every path product differs from its reference value by a central sign, so one trace has at most two outputs. Composite real statistics may encode several bits at once.

## A stronger local conclusion

For arbitrary unit quaternion spokes and a fixed known exterior, a tree edge reads $t=\operatorname{Re}(U_a W U_b^{-1})$. For any sign s,

$$
|U_b-sU_aW|^2=2(1-st).
$$

Thus the extremal readings of each of the 32 codes uniquely determine all the spokes modulo the central vertex gauge, even among arbitrary SU(2) competitors. Here the central vertex means the origin. Reversing an edge uses the inverse connector. When $1-st\le\epsilon$ along the tree, reconstructing with the signed connectors from the fixed root incurs at most $3\sqrt{2\epsilon}$ Euclidean quaternion error per spoke by the triangle inequality and the maximum tree depth three.

The original fifteen readings have invertible fixed-root derivative at each code by the preceding star certificate. With fixed exterior the combined twenty readings therefore admit unique reconstruction in a neighborhood of each code even against remote competitors. Otherwise a sequence of remote solutions approaching the output would have a convergent subsequence by compactness, contradicting uniqueness at the code or local injectivity. The same argument retaining the exterior as data works for nearby exteriors. Sign decoding on the 32 local sheets survives additive reading errors below 1/2 after shrinking so each extra trace has absolute value above 1/2.

This is a local result with exterior data. It gives no global recovery from unknown exterior traces or uniform physical loss fraction. The enumeration and connectors are exact Python checks. The compactness and stability arguments are on paper.


# §§1339–1340 · Coverage and contraction

For a stationary reversible Markov transfer T on centered observables let E_i be the squared norm of T^i f. Let D_i be the corresponding one-step loss E_i − E_{i+1}. All terms must refer to the same propagated signal. In a periodic model this Markov representation needs independent justification.

At step i take a finite collection of patch projections P_j in the loss space. Write u for the innovation vector of squared norm D_i. If the projections split into M colors with mutually orthogonal ranges in each color, then B_i = ∑ ‖P_j u‖² ≤ M D_i by Bessel. More generally a uniform upper frame bound M suffices. Disjoint patch supports alone do not imply orthogonality in an interacting measure. If B_i ≥ a_i E_i, take g_i = a_i / M. If B_i ≥ a_i D_i only, the argument fails to produce that rate.

Assembly1344.lean verifies the scalar comparison (split) and the following implication (accumulated, block). Assume g_i ≥ 0 and g_i E_i ≤ D_i. Then

$$
(1+\sum_{i<n}g_i) E_n \le E_0 .
$$

Indeed E_i decreases, so each loss dominates g_i E_n. A lower bound κ > 0 on the sum for every consecutive block of N steps yields E_{kN} ≤ (1+κ)^{-k} E_0. If N times the lattice spacing is at most τ and the bound covers a dense centered family with common constants and a valid continuum limit, the associated norm decay rate is at least log(1+κ)/(2τ). The scalar Lean result leaves these physical conditions open. The budget can be intermittent and signal dependent.

## Exact failure of loss-only normalization

Consider a symmetric two-state Markov chain with flip probability h²/2 at spacing h in (0,1). The centered sign observable has eigenvalue λ=1−h². One projection onto the whole innovation direction captures 100 percent of the loss. At N=⌊τ/h⌋ its normalized propagation overlap is λ^N → 1. Yet D_i/E_i = 2h²−h⁴ and the sum of these fractions is at most 2τh → 0. Thus perfect local recovery and high overlap coexist with a vanishing physical gap. This counterexample to the general implication makes no claim about the Wilson spectrum.

A concrete next test is a lower frame estimate for the stacked maps sending f to P_j applied to the innovation of T^i f across one physical block. A bound ∑ B_i ≥ c E_0 gives E_N ≤ (1−c/M) E_0 immediately. The content must come from patch geometry or dynamics independent of a presumed gap. Global winding modes need their own coverage test.


# §§1341–1342 | Integrate the common boundary correlations

For a word w and fixed real spacetime direction e, let Bₓ(se) denote the characteristic function of its diagonal spectral measure in phase x. The theorem boundaryIntegral1344 proves continuity across x of
$$
  x\longmapsto\int_{\mathbb R} K(s) B_x(se)\,ds
$$
for every integrable real kernel K. This includes signed kernels. The proof uses the prior phase continuity at zero to bound the total mass locally by its value at x plus one. This times |K| dominates the integrands in a neighborhood. Dominated convergence therefore applies without a phase-independent global norm assumption.

Taking K to be the difference of Poisson kernels at two positive times leaves the cancellation in the integrand intact. For a constant component the two kernel integrals both equal one by the arctangent antiderivative. The preceding round's paper Fourier identity and spectral representation identify the real part with the corresponding raw moment difference. Lean work still remains on this identification including Poisson kernel evaluation and Fubini. Continuity gives no uniform physical decay rate. The comparison with Euclidean wave differences and calibration remain open.


# §§1343–44 | Witness audit and a sharper bound

The cofactor algebra in §1332 now has Lean proofs over any commutative ring for n rows and n+1 columns. Specialize to the 12 plaquette rows, put the mixed row first, and use the same tangent columns. The even permutation of twelve rows preserves the determinant. Expansion is the witness, every old row is killed even at rank drops, and a nonzero augmented determinant is detected. All three declarations compiled with standard axioms. Numerical instantiation, the differential operators and the measure estimates remain outside Lean.

The periodic geometry and disjoint support argument check out for the specified periods. Orthogonality uses integration by parts. A larger record including the chosen spatial links can break the proof. The old half-domain argument needs the number of chart variables fixed and uses unscaled chart shifts before rescaling. Both hold here. The cost estimate has room for improvement.

## Paper refinement from 112 to 110

Write B = 1 + |β|, use the same A and write norms under Wilson probability. For each invariant unit link derivative X, set s = XS. Its derivative Xs is bounded by CB because only finitely many action terms touch the link. Haar integration by parts on the compact group applied to s f² exp(S) gives

$$
\|sf\|_2^2=-E[(Xs)f^2]-2E[sf Xf]\le CB\|f\|_2^2+2\|sf\|_2\|Xf\|_2 .
$$

Thus $\|sf\|_2\le C(\sqrt B\|f\|_2+\|Xf\|_2)$. The earlier chart estimates give $\|XA\|_2\le C\sqrt B\|A\|_2$ and $\|XYA\|_2\le CB\|A\|_2$. Taking f equal to A or YA controls the single-score terms. Taking f = (YS)A controls the double-score term because X(YS) is bounded by CB and the single-score estimate already controls (YS)XA. Hence every term of the second-order weighted adjoint has norm at most $CB\|A\|_2$, including derivatives of smooth bounded cofactor coefficients. This gives

$$
\|T_j\|_2^2\le CB^2/E[A^2]\le C B^{110}.
$$

Consequently the same colored witness argument admits exponent 110, conditional on the original chart bounds. This remains a finite-coupling estimate. No relative physical overlap follows from it alone.

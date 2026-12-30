# Yang–Mills 853–859 | Local residuals and shared signals

19 December 2026. Research notes following §§839–852. No uniform gap claim. The target is fixed-coupling SU(2) on even spatial tori. For one seam change, use the fixed-horizon reflected law §840. At consecutive radii X,Y put f=q_r(X)−E q_r, p=E[f|Y], I=E f², D=I−I_{r+1}. In particular p is the centered q_{r+1}. With H_j conditioning on Y and X outside color j, T is the average of the six I−H_j projections (here I in operator expressions denotes the identity). All laws are for the same seam and horizon.

## 853. Localize the recursion on Y

For v initially f, write a_Y=E[vTv|Y], b_Y=E[(Tv)²|Y]. T commutes with multiplication by functions of Y. Replace v by v−(a_Y/b_Y)Tv, setting null quotients to zero. The conditional mean p stays fixed, and the expected squared distance to p falls by E[a_Y²/b_Y]. Conditional Cauchy bounds the update norm even for unbounded coefficients. This gain exceeds the global ratio a²/b by E[b_Y(a_Y/b_Y−a/b)²] when b>0, where a,b are the expectations. Gains add for successive updated readings.

For g_j=(1−H_j)v put G_ij=E[g_i g_j|Y] and z_j=G_jj. Conditional projection onto these six directions gains E[zᵀG⁺z], since E[vg_j|Y]=z_j. It dominates each individual direction and the scalar combination. The Moore–Penrose inverse covers singular cases.

## 854. Conditional fields on the actual bridge

Use single-link projections P_i conditioning on Y and all X except link i, and B=Σ(1−P_i). Then D≥⟨f,Bf⟩²/‖Bf‖² by orthogonality to p. At a clean interior slice the conditional law at i is a mixture of quaternion sphere tilts with field S_i+H_i, four fixed spatial staples S_i and two temporal staples H_i of combined norm ≤2. Relative to the tilt μ_i with only S_i, each normalized density lies between exp(−4) and exp(4). Minimization over constants therefore gives
    ⟨f,Bf⟩ ≥ exp(−4) Σ E Var_{μ_i} f.

Fix Y and all but i,j. Write O_i for the maximal oscillation changing i, maximized also over j, O_ij for maximal absolute rectangular difference, and c_ij for the maximal TV change in the conditional j law when i changes. Inserting a common j law gives osc_i((1−P_j)f)≤O_ij+c_ij O_j. Conditional covariance in i is bounded by a quarter of the product of oscillations. Hence
    ‖Bf‖² ≤ ⟨f,Bf⟩ + (1/4) Σ_{i≠j} E[O_i(O_ij+c_ij O_j)].

For links sharing no plaquette, extend their quaternion coordinates into unit balls by linear interpolation in each action term. The mixed log-density derivative after integration is the covariance matrix of the two hidden temporal fields, by differentiating the finite integral. The log cross-ratio over a rectangle is bounded by four times the supremum M of this covariance operator norm on the interpolating balls. Thus c_ij≤tanh M. Indeed the likelihood ratio ranges between l and u with u/l≤exp(4M). Convexity bounds TV by (u−1)(1−l)/(u−l), maximized at reciprocal endpoints for fixed ratio. Neither summability of these covariances nor control of mixed predictor oscillations has been shown.

## 855. Weak replication can defeat the first ratio

This is a control law outside the Wilson specification. On a sufficiently large torus choose n mutually link-disjoint plaquettes per spatial orientation, 3n in total. Given a fair sign S tilt independent Haar by exp(τ S Σ Z_i), where Z_i are normalized plaquette traces. Take Y independent. Given S the traces are independent with mean μS and variance v. Every pivot conditional density dominates exp(−2τ) Haar for 0<τ<1, even after mixing. Let f=Σ Z_i.

Each color deletion breaks 2n selected plaquettes and leaves n intact. Each broken plaquette has one missing link, so integrating it removes that factor up to a sign-independent normalizer. The intact traces estimate S by sign of sum with error ≤exp(−nμ²/2) by Hoeffding. Their posterior mean of S is at least as accurate in squared error as this estimator. Averaging over colors (each plaquette broken four times) yields
    Tf=(2/3)(f−3nμS)+O_L²(n exp(−nμ²/4)).
Thus for fixed τ, a~2nv, b~4nv/3 and I=D=3nv+9n²μ². The normalized ratio a²/(Ib)~v/(3nμ²) tends to zero. This also works at τ=n^(−1/4) since μ~τ/4 and v→1/4 by Haar isotropy. Gauge invariance and local density bounds alone cannot ensure the desired comparison.

## 856. Use one starting observation on a strip

Take radii a≤r<b and square-integrable test vectors ψ_r(X_r,X_{r+1}) with E[ψ_r|X_{r+1}]=0. The Markov factorization of §840 makes each orthogonal to the entire future from r+1, hence to the other radii. Put z_r=E[q_a ψ_r] and G_r=E[ψ_r ψ_rᵀ]. Projecting q_a−q_b on their direct sum gives
    I_a−I_b ≥ Σ z_rᵀG_r⁺z_r.
Proxies (1−H_j)g are admissible. No intermediate optimal q_r is required to define the cross-moments. Certifying a fraction η of I_a on βN disjoint strips for every seam would give liminf Δ≥−β log(1−η)/c by §851 with m~cN. This is conditional.

## 857. Independent seeds

Realize X given Y by sequential conditional sampling using independent uniform seeds independent of Y. Such sampling exists by coordinate inverse distribution functions in measurable coordinates on the compact link spaces. For any orthonormal family of mean-zero seed functions ψ_l, conditional Bessel gives D≥Σ E[E[fψ_l|Y]²]. Tensor products of complete coordinate bases excluding the constant recover D in the limit. One-seed tests can miss all interactions. Exact generation may be nonlocal. When combining families, project onto their joint span to prevent double counting.

## 858. Explicit degree bound

For 1≤r<h, X comprises four spatial slices across replicas and endpoints. At most 4N spatial and 8N temporal unit terms touch these links. Holding the rest fixed, varying X changes the action by ≤24N. Integration preserves the density ratio, so the conditional density relative to product Haar has upper and lower bounds M,m with M/m≤exp(24N). Variance comparison by minimization over constants, Haar tensorization over the six colors and minimization over functions outside each color give
    Var_X|Y(v) ≤ (M/m) Σ E[(v−H_jv)²|Y].
On the orthogonal complement of functions of Y, T therefore has spectrum in [γ,1], γ=exp(−24N)/6.

For Chebyshev polynomial C_k take P(t)=C_k((1+γ−2t)/(1−γ))/C_k((1+γ)/(1−γ)). Then P(0)=1 and |P|≤2exp(−2k√γ) on [γ,1] by the hyperbolic cosine formula. The span of Tf through T^k f contains (1−P(T))f. Its optimal squared projection thus misses at most 4exp(−4k√γ)D. Degree ceil(√6 exp(12N) log(4/ε)/4) suffices for relative error ε using moments through 2k. This worst-case sufficient cost gives no lower bound on necessary degree and no positivity of D/I.

## 859. Reapply the test to a shared signal

Choose a subset sum g(X) of plaquette readings and set ψ=g−E[g|Y]. This is an admissible §856 test. For a single radius the gain is
    (E[(f−p)g])² / E Var(g|Y).
Using Var(g) as denominator gives a conservative bound. For an existing least-squares span use the component of ψ perpendicular to it and the corresponding residual of f. An independent conditional draw X' given Y gives unbiased cross-products (f(X)−f(X'))(g(X)−g(X'))/2 and squared differences for the denominator. This still requires a conditional sampling law or analytic estimates.

In §855 take any k of m=3n traces. The subset sum has variance kv+k²μ² and covariance k(v+mμ²) with f, so it certifies fraction
    k(v+mμ²)/(m(v+kμ²))
of I. This is ≥1/2 once kμ²≥v. It captures the common mode that the first ratio misses. The proof uses independent Y. For Wilson, the key issue is whether the common mode is already predicted by Y. A specific next target is a uniform lower bound on the joint projection onto color residuals and these centered spatial sums on a positive density of radii, or direct exponential suppression on the remaining seams.

## Exact controls

Wilson-853-859.py uses rational arithmetic on an exchangeable sign mixture of n coordinates, mean tS conditional on S, independent Y and one update per coordinate. Only n=6 has six individual colors. The symmetric odd subspace has dimension n/2 for even n. The resampling operator preserves it and is invertible there by strict positivity. Cayley–Hamilton therefore guarantees exact recovery by degree n/2. This dimension argument need not extend to Wilson bridges. The script orthogonalizes successive powers exactly and independently checks the subset fraction with v=1−t², μ=t. At n=18,t=19/20, degree one captures 0.5966%, degree eight 19.3616%, degree nine 100%, and the three-site sum alone 97.1034%. These finite controls do not simulate the Wilson law.

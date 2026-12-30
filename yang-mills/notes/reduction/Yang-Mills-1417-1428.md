# Yang–Mills 1417–1428 | From temporal records to a finite spatial test

This synthesis and six branch notes concern normalized-trace SU(2) Wilson theory at finite spatial volume in stationary infinite time. They do not establish a continuum gap. The new comparison below is on paper, with its final scalar implication in Gap1428.lean.

## Fixed fraction comparison with a finite matrix

Work throughout on centered gauge-invariant slice functions. Let A be the positive self-adjoint one-step stationary transfer. Choose a spatial spanning tree, keep the tree links as B, and choose every remaining chord as a free link in Mode.md. Use the conditional projection P given B, both adjacent slices and temporal connectors. Define H = J* P J with J the path-space inclusion and R its spectral projection for [θ,1], 0 < θ < 1. P contains the next slice. Thus for every integer N ≥ 1,

    0 ≤ A^(2N) ≤ A² ≤ H ≤ U = R + θ(I−R).

This uses conditional projection and positivity, with no commutation between A and R assumed. H and R preserve gauge invariance and constants. The choice of R uses the stationary law. In particular R is not given by the tree alone.

Set x = ‖A^(2N)‖ and q = ‖R A^(2N) R‖ on the indicated centered space. Then

    (1−θ)(1−q) ≤ 1−x ≤ 1−q.

Indeed the upper bound follows by compression. For x > 0 take a unit top eigenvector v, available by compactness at finite volume. Set p = ‖(I−R)v‖². Positivity implies x |v⟩⟨v| ≤ A^(2N). Compress to R to get x(1−p) ≤ q. Conjugating the rank-one bound by U^(−1/2) gives x⟨v,U^(−1)v⟩ ≤ 1, or x[θ(1−p)+p] ≤ θ. Adding the first inequality times 1−θ yields x ≤ θ+(1−θ)q. For x = 0 the result is immediate. At θ=1/2 at most a factor two is lost in the squared-norm contraction deficit. The test matrix uses actual propagated correlations between retained modes. It is generally different from a power of R A R.

A second comparison applies to other orthogonal approximations R with ‖A^N(I−R)‖ ≤ ε. The same top vector gives x p ≤ ε², hence x ≤ q + ε². Alternatively for a positive block transfer with norm y, compressed norm c and discarded operator error η for that block, y² ≤ cy + η². Transfer1428 verifies the latter scalar conversion and a threshold test.

## Counting physical modes

On a connected graph with E edges and V vertices the tree leaves m = E−V+1 chords. In Mode.md the rank bound is per tree fiber. Here it bounds the global invariant rank as well. Root the tree and restrict the gauge group to transformations equal to identity at the root. This group acts freely and transitively on tree assignments by recursive transport. Under product Haar, the change of variables from links to tree assignment and tree-gauged chords preserves the product measure by invariance of each chord Haar law. The stationary gauge-invariant density is independent of the transformed tree assignment. By equivariance the H fibers are identical after this transport, up to null sets. Equivalently their conditional kernels follow by transporting the adjacent data by the same gauge change. An invariant function is a single function of gauged chords, subject also to residual simultaneous conjugation. Thus

    rank R on centered invariant readings ≤ θ^(−1)[C(1+β)^(3/2)]^(E−V+1).

This is finite at every cutoff and generally a very large upper bound. It does not guarantee a computational speedup. The continuous rank estimate uses the whole conditional distribution, not a list of independently stored chord values. The auxiliary operator and matrix elements still require integration against the stationary law.

## What the comparison settles

The compression error bound in Mode.md has no explicit volume or coupling factor. The new comparison shows exactly which additional estimate suffices for uniform lattice contraction. For N steps representing fixed positive physical time, bound q away from one over the cutoff sequence with fixed θ. Conversely if x tends to one then q tends to one. This is a reduction of the spectral question, not an independent proof of that estimate. An alternative sufficient one-step target is 1−q ≥ c a at N=1 for lattice spacing a. Neither target has been established here. Continuum calibration, nontriviality and construction obligations remain separate.

The temporal approach in Window.md instead counts encoded messages. The encoder may use the full window. Audit.md explains why counting the raw history alone can give an increase. Compose.md gives the longer-window spatial operator independently of the sharper adjacent-slice comparison. Physical.md distinguishes shrinking prediction error from shrinking physical window width.

## Replay and scope

The 15 Lean declarations verify selected scalar, finite-product and comparison steps. The operator, measure and gauge arguments above remain on paper. From the original project root with existing imports run bash YM1428/Env.sh Audit1428 Compose1428 Gap1428 Mode1428 Physical1428 Transfer1428. The upstream rebuild remains paused and historical backfill is incomplete.


# §§1417–18 | Replace the slab by two messages per batch

**Paper result.** Use §1416 Tensor.md's stationary finite-spatial SU(2) Wilson law and its separated batches. There are m batches with at most b links each, no spatial plaquette meeting two batches. Write K=βb, t=tanh K. Take L≥1 with t^L ≤ 1/(32√m). Let B be the retained slab (complementary links at |j|<L and all temporal connectors), Z the true endpoint slices and D(f) the mean conditional variance of a slice reading given the next slice. Define

    J = min(L, cosh² K).

There is a deterministic record C computed from B, containing the complementary spatial links at time zero and two finite messages per batch. A decoder for any square-integrable slice function f obeys

    E |f(X₀) − decode(C,f)|² ≤ exp(1/4) J D(f).

This also bounds the error of optimal prediction from C and the squared difference of the two conditional predictions from B and C, by nested projection. With f=A^N g the right side is at most exp(1/4) J ‖g‖²/(N+1). The record construction does not require the unknown low-energy spectral subspace.

## Deterministic encoder

Given B,Z the deleted links at time zero have a product density across batches. For one batch this density is proportional to its time-zero spatial weight times two incoming functions of the center links x, one from each temporal arm. Compute substitute functions using arbitrary fixed endpoint values, such as identity, integrating the interior nodes along each arm with its local Wilson weights. No true endpoint data are used. The time-zero spatial weight is already determined as a function of x by the retained time-zero complement. Each incoming function, up to a positive scalar, has the form

    M(x) = ∫ exp(β x·v) dμ(v)

where v concatenates transported unit quaternions, and μ is a probability law obtained by normalizing the preceding arm weights. This follows by splitting off the bond incident to zero. For L=1 the probability is a point mass. In particular exp(−K) ≤ M ≤ exp(K).

For a uniform finite message use p=4b ambient coordinates (pad unused coordinates by zero). Put τ=exp(−K)/(64√m). Choose n such that exp(K) K^(n+1)/(n+1)! ≤ τ/2. The Taylor polynomial through degree n approximates M to τ/2 on its product of spheres. It has at most P=binomial(p+n,n) coefficients, each bounded absolutely by exp(pβ) by the multinomial expansion. Round them to the nearest grid value at spacing τ/P. This contributes at most τ/2 uniformly. The resulting function is positive with absolute log error at most 1/(32√m), since relative error is at most 1/(64√m).

Send the 2m coefficient lists plus the time-zero complement. The decoder normalizes each product of the two approximate messages and the spatial weight, then integrates f over this product of batch distributions with the complement fixed. Finiteness of the slice volume and positivity on compact sets give integrability almost surely, including for general L² readings. This construction uses a fixed link frame. For invariant readings one can first work in a measurable representative of the retained data under gauge action, transforming B before encoding; equivariance gives the same error proof pointwise after transforming the true endpoints as well.

## Error proof

Write p_i for the true midpoint law given B,Z and q_i for the reconstructed law. The arm cross-ratio estimate in Tensor.md gives a log likelihood oscillation of at most 4 atanh(t^L) per arm when changing the endpoint. Positive node weights are common. Including both arms and rounding gives

    osc log(q_i/p_i) ≤ 8 atanh(t^L) + 4/(32√m) ≤ 1/(2√m),

using atanh u ≤ u/(1−u²). For a mean-one likelihood ratio with log oscillation Δ, its variance is at most sinh²(Δ/2). Indeed for range [l,h] the variance is at most (h−1)(1−l), maximized at fixed h/l by elementary quadratic optimization. Thus χ²(q_i || p_i) ≤ 1/(4m), since sinh u ≤ 2u on [0,1/4]. The full likelihood ratio has second moment at most (1+1/(4m))^m ≤ exp(1/4) by conditional independence. For p and q the two product laws, Cauchy–Schwarz gives

    E_p |f−E_q f|² = Var_p f + |E_p f−E_q f|² ≤ exp(1/4) Var_p f.

Average over B,Z. Tensor.md's inner comparison gives E Var(f|B,Z) ≤ J D(f): conditioning on the future endpoint gives the L bound, and tensorization of the adjacent-slice channels within the conditioned bridges gives cosh² K. The endpoint law itself need not be independent.

## Resource accounting and objective-specific compression

Beyond the exact complementary links at time zero, a sufficient bit count is

    2m P ceil(log₂(3+2 exp(pβ) P/τ)).

This counts the final record, omitting public parameters, not encoder arithmetic or intermediate memory. Local integrations involve only a batch and incident side data. The two messages per batch have no explicit dependence on L in their size. For fixed b,β one may take n=O(1+log m/log log m) asymptotically by the factorial bound. This upper bound need not beat storing a raw slab at a chosen precision. Exact integration is a mathematical encoder. For numerical encoder error one can halve both approximation tolerances and reserve τ/2 for coefficient computation.

For a predeclared family f₁,…,f_d the encoder may instead output just the d decoded expectations, retaining no spatial complement. Every linear combination inherits the same error bound before final quantization by linearity. If |f_i| ≤ M, rounding each output to tolerance η needs at most d ceil(log₂(3+2M/η)) bits, adding at most η times the coefficient ℓ¹ norm to root-mean-square error. For a single fixed word this saves stored data, but presupposes the ability to evaluate its integrals. A dimension-independent guarantee on a growing dense observable family or an efficient algorithm for evaluating A^N g is not established. The temporal inputs are still needed during encoding. Neither record is a deletion theorem based only on the time-zero spatial complement.


# §§1419–20 | A conditional mode cut with no batch-count penalty in the physical error

**Paper result.** Use the stationary finite spatial SU(2) Wilson law of §1416, normalized real trace and time step A. Select m distinct spatial links in slice zero. Retain the other spatial links as B, optionally including the m projective link values as in the sign case of Recur.md from §1416. In a sign fiber only m binary signs remain free. Define an auxiliary compression using the local Gibbs specification and the stationary law. No physical spectral projection is used to choose the modes.

## Operator on a single slice

Write J for the isometric inclusion of slice functions into the stationary path Hilbert space. Let P be conditional expectation given B, both adjacent spatial slices and the intervening temporal connectors. The local Wilson conditional law of the free coordinates is thus known. Let

    H = J* P J,    R = 1_[θ,1](H),    0 < θ < 1.

H is a positive contraction on slice functions, preserving constants and acting separately on each B fiber. Only R applied to the original slice function is retained. The adjoining slices are integrated out when constructing H and are not arguments of Rf. The difference between knowing the conditional kernel and computing this integrated operator is important. Estimating the stationary law may be difficult.

Since P retains the next slice, for every f

    ⟨f,(I−H)f⟩ = ‖(I−P)Jf‖² ≤ D(f) = ‖f‖²−‖Af‖².

Spectral calculus gives (1−θ)‖(I−R)f‖² ≤ D(f). Apply to f=A^N v, use (1−s²)s^(2N) ≤ 1/(N+1) on [0,1], and take adjoints to get

    ‖A^N(I−R)‖ ≤ 1/√((1−θ)(N+1)).

For the spectral projection onto physical energies ≤E, replace 1/(N+1) inside the squared estimate by 1−exp(−2aE), where a is time spacing. No m or β enters the error. The retained modes can still have very high rank. H respects gauge transformations since the fixed link choice, B data and conditional law transform equivariantly.

## How many modes remain?

At fixed B let λ be product Haar on the free coordinates or counting measure for signs. Write ν for the law of the adjacent data Y conditional on B and k_y(x) for the conditional density of the free coordinates X given B,Y. Then w(x)=∫k_y(x)dν(y) is their marginal density. The channel taking f to its conditional mean given Y has kernel k_y(x)/w(x) relative to w dλ. H on the fiber is its adjoint times itself. Any measurable upper envelope k_y(x) ≤ U(x) gives

    θ rank R_B ≤ Tr H_B = ∫∫ k_y(x)²/w(x) dν(y)dλ(x) ≤ ∫ U(x)dλ(x).

Indeed the right-hand bound proves the channel is Hilbert–Schmidt. This is fiberwise, so a continuum of B values need not give global finite rank. Positive densities at finite volume and bounded functional calculus give measurable projections.

For continuous links the single-link conditional Haar density given the other links and Y is proportional to exp(h·u), |h|≤6β. A cap of radius (1+6β)^(-1/2) around a maximizer has volume ≥ c(1+β)^(-3/2) and loses at most 1/2 in exponent. Taking mixtures gives this conditional density bound also at each stage of the probability chain rule. For any selected set, even all spatial links, we obtain

    rank R_B ≤ θ^(-1) [C(1+β)^(3/2)]^m.

For signs, choose s of the m links with no common spatial plaquette. One can take s≥m/9 by the spatial color scheme. Condition additionally on the remaining m−s signs. The s signs are independent. Each has logits ±(h+δ), with h from fixed spatial staples, and |δ|≤2β from the temporal staples. The sum over both signs of the maximum allowable probabilities is at most

    ar/(1+ar) + r/(a+r) ≤ 2r/(1+r),    a=exp(2h), r=exp(4β).

The left side is evaluated by maximizing the two probabilities separately. For any fixed values of the remaining m−s signs, bound their joint probability by one. Multiply the s corresponding maxima to obtain U and sum in the independent signs first. Hence

    rank R_B / 2^m ≤ θ^(-1) (1+exp(−4β))^(−s).

This improves the sign exponent 12β of §1416 for separated signs. Even for arbitrary sign sets the fraction vanishes if m exp(−4β) tends to infinity. One may take the better bound from the above or the simple chain rule with exponent 12β. The dimension itself can grow exponentially.

## Recursion on retained modes

Suppose an existing orthogonal mode projection S acts fiberwise over B. This includes an older cut on a smaller free set whose retained record determines B. Restrict S H S to the range of S and threshold at θ there, giving Q ≤ S. The rank is bounded both by rank S_B and by the preceding envelope bound, because trace cannot increase on compression. For any x with ‖x‖≤1 let f=A^N x and e=‖(I−S)f‖. By the triangle inequality through (I−P)J,

    ‖(S−Q)f‖ ≤ (1/√(N+1) + e)/√(1−θ),
    ‖(I−Q)f‖² ≤ e² + (1/√(N+1) + e)²/(1−θ).

This gives a checkable recursion for a fixed number of reductions. The bound does not force strict rank decrease or indefinite convergence. A direct single cut on the whole chosen set avoids compounding errors. For an already compressed sign fiber the threshold estimate relative to the full cube is not automatically a further multiplicative saving relative to S.

If all spatial links are free, B empty and these statements give a global finite-dimensional approximation. But H is then the prediction operator based on two neighbors with connectors, which may itself encode slow physical behavior. A retained-space contraction bound is still needed for a mass gap. These are approximation results, not an efficient implementation or a solution of the spectral problem.

Mode1428.lean verifies the exterior projection inequality, the scalar spectral conversion, the sign-width inequality and a finite kernel bound. The conditional law, trace and spectral calculus arguments above remain on paper.


# §§1421–22 | Turning a temporal record into a spatial operator

Use stationary SU(2) Wilson theory on a finite spatial torus, with A the physical one-step transfer, D(f) = ‖f‖²−‖Af‖², and n spatial links. Take the nine fixed spatial colors from §1356. The following is on paper, conditional on the §1416 slab estimate. The relevant point is to compare all steps to the same original vector.

## One window

Let J include the slice space isometrically into stationary path L², Jf = f(X₀). Fix a color containing m>0 links. Use the §1416 slab record retaining all other spatial links at |j|<L and temporal connectors through the slab, with

    t = tanh β,    L = ceil(log(8√m)/(−log t))

for β>0 and L=1 otherwise. Let P predict from this record and let H=J*PJ. One can equivalently include the selected links' projective quaternions at time zero if only their central signs are to be compressed. This can only decrease prediction error. The slab comparison gives

    ⟨f,(I−H)f⟩ = ‖(I−P)Jf‖² ≤ c D(f),    c=(17/15) cosh²β.

H is positive, self-adjoint and Markov. It acts on single-slice data by sampling the window conditional on the input slice, then sampling a new center conditional on that window. Outside the selected color every center link remains fixed. The window is integrated out. The runtime may still require simulating it.

For 0<θ<1, keep the [θ,1] spectral projection R of H, independent of the physical spectral projection. As (1−θ)‖(I−R)f‖² ≤ ⟨f,(I−H)f⟩, this gives

    ‖A^N(I−R)‖² ≤ c / [(1−θ)(N+1)].

Indeed apply the comparison to A^N v, use (1−x²)x^(2N) ≤ 1/(N+1) on [0,1], then take adjoints. For a physical band up to energy E and time spacing a, replace 1/(N+1) by 1−exp(−2aE).

## Rank and actual dependence on the record

On a fiber fixing the complementary center data, take λ product Haar on the m free links, or uniform signs in the projective variant. Write π for the conditional slice law with positive density w, and q_b for the posterior density given the window b. We have

    q_b ≤ M^m,    M=C(1+β)^(3/2) or M=2/(1+exp(−12β)) respectively.

To see this, reveal the full spacetime exterior of the m links first. Conditionals are independent tilted quaternions with field length ≤6β, since no plaquette contains two selected links. The one-link cap or sign calculation of §1416/Recur.md applies. Averaging down to the window preserves the bound even though the resulting center posterior may be correlated. Since E_b q_b=w, the squared Hilbert–Schmidt norm of the conditional expectation from slice fiber to window is

    Tr H_fiber = E_b ∫ q_b²/w dλ ≤ M^m.

The retained fiber rank is at most M^m/θ. The stronger computable quantity in this proof is E_b ∫ q_b²/w, which can be much smaller than its worst-case upper bound. If a richer record contains this window, its H dominates this H in the quadratic form order by nested conditional projections. Its fiber trace and rank above a fixed positive threshold can only increase. This comparison is for one window. It need not hold for products of noncommuting sweeps.

## Sweep all colors

Let K=H₉⋯H₁, using identity for empty colors. Each H_i uses its own window. Put R equal to the [θ,1] spectral projection of K* K. In the continuous case the rank on the entire slice is bounded by M^n/θ. In sign mode this bound holds within each fiber fixing all projective quaternions. Indeed a transition of K samples each color once, so its final density k(x,y) relative to the full product reference is bounded by M^n by multiplication of successive conditional densities in kernel order. Stationarity gives ∫k(x,y)π(dx)=w(y), whence Tr(K*K)=∫k²/w(y) dπ(x)dλ(y) ≤ M^n. This uses the full sweep density, not a product of individual trace bounds. Gauge invariance intertwines all projections since gauge transformations preserve the records' sigma algebras.

Each update on path space takes x=Jv to y=P_i x and then z=JJ*y=JH_i v. For fixed input f and p=P_i Jf the two projection estimate gives

    ‖x‖²−‖z‖² + 2‖z−Jf‖² ≤ 2‖x−Jf‖² + 4‖Jf−p‖².

Telescoping across nine updates bounds ‖f‖²−‖Kf‖² by 36c D(f). The same spectral argument yields

    ‖A^N(I−R)‖² ≤ 36c / [(1−θ)(N+1)].

For fixed θ, exp(2β)=o(N) suffices for vanishing error regardless of n. The implementation cost of building the modes has not been bounded. Rank can be exponential. In sign mode only, the retained fraction is at most θ⁻¹(1+exp(−12β))^(−n), which tends to zero if n exp(−12β) diverges. Continuous projective values remain in that mode. These bounds do not establish contraction on the retained modes. The full exterior alternative gives smaller worst-case error constants and may retain more modes. The comparison of their actual traces is an independent question.

Compose1428.lean verifies the Hilbert-space two-projection estimate and the nine-step scalar conversion using §1416's sweep inequality. Both passed with standard axioms. The conditional and spectral constructions remain paper arguments.


# §§1423–24 | Intrinsic response coordinates and a local approximation

Paper result for the finite spatial stationary SU(2) transfer of §1416. Fix a spanning tree to identity and choose a measurable common conjugation frame on the compact quotient. Keep all chords outside a chosen set of m. The exact compressed part needs at most

    8^m (1+16√(3m)/L)^(3m)

cells at the previous propagated error exp(βL²/16)/√(N+1). This reduces the exponent from 4m to 3m. The same count applies to all spatial data by choosing every chord. Keeping a continuous exterior otherwise gives a conditional count only. This is a bound on the number of labels, not the arithmetic cost of finding one.

## Proof

Use F, μ and the gauge-averaged channel of Gauge.md in §1416. Its affinity lower bound is exp(−J_F), with

    J_F ≤ (β/4) Δx·Δμ,

where Δ denotes the difference between two configurations within a cell. For each selected quaternion choose the index and sign of a largest absolute component, breaking ties deterministically. In these eight charts the three remaining coordinates t lie in the ball of radius √3/2. The missing coordinate is ±√(1−|t|²). The chart map X has derivative norm ≤ 2 and second derivative norm ≤ 8 throughout this convex ball, directly from the square root formula.

For selected chord i put s_i = DX(t_i)ᵀ μ_i and define three response coordinates

    z_i = 2√8 t_i + s_i/√8.

The endpoints have identical charts and agree outside the selected chords. Expand Δx at each endpoint separately. Each linkwise remainder has norm ≤4|Δt_i|² and each mean quaternion has norm ≤1. Summing the two errors gives

    Δx·Δμ ≤ Δt·Δs + 8‖Δt‖² ≤ ‖Δz‖²/4.

The difference in the last step is ‖Δs‖²/32. Thus J_F ≤ β‖Δz‖²/16 without a bound on the response Jacobian or the volume. All coordinates of z lie in [−6,6]. Quantize each to intervals of width at most L/√(3m). The count stated above is conservative. Gauge invariance follows from the choice of representative. Apply the conditional replication and spectral bounds of §1416 to get the propagated error. For the bounded-energy projector the corresponding bound is exp(βL²/16)√(1−exp(−2aE)) at time spacing a.

For estimates of μ_i in the unit ball with error at most η per chord, the total coordinate error is at most √(m/2)η. Grid the approximate z instead and replace L in the error by L+√(2m)η. The chart bits stay exact.

## Local evaluation at strong coupling

A finite patch rule gives η ≤ 2(9β)^R when 0 ≤ β < 1/9 and R is a positive integer. The patch is local in the fixed frame. Computing that frame may itself require the entire spatial slice.

Represent q_x from §1416 by a future half-cylinder: condition on the initial spatial slice x, fix the first temporal connectors to identity by a gauge transformation of the entire future, and leave later connectors integrated with Wilson weights. Equivalently, advance the first step with q_x and restore ordinary connectors after that. The gauge-invariant ground state and half-spatial weights telescope, so conditional on a distant endpoint one has the ordinary local Wilson specification with that fixed first boundary. The first spatial slice has its full spatial action and fixed fields β x_i from the incoming bond. All free links have at most 18 neighboring incidences as in §1380.

In the free-link graph joining two links on one plaquette, take the ball of radius R−1 about the target at time one. Keep the actual fixed initial fields and put any deterministic admissible boundary on other exterior links. Integrate the finite conditional density to obtain the approximate mean. For two boundary conditions couple random single-link resampling by maximal coupling. By the single-staple influence β/2 of §1380, in a stationary coupling the mismatch probability at an interior vertex is at most β/2 times the sum of neighboring mismatch probabilities counting incidences. Equivalently use Cesàro averages of updates with the correct stationary marginals, extracting a convergent subsequence of the finite vector of averaged mismatch probabilities. The update identity gives the same inequalities since endpoint terms vanish. Iterate R times from the target, bounding remaining probabilities by one. This gives (9β)^R, uniform in the other boundary. Unit quaternion means differ by at most twice that probability. Average over the actual exterior to conclude.

Thus R ≥ log(2√(2m)/ε)/[−log(9β)] suffices for at most ε extra response diameter for β in (0,1/9), rounding up to at least one. At β=0 the means vanish. A radius R ball uses at most C(R+1)^4 links by lattice geometry. Exact local integration is still expensive. No growing-volume weak-coupling approximation rate or mass gap follows.

## Scaling

At fixed L the leading log count is at most (3/2)m log m + O(m), improving the prior response grid's 2m log m. For changing parameters retain the displayed explicit count and require β(L+√(2m)η)²/8 − log(N+1) → −∞ for propagated error to vanish. The exact chart estimate works at every finite β. The local approximation bound uses strong coupling only.


# §§1425–26 | Physical width and calibration by slab correlations

**Paper argument.** Use §1416's stationary Wilson setting with spacing a → 0 and integer N with aN → τ > 0. Write A for the positive one-step transfer, J for embedding a slice reading in stationary path space at time zero, U for the unitary path shift. Let x = exp(2βb), H = log(8√m), where m ≥ 1 counts separated batches of width at most b. Take the sufficient window from §1416 with t = (x−1)/(x+1), L = ceil(H/(−log t)) for x > 1, or L = 1 at x = 1.

## Scaling test

For x > 1, integration of 1/s from x−1 to x+1 gives

    2/(x+1) ≤ log((x+1)/(x−1)) ≤ 2/(x−1).

The lower bound improves to 2/x by convexity. Thus (x−1)H ≤ 2L ≤ 2+xH. Whenever x ≥ 2 eventually, the sufficient window has vanishing physical half-width aL exactly when axH → 0. For x near 1 the condition remains sufficient. This is a test of the chosen window, not a necessary condition for other deletion methods.

If m grows as a fixed positive power of 1/a and 2βb = c log(1/a) + O(1), the window shrinks physically for c < 1. For c ≥ 1 it does not. On the boundary 2βb = log(1/a) − p log log(1/a) + O(1), the condition is precisely p > 1. No running-coupling law is assumed or established.

## The spectral error has a less stringent threshold

Let R be projection onto the retained slab record. Take centered physical words f with ‖A^floor(N/2) f‖ ≤ C uniformly. Equal-time norms may diverge. Write z = J A^N f. Using the §1416 slab result, cosh²(βb) = (x+1)²/(4x) ≤ x, and the geometric-sum spectral estimate on N−floor(N/2) steps,

    ‖z−Rz‖² ≤ (17/15) x C² / (N−floor(N/2)+1).

Thus ax → 0 suffices for vanishing error even if the window does not shrink in physical time. In the logarithmic boundary example this sufficient error test only requires p > 0.

Let w be any further centered path-space reconstruction with ‖w−Rz‖ ≤ η. Put δ equal to η plus the square root of the preceding bound. Then for every integer n ≥ 0,

    |⟨w,U^(nN) w⟩ − ⟨f,A^((n+2)N) f⟩| ≤ δ(2C+δ).

Indeed the Markov law gives J* U^k J = A^k for k ≥ 0. Use unitarity and the triangle inequality for the two replacements. There is no need to identify the slab record with a spatial variable. The path autocorrelations of w need not themselves be moments of a positive contraction.

Assume δ → 0 and convergence of the original physical moments from lag two onward for each calibrated word. A sufficient target is a common q in (0,1) with limsup over cutoffs of |⟨w,U^(nN)w⟩| ≤ C_f q^n for every fixed n. Then continuum spectral mass in [r,1] in the coordinate u = exp(−τE) is at most C_f q^n / r^(n+2) for any r > q. Sending n to infinity gives zero. This also excludes residual vacuum weight. If the words span a dense centered space, the physical energy threshold is −log(q)/τ. This condition is still unproved. Uniform additive error alone does not justify passage to an exponentially rescaled moving lag.

Alternatively for Q the slice spectral projection of A^N on [r,1], contraction of J* gives r‖Qf‖ ≤ ‖QJ*w‖ + δ. The prediction J*w may depend on all central links even if the slab record omits them. No smaller single-slice dictionary is asserted.

Physical1428.lean checks the scalar factor, width comparison and last squared-error transfer. The Wilson slab bound, calibration and spectral arguments are paper inputs.


# §§1427–28 | Sharper slab constant and a cost audit

Use the stationary SU(2) window setting of §1416. Let B record the sides of the window and the temporal connectors, Z its two endpoint slices, X the midpoint. At a fixed B write ν for the conditional law of Z, p_z for the density of X given Z=z relative to a common reference (only free coordinates vary), and p̄ for the mixture. All comparisons are conditional on B. No independence between endpoint components is assumed.

## Product deficit

Conditioned on B,Z the separated tubes are independent. With batch widths b_i and common L, put s_i = tanh(β b_i)^L. By the bond comparison and square-root chord estimate of §1416, two endpoint choices give midpoint component affinities h_i ≥ (1−s_i²)/(1+s_i²), at most one. The joint affinity is the product by integration. Therefore its square is bounded below by

    H = 1 − 4 ∑ s_i².

Audit1428.single and tensor verify the elementary one-factor and heterogeneous product comparisons after supplying the marginal bounds and factorization. The previous choice based on maximum batch width ensures H ≥ 15/16.

## Reverse the conditional operator

Given X, sample two independent endpoints from the posterior. Their averaged joint density with respect to ν times ν is

    J(z,z′) = ∫ p_z(x) p_z′(x) / p̄(x) dx ≥ (∫ √(p_z p_z′) dx)² ≥ H

by Cauchy–Schwarz with √p̄. For any centered endpoint reading g, half the expected squared difference of these replicas applied to g is E Var(g(Z) | X,B), at least H Var(g(Z) | B). Thus conditional prediction from endpoints to midpoint has centered norm at most √(1−H). Its adjoint is prediction from midpoint to endpoints and has the same norm. Hence for H > 0

    E Var(f(X) | B) ≤ H^(-1) E Var(f(X) | B,Z).

This uses the posterior argument with endpoint and midpoint roles reversed relative to the desired estimate. Combining with the §1416 inner step yields cost at most (16/15) min{L,cosh²(β max b_i)} instead of (17/15) times the minimum. Audit1428.cost verifies the last scalar factor. The measure-theoretic argument, Wilson disintegration and input affinity bound remain paper proofs.

## What a storage comparison needs

Let M be the number of spatial links, m the number deleted and v the number of vertices. Before gauge reduction, the side record explicitly contains (2L−1)(M−m) spatial links plus 2Lv temporal connectors. Even after temporal alignment, its raw spatial count exceeds M whenever m/M < 1−1/(2L−1). Thus deleting one of nine balanced colors with L ≥ 2 increases that count. This counts raw coordinates before any further symmetry reduction and says nothing about minimal sufficient summaries. Merely mapping an entire real record to a single real number by a measurable encoding carries no precision guarantee. Compare approximate representations using bit budgets or stable finite-dimensional encoders under a specified metric. A radius shrinking in physical units does not pay for additional lattice observations.

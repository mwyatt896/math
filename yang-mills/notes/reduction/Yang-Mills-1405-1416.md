# Yang–Mills 1405–1416 | What must be retained when many links are deleted?

The six branch notes follow. These are paper estimates for finite-spatial stationary SU(2) Wilson theory with selected Lean backfill.

## A shorter time window by comparing product distributions

Use Tensor.md's notation. Remove m disjoint spatial batches, each of at most b links, with no spatial plaquette meeting different batches. B retains complementary spatial links at |j| < L and temporal connectors through the window. Z denotes the endpoint slices. Set t = tanh(βb), s = t^L. For t positive choose L = ceil(log(8√m)/(−log t)), otherwise L = 1. Then

    E Var(f(X₀) | B) ≤ (17/15) min{L, cosh²(βb)} D(f).

Use the alternative window in Tensor.md when preferable. The window grows rapidly at weak coupling. For f = A^N g, spectral calculus gives D(f) ≤ ‖g‖²/(N+1). This controls prediction of a propagated signal from the window.

Given B,Z the center distribution factors over batches. Compare two endpoint values at fixed B. The two-arm calculation in Tensor.md bounds the maximum-to-minimum likelihood ratio spread per batch by exp(8 atanh s). If a normalized likelihood ratio l lies between a and b, the chord of the square root gives E√l ≥ (1+√(ab))/(√a+√b) ≥ sech(log(b/a)/4) by arithmetic-geometric mean. Each batch affinity is at least sech(2 atanh s) = (1−s²)/(1+s²). Multiplication and Bernoulli's inequality give squared joint affinity

    h² ≥ (1−4s²)^m ≥ 1−4ms² ≥ 15/16.

For two densities p,q with means u,v of f and variances V,W, integrate (f−u)√(pq). Its absolute value is at most √((1−h²)V) by subtracting h√p from √q before Cauchy–Schwarz. Interchange p,q and subtract the two integrals to obtain

    h²(u−v)² ≤ 2(1−h²)(V+W).

Average over independent endpoint draws conditional on B. Write w for the variance of endpoint-dependent means and v₀ for the average within-endpoint variance. For a common lower bound H on h² this gives H w ≤ 2(1−H)v₀. Total variance is at most (2/H−1)v₀, giving 17/15. Apply Tensor.md's inner comparison. Arbitrary endpoint correlations are allowed. Cell1416 checks the scalar pair and mixture steps.

## Slice-only alternative using product cells

Retain the other spatial links and a fixed cell label for each selected quaternion, with cell diameters at most δ_i. Given this record and the full spacetime exterior, the density on the product cell is proportional to exp(S) relative to restricted product Haar. Changing link i changes S by at most 6βδ_i by the six incident plaquettes, even for adjacent selected links.

Under the product reference log E exp(S) ≤ E S + (36β²/8)∑δ_i² by exposing independent coordinates and applying the bounded-variable exponential moment bound to the martingale differences. Jensen on the average of two actions gives a common squared affinity lower bound H = exp(−9β²∑δ_i²) for their normalized laws. The same mixture argument gives

    ‖(I−R)f‖² ≤ [2 exp(9β²∑δ_i²)−1] D(f),

where R predicts from the retained slice record. The full exterior includes the next slice. This quantization in fixed coordinates is not intrinsically gauge invariant. Its cell count grows with resolution. Gauge.md gives a different invariant construction.

## What remains

Recur.md retains additional conditional modes whose rank can grow exponentially. Tensor.md retains temporal information. Neither allows replacing those records by the spatial complement alone. A next target is to measure how well that complement predicts the part of the window estimator carrying bounded physical energy. No continuum gap has been established.

## Verification

Replay from the original project with existing imports via bash YM1416/Env.sh Audit1416 Cell1416 Physical1416 Recur1416 and python3 YM1416/LikelihoodCheck.py. Twelve declarations cover selected comparisons. The upstream rebuild remains paused. Historical backfill is incomplete.


# §§1405–06 | Deleting many links using a finite time slab

**Paper result.** Take the stationary, infinite-time SU(2) Wilson law at finite spatial volume of §1344 with normalized trace. Write A for the stationary one-step transfer, D(f) for the mean conditional variance of a real squared-integrable slice reading given the next slice. Delete m ≥ 1 disjoint spatial batches, each with at most b links. No spatial plaquette may meet two different batches. An entire refresh color can be deleted with b = 1. Allow arbitrary dependence within each batch.

Fix integer L ≥ 1. The retained record B contains the nondeleted spatial links at every time |j| < L and all temporal connectors through the slab from −L to L. Neither endpoint spatial slice is retained. Let R be prediction from B on path space and set

    t = tanh(β b),    z = 2m atanh(t^L).

Then every slice reading satisfies

    E Var(f(X₀) | B) ≤ cosh²(z) min{L, cosh²(β b)} D(f).

In particular choose L = max{1, ceil(log(4m)/(−log t))} for t > 0 and L = 1 otherwise. Then z ≤ 2 atanh(1/4), so the cost is at most (289/225) cosh²(β b), independent of the number of batches. The price is side information extending logarithmically far in lattice time at fixed β,b. This is a slab reconstruction, not deletion from a single spatial slice. For L=1 there is no useful improvement in the batch-count dependence. The time overhead at large β b is of order exp(2β b) log(4m).

## Conditional chains

Let Z denote the two full endpoint slices. Disintegrate the finite stationary window using the ground-state transfer, restoring the temporal connectors by their conditional law. All intermediate ground-state factors telescope, leaving boundary weights and the product of Wilson factors. Given B and Z the deleted batches at internal times are independent in their entire trajectories. Each trajectory is a nearest-neighbor chain with arbitrary positive node weights from spatial plaquettes and bond kernels

    K(x,y) = exp(β ∑_e x_e · U_e y_e),

where the U_e are orthogonal quaternion maps fixed by connectors. Each bond log cross ratio is at most 4β b since each difference vector has length at most two. Conditioning on B alone can correlate the trajectories through both boundaries. No independence of the endpoint law is assumed.

## Cross-ratio multiplication

For a positive kernel with maximal log cross ratio Δ write θ = tanh(Δ/4). Integrating two consecutive kernels against any positive intermediate weight gives θ at most the product of their θ values. Indeed each cross ratio of the composition is E[rs]/(E[r] E[s]) under the normalized intermediate weight tilted by one row and one column. The variables are the other row and column divided by these. Rescale to 1 ≤ r ≤ U and 1 ≤ s ≤ V, with U,V the original maximal cross ratios. For fixed means 1+(U−1)p and 1+(V−1)q the product expectation is at most

    1+(U−1)p+(V−1)q+(U−1)(V−1)min(p,q).

The ratio is maximized at p=q by decreasing the larger of p,q. The remaining maximum at p = 1/(1+√(UV)) is ((1+√(UV))/(√U+√V))². Taking θ gives the claim, also in the constant cases.

Integrate inward along each arm of each trajectory to the midpoint. Each resulting kernel has log cross ratio at most 4 atanh(t^L). Multiply the 2m arm kernels, including arbitrary positive endpoint-only and midpoint-only weights. Thus given B the joint law of X₀ and Z has log cross ratio at most 4z.

The §1404 continuous-channel argument gives conditional maximal correlation at most tanh z. In detail, normalized row likelihood ratios with maximum divided by minimum ≤ exp(4z) have total variation at most tanh z by the chord bound for the positive part. The reverse channel has the same cross-ratio bound. Composing forward and reverse contracts oscillation by tanh² z. At fixed finite volume, bounded positive densities give a compact posterior-mean-square operator whose nonzero eigenfunctions have bounded versions. Oscillation contraction bounds all centered eigenvalues by tanh² z. Therefore

    E Var(f | B) ≤ cosh²(z) E Var(f | B,Z).

Conditioning on the future endpoint alone bounds the last variance by ‖f‖²−‖A^L f‖² ≤ L D(f), using reversibility and geometric summation.

## Tensorizing the inner step

Given B,Z and L ≥ 2, the pairs of deleted batches at times 0 and 1 are independent across batches. Each pair has a single bond and arbitrary node factors after integration of all other times, hence maximal correlation at most t. Their product has maximal correlation at most t: decompose the input tensor space into orthogonal subsets of centered factors and constants. Conditional expectation maps each subset to its matching output subset with norm at most t to the number of centered factors. On the centered space this is at most t. Consequently

    (1−t²) E Var(f | B,Z) ≤ E Var(f | B,Z,X₁) ≤ D(f).

For L=1 the next slice already belongs to Z and the same inequality holds. Combining proves both estimates.

## Reading the retained data

For gauge-invariant f one can equivalently align each internal slice to time zero by temporal parallel transport and retain the aligned complementary spatial links modulo simultaneous vertex gauge. Indeed the conditional expectation given B is gauge invariant by equivariance of the finite-window density and the endpoint integration. Temporal gauge sets all slab connectors to identity on this open interval and leaves precisely the simultaneous vertex gauge freedom. This interpretation still uses the neighboring slices.

For a low-band vector with transfer eigenvalues at least exp(−aE), D(f) ≤ 2aE ‖f‖². With the displayed logarithmic choice of L the relative squared reconstruction error is at most (578/225) aE cosh²(β b). The slab duration vanishes if a exp(2β b) log(4m) → 0. This condition is not proved for the physical scaling. The bound concerns reconstruction of a slice reading on path space. Replacing this record by a single slice, iterating successive slab reductions, or interpreting it as compression in total record size requires separate arguments.


# §§1407–1408 | Integrate the temporal gauges before measuring distortion

In the finite-spatial stationary four-dimensional SU(2) Wilson setting of §1404 let Z(t) be the normalized Haar integral of exp(t u₀) on unit quaternions. Put

    b(β) = ½ log[Z(6β)/Z(4β)].

For any record whose fibers after spatial gauge alignment differ in at most d spatial links, the paper estimates of §1404 improve to

    ‖(I−R)f‖² ≤ cosh²(d b(β)) D(f),
    ‖A^N(I−R)‖ ≤ cosh(d b(β))/√(N+1).

Here R is prediction from that record. For β>0 we have 0<b(β)<β. The six comes from the coordination number of a three-dimensional spatial slice. This is a change in the exponent coefficient only.

## One endpoint suffices

The temporal kernel is the integral over vertex gauges g of exp(β ∑ X_e · (gY)_e). Compare two spatial configurations X,X′ differing only at edge e. Fix all gauge variables except the one at the starting vertex. Each of its six incident edge terms is a linear functional of this quaternion with coefficient of norm β, since inversion is conjugation and multiplication by unit quaternions is orthogonal. Let h be the sum of the five unchanged coefficient vectors and v,v′ the two possible last vectors. Then |h|≤5β. After integrating at that vertex the two factors are Z(|h+v|) and Z(|h+v′|).

Write F=log Z. This even function has strictly positive second derivative (a tilted variance), and |F′|<1. Therefore the absolute log ratio is bounded by F(|h|+β)−F(|h|−β). This expression increases with |h|, so it is at most F(6β)−F(4β). The comparison survives integration over the other variables. Telescope over changed links, allowing arbitrary overlap of their neighborhoods. Spatial weights and ground-state factors cancel in the two-input, two-output cross ratio. This gives exp(4 d b(β)) as cross ratio bound. Apply the forward and posterior oscillation argument of §1404. For small continuous changes the log ratio per edge is also at most βF′(6β)|X_e−X′_e| by the gradient bound and linear isometry of the coefficient map. The smaller of the two bounds can be used separately at each edge.

The first-coordinate Haar density is proportional to √(1−u₀²), giving Z(t)=∑_{j≥0}(t²/4)^j/[j!(j+1)!] by integration of even moments. Thus b(β)=5β²/4+O(β⁴) near zero. At large t, substituting s=t(1−u₀) and dominated convergence gives Z(t) asymptotic to a positive constant times exp(t)t^(−3/2). Hence b(β)=β−(3/4)log(3/2)+o(1). This improvement alone does not eliminate the exponential dependence on d.

## Why a bound using only cross ratios can stall

Take a uniform binary hidden sign and a binary symmetric channel which agrees with it with probability exp(2db)/(1+exp(2db)). Its cross ratio is exp(4db) and squared maximal correlation tanh²(db). The variance comparison is tight in this channel. It can be viewed as an energy db times the product of signs on each of two fully aligned blocks, with d equal contributions. It does not supply a Wilson counterexample. A scalable improvement must exploit more than the total cross ratio, for instance a geometric obstruction to concentration on two such competing sectors.

LikelihoodCheck.py uses rational series enclosures with geometric tails to certify strict improvement at eight sample couplings and four deletion counts. It does not formalize the Wilson argument.


# §§1409–1410 | A compressed set of conditional modes from a single spatial sweep

Paper theorem in the stationary finite spatial SU(2) Wilson law, with positive self-adjoint one-step transfer A and slice probability π. Choose m distinct links before seeing the field. Keep the other spatial links B. We can either leave all m quaternions free on each fiber, or additionally include their projective values in B and leave only m signs free. Use complex or real L² consistently. All estimates below hold on real L².

Let P_i be the slice conditional projection retaining B and all free coordinates except i. Put K=P_m … P_1 and H=K* K. In probabilistic kernel order this sweeps in reverse index order, still visiting each coordinate once. For 0<θ<1 let R be the spectral projection of H onto [θ,1]. This construction uses π alone. It does not use the spectral projection of A. It is a linear compression, not in general prediction from a smaller sigma algebra. On almost every B fiber we obtain the rank bounds

    rank R_B ≤ θ^(−1) [C(1+β)^(3/2)]^m       (continuous links)
    rank R_B ≤ θ^(−1) [2/(1+exp(−12β))]^m    (signs).

On the full space, simultaneously,

    ‖A^N(I−R)‖ ≤ 2 cosh(β) √(m/((1−θ)(N+1))).

Hence m cosh²(β) = o(N) suffices at fixed θ. For example at fixed β, m growing as √N gives vanishing error and exponentially small retained fraction of the sign fiber. For growing β, exponential saving of sign dimension needs m exp(−12β) tending to infinity as well. The exponent concerns dimension, not encoded bit length. When all spatial links are chosen in the continuous case the bound is finite rank globally at every finite lattice, but the error may then be large. Computation of π and its sweep modes could be expensive. This is not a dimension-free gap.

## Error independent of coherent alignment

The one-link theorem in the integrated report of §1404 gives ‖(I−P_i)f‖² ≤ cosh²(β) D(f), where D(f)=‖f‖²−‖Af‖². Only the fiber diameter for one step is used. For a sweep starting at f, write x for the current vector, y=P_i x and p=P_i f. Squaring (x−y)−2(f−p) gives

    ‖x‖²−‖y‖² + 2‖y−f‖² ≤ 2‖x−f‖² + 4‖f−p‖².

Sum over the sweep with f unchanged. This bounds ⟨f,(I−H)f⟩ by 4m cosh²(β) D(f). Spectral calculus gives (1−θ)‖(I−R)f‖² ≤ ⟨f,(I−H)f⟩. Take f=A^N v and use (1−s²)s^(2N) ≤ 1/(N+1) on [0,1], then take adjoints. For the band projection onto one-step eigenvalues at least exp(−aE), replace 1/(N+1) in the squared bound by 1−exp(−2aE). No small-error orthogonality assumption appears.

## Rank proof

Conditional on all other spacetime links, each updated link has Haar density proportional to exp(h·u), |h|≤6β. On the spherical cap of radius (1+|h|)^(−1/2) about a maximizing direction the exponent loses at most 1/2. Its normalized Haar mass is at least a numerical constant times (1+|h|)^(−3/2) by integrating sin². This gives the one-link supremum C(1+β)^(3/2) after enlarging C. In sign mode either sign has conditional probability at most 1/(1+exp(−12β)), giving density at most 2/(1+exp(−12β)) against uniform signs. Conditioning down to just the spatial record specified at each update preserves the bounds by mixing. No product law for π is assumed.

Fix a fiber with law μ of density w against product reference λ. At finite lattice this density is positive almost everywhere because π is equivalent to product Haar. In sign mode use a measurable sign representative. K has a density k(x,y) against λ obtained by multiplying the conditional densities at the successive intermediate configurations. Since every coordinate is redrawn once, k ≤ L^m for the corresponding one-coordinate bound L. Stationarity gives ∫ k(x,y) dμ(x) = w(y). Hence

    Tr(H_B) = ∫ k(x,y)² / w(y) dμ(x) dλ(y) ≤ L^m.

Each retained eigenvalue is at least θ, proving the rank claim. The projections are measurable fiberwise by conditional disintegration and bounded Borel functional calculus (approximate the threshold indicator pointwise by bounded continuous functions). Constants are retained, and gauge transformations intertwine the conditional kernels by invariance of π and the fixed link schedule, so invariant readings remain invariant.

The four Lean theorems check the sweep energy inequality, telescoping and two scalar conversions. The one-link input, conditional kernel construction, trace and spectral calculus remain paper steps.


# §§1411–12 | Compressing a block in the geometry of its neighboring slice

**Paper result.** In the finite spatial SU(2) stationary setting of §1404, choose a spanning tree and fix its links to identity. For each gauge orbit use a measurable simultaneous frame for the remaining global conjugation, for example the lexicographically least representative of the compact orbit. In that frame retain every chord outside a chosen set S of m chords. On S quantize the vector

    z_S(x) = x_S + μ_S(x)

in Euclidean cells of diameter L. Here μ is the expected next slice in temporal gauge, defined below. Let R be prediction from this record. For β ≥ 0 and A the physical one-step transfer,

    ‖(I−R)f‖² ≤ exp(βL²/8) D(f),
    ‖A^N(I−R)‖ ≤ exp(βL²/16)/√(N+1).

This applies to all slice signals and allows simultaneous quantization without any independence assumption between the m chords. The cost of obtaining the conditional mean and the remaining resolution requirements are limitations.

## Affinity of conditional channels

For any fixed retained record B, condition its input slice X on B with law ν. Write p_x(y) for the next-slice transition density relative to a fixed reference dy, and p̄(y)=∫p_x(y)dν(x). Conditional independent replication of X given Y and B gives

    E[Var(f(X)|Y,B) | B]
    = (1/2) ∫ (f(x)−f(x′))² [∫ p_x(y)p_x′(y)/p̄(y) dy] dν(x)dν(x′).

By Cauchy–Schwarz the bracket is at least the square of the Hellinger affinity ∫√(p_x p_x′) dy, since p̄ integrates to one. Thus affinity ≥ exp(−J) within each fiber implies ‖(I−R)f‖² ≤ exp(2J) D(f) by conditioning. This bypasses a worst-case likelihood ratio on the output.

## Temporal gauge and the response coordinate

Write w for the half spatial Wilson weight, φ for the positive leading transfer eigenfunction, and y for the vector of all spatial link quaternions. Set

    F(v) = log ∫ exp(β v·y) w(y)φ(y) dy,
    q_x(y) = exp(β x·y−F(x)) w(y)φ(y),    μ(x)=∫ y q_x(y)dy.

Here dy is product Haar and v may be any ambient real vector. In the kernel of §1344, averaging over vertex gauges of y changes neither w nor φ. Consequently p_x is the gauge average of q_x. The original channel p_x depends only on the orbit of x, and averaging q_x,q_x′ can only increase their affinity by pointwise Cauchy–Schwarz. Hence we may choose aligned representatives of the inputs and use

    affinity(p_x,p_x′) ≥ exp(−J_F),
    J_F = (F(x)+F(x′))/2 − F((x+x′)/2).

At the two endpoints apply the tangent lower bounds on F at the midpoint, using ∇F=βμ. Since the inputs agree off S,

    J_F ≤ (β/4) (x_S−x′_S)·(μ_S(x)−μ_S(x′))
        ≤ (β/16) ‖z_S(x)−z_S(x′)‖².

The last step is the squared norm inequality 4a·b ≤ ‖a+b‖². This proves the claimed variance bound. The positive-time bound follows by applying it to A^N f, using (1−t²)t^(2N) ≤ 1/(N+1) on the transfer spectrum and taking adjoints. For Q_E on energies ≤ E at spacing a the analogous bound is exp(βL²/16)√(1−exp(−2aE)).

## Finite approximation and measurable size

If an approximation to μ_S has uniform Euclidean error ε, replace L by L+2ε everywhere. At each fixed spatial volume one can take the normalized positive transfer iterates of the constant function in place of φ. Simplicity, positivity and compactness give L² convergence, then applying the continuous kernel once more gives uniform convergence. Strict positivity on the compact space and the ratio of the two defining integrals give uniform convergence of the means. No useful uniform iteration count follows. Computing these integrals may be expensive.

The vector z_S lies in a cube of side four in 4m dimensions. A fixed grid with at most (1+8√m/L)^(4m) cells suffices. For comparison, to meet the old ℓ¹ criterion in a fixed frame with total chord distance ≤ 2d, covering the full product of m unit quaternion spheres requires at least (c m/d)^(3m) cells for numerical c > 0. Indeed a Haar chord radius r has distribution function bounded by C r³. Thus its Laplace transform is at most C′/s³ for s > 0 by integration by parts. Apply the exponential Markov bound for the sum of m independent radii with s=3m/(2d). This comparison is with a specific sufficient condition on the full framed product, not a lower bound on optimal gauge compression.

For fixed β,L,d the leading upper log count for the new grid is 2m log m versus at least 3m log m for that old framed criterion. At varying β and N the actual sufficient condition for propagated error going to zero is β(L+2ε)²/8 − log(N+1) → −∞. The dimension enters through the required record size. The map z itself is injective on the fixed-exterior fiber by monotonicity, so the compression comes from quantization. This result alone neither deletes arbitrarily many entire chords at fixed cost nor establishes a gap for the retained coordinates.


# §§1413–14 | Repeated reduction under one physical test

Let A be the stationary positive one-step Wilson contraction. Write D(z)=‖z‖²−‖Az‖² and take m orthogonal projections P_i onto retained readings. Put f₀=f, f_{i+1}=P_i f_i and b=f_m. Write L=‖f‖²−‖b‖². Then for every vector z,

    |⟨f−b,z⟩|² ≤ L ∑ᵢ ‖(I−P_i)z‖².

In fact, Physical1416.step and Physical1416.schedule prove twice the signed pairing is at most L plus the sum. Apply this to all real multiples of z and use the discriminant of the resulting nonnegative quadratic. Alternatively the increments pair only with the corresponding test residual and the sum of their squared norms telescopes to L. No commutation is needed. The remaining estimates here are on paper.

Suppose ‖(I−P_i)z‖² ≤ c_i D(z) for every z. Taking z=A^N v for unit v, the geometric sum bound gives D(z) ≤ 1/(N+1). Taking z instead in the energy band [0,E] gives D(z) ≤ (1−exp(−2aE))‖z‖² at time spacing a. Therefore

    ‖A^N(f−b)‖² ≤ L (∑ c_i)/(N+1),
    ‖Q_[0,E](f−b)‖² ≤ L (∑ c_i)(1−exp(−2aE)).

For single-link marginal deletion projections the previous round gives c_i=cosh²β. A sweep with m cosh²β=o(N) preserves propagated bounded inputs, even if projections fail to commute. This estimate also covers growing input norms when L times that ratio vanishes. It controls every intermediate stage by the final bound. The test vector is common across the schedule, so this avoids adding separate propagated errors in absolute value.

**Important distinction.** Successive conditional predictions can reintroduce forgotten variables. For uniform correlated signs X,Y with correlation r strictly between zero and one, starting with X and projecting onto Y then X gives r²X. The intersection of these records is trivial. Thus a full sweep need not delete all targeted links. To transfer to projection R onto the intersection one sufficient input is ‖b−Rf‖→0. For example, if the sweep operator on the orthogonal complement of that intersection has norm at most q<1, after h sweeps add q^h ‖f−Rf‖ to the propagated norm bound and multiply the squared-cost budget by h. For bounded inputs it suffices that h(1−q)→∞ and h∑ c_i=o(N), with the sum for one sweep. Existence of appropriate Wilson sweep bounds at weak coupling remains open.

For centered words take T=A^N and δ=‖T(f−b)‖. For l≥2, the moment discrepancy satisfies

    |⟨f,T^l f⟩−⟨b,T^l b⟩| ≤ δ(2‖Tf‖+δ).

Expand each moment using the two smoothed vectors and T^(l−2). Thus δ→0 and bounded ‖Tf‖ transfer every fixed positive-time moment from lag two onward even without bare norm control. To transfer spectral suppression, the triangle inequality on the band u≥r>0 costs at most δ/r in square-root mass. Apply §1402's shifted moving-pair test directly to b and then transfer suppression to f. Transferring moving differences themselves by the displayed discrepancy would demand stronger error control. Calibration and the physical retained-word estimate remain open.


# §§1415–16 | Event comparison and correlated erasures

Audit1416.lean takes two integrable probability densities p and q on an arbitrary measure space. Assume p(x)q(y) ≤ L² q(x)p(y) for every x,y, with L ≥ 1. Integrating on an event and its complement gives P(S)(1−Q(S)) ≤ L² Q(S)(1−P(S)). Completing the square gives (L+1)(P(S)−Q(S)) ≤ L−1. Complementation gives the reverse deviation. This proof needs no positive lower bound on the densities. The Wilson gauge integral and passage from total variation to a conditional spectral comparison are still paper arguments.

## Adversarial test for composition

Let X be a single fair sign copied into d coordinates. Independently given X, each sensor reports Yᵢ equal to X with probability 3/4. One sensor sees squared maximal correlation 1/4. The d-sensor majority error for odd d is at most (√3/2)^d. Indeed the mismatch count K has E[3^K] = (3/2)^d and an error requires K ≥ d/2. Thus E Var(X | Y) ≤ 4(√3/2)^d, by trying majority as the predictor. Discarding all copies has variance cost 1. Every comparison of the form 1 ≤ C E Var(X | Y) requires C ≥ (2/√3)^d /4.

The forward likelihood factors exactly, but the prior of the copies is correlated. Even strict prior positivity does not fix this example. Mix the prior on the copies with a uniform product prior of weight (√3/2)^d and predict the first input sign. Its mean is still zero, and the same majority trial has squared error at most 8(√3/2)^d. Each sensor still acts locally. The product-channel tensorization argument must establish an appropriate input factorization or a uniform quantitative substitute. This is an abstract channel example. No Wilson embedding is asserted.

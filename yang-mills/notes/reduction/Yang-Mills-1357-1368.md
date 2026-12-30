# Yang–Mills 1357–1368 | Which readings can store a persistent bit?

Six branch notes follow. This synthesis is on paper in the finite spatial SU(2) Wilson setting of §1356.

## Growing families of loops

Fix k predetermined paths. Each must have at least (1+6β) log(32k) private links of one common color, traversed once and used by no other path. Condition on everything except those private links, including shared links. The conditional holonomies are independent. Escape.md bounds each conditional density deviation from Haar by

    ∑_{d≥2} d² (32k)^(1−d) ≤ (1/k) ∑_{d≥2} d² 32^(1−d) < 1/(4k).

Sum the differentiated geometric series. The product density is between (1−1/(4k))^k ≥ 3/4 and exp(1/4) < 4/3. Its unconditional density obeys the same bounds. Every conditional law therefore dominates 9/16 of the unconditional law. Minimizing mean square distance to constants yields

    E Var(g | exterior) ≥ (9/16) Var(g)

for every fixed square-integrable function g of the joint holonomies. The same lower bound holds on refreshing the whole color by conditioning less. For one loop the sharper 5/4 upper bound gives 3/5.

Let f be centered of unit norm, g its projection onto these readings, P the exterior conditional expectation and D its one-step physical loss. Then ‖Pg‖² ≤ (7/16)‖g‖². Split ⟨f,g⟩ = ‖g‖² into the P and I−P pairings. Cauchy–Schwarz and §1356 give

    ‖g‖ ≤ √7/4 + ‖(I−P)f‖ ≤ √7/4 + √D.

Thus explained variance has limsup at most 7/16 for slow modes. For standardized persistent indicators the middle error squared equals the private refresh exit probability divided by 1−π(A), also tending to zero. This covers growing families at logarithmic additional private length cost. It leaves adaptive readings, short loops and families without enough private links open.

## Removing the temporal exterior for a single link

Condition on the other spatial links. The remaining quaternion has a mixture of normalized densities proportional to exp(h·u), with h=b+δ. Four spatial staples fix b of norm at most 4β. The two temporal staples give |δ| ≤ 2β. For two such fields h,k there is a unit u with both deficits |h|−h·u and |k|−k·u at most 2β. Indeed for any t in [0,1] the weighted deficit minimized on the unit ball is

    t|h|+(1−t)|k|−|th+(1−t)k| ≤ 2t(1−t)|h−k| ≤ 2β

by the triangle inequality. Bilinear minimax on compact convex sets gives a common point in the ball. Extend to the sphere perpendicular to both fields preserving the dot products. On a cap of radius 1/(1+β) the deficits increase by at most 6. Normalizers are at most the exponential of the field norm. The cap volume thus gives density overlap at least m = c (1+β)^(-3) exp(−2β) with 0 < c ≤ 1. For b nonzero, using b/|b| instead gives deficit at most 2β²/|b| by completing the square. Use the smaller deficit in the exponent.

Integrating the squared difference of two component means against the minimum density bounds m times that difference squared by twice the sum of component variances, by subtracting the same reading inside the integral. Average over two independent mixture indices. For mean component variance v and variance of means w this gives m w ≤ 2v and m(v+w) ≤ 3v. Hence

    E Var(f | other spatial links) ≤ (3/m) H_link(f).

Bridge1368 checks the scalar geometry and final arithmetic. This coupling-dependent cost cannot be iterated freely over growing sets.

## Verification

Replay from the original project with existing dependencies via bash YM1368/Env.sh Audit1368 Bit1368 Bridge1368 Physical1368 Recursive1368 and python3 YM1368/SectorCheck.py. Selected steps are formalized. The historical backfill is incomplete, the upstream rebuild is paused and the mass gap remains open.


# §§1357–58 | Distinguishing spatial redundancy from prediction by the exterior

Use §1356's law, X the current spatial links and Y all exterior variables. Fix a real slice function f of positive variance V. For a nonempty subset C define H as X outside C. Set

- v(C) = E Var(f | H), the uncertainty with only spatial information retained.
- e(C) = E Var(f | H,Y), the actual refresh energy.
- s(C) = Var(E[f | H,Y] − E[f | H])/v(C), set to zero for v(C)=0.

Then e(C) = (1−s(C)) v(C) by nested projection. The ratio s measures how much of the missing spatial residual the exterior predicts. It is the squared correlation of that residual with its exterior-assisted prediction when both are nonzero.

## Every bipartition gives a test

Split the spatial links into disjoint nonempty parts A,B. Write r for the absolute correlation of the centered predictors E[f | X_A], E[f | X_B], with zero convention for vanishing norms. Then

    (1−r) V ≤ v(A)+v(B).
    (1−max(s(A),s(B))) (1−r) V ≤ e(A)+e(B) ≤ 2D.

For the first bound, put x,y equal to the squared norms of these centered predictors. Their sum has inner product x+y with centered f. Cauchy–Schwarz gives (x+y)² ≤ V(1+r)(x+y). Use v(A)=V−y and v(B)=V−x. The second bound follows from the projection identity and §1356. Arbitrary part refreshes may require correlated draws.

A stronger interpretation uses the individual uncertainties. Suppose both e are at most εV with 0 < ε < 1. For every split, either both disjoint spatial parts can individually predict f with mean-square error at most √ε V, or at least one part C has v(C)>√ε V and s(C)>1−√ε. For an event of probability p, thresholding a predictor at 1/2 costs at most twice its conditional variance in expectation. Thus in the first case both disjoint spatial decoders have error at most 2√ε p, even for rare events. In the second case the exterior explains almost all residual uncertainty of a demonstrably deficient spatial decoder. This dichotomy avoids incorrectly attributing exterior information to intrinsic spatial redundancy. For a slow eigenfunction ε=o(a) suffices. For the bottleneck bit take ε=o(√a) since V=p(1−p) ≥ p/2.

## Balanced recursion for the nine independent classes

Use a binary partition tree on colors, splitting as evenly as possible. At each internal node condition on all spatial links outside that node and subtract the conditional mean from f. Apply the same two-projection argument in the global Hilbert space to the residual and the two predictors retaining the outside and one child each. This gives (1−r_node) v(node) ≤ v(left)+v(right). At each leaf use the exact exterior factor 1−s. Multiplying along paths and summing gives

    V min_paths [(1−s_leaf) product_ancestors (1−r_node)] ≤ sum_leaves e(leaf) ≤ 9D.

Indeed each child bound controls its uncertainty times the smaller child coefficient. Multiply the parent inequality by that common coefficient. The deepest path has four splits and one exterior factor. For 9D/V ≤ 1, some factor is at most (9D/V)^(1/5), improving the ninth-root exponent in the earlier sequential test for these different predictors. Every spatial split here is free of temporal data. The missing Wilson input is a lower bound on the path products or control of their exceptional modes. Conditional product structure does not imply that bound.

Bit1368.lean checks the scalar stripping, split, join and dichotomy implications. The probabilistic identifications and tree induction are paper arguments.


# §§1359–60 | Long simple holonomies cannot store the persistent bit

Paper proof in the finite spatial SU(2) setting of Wilson.md, §1356. Use either stationary time or a periodic lattice with the stated period restrictions. Use normalized real trace and β ≥ 0.

## Uniform escape for every test of one long holonomy

Let W be the ordered holonomy of a fixed path in a spatial slice. Fix one of the nine color classes C, and suppose the path traverses m distinct C links, each once, with no other C traversals. Write

$$
m ≥ (1+6β)\log 32.
$$

Given the entire exterior F_C, the law of W has density between 3/4 and 5/4 relative to SU(2) Haar. Consequently every event A = {W ∈ S} of probability p in (0,1/2] has

$$
e_C(A) ≥ 3/10.
$$

Here S is any fixed measurable set. Taking a closed path and conjugation-invariant S gives a gauge-invariant event. In particular every edge-simple closed loop of length at least 9(1+6β) log 32 admits such a color by pigeonhole. This includes long winding loops and arbitrary measurable tests of their trace. The estimate is independent of the remaining lattice volume and of rarity.

## Conditional product calculation

Given F_C the links are independent with densities proportional to exp(h·u) on unit quaternions u, with |h| = κ ≤ 6β. By translating the identity to the direction of h this is a translate of the central probability with density proportional to exp(κ cos θ), where cos θ is the scalar quaternion component. Inversion preserves this description. The path segments between C links are fixed. Thus in each irreducible unitary representation of dimension d the product Fourier matrix is a scalar product of central multipliers times a unitary matrix. Write α_d for a single multiplier. For κ = 0 all nontrivial multipliers vanish.

For κ > 0 the SU(2) character sin(dθ)/sin θ and the class Haar weight proportional to sin² θ give α_d = I_d(κ)/I_1(κ). Indeed integration by parts against the derivative of exp(κ cos θ) cancels the character normalization 1/d, leaving ratios of cosine integrals, where I_j is the jth cosine integral divided by π. For completeness put J_j = ∫₀^π exp(κ cos θ) sin^{2j} θ dθ. The identity I_j = κ^j J_j/[π (2j−1)!!] follows from the cosine recurrence I_{j−1}−I_{j+1} = 2j I_j/κ and the same recurrence for the right side. The former follows by integration by parts, and the latter by integrating derivatives of exp(κ cos θ) sin^{2j+1} θ and exp(κ cos θ) cos θ sin^{2j−1} θ. The initial indices 0 and 1 agree directly.

Under the probability proportional to the J_j integrand let r = E cos θ. Integrating the first derivative above gives

$$
r = I_{j+1}/I_j,\qquad (2j+1)r = κ E\sin² θ ≤ 2κ(1-r).
$$

For j ≥ 1 this bounds the positive ratio by (1+1/κ)⁻¹. Hence the norm of the conditional product Fourier matrix for d ≥ 2 is at most

$$
\exp[-m(d-1)/(1+6β)] ≤ 32^{1-d},
$$

using log(1+1/κ) ≥ 1/(1+κ). By SU(2) Fourier inversion the uniform deviation of the density from one is at most ∑_{d≥2} d² 32^{1−d} < 1/4, using ∑_{d≥1}d²x^{d−1}=(1+x)/(1−x)³. Absolute convergence justifies inversion, or one can identify the series by testing against all matrix coefficients and using their density.

Let q = P(A | F_C). The unconditional complement probability is at most (5/4) Haar(Sᶜ), so Haar(Sᶜ) ≥ 2/5. Thus 1−q ≥ 3/10 pointwise, giving E[q(1−q)]/p ≥ 3/10 as claimed. The conditional argument also applies when the test set depends on F_C but its Haar complement has the same lower bound almost surely.

## What remains after this refinement

For any event B, even one using other information, and fixed long-loop test A above, the one-way crossing probabilities differ by at most P(A Δ B), since by exchangeability the crossing probability is half the disagreement probability of the two copies. Thus if e_C(B) ≤ ε and δ = P(A Δ B), then

$$
δ ≥ ((3/10)-ε) P(B)/(1+3/10).
$$

The same argument works with A of mass above 1/2 if the stated pointwise complement condition holds. A persistent rare bit cannot even be approximated in small relative error by the specified single-loop tests. Products of a fixed number k of such holonomies with disjoint C links have joint conditional bounds (3/4)^k and (5/4)^k and escape at least (3/5)^k/2 for a fixed joint test of mass ≤ 1/2. Growing families, shared traversals, short loops and exterior-dependent choices with shrinking conditional complements remain open. A high refresh escape for these sets alone does not give a gap on arbitrary centered observables.


# §§1361–62 | Repeated refreshes cost only linearly

Use the finite-spatial stationary SU(2) Wilson law of Wilson.md. Let f be a centered slice function, D = ‖f‖² − ‖Tf‖². On the stationary path space use any predetermined sequence of orthogonal conditional expectation projections P_i. Allow two kinds of steps.

* Refresh any subset of spatial links at slice zero retaining the exterior. The conditioning includes X₁ so c_i = ‖(I−P_i)f‖² ≤ D.
* Refresh any surroundings retaining X₀, even the entire exterior jointly. This costs c_i = 0. Such steps can remove stale exterior information. Exact joint refresh may be computationally hard.

State-dependent choices do not automatically preserve these properties. No independence or commutation is needed.

## Linear comparison

Start with g₀ = f, g_{i+1} = P_i g_i. Put e_i = ‖g_i−f‖² and l_i = ‖(I−P_i)(g_i−f)‖². By orthogonality

    e_{i+1} + l_i = e_i + c_i.

This measures the error against the original f throughout. The drop b_i = ‖g_i‖²−‖g_{i+1}‖² = ‖(I−P_i)g_i‖² is at most 2c_i + 2l_i. Consequently

    2e_{i+1} + b_i ≤ 2e_i + 4c_i.

After n charged steps and any finite number of free steps, write Kf for the endpoint, with an optional final projection onto slice functions. Summing yields

    ‖f−Kf‖² ≤ n D,
    ‖f‖²−‖Kf‖² ≤ 4n D,
    ⟨f,(I−K)f⟩ ≤ 2n D.

For the third bound use twice the pairing equal to squared error plus total drop. The estimates persist under mixtures of fixed schedules by convexity, with n the mean count. If f is the centered indicator of a persistent event the pairing is its mass times its exit probability. For events alone the ordinary stationary union bound improves the factor two to one. The stronger point is that a unit slow eigenfunction with D = o(a) survives in squared norm and correlation through O(1/a) charged refreshes, even with arbitrarily many free exterior redraws. This improves the event bound's O(1/√a) time window for the eigenfunction route.

## Coupling target independent of the physical transfer spectrum

Project both ends onto the spatial slice so K is a stationary slice transition. Use gauge-equivariant redraws, passing to the compact orbit space with any compatible bounded metric. A sufficient geometric input is a coupling for each initial orbit pair x,y of the two endpoints after the forward and reverse schedule H = K* K, satisfying

    E distance(X,Y) ≤ q distance(x,y),   0 ≤ q < 1,

with common q and n a ≤ C for K. The metric may depend on the cutoff. This only asks for endpoint couplings, not one-step contraction. Indeed the Lipschitz seminorm of H^j f is at most q^j times that of f. For centered Lipschitz f the resulting uniform bound is diameter times this seminorm. Since H is positive self-adjoint, the moment bound ⟨f,H^j f⟩ ≤ const(f) q^j excludes spectral mass above q. Density of Lipschitz functions gives ‖Kf‖² ≤ q‖f‖² on centered invariant functions. The preceding comparison implies

    D ≥ a (1−q) ‖f‖² / (4C).

Alternatively the endpoint coupling need only hold on pairs of neighboring configurations if the chosen metric is the path metric for those moves, by chaining Wasserstein distances. This geometric inequality is a target, not an established property of Wilson redraws. A schedule refreshing all slice links given a single future slice would simply repackage physical evolution. The proposed schedule uses product color updates and independent redraws of the local surroundings conditional on the slice. Implementing exterior redraws with finite blocks and controlling the resulting coupling remain open.

Recursive1368.lean verifies four scalar steps (one-step error, linear accumulation, combined potential, conversion to rate). The projection identities and coupling argument are paper results.


# §§1363–64 | Center averaging, rare-event transfer and local blindness

Use the spatial SU(2) torus and stationary Wilson transfer of §1356. Let G be the eight spatial seam flips. On a configuration of the entire lattice apply the same flips at every time. Spatial plaquettes have even intersection with each seam, temporal plaquettes meet a flipped spatial edge in pairs, and the measure is invariant. By uniqueness the normalized positive transfer ground state is fixed. Thus G acts unitarily on the slice, commutes with T and all spectral projections, and preserves every fixed subset refresh coupling by conditional equivariance. Below, any of these stationary couplings may be used for the exit estimates, provided the *same* coupling is used on each side of an inequality.

## Projecting the persistent bit

Let p = π(A) in (0,1/2] and s(x) count how many of the eight transforms of x belong to A. The neutral part of the centered indicator is s/8 − p. Its squared norm is at least

$$
\operatorname{Var}(s/8)\ \ge\ \{8p\}(1-\{8p\})/64
$$

by nonnegativity of the product (s−floor(8p))(s−floor(8p)−1). Here braces mean fractional part. For p ≤ 1/16 the lower bound is at least p/16. Thus such rare events cannot hide entirely in charged sectors. For any mass, exact vanishing forces constant orbit count and integer 8p. The other seven orthogonal components are given by the signed character averages.

Here is a direct simultaneous conversion to *neutral events*. The orbit union B of A satisfies p ≤ π(B) ≤ 8p. Its one-way crossing probability is bounded by 8 times that of A by a union bound over the eight transformed crossings. If p ≤ 1/16 then π(B) ≤ 1/2 and e(B) ≤ 8e(A) for every coupling at once. In particular any sequence of rare persistent events from §1356 furnishes a center-neutral sequence at the same asymptotic rate.

More generally choose a threshold j between 1 and 8 maximizing the smaller mass of the two sides of s ≥ j. Let b denote this smaller mass. Taking an independent copy s' gives

$$
64\operatorname{Var}(s/8)=E[(s-s')^2]/2 \le 4 E|s-s'| \le 64 b.
$$

The last step sums the eight threshold disagreement probabilities, each at most 2b. For b positive let B be the smaller side of this split. Whenever s crosses downward through j at least one transformed event exits. The reverse direction has the same probability by stationarity. Thus e(B) ≤ 8p e(A)/b simultaneously. In particular, if Var(s/8) ≥ c p, this costs at most 8/c. No minimum event mass is needed.

Consequently if a persistent sequence has no equally slow neutral-event subsequence (exit o(√a) for the same requested refresh family), it must have Var(s/8)/p → 0. Passing to a subsequence gives p tending to one of 1/8, 2/8, 3/8 or 4/8 and orbit count converging in probability to the corresponding integer. This narrows a possible obstruction. It supplies no rate within the neutral sector.

## Exact physical localization statement

For charge χ with binary coordinates χ_i, let Pχ be its signed group average. If a gauge-invariant observable H depends only on a spatial edge set S omitting one entire parallel seam in direction i, then Pχ H = 0 whenever χ_i = 1. Moving the flipped seam to that missed seam changes the transformation by a vertex gauge consisting of center signs on the slab between them. The latter seam acts trivially on H. In particular nonzero projection requires at least L_i distinct direction-i links for each charged i, where L_i is that period. A more precise test on any S is whether some binary cycle in S has winding vector χ. If none does, χ is outside the image of the cycle space. There exists a combination of seam cochains annihilating all cycles of S and odd against χ. Its restriction to S is a vertex coboundary by spanning-forest integration, so it acts trivially on H modulo gauge. Conversely a cycle with those parities yields a product of closed fundamental traces with that charge and nonzero norm by evaluation near identity.

Let P₀ be the neutral projection. For a normalized charged vector v, every gauge-invariant observable H obeys |⟨v,H⟩| ≤ ‖(I−P₀)H‖ ≤ ‖H−H_loc‖ whenever the approximant H_loc is neutral. For any spectral band J of T, the charged contribution to H's squared spectral weight there is at most ‖H−H_loc‖² by commuting projections. This is exact for strictly local neutral approximants and uniform over the choice of band. A sum of small patches is neutral when each summand misses suitable seams. In particular all fixed contractible word families stay neutral under transfer. This does not show that the full physical observable space is generated by these words. Paired winding traces and extended neutral modes can pass the neutral test. The reduction does not eliminate the need for continuum calibration or a low-energy estimate in the neutral sector.

## Exact controls

SectorCheck.py enumerates all 256 orbit indicators, every ordered pair of them and all 8³ choices of three binary winding generators. It verifies character decomposition, threshold and union crossing bounds, and the linear separation step. The full Wilson and limit arguments are on paper.


# §§1365–1366 | Discarding spectral weight without a cutoff-uniform norm bound

Fix a physical time τ > 0. On each cutoff let u in [0,1] be the block-transfer spectral value and ν the finite measure of one vacuum-subtracted word. Suppose their total masses are bounded by C, and for every fixed integer n the moments ∫uⁿ dν converge to the calibrated continuum moments Mₙ of that word. On the continuum spectral side u = exp(−τE). Pick 0 < q < 1, common across a dense family of words. C can depend on the word.

**Criterion on paper.** The continuum measures are supported in [0,q] in the u coordinate if and only if for each fixed word and every r strictly between q and 1 the cutoff mass of [r,1] tends to zero. This includes any residual zero-energy atom after subtracting the vacuum. The associated energy threshold is −log(q)/τ.

For sufficiency apply discard with s = {u ≥ r} and threshold r. It bounds cutoff moment n by the discarded mass plus C rⁿ. Take the cutoff limit first, then r down to q. Hence Mₙ ≤ C qⁿ. For any r > q up to 1, lowBand on the continuum bounds the mass of [r,1] times rⁿ by Mₙ. Sending n to infinity kills that mass. Countably many such intervals cover (q,1]. Density of words and boundedness of the spectral projection extend its vanishing to the centered Hilbert space.

For necessity Mₙ ≤ C qⁿ is immediate. Nonvanishing cutoff masses for some r give a subsequence bounded below by s > 0. Then lowBand gives a lower moment bound s rⁿ on this subsequence for every n. The theorem suppression forces s = 0.

**Boundary caution.** Cutoff mass in the entire open energy interval (0,m) need not vanish for a gap m. A unit atom at m−1/j converging to m is a counterexample. Test every smaller threshold instead. Conversely, excluding zero from the test could miss an extra zero-energy atom.

All three named inequalities passed Lean with standard axioms. The criterion uses paper applications of these inequalities. Formal Poisson evaluation and identification of the continuum moments remain open. The criterion by itself gives no suppression estimate for Wilson theory. Its value is the precise order of limits, allowing word-dependent cutoff errors and arbitrary convergence speeds at each fixed threshold.


# §§1367–1368 | Conditional replicas and a shared-exterior control

On a coupling of conditional replicas given a record F let g,g' be the two copies of the event indicator, p its conditional mean, and one the constant function. In real L², ⟨g,g'⟩ = E[p²] by conditional independence. The tower rule gives ⟨g,p⟩ = E[p²]. Equal marginals give equal squared norms and g² = g gives ⟨g,one⟩ = ‖g‖². The first two Lean results derive

    E[(g−g')²] = 2 E[(g−p)²],
    P(A) P(g'=0 | g=1) = E[(g−p)²]  when P(A)>0.

The third result splits the residual for a smaller record (conditional mean q) into E[(g−p)²] + E[(p−q)²]. Lean covers Hilbert algebra assuming the indicated moment identities. The construction of regular conditional replicas and verification of these identities for Wilson measures are on paper.

## All apparent redundancy can come from time

Take nine independent fair signs at one time and A the positive product. For the stationary time process evolve the product sign by flipping with probability h in (0,1/2), drawing each new slice uniformly given that product. This is reversible, positive semidefinite and has strictly positive transition probabilities. Every nonempty erasure leaves the product completely unpredictable from the remaining slice signs, giving exit probability 1/2 under the reduced record.

Given the full time exterior the next product already predicts the event with mean-square error h(1−h) using its conditional probability. Erasing any nonempty subset of the current signs leaves expected conditional variance at most h(1−h), hence exit at most 2h(1−h), even for the entire slice. The difference of residuals therefore stays near 1/4 as h decreases. This control has no Wilson plaquette structure. It shows why an argument inferring spatial redundancy from accurate full-record prediction needs independent control of the information provided by the exterior.

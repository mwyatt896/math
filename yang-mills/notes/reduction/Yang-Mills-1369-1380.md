# Yang–Mills 1369–1380 | Overlapping paths and the remaining cycles

The six branch notes follow this synthesis. All Wilson estimates here are paper arguments. For the finite spatial SU(2) law, Refresh.md gives a direct bound for all overlaps when β < 1/9. The following different argument permits arbitrary β but restricts the geometry. Neither supplies continuum uniformity.

## An ordered path estimate with a residual set of readings

Let B be any fixed record measurable outside the links selected for refresh. Let k ≥ 1 ordered paths have disjoint selected batches, with no plaquette meeting two selected links. Each path traverses its own batch once per link and no earlier path uses that batch. Later paths may reuse it freely. Require at least ceil((1+6β) log(32k)) links per batch. Write Y for the exterior and W for the tuple of holonomies.

Conditional on Y and all earlier batches, each next path has density within 1/(7k) of Haar by the Fourier estimate of Tensor.md. Passing to earlier readings by mixing preserves these bounds. Thus relative to product Haar the joint conditional density p has lower bound (1−1/(7k))^k ≥ 6/7. By successive integration of squared conditional densities,

    ∫p² ≤ (1+1/(49k²))^k ≤ 49k/(49k−1).

The first step uses that the deviation of each conditional density integrates to zero. The second follows by induction, bounding the i-th power by 49k²/(49k²−i). Core1380 verifies the induction step.

For any square-integrable g(B,W), subtract its conditional mean given B. Write h for this residual and P for conditioning on Y. Conditional on B, the variance over Y of ∫h p is at most the mean squared difference from ∫h against Haar. Cauchy–Schwarz bounds this by ∫h² against Haar divided by 49k−1. Density domination therefore gives

    ‖P h‖² ≤ γ ‖h‖²,     γ = 7/[6(49k−1)] ≤ 7/(288k).

The same conclusion applies to every fixed measurable transformation of these readings. The transformation may lose information. One need not reconstruct W from the original traces to obtain this upper bound.

For a slice function g of these readings, conditional refresh loss is at most its physical one-step loss D(g), since the exterior includes the next slice. Therefore

    E Var(g | B) ≤ D(g)/(1−γ) ≤ (288/281) D(g).

For a general centered unit signal f let h be its orthogonal projection onto the reading space perpendicular to functions of B. Splitting ⟨f,h⟩ at P gives

    ‖h‖ ≤ √γ + √D(f).

This controls the additional explained variance beyond B, even when f itself is outside the dictionary. For trivial B and growing k with D tending to zero the explained fraction tends to zero. These constants improve some individual branch bounds under the specific batch length used here.

## Applying the estimate to shared paths

Represent a fixed loop family as words in paths between junctions. Put unresolved paths into B and retain the ordered qualifying paths as W. Provided B avoids the selected links, arbitrary repeated word occurrences are allowed. If the unresolved paths are a forest in an embedded graph of internally disjoint segments, one can remove them for gauge-invariant closed word traces. Choose vertex gauges from the forest alone by transporting from one root per component. This sets its holonomies to identity. The remaining path holonomies are multiplied on the left and right by exterior-measurable group elements. Conditional Haar reference and both density bounds are unchanged. Thus for these traces one may use trivial B. If the unresolved subgraph has cycles, gauge-fix a spanning forest and keep its remaining chord holonomies in B. These are coordinates in the chosen gauge, not necessarily separately gauge-invariant measurements. The inequality localizes the unresolved variance to the remaining cycles.

## Finding simultaneous batches without prescribing a common color

Suppose each path offers 96m candidate links used once and absent from earlier paths, with m the required integer batch size. Split each candidate set into m groups of 96. Independently choose one per group. A conflict between candidates in different groups on a common spatial plaquette occurs with probability 1/96² for that pair. Each link has at most twelve conflicts, so each bad event shares a group with at most 2304 other events. The symmetric local lemma applies since e·2305 < 96². For completeness, with x=1/2305 the probability bound is at most x(1−x)^2304. Induct on conditioning set size to bound each bad probability conditioned on avoiding any others by x. Separate its neighbors from the independent nonneighbors and bound the conditional probability of avoiding the neighbors below by (1−x)^2304 via the chain rule. Hence avoiding all conflicts has positive probability. This gives a deterministic selection before observing the field. No optimality of 96 is claimed.

## Verification

17 Lean declarations were checked across five modules. Replay from the original project root with existing imports via bash YM1380/Env.sh Audit1380 Core1380 Physical1380 Recursive1380 Refresh1380 and python3 YM1380/TensorCheck.py. The prior verification bundle is included. Historical backfill remains incomplete. The upstream rebuild remains paused.


# §§1369–70 | Successive fresh links and joint mixing

Paper result for the finite spatial SU(2) Wilson setting of §1368. Use k fixed paths in a common slice, full ordered holonomies W, and β ≥ 0. Any fixed measurable statistic, including traces, inherits the bounds. Pick an ordered list of paths with disjoint batches B_i of links such that

* The union of batches has no two links on a common plaquette. A common refresh color suffices.
* Each B_i link occurs once in path i and never in an earlier path. Later paths may reuse it arbitrarily.
* Each batch has size at least (1+6β) log(64√k).

Let Y be all information except the batch links, and let H(g)=E Var(g | Y). Then for every fixed real square-integrable reading g(W),

$$
H(g) ≥ (1−1/√63) Var(g).
$$

For every reading event of mass in (0,1/2] this implies refresh exit probability at least (1−1/√63)/2. Refreshing a larger set including the batches also works by conditional variance monotonicity. If f is centered, normalized and has one-step physical loss D, its joint reading projection satisfies

$$
‖E[f | W]‖ ≤ 63^{-1/4}+√D.
$$

Hence an asymptotically slow sequence has explained variance at most 1/√63. For standardized persistent events replace D by their refresh exit divided by one minus their original mass. Both results allow growing k. If the minimum batch size divided by (1+6β) exceeds (log k)/2 by a quantity tending to infinity, the explained variance for slow modes tends to zero.

## Proof

Conditional on Y the batch variables are independent. Reveal batches in order. Earlier readings are known before batch i. Conditional on all earlier batches path i is a product of fresh independent links interspersed with fixed factors. The Fourier estimate of Escape.md gives density deviation from Haar at most

$$
δ_i = ∑_{d≥2} d² \exp[-|B_i|(d-1)/(1+6β)] ≤ 1/(8√k),
$$

using ∑ d² 32^{1−d} < 1/4 over d ≥ 2. Averaging over earlier batches given earlier readings preserves the same bound. No independence among the readings is needed.

Write μ_y for the conditional joint law. Factor its density against product Haar into successive conditional densities. Each factor has Haar mean one in its own coordinate and second moment at most 1+δ_i². Integrating the square from the last coordinate back gives

$$
χ²(μ_y\Vert Haar^k) ≤ ∏_i(1+δ_i²)−1 ≤ \exp(1/64)−1 ≤ 1/63.
$$

By Cauchy–Schwarz and triangle inequality the total variation diameter of the conditional laws is at most ρ=1/√63 (TV equals half L¹). This argument works with ρ equal to the square root of the product bound above for uneven batch sizes as well.

For clarity, pass from TV to the L² estimate explicitly. Let U take a reading function to its conditional expectation given Y. The reversible positive kernel K=UU* on exteriors draws W from μ_y then an exterior conditional on W. Its transition TV diameter is at most ρ by data processing. Consequently the essential oscillation of Kⁿh is at most ρⁿ times that of h for bounded h. The conditional laws have densities bounded above and below by positive constants for fixed k, so versions off the support do not matter. For centered bounded h this also bounds the supremum norm. The spectral theorem for the positive contraction K excludes spectral mass above ρ for each such h by taking moments, hence on the full centered space by density. Thus ‖U‖² ≤ ρ on centered functions. This proves the H estimate by orthogonal decomposition. For g=E[f | W], split ⟨f,g⟩=‖g‖² by the projection onto Y and its complement. The bounds ‖Ug‖ ≤ √ρ ‖g‖ and H(f) ≤ D prove the projection estimate. The vanishing variant follows from ∑δ_i² → 0.

## Construction and failure tests

For a fixed color, repeatedly delete any path having enough singly traversed links unused by other currently remaining paths. Store those links as its batch. Reverse the deletion order. This is an exact test for existence of such an ordering for that color. Deleting any eligible path preserves feasibility of the remaining list by restriction. Nested based loops W_i=L₁⋯L_i built from edge-disjoint long petals illustrate the gain. Only the last path needs globally private links. All earlier paths can have none. The proof also permits arbitrary interleaving.

Consider a candidate color-free test requiring at least 13 times the desired integer batch size fresh links per path in some ordering, ignoring plaquette conflicts. This alone does not justify taking one thirteenth independently in each batch because chosen links can conflict across batches. Instead one can test a common color, or use the following safe stronger condition. With target integer m require 13km fresh links per batch. Select m links greedily in each batch, removing each selected link and at most twelve plaquette neighbors from all remaining pools. Fewer than 13km links are removed before the final choice.

A disjoint matching of batches alone fails. Two identical long paths can be assigned disjoint subsets of links yet have identical holonomies, so their joint law is singular relative to product Haar. The ordering condition prevents this. Failure of the test does not establish persistence. The unhandled case is a family retaining too few fresh links in every order after redundant coordinates are eliminated.


# §§1371–72 | Changing loop coordinates and retaining information

## An exact gauge-invariant change of coordinates

Use based SU(2) loops and normalized trace τ, the real part of a unit quaternion. Three measured loops

    X = AB,    Y = ABC,    Z = BC

have no private edge when A, B, C are edge-disjoint based loops. Nevertheless the inverse is

    A = Y Z⁻¹,    B = A⁻¹ X,    C = X⁻¹ Y.

The forward and inverse maps commute with simultaneous conjugation, so they induce mutually inverse changes of gauge orbits. For a triple U,V,W a sufficient signature is the list of normalized traces of U, V, W, UV, UW, VW and UVW. To see this, write the quaternions as scalar-vector pairs (a,u), (b,v), (c,w). Pair traces give the vector Gram entries by τ(UV)=ab−u·v. The last trace equals

    abc − c u·v − a v·w − b u·w − (u×v)·w.

It determines the orientation if the vectors span three dimensions. In smaller rank any orthogonal identification of the two spans extends to an orientation-preserving one, by choosing the action on their orthogonal complements. Rotations are realized by quaternion conjugation. Thus the signature separates all orbits, including singular ones. The induced maps on the compact signature spaces are continuous by compactness and the Hausdorff property. This proves equality of the generated information for the two seven-trace signatures. For k loops the analogous list of singles, distinct pairs and distinct triples works by the same argument. Composite word lengths may grow under repeated changes.

The three individual measured traces alone fail. Measured triples (i,i,1) and (i,j,1) have identical singles, but their inverse B traces are 1 and 0. TensorCheck.py tests all 13,824 triples from a 24-element subgroup, including the seven-trace correspondence in both directions. This finite check illustrates the general orbit argument.

## Common conditional reference law

Here is a stronger paper comparison than §1368. Let F reveal everything except chosen links of one color. Suppose k elementary path blocks each have at least (1+6β) log(32k) private refreshed links traversed once, and only the private links are left unrevealed. Given F the blocks are independent. Let the reading be any measurable function of their holonomies. The function may depend on F provided the pushforward of k-fold product Haar is the same probability ν for every exterior. This last hypothesis is essential. All fixed word maps satisfy it, even when not invertible, as do exterior-dependent compositions of Haar-preserving coordinate changes followed by one fixed measurement. Coordinate inversion, permutation and multiplication of one coordinate by another preserve product Haar, by conditioning. Applying these to exterior-dependent coordinates does not imply that an observer knows the inverse without observing the exterior.

From Escape.md of §1368 the uniform Fourier error per block is bounded by

    Σ_{d≥2} d² (32k)^(1−d) ≤ ((1+1/32)/(1−1/32)³−1)/k
                               = 4001/(29791k) < 1/(7k).

The product density is between 1−1/7 and exp(1/7) ≤ 7/6, hence within ε = 1/6 of one. These bounds pass to the common pushforward and its exterior average. For a centered square-integrable function g of the reading, let g₀ be its mean under ν. By Cauchy–Schwarz applied to the density error,

    Var(E[g|F]) ≤ E |E[g|F]−g₀|² ≤ ε² Var_ν(g) ≤ ε²/(1−ε) ‖g‖² = ‖g‖²/30.

Thus conditional redraw of these links gives exit at least 29/60 for every event of the reading of probability in (0,1/2]. The whole color has at least this much expected conditional variance since it reveals less. For any centered normalized physical f let g denote its orthogonal projection onto the reading. Split ⟨f,g⟩=‖g‖² by the two complementary exterior projections. This gives ‖g‖ ≤ 1/√30 + ‖f−E[f|F]‖. The last term vanishes for the slow modes and standardized persistent indicators of §1356. Their explained variance has limsup at most 1/30. This applies to the overlapping triple above when the three underlying blocks meet the threshold, even for readings of singles only.

In fact the ceiling tends to zero for growing k at this threshold. Under product Haar, each centered block density error has squared norm ≤ 1/(49k²). Independence makes the squared norm of the joint density error at most (1+1/(49k²))^k−1 ≤ 1/(49k−1), by the exponential series. Conditional averaging under a pushforward cannot increase that squared norm. Substitute this bound for ε² in the preceding Cauchy–Schwarz argument and retain the marginal lower bound 5/6. The resulting ceiling before adding the physical error is 6/[5(49k−1)].

The proof covers arbitrary overlap among measured words built from qualifying blocks. It gives no guarantee for general decompositions into short blocks, for exterior-dependent selection changing the reference law, or for unions of differently calibrated dictionaries lacking a common reference. All Wilson comparisons here are on paper.


# §§1373–74 | Recursive removal with a variance budget

Use the finite Wilson setting of §1368 and a centered unit slice function f. Write D for its physical one-step squared norm loss. For every single-color subset of slice links the projection P onto all retained data, including neighboring slices, satisfies ‖(I−P)f‖² ≤ D. No recomputation of D during recursion is needed.

Fix an ordered list of n ≥ 1 holonomy readings and a retained core. At step j require at least

    m ≥ (1+6β) log(32√n)

links of one color traversed once by the current path and invisible to all later readings and the core. A link may have occurred in any number of earlier paths. Colors can vary. Each retained reading must be a fixed measurable function of links outside the refreshed set. We can use full based holonomies or their individual traces. This permits an overlap chain where the first path has a private segment and the next acquires one only after its predecessor is discarded.

Let H_j be the information from the remaining list plus core after j removals. Define g_j = E[f | H_j], e_j = ‖f−g_j‖². At a removal set u = g_j − g_{j+1}, with ‖u‖² = e_{j+1}−e_j. Denote the next retained data by R. Conditional on the full exterior P for this step the current holonomy W has Haar density within ε = 1/(4√n) of one by the Fourier series bound in Escape.md of §1368. Indeed the sum over d ≥ 2 of d²(32√n)^(1−d) is ≤ 1/(4√n).

Write u = h(R,W), and h₀(R) its integral over Haar W. Cauchy–Schwarz gives

    ‖Pu−h₀‖² ≤ ε² E ∫ |h(R,w)|² dw ≤ ε² ‖u‖²/(1−ε).

Since E[Pu | R] = 0, we obtain ‖Pu‖ ≤ ρ ‖u‖ with ρ² = ε²/(1−ε) ≤ 1/(12n). Thus the common exterior need not be independent of R.

Use the projection of the original f at every step. Orthogonality gives

    ‖u‖² = ⟨f−g_{j+1},u⟩
          ≤ (√D + ρ √e_{j+1}) ‖u‖.

Indeed g_{j+1} is exterior measurable, so the part orthogonal to the exterior costs only √D. Squaring and summing yields

    e_n ≤ e_0 + n (2D + 2ρ² e_n),    e_n ≤ 2 e_0 + 4nD.

Recursive1380.lean checks four scalar implications for this looser estimate. More sharply the Euclidean triangle inequality on the vector of step norms gives

    √(e_n−e_0) ≤ √(nD) + √(nρ² e_n).

With empty core and nD tending to zero, the list explains at most 1/12 of the unit variance asymptotically. For n = O(1/a) and D = o(a) this applies directly. With a nonempty core and e_0 tending to zero, the same inequality forces e_n to vanish when nD does. Thus an accurate representation of a slow mode remains accurate after removing all eligible paths. No claim is made for a dictionary with no eligible first path. The rate also requires counting removals, including any additional paths generated by a change of coordinates. The projection and Wilson steps are paper results.


# §§1375–76 | A Wilson refresh estimate at strong coupling

**Paper result.** In finite spatial volume, take the four-dimensional SU(2) Wilson law with normalized real trace, periods at least five in space and at least four in periodic time, or stationary infinite time as in §1356. For 0 ≤ β < 1/9, every square-integrable function f of one spatial slice satisfies

$$
D(f)=E\operatorname{Var}(f\mid X_1)\ \ge\ (1-9β)\operatorname{Var}(f)/9.
$$

There is no restriction on the number, overlap or representation degrees of the loops used to define f. This is a fixed strong-coupling comparison, with no implication for the required weak-coupling sequence. On a periodic circle it gives a two-slice comparison only. In stationary time D equals squared norm loss under the physical one-step transfer.

## Link influence

A link has conditional density proportional to exp(h·u) on the unit quaternion sphere. Changing one neighboring staple changes h by at most 2β. The covariance operator of u is at most I/4 for every h. To see this, let k be the length of h, x the axial coordinate, m its mean and s its second moment. The axial density is proportional to exp(kx)√(1−x²). Integrating the derivative of exp(kx)(1−x²)^(3/2) gives 3m=k(1−s). The law of |x| has tilt cosh(k|x|), so s′ is the covariance of |x|² and |x|tanh(k|x|), nonnegative by monotonicity of both functions. Thus s≥1/4. The axial variance m′=(1−s−ks′)/3 and the transverse variances (1−s)/3 are at most 1/4. Cross terms vanish by axial symmetry.

Along a straight field segment of velocity v the half integral of the absolute derivative of the normalized density is at most |v|/4 by Cauchy–Schwarz. The total variation influence of one staple is therefore at most β/2. There are six staples of three other links each. Count multiplicities if needed.

## Random color contraction

Use twelve spacetime colors, one per direction and transverse color in {0,1,2}. Sum proper three-colorings of the transverse coordinate cycles modulo three, using parity for infinite time. No plaquette contains two links of the same color. Each step redraws one uniformly chosen color from its full conditional product law. For infinite time, independence follows first on each finite subset of one color by the Gibbs specification since the corresponding conditionals depend only on the complement, then on the countable product by cylinder consistency. The kernel K is an average of twelve orthogonal conditional projections, positive and self-adjoint.

Use the same color in two copies and maximal coupling of each changed link separately. If p bounds the mismatch probability at each link before the step, every refreshed link has mismatch probability at most 18(β/2)p by telescoping the other-link changes. Thus the new marginal bound is rp with r=1−(1−9β)/12. Starting from arbitrary configurations gives rⁿ after n steps. For every bounded centered cylinder function g on l links, coupling with a stationary copy gives

    ‖Kⁿg‖∞ ≤ 2l ‖g‖∞ rⁿ.

By the spectral theorem the spectral measure of g has no mass above r. Bounded centered cylinder functions are dense in centered L², giving the same support bound throughout that subspace.

## Return to the physical slice

For slice readings f the three temporal colors cost zero. For each spatial color, the error f minus its conditional projection has squared norm at most D(f). Indeed one may use as a trial predictor the prediction from X₁ after retaining the refreshed links at other times only if those links are available. A full spacetime color also redraws links at time one, so a further argument is necessary. Given the complement, the links of the color at slice zero are independent of all its links at other times. Thus the conditional expectation of f is unchanged if we additionally reveal the links of this color at every other time, including time one. The enlarged record contains X₁, yielding the bound.

Consequently 12⟨f,(I−K)f⟩ ≤ 9D(f), whereas the spectral comparison gives 12⟨f,(I−K)f⟩ ≥ (1−9β) Var(f). In fact the sum of the nine slice color losses is at least (1−9β) Var(f). For an event of probability at most 1/2, some color therefore exits with probability at least (1−9β)/18. The obstruction to extending this route is the total influence bound 9β, which loses contraction for larger β. No claim of priority is made.

Refresh1380.lean verifies the scalar estimates radial, tvBound, influence, update and gap. The Gibbs, covariance, coupling and functional-analytic arguments remain on paper.


# §§1377–78 | A moving pair of correlations

Let M_j(n) be the n-th moment of the positive spectral measure ν_j of a fixed centered word at cutoff j. The variable u = exp(−τE) lies in [0,1], masses are bounded by C and fixed-order moments converge to the calibrated continuum moments. Work at one common threshold q in (0,1).

For any r > q, the following single lag-pair certificate holds at every cutoff, writing n for any nonnegative integer.

    (r−q) rⁿ ν_j([r,1]) ≤ M_j(n+1) − q M_j(n) + C q^(n+1).

Indeed uⁿ(u−q) is bounded below by −q^(n+1) everywhere and by (r−q)rⁿ above r. Physical1380.lean formalizes the pointwise and integrated inequalities with actual mass.

It suffices to select just one n_j → ∞ per cutoff and word with M_j(n_j+1) ≤ q M_j(n_j) + ε_j where ε_j/r^(n_j) → 0 for every r > q. The certificate then proves the threshold suppression of Physical1368.md. No convergence of moments of moving order is needed. For example, a one-sided error O(a^p) permits n_j = floor(c log(1/a)) for c ≤ p/log(1/q) as spacing a → 0. A fixed absolute measurement error does not suffice.

Conversely if the continuum is supported in [0,q], every fixed n has limiting defect ≤ 0. A diagonal choice letting n increase sufficiently slowly gives ε_j ≤ q^(n_j), since for each n the cutoff defect eventually lies below q^n. Thus a bare existential moving pair is equivalent under the calibration hypotheses. Its practical use requires an independently bounded defect and a chosen lag schedule.

For n = 2k the defect is the quadratic form of T−qI on the propagated word T^k f for the positive block transfer T. A uniform inequality on the entire cutoff space is unnecessary. If T^k f = h + e with ‖e‖ ≤ δ, then the quadratic form differs from that on h by at most 2δ‖h‖+δ² by the contraction bound on T−qI. Thus overlap decompositions that approximate this propagated vector must budget their errors against r^(2k), or control the form directly. No Wilson bound of this strength or continuum calibration is asserted.


# §§1379–80 | A stronger variance ceiling

Use the growing-family hypotheses of §1368. Write μ for product Haar probability on the joint holonomy space, Y for the exterior, and qᵧ for the conditional density of the readings. Set s = E qᵧ pointwise, the unconditional density. The preceding paper calculation gives 3/4 ≤ qᵧ ≤ 4/3. For completeness the numerical Fourier majorant follows even without summing the differentiated series. The first term at d=2 is 1/(8k), and successive terms have ratio at most 9/(128k) ≤ 9/128, so the sum is at most 16/(119k) < 1/(4k).

For each Haar point the density bounds imply
$$
q_Y^2 ≤ (25/12)q_Y-1,\qquad
E(q_Y-s)^2 ≤ (25/12)s-1-s^2 = s/12-(s-1)^2 ≤ s/12.
$$
For centered g of the readings, set P to conditional expectation on Y. Cauchy–Schwarz under Haar probability and Tonelli yield
$$
\|Pg\|^2 = E\left(\int g(q_Y-s)\,dμ\right)^2
≤ \int g^2 E(q_Y-s)^2\,dμ ≤ \|g\|^2/12.
$$
Thus the expected conditional variance captures at least 11/12 of the original variance. For a centered unit signal f, let g project f onto the readings. Splitting the pairing as ⟨f,Pg⟩ + ⟨f−Pf,g⟩ gives
$$
\|g\| ≤ 1/\sqrt{12} + \|f-Pf\|.
$$
In particular the limsup of the explained variance for slow modes is at most **1/12**, improving 7/16 under the same assumptions. The same result holds under any conditional density bound [3/4,4/3] relative to a single common probability. More generally [a,b] with a positive yields the coefficient (√b−√a)² by subtracting (s−√(ab))².

## Audit limits

The calculation requires a single reference probability independent of Y. If W is Haar and independent of a fair exterior bit B, both conditional densities equal 1. A rule that reports W only when B=1 and a fixed group identity otherwise recovers B almost surely. So an exterior-dependent choice cannot automatically inherit the ceiling. A fixed measurable function of all the controlled readings does inherit it. Likewise adjoining extra readings can introduce uncontrolled directions even if each individual one is Haar. For W Haar and W′=(−1)^B W, both conditional marginals are Haar while W′W⁻¹ reveals B exactly.

Audit1380.lean checks the two scalar density inequalities, the prior scalar budget and the general Hilbert projection inequality. Integration, conditional distribution and Wilson inputs remain on paper.

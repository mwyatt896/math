# Yang–Mills 1381–1392 | Repeated cycle removal and its obstruction

The six branch notes follow. These synthesis results are on paper under the finite spatial SU(2) Wilson assumptions of §1356.

## A direct estimate for any number of removals

Use the nested records, projections and errors of Recur.md. Put R² = ∑ρ_i². Within a color the witnesses (I−P_i)u_i are orthogonal because of conditional product integration and nesting. They are all orthogonal to functions of the next slice. Thus the sum of their pairings with f is bounded by 3√D(f) times the square root of ∑‖u_i‖² by Cauchy–Schwarz across nine colors. Also P_i u_i is orthogonal to the final projection g_n since P_i fixes g_n. Its pairing with f is bounded by √e_n ρ_i ‖u_i‖.

Sum ⟨f,u_i⟩ = ‖u_i‖² and divide by the square root of the sum when positive. This gives

    √(e_n−e_0) ≤ 3√D(f) + R√e_n.

For e_0 = 0 and R < 1 this yields D(f) ≥ (1−R)² e_n / 9. If the core is trivial then e_n = Var(f). In particular R² ≤ 1/12 gives a coefficient above 0.056. The number of removals drops out only when total squared correlations stay controlled. General existence of such records remains open.

## A separate test for dense overlap via signs

Let f = ∑ f_i with k real square-integrable components transforming under independent link sign flips by distinct parity characters. A product of fundamental traces has edge multiplicities modulo two as its character. Suppose each character and each pairwise difference has weight at least m > 0.

Put t = tanh(6β)^ceil(m/9). For each character take a single color containing at least ceil(m/9) of its odd links. Condition on all links outside that batch and on the unoriented quaternion pairs {u,−u} inside. Remaining signs are independent with means of modulus at most tanh(6β) by the six-staple density. This projection P retains the next slice. Hence ‖P f_i‖ ≤ t ‖f_i‖ for its chosen batch. Applying the argument to the difference character gives |⟨f_i,f_j⟩| ≤ t ‖f_i‖ ‖f_j‖ since the modulus of the product is retained.

Write A = ∑ ‖f_i‖² and F = Var(f). Off-diagonal bounds and |E f_i| ≤ t ‖f_i‖ imply F ≥ (1−(k−1)t−kt²)A. Pair f−E f with each f_i using its own projection. Then F ≤ √(kA) (√D(f) + t√F). For F and Gram coefficient positive,

    D(f)/F ≥ [√((1−(k−1)t−kt²)/k) − t]₊².

Parity1392 checks a scalar Gram implication. This estimate requires no private paths but can be weak at large β and excludes the zero character.

## Scope and replay

Class.md obstructs lossless compression of the full plaquette record. Spectral.md motivates preserving the part needed at bounded physical energies while allowing errors elsewhere. Couple.md enlarges the strong-coupling interval. Weak coupling and the continuum gap remain open.

17 Lean declarations cover selected steps. From the original project with compiled imports run bash YM1392/Env.sh Audit1392 Basis1392 Parity1392 Recur1392 Spectral1392 and python3 YM1392/ClassCheck.py. Historical backfill remains incomplete. The upstream rebuild is paused.


# §§1381–1382 | A binary obstruction to lossless path extraction

Paper result for the Wilson SU(2) setting of §1380. Fix s selected spatial links S. Allow any metadata invariant under sign flips on S, including all links outside S. Give the observer k full, fixed path holonomies, with repeated links and arbitrary word postprocessing allowed. For each path form a binary row counting each selected link modulo two, ignoring orientation. Let M be this matrix and R the corresponding matrix for a target list of closed loops.

## Rank test

The number of independent target trace-sign changes possible with the given data fixed is exactly

    rank([M; R]) − rank(M) ≥ rank(R) − k

within the group of selected central flips that preserve each input holonomy. Indeed the flip z multiplies the i-th input by the scalar sign with exponent (Mz)_i. The image of ker M under R has the displayed dimension by rank-nullity. For simple target loops zero traces are null events by Haar absolute continuity. Every flip preserves the measure class at finite coupling, so a nonzero defect precludes almost-sure exact recovery. An adaptive collection is not covered. This test gives a necessary condition only. The dimensions count algebraic alternatives, not equiprobable information bits.

If no two selected links meet a common plaquette and every selected link belongs to a target plaquette, then R contains an identity minor and the deficit is at least s−k. For the fresh-path setup with k disjoint nonempty ordered batches, M has rank k by triangularity. The exact defect is s−k. Thus even arbitrary postprocessing cannot re-express the full spatial plaquette record using the §1380 suppression theorem with multiple selected links per path and only exterior metadata.

## A quantitative witness

For two distinct links of the last batch, flip both signs. This leaves earlier path readings unchanged and negates two factors of the last path. A spatial plaquette through the first link reverses trace sign. Each changed link meets six spacetime plaquettes, each changing log density by at most 2β for normalized real trace, so the density ratio is at most exp(24β). The same argument applies to stationary time by conditioning on the exterior. For every binary predictor of that target sign from the observed data, the involution interchanges errors and successes almost surely. Hence

    error probability ≥ 1/(1+exp(24β)).

This lower bound deteriorates at weak coupling. It obstructs a universal lossless parametrization, without producing any slow physical observable.

## Sparse versus dense cycle geometry

For connected support graph G and a target list spanning its binary cycle space, the restricted rank is s+1−c, where c counts components after deleting S including isolated vertices. Subtract the cycle dimension of G minus S from that of G to see this. A bridge contributes no cycle direction. A subdivided corridor can contribute one direction for many selected links. In contrast if edge connectivity is λ and c ≥ 2, each component boundary has size at least λ, so λc ≤ 2s. Thus the restricted rank is at least 1+(1−2/λ)s. When c=1 it is s. In particular for λ≥3 and s≥3k, k≥1, exact recovery fails even without the common-color restriction. For disconnected supports apply the rank formula componentwise.

ClassCheck.py checks all 64 and 4096 edge deletions of K4 and the cube, respectively. It checks nine independent color restrictions on spatial tori of sides 5–8, and verifies that adjoining three windings increases full plaquette rank by three on these examples. The result suggests testing the parity rank of the actual physical word family before seeking a coordinate change. The rank obstruction does not apply automatically to a single function of the entire dictionary.


# §§1383–84 | Optimal tree coordinates at all segment thresholds

**Paper result.** Compress a connected spatial graph into edge-disjoint oriented path segments between junctions, retaining one marked vertex on each isolated cycle. Apply the construction separately on each component. Reversal takes the inverse holonomy. Give each segment a score, for instance the count of links in a single predetermined refresh color occurring once in that segment. Use a minimum spanning tree T by ascending score, breaking ties deterministically. This one choice minimizes the number of uncovered chord coordinates simultaneously at every score threshold, even with parallel edges and self-loops.

Indeed, let S contain the segments with score below a given threshold and all vertices. The greedy tree has already selected a maximal forest in S when the threshold is reached. For n vertices and c(S) components, exactly n−c(S) edges of S are selected, the maximum possible for any tree. The minimum number of below-threshold chords is therefore

    b(S) = |S| − n + c(S).

In particular every non-tree coordinate can pass the score test exactly when S is a forest. There is no assertion here that other kinds of transformations must also leave b(S) coordinates.

## Gauge fixing and elementary tree exchange

Let p_v be the product of edge labels along the tree from the root to v. Replace the label u of an edge a→b by p_a u p_b⁻¹. Tree labels become identity. Under vertex gauge h the transports become h_root p_v h_v⁻¹, so every new label transforms by the same root conjugation. The link configuration modulo gauge is exactly the chord tuple modulo this conjugation. For SU(2) the singles, distinct pairs and distinct triples of normalized traces suffice by the quaternion Gram and orientation argument of §1380, including degenerate rank. This statement concerns enriched trace data. An arbitrary original list of trace readings can be evaluated from these coordinates but need not recover them.

To pivot, remove one tree edge and orient both it and a replacement chord from the root component to the cut-off component. Write x for the chord holonomy in old tree gauge. Gauge the cut-off component by x. The replacement becomes identity, the removed edge acquires x⁻¹, and each other chord z becomes

    side(x,source) z side(x,target)⁻¹

where side is x inside the cut-off component and identity outside. Applying the same operation with pivot x⁻¹ undoes every change. This map preserves product Haar by conditioning on x and using left and right invariance, then inversion. The Wilson density still transforms with the coordinates. It does not become product Haar.

Any two trees connect by these moves. Add a desired missing edge and remove an edge outside the desired tree on the resulting cycle. Rather than recursively substituting words, compute each target coordinate directly in the original tree gauge by its two root paths and its own edge. Raw word length is at most 2n−1 original chord letters, independent of the pivot count. Each letter appears at most twice, since both root paths are simple and the target chord is outside the target tree. For a distinct triple trace the total length is at most 6n−3 and each original letter occurs at most six times. In unit quaternion entries the same occurrence counts bound polynomial degree per original letter. These counts apply to the enriched generators, not arbitrary nonlinear functions of them.

## Wilson comparison

For k positive above-threshold chords take the threshold at least (1+6β) log(32k) using a common color score. One can conservatively use the total graph cycle rank in place of k to set the threshold first. Condition on all links except the selected color links in those chords. Tree transports are then fixed and the refreshed chord variables obey the §1380 conditional product bound. All unresolved chords B belong to the exterior. Consequently for any square-integrable gauge-invariant function g on this graph,

    E Var(g | B) ≤ (288/281) D(g).

When b(S)=0 the whole centered variance is controlled. Otherwise near-invariance forces approximation by a function of b(S) chord coordinates. The latter may include long tree transports to compare holonomies between distinct short components. Treating each short component modulo its own independent conjugation could erase relative orientation information. Also a physically short cycle does not become independently refreshed merely by changing its tree basis.

**Lean scope.** Basis1392.lean verifies tree-edge cancellation, root conjugation, reconstruction, pivot, undo and equivariance for arbitrary groups. The graph argument, probability comparison, trace geometry and degree counts are on paper. All six declarations compiled with only propext reported.


# §§1385–86 | A color budget for any number of cycle eliminations

**Paper result.** Use the SU(2) Wilson setting and physical one-step loss D of §1380. The earlier single-path argument paid nD for n removals. The direct cost can instead be charged once per spatial color, even if the colors alternate arbitrarily and the readings are transformed between steps.

## Hypotheses

Fix a centered real slice function f. At step i let H_i denote its current dictionary's sigma algebra with H_{i+1} contained in H_i. Put g_i = E[f | H_i], e_i = ‖f−g_i‖², and u_i = g_i−g_{i+1}. A coordinate change may preserve H_i. A genuine reduction must obey nesting. Let P_i condition on the exterior of a fixed subset of spatial links of a single color c(i) in the nine-color scheme of §1356. Require H_{i+1} to be exterior measurable and

    ‖P_i u_i‖ ≤ ρ_i ‖u_i‖,    ρ_i ≥ 0.

For example take a path plus retained readings at each step as in Recursive.md of §1380. If the path traverses at least (1+6β) log(32√n) links of one color once each and those links occur in no retained readings, the density argument there gives ρ_i² ≤ 1/(12n). It applies to an increment measurable from the retained data and path with conditional mean zero given the retained data. A batch from the ordered-path argument also works if all its refreshed links are of a single color and the corresponding conditional density estimate holds. More generally one may budget different ρ_i by scale. These hypotheses do not cover arbitrary short-cycle families.

## Direct costs are orthogonal within colors

Write w_i = (I−P_i)u_i. For i < j, P_i u_j = u_j by nesting. If c(i) = c(j), then P_i and P_j commute. Conditional on the exterior of that entire color, the links have product law. The two conditional redraws integrate subsets of this product and composition integrates their union by Fubini, including when the subsets overlap. Thus P_i w_j = w_j and ⟨w_i,w_j⟩ = 0.

Let P_c condition on the exterior of a whole color. Then P_c w_i = 0 for c(i)=c by the tower property. Set b_i = |⟨f,w_i⟩|/‖u_i‖, with zero assigned for a vanishing denominator. Since ‖w_i‖ ≤ ‖u_i‖, Bessel on the nonzero normalized w_i gives

    ∑_{i: c(i)=c} b_i² ≤ ‖(I−P_c)f‖² ≤ D.

The last inequality uses the next slice's inclusion in that exterior. Thus ∑ b_i² ≤ 9D, independently of the number of stages. This argument allows fixed schedules. A configuration-dependent selection of links needs a separate commutation proof.

## Cost of residual information

Orthogonality gives ‖u_i‖² = e_{i+1}−e_i = ⟨f−g_{i+1},u_i⟩. Since g_{i+1} is exterior measurable, splitting u_i into w_i and P_i u_i yields

    ‖u_i‖ ≤ b_i + ρ_i √e_{i+1}.

Consequently, with Γ = ∑ρ_i²,

    √(e_n−e_0) ≤ 3√D + √(Γ e_n).

In particular, Γ ≤ 1/12 implies 5 e_n ≤ 6 e_0 + 108D by squaring termwise with factor two. If H_0 contains f and the final core is trivial, then D ≥ (1−√Γ)² Var(f)/9 for Γ < 1. If f is merely approximated by H_0 and the core is trivial, then as D → 0 for unit f, the dictionary explains at most Γ + o(1) of its variance, for bounded Γ. Neither deduction requires nD → 0.

For larger cumulative budgets with every ρ_i² ≤ 1/4 let p_0 = 1 and p_{i+1} = p_i(1−2ρ_i²). Multiplying the squared step inequality by p_i and summing gives

    exp(−4Γ) e_n ≤ p_n e_n ≤ e_0 + 18D.

Here log(1−2x) ≥ −4x on [0,1/4] by differentiation. For exact initial capture and trivial final core this even permits Γ ≤ log(1/a)/4 + O(1) to obtain D ≥ c a Var(f) at spacing a. A cutoff-uniform extraction satisfying these conditions for a physically sufficient family is unproved. A nonempty residual core can still carry essentially all the variance.

Recur1392.lean checks the scalar drop, weighted telescoping, absorption, preservation and abstract orthogonality identities. The Wilson product commutation, density hypotheses, Bessel and spectral applications are on paper.


# §§1387–88 | Enlarging the strong-coupling interval

Paper calculation for the SU(2) Wilson law of §1380 with normalized real trace, spatial periods at least five and periodic time length at least four, then stationary infinite time at fixed spatial volume. For any real square-integrable function f of a spatial slice, write D = E Var(f | next slice). Put δ = 1−3√3 β. For 0 ≤ β < 1/(3√3),
    
    D ≥ δ Var(f) / [36 (324 + δ)].

The same bound holds for the maximum of the nine expected single-color conditional variances. This extends the interval beyond 1/9, at the price of a smaller constant. Use the stronger of the two bounds where both apply. No weak-coupling conclusion or claim of priority is intended.

## Conditional sphere geometry

On unit quaternions with density proportional to exp(κ cos θ), the covariance matrix of the four coordinates is bounded by I/4. Indeed set x = cos θ, m = E x, s = E x². Differentiation gives m′ = Var(x). Integration by parts gives 3m = κ(1−s). The absolute coordinate has tilt cosh(κ|x|), so s′ ≥ 0 by covariance of increasing functions of |x| for κ ≥ 0. Hence s ≥ 1/4 and both m′ and the transverse variances (1−s)/3 are at most 1/4.

For the same conditional law the spherical Poincaré constant is at most 1/3, uniformly in κ. Here are details. The polar weight is w = sin²θ exp(κ cos θ). Resolve angular dependence on the unit two-sphere. Every nonconstant angular harmonic has eigenvalue at least 2. Its radial amplitude g has energy at least the integral against w of

    g′² + 2 csc²θ g².

The purely radial sector has the same lower bound problem with an additional κ cos θ g² term, applied to the derivative g of a radial first nonconstant eigenfunction. Indeed differentiate the radial equation −u″−(2 cot θ−κ sin θ)u′ = λu, multiply by g w and integrate. Existence and smoothness follow from compact elliptic spectral theory on the sphere restricted to the rotation-invariant subspace. In both cases g vanishes at the endpoints and h = g/sin θ is bounded with bounded derivative by regularity.

Substituting g = sin θ h and integrating the cross term by parts gives the integral of

    h′² + (3 + c κ cos θ) h²

against W = sin⁴θ exp(κ cos θ), where c = 1 for the angular estimate and c = 2 for the derivative equation. The squared norm is the integral of h² against W. Integrating the derivative of sin θ W h² shows that the energy in excess of three times the norm squared equals the integral against W of

    (h′ − cκ sin θ h / 5)² + c(5−c)κ² sin²θ h² /25.

This proves the claim by smooth approximation.

## Two-link angle

Condition on everything except two links x,y sharing a plaquette. Their joint density is proportional to exp(b·x + d·y + β x·R y) with R orthogonal, since each frozen multiplication and quaternion inversion is orthogonal. Two distinct links share at most one plaquette for these periods. Let F(x) = E[g(y)|x] for centered g. Differentiation along any unit tangent and the covariance bound give

    |∇F(x)|² ≤ β² Var(g(y)|x)/4.

The bound uses the supremum over unit directions. Applying the tilted Poincaré inequality to F conditional on y gives

    E Var(F|y) ≤ (β²/12) E Var(g|x).

The conditional expectation operator from y to x is compact by its smooth kernel at fixed exterior. For a centered unit right singular vector g of singular value ρ, the two variances are ρ²(1−ρ²) and 1−ρ² respectively. Strict positivity excludes ρ = 1. Thus every centered singular value is at most β/√12.

## Gap for single-link redraws

Let P_i condition on all links except i, Q_i = I−P_i, L = ∑ Q_i in finite spacetime volume. For neighboring i,j the preceding angle implies

    2⟨Q_i f,Q_j f⟩ ≥ −(β/√12)(‖Q_i f‖² + ‖Q_j f‖²).

Indeed in each conditional two-link space split off constants and use paired singular vectors of the x-only and y-only subspaces. Each singular pair spans a plane with two unit lines of inner product ρ. Their perpendicular lines have absolute inner product ρ as well. Zero singular directions are orthogonal, and on the common orthogonal complement both Q act as identity. Integrate over the exterior. Nonneighbors give nonnegative terms by commutation. At most 18 links neighbor each link, so ‖Lf‖² ≥ δ⟨f,Lf⟩. The kernel consists of constants by equivalence to product Haar in finite volume. Spectral calculus yields L ≥ δ on centered functions.

## From single links to whole colors

Sweep once through all links, grouped in the twelve spacetime colors of §1380. Each step applies P_i. Write z for the final state from centered f, and Δ = ‖f‖²−‖z‖², the sum of squared step changes. Just after step i the Q_i residual vanishes. At subsequent nonneighbor steps its norm cannot grow since the projections commute. A neighbor step increases it by at most that step's change in norm of the vector difference, i.e. ‖new−old‖. Summing and applying Cauchy twice by the degree count gives

    δ ‖z‖² ≤ ∑ ‖Q_i z‖² ≤ 18² Δ.

Within a color the product is the full conditional projection P_C. For current sweep state v, the triangle inequality squared yields

    ‖(I−P_C)v‖² ≤ 2‖(I−P_C)f‖² + 2‖(I−P_C)(v−f)‖².

The second squared term summed over colors is at most the sum of the first squared terms without factors 2, by telescoping ‖P_C v−f‖² = ‖v−f‖²−‖(I−P_C)(v−f)‖²+‖(I−P_C)f‖². Therefore Δ ≤ 4∑ ‖(I−P_C)f‖². Temporal colors cost zero for slice f. For each spatial color its conditional variance equals the slice-only color cost because all links within the color are independent given the complement. Revealing the color at other times leaves this prediction unchanged and includes the next slice. Each cost is thus at most D. Combining proves the estimate.

Finally take periodic time length to infinity. Each slice-color cost for bounded continuous f is the expectation of a bounded continuous local function of the three adjacent slices and their temporal connectors. These finite-window laws converge to the stationary ones by the strictly positive compact Wilson transfer kernel at fixed spatial volume. In trace expressions the normalized long kernel power converges in trace norm to the leading eigenprojection by simplicity and summability of squared eigenvalues. Thus the maximum-color inequality passes to the limit, and D dominates that maximum there too. Continuous approximation in the stationary slice L² finishes the extension. The proof concerns fixed β in the stated interval. The next bottleneck is replacing the worst-case sum of 18 pairwise angles with a cancellation or block estimate.


# §§1389–1390 | Low energy resides in the residual cycles

**Paper result.** Take the positive self-adjoint stationary one-step Wilson transfer A at finite cutoff, and form T = A^N with N ≥ 1 steps representing a fixed physical time. For 0 < r < 1 let Q be the spectral projection of T on [r,1]. Work in the centered space. On this band the one-step squared norm loss D(v) = ‖v‖² − ‖Av‖² obeys

    D(v) ≤ 2(1−r) ‖v‖²/(Nr).

Indeed for 0 ≤ x ≤ 1 with x^N ≥ r, Nr(1−x²) ≤ 2(1−r) follows by geometric summation. Integrate in the spectral measure of A. This statement does not apply to powers of periodic conditional operators without further identification.

Let P be a conditional exterior projection of §1380, so ‖(I−P)v‖² ≤ D(v) for slice v in the stationary path space. Suppose h is in the space of readings orthogonal to their retained core, with ‖Ph‖² ≤ γ‖h‖². For example the ordered batch assumptions of §1380 give γ = 7/[6(49k−1)]. Splitting ⟨v,h⟩ at P and taking the supremum over unit v in the range of Q yields

    ‖Qh‖ ≤ (√γ + √(2(1−r)/(Nr))) ‖h‖.

Thus a cutoff word f = b + h + e with centered core b, residual h and error e satisfies

    |√ν_f([r,1]) − √ν_b([r,1])| ≤ ‖e‖ + (√γ + √(2(1−r)/(Nr))) ‖h‖.

Here ν is the spectral measure of T. The assertion uses the norm triangle inequality in both directions. It needs no interchange of Q with conditional expectations and no correlations of moving order for h. Multiple residuals with distinct valid projections contribute by summing their individual costs. The estimates survive growing ‖h‖ provided the displayed product tends to zero. For fixed k one can also increase the fresh-link lengths relative to 1+6β so that the conditional density error and hence γ tend to zero, as in Incidence.md.

**Application to the lag pair.** With N tending to infinity, bounded residual norms, γ tending to zero and vanishing approximation error, cutoff low-energy suppression for each r > q is equivalent for f and b, for any common threshold 0 < q < 1. It suffices to apply the moving pair estimate of Physical.md (§1380) to b alone, assuming bounded core masses. Only f needs the calibrated fixed-order limits for the continuum conclusion. Ordinary vanishing norm error now suffices for discarding the residual, without dividing that error by an exponentially small lag factor.

**Nontriviality check.** The comparison holds for every fixed r > 0. If b vanishes, these hypotheses force the spectral mass of f out of every bounded physical energy interval. Hence they cannot describe an entire nonzero calibrated continuum word family with finite-energy spectral weight. The unresolved input is a genuine upper bound on low-energy weight of the remaining cycles below a positive common threshold while retaining nonzero finite-energy signal above it.

Spectral1392.lean verifies the one-step scalar inequality and the scalar final addition bound. The spectral and projection arguments are on paper.


# §§1391–1392 | Returning a spacetime comparison to a single slice

For a centered real slice reading f in the ambient path L² space, let g be its prediction from the next slice. Index the nine spatial spacetime colors by i. Write V_i for readings of the complement of the whole spacetime color. Write W_i for readings of the complement of its links at time zero only.

The distinction is essential. The next slice is available in W_i, hence g belongs to W_i. In general g need not belong to V_i. Conditional on V_i, the color links are independent. A slice reading only uses the color's time-zero links and data in V_i. Its conditional expectation therefore stays fixed when the other times of that color are additionally revealed. This gives equality of the two projections on f alone. For countably many links this follows first for finite cylinder tests by conditional independence, then for the generating sigma field by the monotone class theorem. Approximation in L² by bounded slice readings gives the assertion without boundedness.

Audit1392.lean checks three implications in a real Hilbert space. The trial bound uses orthogonality of the residual to the difference of predictors. The returnSlice bound uses actual submodule projections and the equality on f to compare each full color energy to squared prediction error. The comparison theorem sums the nine bounds starting from a lower quadratic-form estimate for the sum of projection deficits.

The link density, conditional independence, spectral lower estimate, and identification of g as the next-slice predictor remain external inputs. To instantiate comparison with twelve equally likely spacetime colors multiply the random-scan Dirichlet form by twelve and remove the three zero temporal contributions before applying it. Any improved influence estimate enters through its gap coefficient b. The resulting physical inequality costs the factor nine once. The one-step comparison applies also to periodic time, where powers of the one-step predictor need separate justification.

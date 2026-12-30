# Yang–Mills 1393–1404 | Discarding microscopic information at positive time

The following paper proof extends the sign calculation of Sign.md to continuous link values. The six branch notes follow it. Use the finite-spatial stationary SU(2) Wilson setting of §1344 with normalized trace, β ≥ 0. Write A for the one-step ground-state transfer and π for the slice law. Physical propagation uses stationary time, not powers of a periodic two-slice conditional operator.

## Continuous link deletion

Let B be a fixed measurable record with values in a standard Borel space. Assume any two slices in a common fiber can be aligned by a spatial gauge transformation so their sum of Euclidean quaternion distances over spatial links is at most 2d. The parameter d can be real. Let R be the L² prediction from B. For every slice reading f,

    ‖(I−R) f‖² ≤ cosh²(βd) D(f),     D(f)=‖f‖²−‖Af‖².

In particular one may discard any d specified links completely and retain only the gauge orbit on the others. The gauge transformation witnessing equality on the retained subgraph also acts on deleted links, each of diameter two. One can delete d chord holonomies after tree gauge fixing if all the other chord holonomies are retained up to simultaneous conjugation. Individual traces generally do not specify this orbit.

### Proof

Write X,Y for successive slices. Relative to π the transition density p(x,y) is the gauge-averaged temporal kernel times separate strictly positive functions of x and y. In the gauge integral the interaction is β times the sum of quaternion dot products with the transported links of y. Align x and x′ inside their B fiber. Gauge invariance permits this without a choice depending on y. The integrands then differ by factors between exp(−2βd) and exp(2βd). After integration and cancellation of separate factors,

    p(x,y)p(x′,y′) / [p(x′,y)p(x,y′)] ≤ exp(4βd).

Disintegrate π over B. Fix a conditional input law μ. The joint conditional law has density p relative to μ times π. The reverse channel has density p(x,y) divided by its μ integral, relative to μ. Hence the same cross ratio applies in both directions, including for continuous fibers.

Two normalized densities whose likelihood ratio lies in [l,u], with u/l ≤ L, have total variation at most (√L−1)/(√L+1). Indeed convexity bounds the expected positive part of the likelihood ratio minus one by (u−1)(1−l)/(u−l). For fixed u/l this is maximized at lu=1. Constant ratios give distance zero. Thus both channels contract oscillation by at most t = tanh(βd).

The composition from input to output and back is positive self-adjoint on L²(μ), fixes constants and contracts oscillation by t². At each fixed cutoff the continuous positive transition density on the compact product has a finite maximum and strictly positive minimum. Thus the composed kernel is bounded even for singular μ. It is Hilbert–Schmidt and all eigenvectors with nonzero eigenvalue have bounded representatives. Oscillation contraction bounds the spectrum on centered inputs by t², with no finite-fiber assumption. Its quadratic form on the conditionally centered f is the squared norm of the posterior mean. Integrating over B gives

    (1−t²) E Var(f | B) ≤ E Var(f | B,Y) ≤ E Var(f | Y).

This proves the claim. No cutoff-uniform density minimum was used in the constant.

### Physical scale

Apply the inequality to A^N v and take adjoints. Since (1−x²)x^(2N) ≤ 1/(N+1) on [0,1], the spectral theorem gives

    ‖A^N(I−R)‖ ≤ cosh(βd)/√(N+1).

For a projection Q onto energies ≤ E at lattice spacing a, the same proof bounds ‖Q(I−R)‖ by cosh(βd)√(1−exp(−2aE)). This is an operator bound, uniform over unit input signals. With N a fixed physical time in steps, exp(2βd)=o(N) suffices for vanishing propagated error. This condition must be verified for the chosen scaling. For instance βd ≤ (1/2−ε)log N with fixed positive ε suffices. No assertion that the physical scaling allows extensive deletion is made. Successive applications to unrelated records cannot be counted as independent savings.

## Strategic implication

The local compression estimate and the bounded-overlap argument in Recur.md address different costs. One controls the diameter of an entire ambiguity class. The other needs nested measurements with controlled projected correlations. Turning the first into the second for a dense physical word requires a new comparison. Labeling many individual deletions harmless does not prove their combined error vanishes. Audit.md gives a counterexample to summing isolated squared errors.

The two-link sign obstruction of §1392 no longer prevents positive-time approximation when the full exterior is retained and exp(4β)=o(N). The smaller record consisting solely of compressed paths can have much larger fibers. The remaining physical gap and continuum calibration are open.

## Verification

14 Lean declarations were checked in the five modules. Fiber1404 checks scalar variance and smoothing steps and radial arithmetic. The continuous-channel, Gibbs and spectral arguments above remain on paper. From the original project root with compiled dependencies run bash YM1404/Env.sh Audit1404 Fiber1404 Low1404 Physical1404 Recur1404 and python3 YM1404/SignCheck.py. Previous baseline included. Historical backfill remains incomplete and the upstream rebuild is paused.


# §§1393–94 | Positive-time operator compression

**Paper estimate.** Work on centered real slice L² for the positive self-adjoint stationary transfer A of §1392. Let S=A^N, N≥1. Take a fixed nested sequence of slice records with projections R₀ through Rₙ satisfying the nine-color assumptions in Recur.md of §1392. In particular for each increment subspace assume ‖P_i u‖ ≤ ρ_i ‖u‖, with P_i the projection retaining everything outside a batch from one fixed color and with the next record retained. Let Γ=∑ρ_i². Put H=R₀−Rₙ, the orthogonal projection onto all discarded increments. Then

    ‖S H‖ = ‖H S‖ ≤ ε = 3/√(N+1) + √Γ.

This bound controls every linear combination of discarded increments, including coherent errors. Only the projection onto the discarded part of the chosen starting dictionary is covered.

For any h in the range of H, decompose h into the orthogonal u_i=(R_i−R_{i+1})h. In the common stationary path space, the w_i=(I−P_i)u_i within one color are orthogonal by the commutation and nesting argument of §1392. Each is orthogonal to functions of the next slice. For a unit v on the slice take z=S v and D(z)=‖z‖²−‖Az‖². Summing the nine color pairings gives

    |⟨z,h⟩| ≤ 3√D(z) ‖h‖ + ‖z‖∑ρ_i ‖u_i‖
             ≤ (3√D(z)+√Γ) ‖h‖.

The monotone geometric sum yields (N+1)x^(2N)(1−x²) ≤ 1−x^(2N+2) on [0,1]. Spectral integration proves D(z) ≤ 1/(N+1). Duality and self-adjointness finish the proof. For physical energy at most E, the spectral projection Q of S on [exp(−NaE),1] therefore satisfies ‖QH‖ ≤ exp(NaE) ε. This tends to zero for bounded NaE, growing N and vanishing Γ. No energy-dependent choice of the dictionary was made.

**One sufficient geometric input.** With n removals in §1392's path setting, impose the stronger length (1+6β) log(32√(nN)) on each eligible fresh batch. The Fourier and density estimate of §1380 gives ρ_i² ≤ 1/(12nN) by using nN as the error parameter. Hence ε ≤ (3+1/√12)/√N independently of n, provided the prescribed nested batches exist.

**Reduced transfer test.** Set B=Rₙ. If ‖S(I−R₀)‖ ≤ δ, then ‖S(I−B)‖ ≤ δ+ε. Equivalently δ can be bounded by uniformly approximating propagated unit vectors by the starting dictionary. If ‖B S B‖ ≤ q then

    ‖S‖ ≤ q + δ + ε.

Indeed split S as S^(1/2) B S^(1/2) plus S^(1/2)(I−B)S^(1/2). By equality of the norms of U*U and UU*, the summand norms are respectively ‖BSB‖ and ‖(I−B)S(I−B)‖. Thus strict contraction on the core with sufficient margin transfers to the entire centered space. This step needs positivity. Without global dictionary coverage the individual estimate remains valid with δ replaced by the normalized propagated approximation error of the specified word, but that alone cannot imply a full operator bound.

The remaining tasks are to establish the initial dictionary's propagated coverage, construct eligible reductions on dense short cycles, and estimate the compressed transfer on the remaining core independently. The stationary semigroup argument does not identify powers of periodic conditional operators with physical propagation. Low1404.lean checks scalar smoothing and arithmetic estimates only.


# §§1395–96 | A sign erasure estimate from the two-slice channel

Use §1344's stationary finite-spatial-volume SU(2) Wilson law with normalized trace, β ≥ 0. Let X and Y be successive spatial slices, A the positive stationary transfer, and D(f) = E Var(f(X) | Y). Take any deterministic retained slice record B with finite fibers almost surely. Suppose any two alternatives in a fiber differ by central flips of at most d links. Write R for L² prediction from B. Then

    ‖(I−R)f‖² ≤ cosh²(βd) D(f).

The geometry of B and the Wilson law specify R independently of the spectral basis. Computing R may be expensive. The proof is on paper.

## Proof

Fix B, ignoring alternatives of conditional probability zero. The channel from X to Y has density given by §1344's kernel times a function of X and a function of Y. Each changed spatial link changes a normalized temporal plaquette by at most two, uniformly in the temporal gauges being integrated. Consequently the ratio of the two temporal factors at any Y lies in [exp(−2βd), exp(2βd)], also after the gauge integral. The spatial actions and ground state cancel from the cross ratio between any pair of inputs and any pair of outputs. The cross ratio is at most L² with L = exp(2βd). Bayes reversal has the same cross ratios since priors and output normalizers cancel.

Two probability laws with density ratio in [a,b] where b/a ≤ L² have total variation at most (L−1)/(L+1). Indeed the positive part of the ratio minus one is bounded by its chord on [a,b]. Integrating gives (b−1)(1−a)/(b−a), increasing in b at fixed a. Set b=L²a and use L²a+1/a ≥ 2L. Constant ratios are immediate.

Both channels thus contract oscillation (supremum minus infimum) by at most tanh(βd). Their forward-then-reverse composition on the finite fiber is positive, self-adjoint for the conditional law and has every nonconstant eigenvalue at most tanh²(βd) by oscillation of eigenvectors. Its quadratic form is the squared norm of the posterior mean. Apply to f centered within the fiber, integrate over B and use E Var(f | B,Y) ≤ D(f). This proves the claim for all slice f, including arbitrary combinations of parity characters. A singleton fiber contributes zero.

## Low-energy consequence

For Q the spectral projection of A^N onto [r,1], 0 < r < 1, the estimate in §1392 applied to v = Qg and adjoint symmetry imply

    ‖Q(I−R)‖ ≤ cosh(βd) √(2(1−r)/(Nr)).
    ‖A^N(I−R)‖ ≤ cosh(βd)/√(N+1).

For the second inequality use D(A^N g) ≤ ‖g‖²/(N+1) by summing the first N+1 nonincreasing one-step losses. Neither argument assumes that R and A commute.

For a concrete B, keep all unselected links, the selected links modulo their individual signs, and the fixed path holonomies of §1392. Then d is the maximum Hamming weight in the binary path kernel. For one batch of two links with just the product parity known, d = 2. This exact-reconstruction obstruction can therefore be discarded at bounded energy if exp(4β) = o(N). The estimate concerns the increment from additionally learning those signs. It retains the other link data. For physically invariant f, this R preserves invariance because the record's fibers are equivariant under gauge changes and the law is invariant.

More generally the condition exp(2βd) = o(N) suffices, even at fixed positive β for growing d below the logarithmic threshold. At growing β the estimate can be vacuous, especially for dense batches. Neither a specific coupling trajectory nor uniform compression of extensive sign information is established. No mass gap follows. SignCheck.py checks nine sharp binary examples and eighteen weighted parity-conditioned channels exactly with rational arithmetic. These tests verify finite examples of the comparison, not the Wilson hypotheses.


# §§1397–1398 | Controlling coherent errors across many levels

Work at fixed cutoff in the stationary finite-spatial Wilson setting of §1392. Let T be the positive one-step transfer on slice functions, a the time spacing, D(f)=‖f‖²−‖Tf‖². For each discarded level choose a fixed batch of links in one of the nine spatial colors, with P_i the orthogonal projection onto the full exterior of that batch. All P_i preserve the next slice. Within a color these projections commute by conditional product resampling.

## A graph bound independent of the number of levels

Take an orthogonal decomposition of a discarded reading h = ∑ v_i. Require P_i v_j = v_j whenever i < j, as for nested records with the later record exterior measurable. Assume ‖P_i v_i‖ ≤ ρ ‖v_i‖. Within each color join i < j if P_j v_i ≠ v_i. Write d for the maximum degree across the nine graphs. In particular, overlap between batches in different colors is unrestricted. The following bound holds for the spectral projection Q_E onto transfer values at least exp(−aE), E ≥ 0.

    ‖Q_E h‖ ≤ [3√(1−exp(−2aE)) + 3√(d+1)ρ] ‖h‖.

**Proof.** Put w_i = (I−P_i)v_i, z_i = P_i v_i. Within a color w_i and w_j are orthogonal for i < j because P_i w_j = w_j. Moreover outside the conflict graph edges,

    ⟨z_i,z_j⟩ = ⟨v_i,P_i P_j v_j⟩ = ⟨P_j v_i,v_j⟩ = 0.

This second identity is how we handle coherent accumulation. Expand the squared norm of ∑ z_i within each color. Bound each edge's cross term by the sum of the two squared norms. This costs at most d+1 times the sum of squared norms. Summing the nine color contributions by Cauchy gives ‖∑ z_i‖ ≤ 3√(d+1)ρ ‖h‖. One can also use the smaller bound obtained by replacing (d+1)ρ² by the largest over vertices of (1+degree_i)ρ_i² if level-specific bounds are known.

For a unit slice vector f in the spectral band, pair ∑ w_i with f minus its prediction from the next slice. The predictor pairs to zero. Orthogonality within each color gives an absolute bound 3√D(f) ‖h‖. Spectral calculus gives D(f) ≤ 1−exp(−2aE) ≤ 2aE. Taking the supremum proves the estimate. The leakage contribution may always be capped instead by (∑ρ_i²)^(1/2) ‖h‖ by the triangle inequality.

## Operational meaning and limits

For nested dictionary projections R_0 ≥ … ≥ R_n use v_i = (R_i−R_{i+1})f. If the hypotheses hold uniformly for all these increments then the result controls the operator norm of Q_E(R_0−R_n). The compression operators and their schedules must be specified without using Q_E. For a single signal the hypotheses need only hold on its own increments. For R_0 ≠ I, omission of the initial residual costs a further ‖Q_E(I−R_0)f‖.

For example, §1380's conditional density argument yields ρ² ≤ 1/(12M) for a step with at least (1+6β) log(32√M) freshly traversed eligible links while retaining only readings independent of those links in the deterministic sense of not using them. Hence d+1=o(M) and M→∞ suffice at fixed E, even if the number of levels greatly exceeds M. For orthogonal increments supported on mutually disjoint link sets avoiding each other's batches the graph has d=0. Orthogonalization of general local readings can introduce distant dependencies. A sparse graph for the raw paths does not imply sparse conflicts for the projected increments. No uniform control for the dense cycle core, or a mass gap, follows here.

Recur1404.lean verifies within-color orthogonality, the nine-color Bessel bound for normalized witnesses with any common preserved predictor, and leakage orthogonality under the reverse fixing condition. The graph sum, Wilson realization and spectral argument are on paper.


# §§1399–1400 | Recovering a radial loss and improving the color sweep

Paper result for the finite spatial SU(2) Wilson law with normalized real trace and periods as in YM1392/Couple.md. Put ρ = β√2/5, δ = 1−18ρ. For 0 ≤ β < 5/(18√2), the physical one-step squared norm loss satisfies

    D(f) ≥ δ Var(f) / [36 (δ + (18ρ)²)].

The maximum of the nine spatial color costs satisfies the same bound. This extends the prior endpoint from about 0.19245 to 0.19642. The sweep term previously bounded by 324 is now at most one in this interval. Use the strongest available lower bound at each β. This argument does not reach weak coupling.

## The radial part of the score

Use the conditional tilted-sphere covariance bound I/4 and Poincaré constant 1/3 proved on paper in YM1392/Couple.md. For two neighboring links conditional on their exterior rotate coordinates so the interaction is β x·y. Each conditional field has length κ ≤ 6β. For β ≤ 1/5 the second moment matrix of x given y is at least (21/100)I. Indeed the axial second moment s is at least 1/4 and at most 1/4 + κ²/16 by the covariance bound and integration of the mean derivative from zero. Each transverse second moment (1−s)/3 is thus at least 0.22.

For a scalar g of y write F(x)=E[g|x], μ(x)=E[y|x] and m(x)=Cov(g,y|x). Write U=E Var(g|x). The previous gradient estimate ignored the radial component in

    |∇F|² = β² (|m|² − |x·m|²).

We now show that E|∇F|² ≤ (6/25) β² U. When U=0 this is immediate, so normalize U=1 by scaling g. Then M=E|m|² ≤ 1/4 by the conditional covariance bound. The ambient derivative of m in the exponential family is

    β E[(g−F)(y−μ)⊗(y−μ) | x].

Cauchy–Schwarz bounds its squared Frobenius norm by β² Var(g|x), since

    E[|y−μ|⁴ | x] = (1−|μ|²)² + 4 Var(μ·y | x) ≤ 1.

Restricting to tangent directions only decreases this bound. Applying conditional Poincaré componentwise to m(x) given y gives V = E|m(x)−E[m(x)|y]|² ≤ β²/3 ≤ 1/75. For b(y)=E[m(x)|y], the lower second moment estimate gives

    ‖x·m(x)‖₂ ≥ ‖x·b(y)‖₂ − √V ≥ √(0.21 (M−V)) − √V.

If M ≤ 0.24 the desired bound already holds. Otherwise the last expression is greater than 0.10 since √(0.21 (0.24−1/75)) > 0.218 and √(1/75) < 0.116. Thus M−E|x·m|² ≤ 0.24 in both cases.

As in the previous round, apply the conditional sphere Poincaré inequality to F given y. For a centered normalized singular function g of the conditional operator from y to x with singular value r < 1 this yields

    r²(1−r²) ≤ (2/25)β²(1−r²).

Consequently r ≤ ρ. The compact two-link singular decomposition and single-link lower bound for L = ∑ Q_i from YM1392 now give L ≥ δ on the centered space.

## Lower sweep cost by conditional angles

For neighboring projections P_i,P_j onto complements of single links, write Q_i=I−P_i. The same two-link decomposition gives

    ‖Q_i P_j v‖ ≤ ‖Q_i v‖ + ρ ‖Q_j v‖.

To see this, restrict fiberwise to the closed sum of the two ranges. On each paired plane the Q_i and Q_j lines have absolute inner product at most ρ. There Q_i P_j v = Q_i v − Q_i Q_j v and the second summand has norm at most ρ ‖Q_j v‖. Zero singular directions obey the same estimate and constants give zero. On the orthogonal complement of the closed sum P_j vanishes, so one can discard that component before applying the triangle inequality. Integrating gives the displayed estimate. Nonneighbors commute, hence incur no increase.

During a single sweep, after update i its residual Q_i is zero. Each subsequent neighboring update adds at most ρ times its own step length. Summing squares by Cauchy and counting at most 18 neighbors in each direction gives for the final z and total squared step cost Δ

    δ ‖z‖² ≤ ∑ ‖Q_i z‖² ≤ (18ρ)² Δ.

The color comparison of YM1392 gives Δ ≤ 36 D(f) and also Δ at most 36 times the largest spatial color cost. Substituting ‖z‖² = Var(f)−Δ for centered input proves the result. First use a finite periodic time circle, then pass the local color costs to stationary time at fixed spatial volume as in YM1392. No spectral identification between a periodic time circle and the stationary semigroup is used.


# §§1401–02 | Positive-time calibration without a uniform equal-time bound

Use the stationary transfer T = A^N of §1392 at physical time τ > 0, with N growing. Write M_g(l) for the l-th moment of the spectral measure of a centered slice vector g in the variable u = exp(−τE). At each cutoff require finite individual norms. These norms can diverge along the sequence.

## Shifted moving pair

For any integers p,n ≥ 0, 0 < q < r ≤ 1, Lean theorem Physical1404.shifted proves, by integrating a pointwise polynomial inequality,

    (r−q) r^(p+n) ν_b([r,1])
       ≤ M_b(p+n+1) − q M_b(p+n) + q^(n+1) M_b(p).

Here b is the retained cycle reading. It suffices to bound a single fixed positive-lag moment M_b(p) independently of the cutoff. If n tends to infinity and the positive part of the successive-pair difference is o(r^n) for each r > q, the displayed bound forces ν_b([r,1]) to vanish. Only upper error matters. For measured moments at the two moving lags with absolute uncertainties η₀ and η₁, add η₁ + qη₀ to the measured difference. This test needs a physically derived difference estimate.

## Passing to the original word, on paper

Let f=b+h+e as in §1392, with ‖e‖ tending to zero and the conditional residual estimate (√γ + √(2(1−r)/(Nr))) ‖h‖ tending to zero for each r > q. Then suppression transfers directly to f by the norm triangle inequality on [r,1]. No norm error divided by r^n enters this transfer.

Assume only fixed positive-lag calibration M_f(p+l) → M_cont(p+l) for l ≥ 0 for the original word, with M_cont(p) finite. The measures u^p ν_f converge weakly on [0,1] by polynomial density and bounded total weighted mass. Their masses on (r,1] vanish for q < r < 1. This set is relatively open, so the continuum weighted measure gives it zero mass. Taking a sequence r decreasing to q and using u^p > 0 there establishes the common threshold E ≥ −log(q)/τ, including exclusion of any residual atom at energy zero. This argument needs calibrated words spanning the required centered space to conclude a physical gap.

A practical way to bound the core moment uses p=2s with fixed s≥1. For every unit v, D(T^s v) ≤ 1/(Ns+1) by summing the geometric series of one-step loss multipliers. The exterior splitting of §1392 gives ‖T^s h‖ ≤ (√γ + 1/√(Ns+1)) ‖h‖ by duality. Thus ‖T^s b‖ ≤ √M_f(2s) + (√γ + 1/√(Ns+1)) ‖h‖ + ‖e‖. Fixed positive-lag calibration supplies the required bound under those hypotheses. Growth of microscopic norms alone does not rule out this route. Existence of the needed approximants, calibrated convergence, and the actual Wilson moving-pair estimate remain open.


# §§1403–04 | Strong-coupling backfill and coherent error

Audit1404.lean checks four implications from Couple.md of §1392. The two-link singular-value inequality yields ρ² ≤ β²/12 when 0 ≤ ρ < 1. Consequently 27β² < 1 ensures 1−18ρ > 0. The signed two-line lower bound follows by completing squares. Finally, for sweep loss Δ, variance V, and physical prediction loss D, the hypotheses δ(V−Δ) ≤ 18² Δ and Δ ≤ 36 D imply D ≥ δV/[36(324+δ)] when δ > 0. The tilted sphere estimate, conditional singular-space decomposition, graph sweep hypotheses and stationary limit remain paper inputs.

## Exact counterexample to componentwise suppression

Take n independent uniform signs X_i. Let P average over permutations of coordinates and J over all sign configurations. These are commuting conditional expectations. Put a = 1/n, N = n and take the one-step reversible Markov operator

    T = (1−a²) P + a² J.

This is positive semidefinite, with strictly positive transition probabilities and a unique stationary law. Its N-step eigenvalues on the centered permutation-invariant subspace tend to one, since (1−1/n²)^n → 1. Other centered modes are killed. For any fixed threshold strictly between zero and one, the corresponding upper spectral projection Q of T^N on centered vectors therefore equals P for large n.

Take f = (Σ X_i)/√n. Delete signs in a fixed order using conditional expectations on the surviving signs. The discarded increments u_i = X_i/√n are mutually orthogonal, exactly as in nested cycle removal. Yet

    Q u_i = f/n,    Σ ‖Q u_i‖² = 1/n,    ‖Q Σ u_i‖² = 1.

Each ratio ‖Q u_i‖/‖u_i‖ even tends to zero. Positive-time smoothing by T^N instead of Q multiplies the projected terms by a common scalar tending to one. The counterexample survives that substitution. This is an abstract Markov test, with no claim of Wilson realization.

A sound sufficient condition is a vanishing largest eigenvalue of the Gram matrix of projected *normalized* increments. For e_i = u_i/‖u_i‖ with zero terms omitted, it suffices that max_i Σ_j |⟨Q e_i,Q e_j⟩| tends to zero. Apply 2|c_i c_j| ≤ c_i²+c_j² in the quadratic expansion and use orthonormality before projection. Here every entry is 1/n, so the row sum stays exactly one. Uniformity over the intended observable family is essential.

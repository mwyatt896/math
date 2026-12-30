# Yang–Mills §§1309–1320 · What the plaquettes miss

20 December 2026 · Six branches and a joint audit

**Decision.** Add rectangular loops to the test family. Test the component lost between consecutive separators directly. The finite plaquette trace record has a local information deficit that increasing polynomial depth cannot fix. This is compatible with the earlier separation of products already inside that record.

The 120 proposed assignments were consolidated into six briefs. The results below identify achieved and outstanding steps, without counting the assignments as independent proofs. The physical weak-coupling contraction, continuum vector identification and four-dimensional mass gap remain open.

## §§1309–1310 · Covariance

Cov.md derives a paper estimate for finite periodic SU(2) Wilson theory with nonnegative translation-invariant orientation couplings. Positivity of the one-strip operator implies that each diagonal plaquette spectrum is nonincreasing as any single folded momentum increases. The zero-distance term is frequency independent. This yields a volume-independent bound on a spatial band where all three folded angles are bounded away from zero. Such a band need not contain the low physical momenta of interest.

A second argument integrates each zero-momentum orientation variance as a derivative of its mean in that orientation's coupling. In the six-dimensional box $[\beta,\beta+\delta]^6$ there is a choice of couplings with full covariance operator norm at most $12/\delta$. For centered plaquette combinations H on pairwise nonadjacent spatial slices and a record D omitting their supporting links this gives

$$\|H-E[H\mid D]\|^2\ge (4\delta r^2/39)\|H\|^2,\qquad r=(6(\beta+\delta)+2)^{-2}.$$

This selection may depend on the volume and may be anisotropic. It does not establish a uniform estimate on a prescribed isotropic trajectory. Cov1320 checks supporting inequalities. The transfer representation and coupling selection remain on paper.

## §§1311–1312 · A local counterexample to approximation

A plaquette is one elementary square. A rectangle here is a contractible loop around two adjacent squares. Knowing all elementary normalized traces P does not determine even this rectangle R in finite periodic four-dimensional SU(2) Wilson theory with periods at least four. The argument concerns all measurable functions of P, including the closure of every finite polynomial degree.

Freeze the exterior of a local patch and vary the links incident to its core vertices. Each active link has three tangent directions. The following Jacobian ranks were reproduced at two rational configurations, with primes 1000003 and 1000033. Modular nonvanishing proves nonvanishing of a real minor. Row counts and infinitesimal gauge rotations supply matching upper bounds.

| Patch | Active links | Plaquette rank | With one rectangle | With selected rectangles |
|---|---:|---:|---:|---:|
| Four-dimensional, 16 core sites | 96 | 216 | 217 | 240 |
| Four-dimensional, 6 core sites | 41 | 104 | 105 | 105 |
| Spatial slice, 8 core sites | 36 | 54 | 55 | 84 |
| Spatial slice, 1 core site | 6 | 12 | 13 | 15 |

The two spatial rows use all spatial plaquette traces on that slice. The four-dimensional rows include every spacetime plaquette affected by the active links. For the smaller four-dimensional patch the core is $\{0,1\}^4$ restricted by $x_3=0$ and $x_1x_2=0$. The first rectangle starts at zero, length two along axis zero and one along axis one. The other plaquettes are fixed by the exterior. The 18 core gauge directions leave at most $123-18=105$ independent coordinates. With the outside fixed the 104 plaquettes and the rectangle form independent local coordinates modulo these directions. This holds in open neighborhoods by the submersion theorem. Positive smooth finite Wilson density then gives strictly positive conditional variance given P and even the frozen exterior. Removing the exterior from the conditioning cannot decrease that mean squared error.

The rank verification is computational. The measure argument is on paper. The two runs use the same derivative implementation. No conclusion on a renormalized continuum rectangle follows solely from a finite-cutoff deficit.

### Joint refinement of the error floor

Approx.md gives a conservative bound for 24 rectangle directions. For the single rectangle one can improve the exponent with the six-site certificate. Here are the details for standard real normalized traces and Wilson weight $\exp S$, with $S=\beta\sum P$.

Choose a fixed nonzero 105-column minor D of the active derivative matrix. Its entries are evaluated on the invariant quaternion tangent fields of SmallCheck.py. The adjugate column defines a smooth field V with $VP=0$, $VR=D$. It kills exterior coordinates. Set $W=DV$. Then $WS=0$, $WR=D^2$ and its Wilson divergence is the product-Haar divergence $L=V D+D\,\mathrm{div} V$. For every square-integrable function g of P and the frozen variables, integration by parts gives
$$E[(R-g)L]=-E[D^2].$$
Approximate g by smooth functions of these records for the extension. All coefficients of V and its divergence are bounded on the fixed compact patch.

Set $r=(1+|\beta|)^{-1/2}$. Vary all links in the fixed patch used by D by independent right stereographic shifts of parameters $rt$ in a product of unit balls. At each configuration U use the half of the parameter domain on which the linear variation of S is nonnegative. The shifted S is at least $S(U)-C$ there by Taylor's formula, since only a fixed number of action terms change and $|\beta|r^2\le1$. For any fixed t the transformation preserves Haar. Integrating over the half-domain, then enlarging to the full domain after replacing the density by at most a constant times the shifted density, shows that the averaged shifted squared determinant is at most $C' E[D^2]$.

For clarity, the polynomial estimate in the reverse direction is pointwise in U. D has total link degree at most $104\cdot4+6=422$. Clear the stereographic denominators using the number of appearances of each link. The numerator in unscaled parameters has degree at most 844. Its coefficient norm is bounded below uniformly in U by compactness, since translated stereographic charts have dense image and D is not identically zero. Scaling by r gives coefficient norm at least a constant times $r^{844}$. The squared integral on any of the half-domains controls the squared coefficient norm uniformly, by finite-dimensional norm equivalence and compactness of the normal directions. Cleared denominators are bounded above by $2^{422}$. This proves $E[D^2]\ge c r^{1688}$.

The same coefficient estimate controls the first derivatives at parameter zero of the scaled numerator. The denominator has zero derivative there. These derivatives are $2r$ times the right-shift derivatives of D, an orthonormal frame up to a fixed convention. Consequently $r^2 E|\nabla D|^2\le C E[D^2]$ and $E[L^2]\le C r^{-2} E[D^2]$. Cauchy gives the paper estimate

$$\inf_g E[(R-g)^2]\ge c r^{1690}=c(1+|\beta|)^{-845}.$$

The constant is positive and independent of volume but unevaluated. This deliberately weak estimate is a finite-cutoff obstruction. The exponent is not claimed optimal. The local geometric and analytic deductions have not been formalized in Lean.

## §§1313–1314 · Continuum calibration

Physical1320 identifies a strictly time-ordered Euclidean reading at each fixed shift with the phase average of the corresponding imaginary-time wave in the cached hierarchy. It also integrates a sufficient phasewise inequality into the two-lag test. Physical.md states the time ordering and label hypotheses. The missing step is to realize the phase wave as the transfer pairing of a fixed physical vector and prove the finite Wilson envelope. A point insertion does not automatically define such a vector. The same normalization and order of limits must work for the required physical family.

## §§1315–1316 · Two refinement rules

For a unit signal and unit approximating direction with line projection error e and residual norm at least c, Refine1320 gives
$$\|RF\|\ge [c\sqrt{1-e^2}-e\sqrt{1-c^2}]_+\ge[c-e]_+.$$
Here R denotes the orthogonal residual, not the rectangle above. The positive threshold is $e<c$. This improves the earlier triangle estimate. The approximation obstruction makes a test based on the entire signal potentially wasteful.

### Direct test of what disappears

Let $P_i$ be conditional projection on the current separator and $g_i=P_iF$. Require $P_{i+1}g_i=g_{i+1}$ from the physical Markov separation. For any current reading $H_i$ put

$$U_i=H_i-P_{i+1}H_i,\qquad B_i=2\langle U_i,F\rangle-\|U_i\|^2.$$

Dual1320 verifies the exact identity
$$\|g_i\|^2-\|g_{i+1}\|^2=B_i+\|U_i-(g_i-g_{i+1})\|^2.$$
Thus a test only pays for error on the disappearing component. Adding a component known at both separators to the test has no effect. Sum the scores on the same original F. Join1320 checks their conversion to the signed three-lag inequality using the existing Gram and far-error hypotheses. More precisely, if the scores sum to at least $(1-a)\|g_0\|^2$, the near squared prediction is at most $a\|g_0\|^2$. The earlier comparison then gives $b-z\le a(y-b)+e$.

The score can be computed from ordinary and conditionally replicated pairings. For instance $\langle P_{i+1}H_i,P_{i+1}F\rangle$ is the expectation of H and F on independent copies given the next record. Lean verifies the projection formula. Constructing the physical replica and controlling its normalization remain separate steps.

DualCheck.py illustrates this with independent fair signs X and Z and a noisy sign Y correlated with X by ρ. Take $F=10Z+X$, current record $(X,Z)$, next record $(Y,Z)$ and test $H=X$. The test captures the entire loss $1-\rho^2$ despite ignoring the dominant persistent component. The fractional loss is only $(1-\rho^2)/101$. This is a control example, not a Wilson contraction.

## §§1317–1318 · A necessary consistency test

If $z_n\ge b z_0>0$, with $z_i=\|g_i\|^2$, the number of steps having fractional loss at least δ in (0,1) cannot exceed
$$-\log b/[-\log(1-\delta)].$$
Thus under the proposed logarithmic coupling and polylogarithmic covariance costs, the earlier strong plaquette approximation test can succeed at most polylogarithmically often for a signal with a fixed positive surviving ratio. A nontrivial continuum theory alone does not supply such a ratio for a particular unnormalized lattice reading. The near and far comparisons must be checked after consistent physical calibration. See Scale.md.

## §§1319–1320 · Audit and decision

Backfill1320 verifies conditional density cancellation, a cost bound and color summation. The paper argument in Backfill.md reduces the count from 76km to 19m by using a single target link to exclude a nonzero test pairing, improving the earlier lower bound by a factor of 4k. This concerns products already inside the plaquette record.

Seven modules produced 22 theorem reports in the joint incremental import. Only standard Lean axioms appeared. The historical ledger advances by addition from 1,753 to 1,775 reported statements. The historical backfill is incomplete. No upstream rebuild ran.

**Next experiment.** Use the same calibrated physical word to compare test scores from plaquettes, then rectangles, then rooted loop traces. Fit each extra residual only after subtracting its projection on the previous tests. Keep the best certified gain and track its fraction of the same initial norm. Determine whether the physical word actually needs the new rectangle directions. The local counterexample establishes the need for an enlarged general-purpose family, without showing which modes survive the continuum limit.


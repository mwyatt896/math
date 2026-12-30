# Yang–Mills §§1297–1308 · Finite loss and physical time comparisons

20 December 2026 · Six research branches and joint verification

**Decision.** The strongest new algebraic result is separation from both direct and exterior rivals at arbitrary finite depth on a lifted lattice. The strongest physical result is an explicit prediction loss on the span of elementary spatial plaquettes at every finite SU(2) coupling. Neither proves a uniform relative loss on the evolving physical word family. The four-dimensional continuum mass gap remains open.

The 108 proposed assignments were grouped into six research briefs. Results below are organized by mathematical obligation. The six teams finished their briefs with open items identified. No claim of 108 independent proof completions or priority in the literature is made.

## §§1297–1298 · Moving the coupling threshold

For normalized SU(2) Wilson plaquettes, Weak.md derives a single-link total variation influence at most $|\beta|/2$ per shared plaquette. The quaternion log partition has Hessian bounded by $I/4$. Each of six incident squares contributes up to three neighbors. At plaquette graph distance d, for a centered reading f of A and a disjoint record D,

$$\|E[f\mid D]\|^2\le(9|\beta|)^{2d}\|f\|^2,\qquad 0<|\beta|<1/9.$$

This replaces the earlier sufficient test $18\tanh|\beta|<1$ for this group. The volume-independent argument uses the earlier coupled sweeps and iterated conditional comparison. At zero coupling disjoint records are independent.

On an open temporal slab the column comparison for gauge-invariant endpoints gives a second regime with $12\tanh|\beta_s|<e^{-2|\beta_t|}$. It permits large temporal coupling at the cost of increasingly small spatial coupling. Periodic holonomy prevents simply deleting the last bond on a circle. Neither estimate reaches isotropic weak coupling. Weak1308 checks scalar inequalities. The conditional kernels and sweep constructions remain on paper.

## §§1299–1300 · Actual probes and a two-lag alternative

Physical1308 constructs localized normalized tests for a reflected and translated pair of copies of one separated Euclidean word. It uses the projected tags and fixed lift of the existing cutoff framework. For any requested point accuracy, the chosen test works eventually in volume index j and then eventually in mesh N at that j. It does not identify an arbitrary reconstructed vector with that Euclidean word.

Let $m_j$ denote the real phase-averaged raw time moment of a word, $a=q^2$, $0<q<1$, and $D_n=m_{2n}-m_{2n+2}$. A common q across the required words is essential. All three routes require moment regularity and identification of the observables.

| Raw lags | Required test at arbitrarily large shifts | Tradeoff |
|---|---|---|
| Two | $D_n\le (C_\epsilon+\epsilon n)a^n$ for every ε positive | Allows a word-dependent prefactor but requires a quantitative envelope |
| Three | $D_{n+1}\le a D_n$ | Requires a sign only and cancels a common offset |
| Five | Compare centered second differences two time units apart | Cancels common affine drift |

**Why two suffice.** Set $g_n=D_n/a^n$. The positive transfer calculation from Three1296 gives $2g_{n+1}\le g_{n+2}+g_n$. A positive first difference at any index forces a positive linear lower slope thereafter. Choose ε half that slope. The cofinal upper envelope is impossible, so g is nonincreasing. This proves the three-lag sign at every shift. Two1308 checks the full implication through conditional spectral exclusion below $-\log q$. The criterion requires an unbounded sequence of comparisons and is not inferred from two data points.

Pair1308 joins the new route to actual localized Wilson readings. At chosen n, a positive calibration c must bound the physical difference from above by the Euclidean difference divided by c. The finite difference must have upper bound $c(C_\epsilon+\epsilon n)a^n$ up to arbitrarily small additive error for the localized tests specified there. Physical1308 gives the alternative three-lag bridge with a shared positive calibration and offset. In both cases a proof of the finite estimate and the physical calibration is outstanding. The mesh limit comes first at fixed j, followed by the volume limit, with n held fixed. The auxiliary comparison iteration is a different limit.

## §§1301–1302 · What persists at arbitrary coupling?

For finite periodic four-dimensional SU(2), periods at least four, choose spatial plaquettes on pairwise nonadjacent time slices. Let H be a centered combination of normalized traces with real coefficients $b_p$ and D a record omitting their support links. With $K=6|\beta|$, $r=(K+2)^{-2}$, Persist.md gives the paper estimate

$$\|H-E[H\mid D]\|^2\ge\frac{4r(r+3/(K+4))}{13}\sum_p b_p^2.$$

The proof uses a lower bound on one-link covariance, a spatial coloring and independent opposite links to handle cancellation. For general time collections the denominator becomes 39. Persist1308 checks the barrier algebra, color summation, susceptibility step and approximation inequality. The distributional and geometry arguments remain on paper.

The coefficient norm is critical. If $\|H\|^2\le\chi\sum b_p^2$, divide the coefficient by χ to obtain a fraction of squared signal lost. The displayed coefficient decays as order $|\beta|^{-3}$. A large susceptibility or departure from this span can erase the useful relative estimate. Reapplying the test requires estimates on the actual propagated prediction at each separator.

## §§1303–1304 · Direct and exterior separation

For lifted elementary square families with k faces, s support links and identical incidence, the projected extreme-frequency Haar Gram now has the paper floor

$$\lambda_{\min}(G)\ge (2^s/4^k)6^{-4k}.$$

The previous floor contained $2^{-16kN}/e$ with N the collision-class size. Gram.md gives new corner weights making every leading monomial in a class have equal weight. Local reconstruction makes them distinct. Their coefficient submatrix is diagonal. No inversion involving N is needed. Exponential depth dependence remains.

For an exterior update at link j, nonnegative edge weights sum to one on each square avoiding j and zero on each square through j. The entire cofacial star of j has weight zero. A target with k faces omitting j scores k. A rival with at most k faces containing j scores at most k−1. Thus some target incidence outside the star must be deficient, where conditioning at j cannot supply the missing dependence. This covers the elementary trace products of the stated filtration. The common lift remains essential for the direct argument. The exterior rule extends separately to the even periodic setting in Gram.md.

Gram1308 verifies the balanced weights, reconstruction step and bounded-degree denominator. Exterior1308 verifies the parity cases, zero-star implication, weighted counting and deficiency inference. Exact code checked 14,406 squares. The passage from actual lattice geometry to these lemmas and the Haar polynomial argument remain paper steps.

## Additional joint result · A finite-depth prediction bound

This application combines the new direct witness with local conditioning. Consider distinct connected k-square products in a finite ordinary lifted SU(2) lattice, k positive, with no more than m target families through any link. Let H contain their linear combination with coefficients $b_S$, plus arbitrary lower-degree elementary trace products. Let D omit the target supports. Write $x=H-E[H\mid D]$ and $z=4^{-k}6^{-4k}$.

For support A of S use the real single-monomial Haar witness $g_S$ of Gram.md. Its signal $z_S$ is at least z. Its Haar squared norm is at most $z_S$ by conditional Jensen and taking the real part of the orthogonal monomial projection. It integrates to zero in every required link. Write $p_A$ for the conditional density of A relative to product Haar given all outside links. At most $6|A|$ plaquettes touch A, so $1/p_A\le \exp(12|\beta||A|)\le B=\exp(48|\beta|k)$. Use the test

$$T_S=(z/z_S)\,g_S/p_A.$$

Conditional integration cancels the density. The direct witness annihilates lower degree and different incidence even with the outside links fixed, since at least one target link is deficient. Equal incidence means the supports coincide. Hence $\langle T_S,x\rangle=z b_S$, and $\|T_S\|^2\le Bz$. Here D is generated by links disjoint from the targets. The subtraction is therefore invisible to each test.

Color two targets differently when their supports overlap or have links on a common square. At most $19(4k)m$ colors suffice by the closed link-star count. Within a color every other test is independent of the target links as a function of coordinates, so conditional zero mean gives orthogonality. Layer1308.color proves the Hilbert-space summation for each color. Adding gives the paper bound

$$\boxed{\|x\|^2\ge \frac{4^{-k}6^{-4k}e^{-48|\beta|k}}{76k m}\sum_S b_S^2.}$$

For distinct connected supports made of k different square faces, $m\le6\cdot20^{2(k-1)}$ by traversing a rooted spanning tree in the face adjacency graph. A face has at most twenty neighbors. This makes the bound spatial-volume independent for fixed k. The cost in β is worse than the special one-face result. No arbitrary-depth uniformity, approximation of continuum words or susceptibility bound is assumed as a conclusion.

## §§1305–1306 · Common scaling and additive errors

For two translated readings with the required support, Scale.md expresses the three raw lags as squared norms y,z and a mixed pairing b. This yields $b^2\le yz$. Lean verifies that $b\le ay+e$ implies $b-z\le a(y-b)+e$ for the stated nonnegative data and $a\le1$. The same additive error survives. Near-block losses must accumulate to η with $e^{-\eta}\le a$. The far contribution $e^{-R}U$ must vanish after calibration. Scale1308 checks the composition under explicit input bounds. No common weak-coupling rate has been supplied.

## §§1307–1308 · Verification and next decision

Check1308 proves that a common exponential rate for dyadic powers on separate generators suffices on the closed span, even with generator-specific finite prefactors. This concerns positive auxiliary operators. It does not allow a divergent cutoff prefactor in a physical time inequality without controlling the order of limits.

Ten modules gave 41 new theorem reports. Four used no axioms. All other reports used only a subset of the standard three. The prior reported 1,712 plus 41 gives 1,753 ledger entries. Only this round was jointly imported and audited. Historical backfill remains incomplete and the upstream rebuild stayed paused.

**Next experiment.** At fixed physical separation, project the propagated Wilson readings onto increasing plaquette-product spaces. Track coefficient norm, susceptibility and the residual outside those spaces together. Compare the cost of a new layer against the additional signal it exposes. The next proof needs a cumulative loss fraction with controlled approximation error and a common calibration of the same continuum observables. Neither is established here.


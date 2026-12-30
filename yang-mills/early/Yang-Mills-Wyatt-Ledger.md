# Yang–Mills Wyatt research ledger

**Checkpoint LXXIX · 17 December 2026 · Open.** This records the research state, not a claim of novelty or resolution. The objective is the full [Jaffe–Witten problem](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf), including the physical spectral gap on $\mathbb R^4$ for each compact simple group. The [November validation](https://github.com/yang-mills-group/YM) is external evidence for existence. It leaves the mass gap unproved. This investigation has not independently verified its formal construction.

## 1. Resume map

- XXII–XXXII. Scalar, matrix and internal holonomy auxiliary models. Their contraction estimates alone do not imply a physical mass gap. No proof below assumes the earlier variational extremizer claims.
- XXXIII–XXXIX. Detailed proofs, references and limits are in the saved file Yang-Mills-XXXIII-XXXIX.md. Verification files are in Yang-Mills-Verification-XXXIII-XXXIX.zip. XXXIII rules out a fixed-damping comparison for nonzero continuum correlators. XXXIV–XXXVII derive an anisotropic finite-box physical transfer estimate, uniform in the spatial box. XXXVIII rules out one worst-exterior criterion at weak coupling. XXXIX converts the desired gap to a three-term inequality including arbitrary forward translates. The algebra checks do not certify the complete analytical proofs.
- XL–XLII below. A separate route through the exact Wilson kernel and positive-time thermal traces. Its input inequalities at weak coupling are open. The companion WilsonBridge.lean checks four scalar steps only.
- XLIII–XLIV. A counterexample to an exchange of limits and a fixed-shift estimate. Preserve the construction’s order of limits.
- XLV–XLIX. Same-circle bound, conditional phase selection, opposite-slice information, a trace bound in the controlled regime and a Gaussian scaling test. 
- L–LV. Single-slab criterion, trace bound, Gaussian tests, a pinned SU(2) obstruction and a free blocked comparison. See WilsonSlab.lean. Do not restart the auxiliary holonomy damping route without deriving its coupling to physical correlations.
- LVI. Interacting finite-box SU(2) thermal trace bound via a conditional reveal argument and a sum over spatial modes. Section G gives a ceiling on single-link comparison. See WilsonSphere.lean.
- LVII. Temporal pairs and the cost of revealing a block. The temporal comparison passes at 0.2864. Section F rules out longer time blocks alone under the stated test at 0.2887 or above. See WilsonPairs.lean and WilsonPairs.py.
- LVIII–LIX. Four-link spatial plaquettes pass at 0.313 on even tori. Direct unsigned coordinate comparison fails at 0.345 even on gauge-invariant witnesses. See WilsonPlaquettes.py.
- LX–LXIV. Even/odd conditional expectations, a thermal criterion using the summed squares of responses after repeated updates, a return-walk proof in the controlled regime, and a binary counterexample. See WilsonParity.py.
- LXV–LXXI. Pinned-window obstruction, Gaussian observations, a wider anisotropic SU(2) interval in LXVIII, the exact Gaussian return formula, the leading physical plaquette response and two observation tail bounds. See WilsonWindows.py.
- LXXII–LXXV. Truncated-loss counterexample, correction of the observed gauge-orbit expansion, erasure comparison by cycle rank and the information-preserving cycle-coordinate observation. See WilsonErasure.py.
- LXXVI–LXXIX. Exact joining information, relative-frame kinetic obstruction, cut physical trace and spectrum bounds, cross-plaquette interaction identity and dressed-vacuum obstruction. See WilsonBlock.py. The handoff is LXXX.

## 2. Findings and dependencies

For a compact connected matrix Lie group in a fixed faithful unitary representation of dimension $m$, use $\phi(g)=\operatorname{ReTr}(g)/m$. In temporal gauge let $x$ denote all spatial links at one time. The finite spatial box is cubic with open boundaries or a torus of side at least four. The dimensionless temporal and spatial Wilson weights are $b$ and $s$, with spatial multiplication $M_s=\exp(s\sum_p\phi(x_p)/2)$. The Wilson transfer operator is $T=M_s K_b^{\otimes M}M_s$ up to a scalar, $K_b(x,y)\propto\exp(b\phi(x^{-1}y))$, on a box with $M$ spatial links. Its invariant restriction is the physical operator. See [Lüscher](https://doi.org/10.1007/BF01614090) and [Kanwar and Wagman](https://arxiv.org/abs/2103.02602).

LXVIII extends the interval below. In the SU(2) fundamental convention the earlier bound of XXXVI is
\[
-\log(\lambda_1/\lambda_0)\ge \log(3/2)/n,\quad n=\lceil2b+3\rceil,\quad ns\le1/100 .
\]
The physical vacuum eigenvalue is $\lambda_0$, the next physical eigenvalue is $\lambda_1$. The general-group choice $n=\max(1,\lceil bD_G^2\rceil)$ uses the diameter in the normalized trace metric. At $b=1/h$, $s=\kappa h$, $\kappa<1/200$, the SU(2) continuous-time estimate is $\log(3/2)/2$ at fixed spatial spacing. This uses free-character asymptotics, a finite-box min–max limit and the uniform time-column comparison. It does not cover the large isotropic Wilson parameters of the known construction. In particular, the sum of separate worst-case one-coordinate TV influences can exceed one at $s>4/11$ in a large box, regardless of $b$. Extending the same row test by improving only its constants cannot solve the problem.

## XL. Gaussian interpolation of the exact vacuum-normalized transfer

**Independent route.** No smallness of $s$ is assumed here. Let $b>0$ and let $X$ be the product group of spatial links embedded in the real Euclidean space $E$ of tuples of all matrix entries with norm squared $\sum_e\operatorname{Tr}(x_e^*x_e)/m$. Thus, for one link, $\phi(x^{-1}y)=1-\|x-y\|^2/2$. Put $u=1/b$ and let $h_t$ be the Euclidean Gaussian kernel with covariance $tI$ in orthonormal coordinates of $E$. Let $\psi_0$ be the positive $L^2(dx)$-normalized eigenfunction of $T$ for $\lambda_0$, with $dx$ product Haar probability. Define
\[
 d\gamma(x)=\psi_0(x)M_s(x)\,dx,\qquad
 dJ(x,y)=Z^{-1}h_u(x-y)\,d\gamma(x)d\gamma(y).
\]
Here $Z$ is the total integral. It absorbs all Gaussian and link normalization constants. The two marginals of $J$ are $\pi(dx)=\psi_0^2(x)dx$, by the eigenfunction equation. Its conditional operator $P f(y)=\mathbb E_J[f(x)\mid y]$ is unitarily conjugate to $T/\lambda_0$. All the following estimates can be restricted to functions invariant under simultaneous site gauge transformations. In the ambient space these transformations are orthogonal.

For $0<t<u$, define
\[
 p_t=h_t*\gamma,\quad q_t=h_{u-t}*\gamma,\quad
 \nu_t(dz)=Z^{-1}p_t(z)q_t(z)\,dz,\quad
 f_t(z)=\frac{h_t*(f\gamma)(z)}{p_t(z)}.
\]
The Gaussian semigroup identity makes $\nu_t$ a probability. Under $J$ insert a Euclidean Brownian bridge between the endpoints. Its value at time $t$ has law $\nu_t$ and $f_t$ is the conditional expectation of the initial $f$ there. In particular its mean is fixed.

**Exact dissipation identity.** For bounded continuous real $f$,
\[
 \frac{d}{dt}\operatorname{Var}_{\nu_t} f_t
 =-\int\|\nabla f_t\|^2 d\nu_t. \tag{40.1}
\]
Indeed, $p_t$ and $p_tf_t$ solve the forward heat equation with generator $\frac12\Delta$, and $q_t$ the backward equation. Hence $\partial_t(p_t f_t^2)=\frac12\Delta(p_t f_t^2)-p_t|\nabla f_t|^2$. Integrate against $q_t$, cancelling Laplacians by parts. For $t$ in a compact interior interval all needed boundary terms vanish from Gaussian tails and bounded endpoint support. Derivatives of the conditional mean are controlled by moments of the compactly supported endpoint, e.g. $\nabla f_t=\mathrm{Cov}(x,f(x)\mid z)/t$.

As $t\downarrow0$, the initial value of the variance is $\mathrm{Var}_\pi f$. This follows by bounding the optimal prediction error by that of a bounded continuous extension of $f$ evaluated at the bridge point. As $t\uparrow u$ the ratio converges locally uniformly to $h_u*(f\gamma)/(h_u*\gamma)$, equal to $Pf$ at the terminal point. Boundedness gives convergence in mean square.

Suppose for invariant smooth test functions the Poincaré inequality for $\nu_t$ holds with measurable constants $C_t$ in the convention $\mathrm{Var}\le C_t \int|\nabla f|^2$. Integration of (40.1) and the spectral theorem give
\[
 \boxed{-\log(\lambda_1/\lambda_0)\ge\frac12\int_0^u C_t^{-1}\,dt.} \tag{40.2}
\]
The use of continuous bounded eigenfunctions suffices on finite boxes. This is an operator inequality at every coupling. It does not by itself control $C_t$. Compare the Gaussian-channel method of [Klartag and Ordentlich](https://arxiv.org/abs/2406.03427). The density here is a product of two heat solutions with opposite time orientations; no unverified heat-flow estimate for Wilson fields is being imported.

## XLI. Reduce the unknown to one static two-slice inequality

Denote by $C_J$ a Poincaré constant for simultaneously gauge-invariant scalar functions of $(x,y)$ under $J$, with the product tangent metric induced by the embedding. This constant is finite in a fixed box at finite weights by compact connectedness and positive smooth density. Its growth is the issue.

Put $\ell=t/u$. Conditional on $x,y$, the intermediate variable has the explicit law
\[
 z=(1-\ell)x+\ell y+\sqrt{u\ell(1-\ell)}\,G,\qquad G\sim N(0,I_E).
\]
For an invariant function $g(z)$, split its variance into conditional variance and variance of the conditional mean. The Gaussian Poincaré bound gives the factor $u\ell(1-\ell)$ in the first piece. For the second piece, the conditional mean is invariant on the pair. Its two gradients arise by tangential projection of the mean gradient of $g$ multiplied respectively by $1-\ell$ and $\ell$. Jensen and contractivity of orthogonal projection give
\[
 C_t\le u\ell(1-\ell)+ C_J((1-\ell)^2+\ell^2)\le u/4+C_J ,
\]
where $C_t$ denotes the best constant or any valid choice supplied by this bound. Substitution yields
\[
 \boxed{-\log(\lambda_1/\lambda_0)\ge \frac1{2(b C_J+1/4)}.} \tag{41.1}
\]
In particular, along spacing $a\to0$, a bound $ab C_J\le B<\infty$ uniformly in the selected spatial boxes would imply a strictly positive lower limit in physical energy units, at least $1/(2B)$ if $B>0$.

**What has changed.** The new target concerns invariant fluctuations in two neighboring slices with an actual vacuum weight. No arbitrary damping factor remains. The vacuum enters $\gamma$ through $\psi_0$. An argument that infers the desired variance control from a presumed uniform spectral gap and feeds it back here would be circular. This bound might be stronger than needed. It probes all invariant gradients, including possible modes not seen by the selected local continuum fields.

## XLII. Protect the order of limits on a time torus

A bound for the infinite-time ground-state transfer operator on a spatial box cannot automatically be substituted into fixed-physical-volume torus correlations. The following estimate separates this potential failure.

Write the vacuum-normalized physical transfer in energy units, with eigenenergies $E_i\ge0$. Let $B$ be a bounded insertion operator representing one slab of duration $w$ (including any empty padding), with reflected insertion $B^*$. Let the time circle have circumference $L$ and normalized thermal partition function $Z(L)=\sum_i e^{-LE_i}$. For separated slabs define
\[
 C_L(t)=Z(L)^{-1}\sum_{i,j}e^{-(L-2w-t)E_i}e^{-t E_j}|B_{ij}|^2 .
\]
Use only admissible integer lattice durations, with $t,L-2w-t>0$. Put $t=t_0,t_0+v,t_0+2v$, $v>0$. If $E_j\in\{0\}\cup[\Delta,\infty)$ for every $j$, take $r=e^{-v\Delta}$. In the combination
\[
 D_L=C_L(t_0+2v)-(1+r)C_L(t_0+v)+r C_L(t_0),
\]
each positive $t_0$ weight is multiplied by $p_r(x)=(1-x)(r-x)$ for $x=e^{-v(E_j-E_i)}$. This is nonnegative when $E_i=0$, when $E_j\le E_i$, or when $E_j-E_i\ge\Delta$. Otherwise $E_i\ge\Delta$ and $p_r(x)\ge-(1-r)^2/4$. For any shorter admissible circle $L'$ with $2w+t_0<L'<L$ the same spatial transfer and insertion therefore satisfy
\[
 \boxed{D_L\ge-\frac{(1-r)^2}{4}e^{-(L-L')\Delta}
 \frac{Z(L')}{Z(L)} C_{L'}(t_0).} \tag{42.1}
\]
Taking $L'\approx L/2$ shows exactly where a bound on the thermal trace with insertions is sufficient. One needs the right-hand magnitude to tend to zero after the UV limit followed by the chosen growing-volume sequence. A subexponential bound in $L$ on the product multiplying the exponential suffices. Here $L'$ uses the identical spatial box, coupling and renormalization coefficients. It need not coincide with any smaller torus in the construction. This is an extra estimate, not a consequence of convergence at equal side lengths. A single time shift can be absorbed into $B$ or into the spectral measure. Passing $v$ and $t_0$ to fixed physical values via permitted lattice shifts requires compatible convergence of smearings.

XXXIX explains how the limit of these three-term inequalities on a total family of words and arbitrary forward translates excludes low positive energy even in a phase mixture. The essential analytical obligations still open are the bound on $ab C_J$, the thermal term or an alternative double-limit argument, and a checked match to the actual reconstructed fields and their totality. Inserting the committee-assessed continuum construction alone does not supply any of these.

## 3. Verification and immediate tasks

The algebraic companion WilsonBridge.lean checks the Gaussian square completion, the scalar upper bound for $C_t$ once the variance estimates are available, and the safe-region sign and lower bound for $p_r$. It does not verify the functional analysis or the continuum problem. The earlier ten Lean declarations audited in the verification archive are similarly limited. The geometric and probabilistic derivations require independent review.

Next test whether a localized variance comparison for the two-slice measure can be proved from a finite cylinder uniformly over physically relevant boundary laws. Check the effect of integrating many time slices before taking a spatial supremum. Use the harmonic chain and product strong-coupling limits as controls. In parallel as a mathematical alternative, examine whether (42.1) can be replaced by a direct estimate on the negatively weighted thermal pairs, avoiding any assumption about the full partition ratio. Record negative results as such. A new coordinate change without a quantitative estimate is a reformulation.


## XLIII. A positive transfer counterexample to exchanging the two limits

Even a symmetric Markov transfer with strictly positive entries, a unique vacuum, a unit Hamiltonian gap, bounded partition function on the selected circles and a bounded diagonal insertion can have gapless limiting thermal correlations along those circles. This example tests the logic of XXXIX–XLII. It is not a Wilson model.

Take $m=2^n$, $L=\log m$, with basis states $(j,+),(j,-)$ for $1\le j\le m$. Let $P$ project onto the uniform vector, $a_j=(|j,+\rangle-|j,-\rangle)/\sqrt2$, $s_j=(|j,+\rangle+|j,-\rangle)/\sqrt2$, and
\[
 H=I-P+\sum_{j=1}^m(j/m)|a_j\rangle\langle a_j|.
\]
The vacuum energy is zero, the $m-1$ orthogonal symmetric states have energy one, and $a_j$ has energy $1+j/m$. The ground-state gap is always one. All off-diagonal entries of $H$ are strictly negative with row sums zero. Hence $e^{-tH}$ is a strictly positive symmetric Markov matrix for $t>0$, for instance by shifting $-H$ by a large positive scalar and expanding its exponential.

Let $B$ be the diagonal observable equal to the sign of the second coordinate, with $\|B\|=1$. It swaps $a_j$ and $s_j$, and its expectation vanishes by sign symmetry. Write $A_m(t)=m^{-1}\sum_{j=1}^m e^{-tj/m}$. Direct trace evaluation gives
\[
 Z(L)=2-1/m+A_m(L)\longrightarrow 2,
\]
\[
 C_L(t)=
 \frac{(e^{-t}+1-1/m)A_m(t)+(e^{-(L-t)}+1-1/m)A_m(L-t)}{Z(L)}.
\]
Indeed $s_j$ has squared vacuum overlap $1/m$ and remaining squared overlap $1-1/m$ with energy one. Since $A_m(s)\le1/s$ for $s>0$, the backward term vanishes at fixed $t$. The forward sum is a Riemann integral. Thus
\[
 \lim_{n\to\infty} C_L(t)=\frac{1-e^{-2t}}{2t}
 =\frac12\int_0^2e^{-Et}\,dE .
\]
The limiting spectral measure has weight arbitrarily near zero. In contrast the ground-state correlation $e^{-t}A_m(t)$ decays at least as fast as $e^{-t}$. A bounded $Z(L)$ alone cannot replace thermal control. The example has no spatial locality constraint. Its role is to identify exactly what positivity and eigenvalue information leave undecided.

## XLIV. A fixed-shift test for the unwanted thermal contribution

Keep the setup and hypotheses of XLII. Define $N(L)=Z(L)C_L(t_0)$ with the ground energy subtracted. At fixed spatial box, cutoff, insertions and time separation, increasing the empty arc by a duration $d>0$ gives
\[
 N(L)-N(L+d)=\sum_{ij} e^{-(L-2w-t_0)E_i-t_0 E_j}|B_{ij}|^2(1-e^{-d E_i}).
\]
Since $E_i\ge\Delta$ on every potentially negative contribution in XLII, it follows that
\[
 D_L\ge -\frac{(1-r)^2}{4(1-e^{-d\Delta})}
 \left[C_L(t_0)-\frac{Z(L+d)}{Z(L)} C_{L+d}(t_0)\right].
\]
This test compares two nearby time lengths and uses the actual insertion. If $C_L(t_0)$ is bounded, the two correlators agree asymptotically, and $Z(L+d)/Z(L)\to1$ at fixed physical $d$, the defect vanishes. One sufficient bound on the ratio is $1-Z(L+d)/Z(L)\le d\,\langle H\rangle_L$ in vacuum-subtracted units. Equivalently, the bracket itself going to zero suffices. The sign and normalization of the vacuum shift are essential. In XLIII the ratio tends to $(1+e^{-d})/2$, not one. No such ratio limit has been established here for Wilson theory. The fixed-shift condition is a sufficient alternative to the shorter-circle estimate, not an automatic consequence of compactness.

**Earlier handoff after XLIV.** For XLV, target a local, vacuum-independent estimate of just the thermally occupied pairs with small positive energy difference. Distinguish the thermodynamic order of limits from at-fixed-box ground-state convergence. Alternatively work on the gauge-invariant two-slice Poincaré bound XLI. Test any proposed shortcut on XLIII and a free Gaussian chain. The physical problem remains open in this work.


## XLV. Same-circle control by a four-insertion trace

Use XLII with a unique finite-box vacuum, ground energy subtracted and $p_0=1/Z(L)$. Let $D=B e^{-t_0 H} B^*$, $r=e^{-v\Delta}$ and $d=L/2-2w-t_0>0$. Work on compatible time grids. The correlation of two copies of this insertion pair spaced halfway around the original circle is
\[
 Q_L=Z(L)^{-1}\operatorname{Tr}(e^{-dH}D e^{-dH}D).
\]
In XLII only terms with the outside index excited can cause a negative defect. If $P_+$ projects off the vacuum, the total such weight is
\[
 A_L=Z(L)^{-1}\operatorname{Tr}(P_+e^{-(L/2+d)H} D).
\]
Pair $P_+e^{-LH/2}$ with $e^{-dH/2}D e^{-dH/2}$ in Hilbert–Schmidt norm. Cyclicity and Cauchy–Schwarz give
\[
 A_L^2\le(1-p_0)Q_L,\qquad
 D_L\ge-\tfrac14(1-r)^2\sqrt{(1-p_0)Q_L}.
\]
The estimate avoids using a second, shorter time circle with different aspect ratio. $Q_L$ involves separated insertions but at volume-dependent separations. A uniform bound on these is an additional condition. The argument of XLVI avoids requiring $p_0\to1$ if only one phase is sought.

## XLVI. Conditional selection of a gapped component

**Question.** Can the thermal mixture contain arbitrarily low positive energies while one of its components inherits a uniform lattice gap? Yes, under the following precise assumptions. This is an abstract implication, not a verification that these assumptions hold on the Wilson sequence.

1. The positive-time word algebra has an adjoint- and concatenation-compatible realization by padded slab operators $B_N(F)$ on finite spatial boxes along the selected limits. Common outer padding aligns widths for any finite linear combination. For each fixed word the pairing of the reflected slab and slab converges to the mixed OS norm squared, and similarly for products and translates. The mixed OS representation has a vacuum vector $\Omega$, strongly continuous contraction semigroup $E(t)$ with strong limit $P_0$ onto the fixed subspace, and a dense invariant word domain with bounded prepending operators $B_A$. The compressed operators $M_A=P_0B_A P_0$ on the fixed space generate the abelian phase algebra, with reflected words giving adjoints. Characters give component correlations, and the word families used below are total in those components. The precise interface to the [committee validation, pp. 8 and 26–27](https://alexisdpc.github.io/yang-mills/references/assessment-1-2026-11-10.pdf) must be checked, including the passage from smeared words to the generating class. One may use a countable generating core with a justified continuity extension.
2. At each cutoff the physical Hamiltonian $H_N$ has a unique vacuum $o_N$, zero vacuum energy, and no spectrum in $(0,\Delta)$ for a common physical $\Delta>0$. It suffices to work with a smaller $\Delta$ than a positive lower limit. The relevant torus vacuum probabilities have a common lower bound $p_*>0$ along a cofinal subsequence matching the chosen local limits.

**Proof.** For any fixed padded word combination $F$ the positive sum over thermal indices gives
\[
 \|F\|_{N,\mathrm{mix}}^2=
 Z_N^{-1}\operatorname{Tr}(e^{-(L_N-2w)H_N}B_N(F)^*B_N(F))
 \ \ge p_* \,\|B_N(F)o_N\|^2 .
\]
Any required positive empty separation at the reflection plane is included in the slab padding. Vacuum propagation along an empty outer edge leaves the vacuum expectation unchanged. Define $\ell_N(F)=\langle o_N,B_N(F)o_N\rangle$. By diagonal extraction on a common countable core or a cofinal subnet on all words, take a limit $\ell$. Then $\ell(1)=1$, $\ell$ is invariant under forward translations, and
\[
 |\ell(F)|\le p_*^{-1/2}\|F\|_{\mathrm{mix}} .
\]
This linear functional descends through the mixed null space. Write $\ell(F)=\langle z,F\rangle$ with the inner product linear in its second entry. Then $P_0z=z$, $\langle z,\Omega\rangle=1$ and $\|z\|^2\le1/p_*$. These estimates use only the positive external index, without assuming that all other indices disappear.

The finite-volume vacuum gap implies
\[
 |\ell_N(A\,\mathrm{gap}_t\,F)-\ell_N(A)\ell_N(F)|
 \le e^{-\Delta t}\|B_N(A)^*o_N\|\|B_N(F)o_N\| .
\]
Here $\mathrm{gap}_t$ denotes empty time of physical length $t$, with compatible cutoffs. Both norms on the right are bounded by the previous inequality applied to the relevant reflected words. First take the local limits for fixed $t$, then send $t\to\infty$. This gives $\ell(B_A P_0 F)=\ell(A)\ell(F)$. By boundedness it holds on the whole Hilbert space. On the fixed subspace,
\[
 \langle z,M_A h\rangle=\ell(A)\langle z,h\rangle .
\]
Thus $M_A^*z=\overline{\ell(A)}z$. The generators are normal in the commutative algebra. They have $z$ as a joint eigenvector, so these eigenvalues define a character $\xi$ with $\xi(M_A)=\ell(A)$. The projection of $\Omega$ onto the line through $z$ has squared norm $1/\|z\|^2\ge p_*$. As this line is reducing, the phase measure assigns mass at least $p_*$ to $\xi$. This follows also by decomposing the vacuum vector state into its part on that line and its positive complement. Every full-measure phase property consequently holds at this atom.

For every positive-time $F$, the same vacuum inequality on $F^*$ and $F$ now gives in this component
\[
 0\le C_F^\xi(t)-|\ell(F)|^2
 \le p_*^{-1}\|F\|_{\mathrm{mix}}^2e^{-\Delta t}.
\]
This is stated for reflection-paired words, so the vacuum norm used on both sides is the same. Uniqueness of the vacuum in the component, positivity of the component spectral measure and totality exclude spectrum in $(0,\Delta)$. Equivalently, positive spectral weight below any $\Delta'<\Delta$ would violate the estimate as $t\to\infty$. This conclusion concerns at least one component, not every component or any particular previously selected one.

**Scope and comparison.** Domination of a functional by a Hilbert norm and the representation of a commutative algebra by characters are standard techniques. The extra step is to factor the limiting linear functional using the gapped *finite-box vacuum* before identifying the selected component. The validation describes the relevant algebra and a distinguished phase in a full-measure set. This reasoning must not be read as proof that its particular cutoff fields already satisfy hypothesis 1 above. The running coupling and torus sequence have not been shown to satisfy hypothesis 2. If $p_*$ vanishes the continuity argument can fail.

**Test on XLIII.** Its vacuum probability tends to $1/2$, its full mixture has arbitrarily low positive spectral weight, and the ground-state sign correlation tends to $e^{-t}(1-e^{-t})/t$ with support in $[1,2]$. These facts agree precisely with the distinction between a gapped vacuum limit and a gap for every phase. This toy model need not satisfy all the OS reconstruction hypotheses.

## XLVII. Express the vacuum-weight input as a test of separated information

The vacuum probability is the maximum eigenvalue of the Gibbs density. Its purity satisfies
\[
 p_0(L)^2\le \frac{Z(2L)}{Z(L)^2}=\sum_i p_i(L)^2\le p_0(L).
\]
The ratio cancels arbitrary overall transfer normalization. A positive lower bound on the ratio suffices for XLVI.

Here is a second test using only a single circle. Assume a real nonnegative symmetric physical half-circle kernel $K$ acting on the spatial Haar space (including gauge projection). This holds for the Wilson transfer with real positive action factors. Write $Z=\iint K^2$, $p(x,y)=K(x,y)^2/Z$, with marginal densities $p_X,p_Y$. The largest singular value of $K/\sqrt Z$ is $\sqrt{p_0(L)}$. Its matrix element between $\sqrt{p_X}$ and $\sqrt{p_Y}$ is at most this value. Jensen gives
\[
 \sqrt{p_0(L)}\ \ge\int\sqrt{p\,p_Xp_Y}\ \ge\exp[-I_p(X;Y)/2].
\]
Thus $p_0(L)\ge e^{-I_p(X;Y)}$. The two random variables are the entire opposite spatial slices. An $O(1)$ bound on their mutual information suffices. Pairwise bounds for individual links do not by themselves yield this. An exact formulation is $p_0(L)=\sup_{q_X,q_Y}(\int\sqrt{p\,q_Xq_Y})^2$ by the top singular vectors. That equality is a reformulation, whereas the mutual-information upper bound is a stronger sufficient input.

If a uniform gap already holds, it is also sufficient that $I_{L'}=o(L)$ at some shorter circle $L'\le(1-c)L$, $c>0$, with identical spatial geometry and couplings. In fact $Z(L')\le e^{I_{L'}}$ after vacuum normalization and $Z(L)-1\le e^{-(L-L')\Delta}(Z(L')-1)$. The statement requires control at that aspect ratio. Neither information estimate is established on the desired isotropic Wilson sequence.


## XLVIII. A uniform vacuum estimate in the anisotropic Wilson regime

This is an independent test of the new thermal criterion on the regime actually controlled by XXXVI. Use the full unprojected temporal-gauge kernel $T$ of XXXIV. Normalize by its true leading eigenvalue when computing probabilities. Let $M$ be the number of spatial links, $H>n$ the number of time steps, $\alpha=\log(3/2)/n$ and $s=\beta_s$. Under either temporal mixing condition of XXXIV and $ns\le 1/100$,
\[
 \boxed{p_0(H)\ \ge\exp[-27 M e^{-\alpha(H-n)}].} \tag{48.1}
\]
The bound applies also after projecting to physical states. The argument uses the finite column influence estimate, not a rank count.

**Proof.** Let $K_H(x,y)$ be the kernel of $T^H$ and fix initial configurations $x,x'$ differing only in link $i$. In the slab path integral integrate out that link's interior history at times $1,\ldots,n-1$, holding all other variables fixed. The ratio $K_H(x',y)/K_H(x,y)$ is the ratio of initial spatial multipliers times the old pinned slab expectation of a positive function $R$. This function is the ratio of the two integrated column kernels, with initial values $x'_i,x_i$ and the common endpoint at time $n$. Conditional spatial fields in the block depend on the surrounding links only. For $n=1$ the integral has no interior variables.

By XXXVI.A each integrated column kernel lies between the free $n$-step density times $e^{\pm4s(n-1)}$. The free ratio is bounded by $\max(e^{1/2},5/3)$ under the two alternate hypotheses. Including both perturbations gives $1/2\le R\le2$. The function depends only on the link $i$ at time $n$ and at most 12 neighboring link occurrences at each interior time. Varying one neighbor changes the log of each column integral by at most $2s$ per shared plaquette. Thus $\log R$ changes by at most $4s$ and $R$ by at most $8s$ per occurrence. Its reverse-time weighted oscillation is at most $(2+96sn)e^{-\alpha(H-n)}$.

The terminal influence estimate of XXXVI.C bounds the change of its expectation under any change $y\to y'$ by $9/2$ times this last bound. Taking a logarithm costs at most a factor of two. The initial multipliers cancel. Hence
\[
 \left|\log\frac{K_H(x',y)K_H(x,y')}{K_H(x,y)K_H(x',y')}\right|
 \le 27 e^{-\alpha(H-n)}.
\]
Telescope in the initially altered links for arbitrary $x,x'$ to get $\delta=27M e^{-\alpha(H-n)}$ on the right.

Use the density $k(x,y)=K_H(x,y)/(\lambda_0^H\psi_0(x)\psi_0(y))$ relative to $\pi=\psi_0^2\,dx$. Its rows and columns integrate to one; the cross ratio is unchanged. Integrating $k(x',y)k(x,y')\le e^\delta k(x,y)k(x',y')$ over $y'$ gives $k(x',y)\le e^\delta k(x,y)$, and averaging over $x$ gives $k(x',y)\le e^\delta$. Thus the normalized trace $\int k(x,x)d\pi(x)$ is at most $e^\delta$. The trace identity follows by kernel composition for $H\ge2$. Projecting onto the gauge-invariant sector can only decrease the trace because $T$ is positive and preserves the vacuum. This proves (48.1).

Consequently $p_0(H)\to1$ if $\alpha(H-n)-\log M\to+\infty$. This excludes the XLIII failure mode in a specified regime of the real lattice transfer operator. At fixed spatial spacing in XXXVII the exponent in physical time is bounded below as $h\downarrow0$. The prefactor still counts microscopic spatial links, and XXXVI's smallness hypothesis fails at isotropic large inverse coupling. Neither obstacle may be ignored when taking the ultraviolet limit first.

## XLIX. Control case for the adjacent-slice estimate

For a one-dimensional centered Gaussian pair of marginal variance $\sigma^2$ and correlation $0<\rho<1$, the cross term in the log density is $bxy$ with $b=\rho/[\sigma^2(1-\rho^2)]$. This gives the same Gaussian-kernel factorization as XL with Gaussian endpoint weights. The best two-slice Poincaré constant is the largest covariance eigenvalue $C_J=\sigma^2(1+\rho)$ by rotating the Gaussian coordinates and testing a linear function. The conditional operator acts as $\rho^j$ on the degree-$j$ Hermite polynomial, by conditioning its generating function. Thus
\[
 bC_J=\frac{\rho}{1-\rho},\qquad
 -\log\rho\ge \frac{2(1-\rho)}{1+3\rho}.
\]
The inequality is XLI in this model. The Gaussian heat calculation follows directly by integration against Gaussian densities, even though the endpoint support is unbounded. If $\rho=e^{-am}$ with $m>0$ fixed, the right side divided by $a$ tends to $m/2$, compared with exact mass $m$. If $m=m(a)\to0$, then $ab C_J\to\infty$. This checks the scaling and exposes the factor-of-two loss at small gap. There is no inference of a positive interacting mass from the Gaussian model.

**Verification.** WilsonThermal.lean checks the finite probability sandwich, finite domination, Cauchy–Schwarz, elementary weight and multiplication identities, the constant 27 and a finite ratio normalization. These checks do not prove the operator-valued selection argument, the Wilson kernel estimates, or the original conjecture. The calculations above are research arguments awaiting independent review.

**Next checkpoint L.** Target a scale-sensitive estimate of the two-slice Poincaré constant or of large-scale transport. The physical inputs still missing are a positive lower bound on the transfer gap in physical units for the matching Wilson sequence, a vacuum-weight or local replacement estimate there, and compatibility with the common OS word algebra and renormalization maps. Distinguish $O(1)$ information between opposite slices from the much larger adjacent-slice variance problem. A useful attempted improvement is to express the endpoint cross ratio as an integral of mixed boundary derivatives under the pinned slab measure, restrict to gauge-invariant observables, and replace the microscopic link prefactor by multiscale singular values. Test for circularity against the unknown mass gap. Review the actual phase interface before claiming any physical corollary.


## L. A single slab criterion for the physical spectrum

Fix an integer block of lattice time steps of total physical duration $\ell>0$. Let $K(x,y)$ be the kernel of the physical Wilson transfer across this slab, with the gauge projection included, lifted to the compact manifold $X$ of spatial links. Integration is with product Haar probability. It is strictly positive, smooth, symmetric and invariant under independent site gauge changes of $x$ and $y$. Write $K_m$ for the kernel of its $m$-th power, not a pointwise power. Multiplication of $K$ by a constant affects none of the following criteria.

Take a fixed smooth product metric invariant under the site gauge action. Define
\[
 C=\sup_{x,y} C_P^{\rm inv}\left(\frac{K(x,z)K(z,y)}{K_2(x,y)}\,dz\right),\qquad
 M=\sup_{x,y}\|\nabla_x\nabla_y\log K(x,y)\|_{\rm op}.
\]
Here $C_P^{\rm inv}$ is the best variance-to-gradient-energy constant for gauge-invariant functions. We use the same metric throughout. The case $M=0$ gives a separable kernel by connectedness. Suppose
\[
 0<q=CM<\tfrac12,\qquad \cosh\alpha=1/(2q).
\]
Then the physical gap at this cutoff satisfies
\[
 \boxed{-\ell^{-1}\log(\lambda_1(K)/\lambda_0(K))\ge\alpha/\ell .} \tag{50.1}
\]
The input uses only a slab kernel and its pinned middle-slice distribution, with no vacuum wave function. The hard issue is a uniform margin at physical scale along the Yang–Mills sequence. Finiteness of $C,M$ for each cutoff does not imply the margin.

**Proof of the covariance estimate used here.** On a path of $N$ interior slices with pinned endpoints or a periodic ring of at least four slices, use the Gibbs law proportional to the product of successive kernels. Write $A$ for the adjacency matrix of the interior graph. For a smooth function invariant separately on each slice put $d_i(f)=\|\nabla_i f\|_{L^2}$. Let $P_i$ mean conditional integration of slice $i$. It has zero derivative at $i$. For $j\ne i$,
\[
 d_j(P_i f)\le d_j(f)+q A_{ji} d_i(f).
\]
Indeed the derivative is the conditional average of $\nabla_j f$ plus the conditional covariance with the $j$-score of the adjacent kernel. In a unit tangent direction at $j$, that scalar score as a function of $i$ is gauge invariant, with $i$-gradient bounded by $M$. Conditional Cauchy–Schwarz and two uses of the conditional Poincaré inequality bound the covariance by $CM(\mathbb E_i|\nabla_i f|^2)^{1/2}$. Take the pointwise supremum over tangent directions before integrating, so no dimension factor occurs. For a nonneighbor the score contribution vanishes.

For $P=N^{-1}\sum_i P_i$ this gives the componentwise inequality
\[
 d(P f)\le R\,d(f),\qquad R=I-(I-qA)/N.
\]
The nonnegative matrix $R$ has row sums at most $1-(1-2q)/N<1$. The powers of $P$ converge to constants in $L^2$ because $P$ is an average of orthogonal conditional projections, is positive semidefinite, and its fixed functions are jointly independent of all coordinates in the sense of being constant almost surely. For the latter, the joint density at finite cutoff is strictly positive on a compact product, so one can use the common product null sets and successively average with respect to product Haar. Telescoping the covariance using $I-P$ and the conditional variance inequalities gives
\[
 |\mathrm{Cov}(f,g)|\le \frac C N\sum_{j\ge0}d(f)^\top R^j d(g)
 =C d(f)^\top (I-qA)^{-1}d(g). \tag{50.2}
\]
Thus all such pinned paths and rings have invariant Poincaré constant at most $D=C/(1-2q)$. The same bound applies to their marginals by lifting a function. This argument is a conditional-gradient form of the comparison method associated with [Menz, A Brascamp–Lieb type covariance estimate](https://www.maths.tcd.ie/EMIS/journals/EJP-ECP/article/view/2997.html). The derivation above specifies the compact product and gauge-invariant assumptions used here.

**Endpoint differentiation.** For $m\ge2$ differentiate the path integral in the two endpoints. The mixed derivative of $\log K_m$ is the covariance of the initial and terminal scores, since they are supported on the first and last edges of the path. In (50.2), $N=m-1$ and the only nonzero entries of the two gradient vectors are at $1$ and $m-1$, respectively. This also covers $m=2$, when these coincide. The tridiagonal inverse gives
\[
 [(I-qA)^{-1}]_{1,m-1}=
 \frac{\sinh\alpha}{q\sinh(m\alpha)}.
\]
For example solve the column with right side supported at $m-1$ by setting its $j$-th entry to $\sinh(j\alpha)/(q\sinh(m\alpha))$ and using the adjacent-term recurrence. Hence
\[
 M_m:=\sup\|\nabla_x\nabla_y\log K_m\|_{\rm op}
 \le M\,\frac{\sinh\alpha}{\sinh(m\alpha)}. \tag{50.3}
\]
On the finite compact slice the absolute log cross ratio is bounded by $\mathrm{diam}(X)^2M_m$, by integrating the mixed derivative on two shortest paths. For the Doob-normalized kernel these cross ratios are unchanged. Integrating as in XLVIII in both directions puts its density relative to the stationary measure between $e^{-\delta_m}$ and $e^{\delta_m}$, $\delta_m=\mathrm{diam}(X)^2M_m$. Apply the $m$-step operator to a bounded centered eigenfunction. Its supremum contracts by a factor at most $e^{\delta_m}-1$. Taking $m$-th roots at fixed cutoff proves (50.1). Only the exponent survives this step, so a cutoff-dependent diameter is legitimate for this eigenvalue bound. It cannot be used without cost to control the torus trace.

## LI. A thermodynamic bound using the averaged squared mixed derivative

Use the periodic ring of $2m$ slabs, $m\ge2$. Define
\[
 H_{\rm rms}^2=\mathbb E_{\rm ring}
  \|\nabla_x\nabla_y\log K(X_0,X_1)\|_{\rm HS}^2.
\]
The square uses all singular values of the mixed derivative. The expectation refers to one adjacent pair. The squared Hilbert–Schmidt norm is gauge invariant. The opposite-slice law is $p(x,y)=K_m(x,y)^2/Z$, where $Z=\mathrm{Tr}(K^{2m})$. In the same notation as L,
\[
 \boxed{
 1-p_0(2m\ell)
 \le D^2 H_{\rm rms}^2
 \left(\frac{\sinh\alpha}{\sinh(m\alpha)}\right)^2 .
 } \tag{51.1}
\]
Here $p_0$ is the vacuum probability, independent of the scalar used to normalize the transfer.

**Proof.** For each unit basis vector at the starting endpoint in (50.2), retain the $L^2$ norm of its score gradient instead of bounding it by $M$. Take the supremum over the other unit direction, using the terminal bound $M$. Square and sum over the starting basis, then integrate the endpoint pair with law $p$. Conditional on this pair, the path in either half of the ring is exactly the pinned bridge used in L. Thus
\[
 \mathbb E_p\|\nabla_x\nabla_y\log K_m\|_{\rm HS}^2
 \le H_{\rm rms}^2(\sinh\alpha/\sinh(m\alpha))^2.
\]
Let $\pi$ be the common marginal and $h=\sqrt{p/(\pi\otimes\pi)}$ in density notation. The integral operator with kernel $h$ on $L^2(\pi)$ is unitarily equivalent to $K_m/\sqrt Z$ by multiplication by $\sqrt\pi$. Its squared Hilbert–Schmidt norm is one and its squared operator norm is $p_0$. Projecting the output onto the constant vector retains squared norm at most $p_0$. The squared residual satisfies
\[
 1-p_0\le \int \mathrm{Var}_{\pi(dx)}h(x,y)\,d\pi(y)
 \le D\int\|\nabla_x h\|^2\,d\pi(x)d\pi(y).
\]
Since $\nabla_x\log\pi(x)=2\mathbb E[\nabla_x\log K_m(x,Y)\mid x]$, the final integral without $D$ is the average conditional variance of this score vector. Conditional on $x$ the variable $Y$ is the middle slice of a path pinned at $x,x$ of length $2m$. Its invariant Poincaré constant is at most $D$ by (50.2). Apply this to each component of the score in $y$ and sum to prove (51.1). The score components are gauge invariant in $y$ for fixed $x$.

**Continuum implication under unproved hypotheses.** If the physical slab thickness stays in a compact positive interval, $q\le q_*<1/2$ and $D^2 H_{\rm rms}^2$ is bounded by a polynomial in the physical side length uniformly after UV removal, both a uniform physical gap and $p_0\to1$ follow. One must use compatible grids, for instance $L=2m\ell$ within the selected family. More general grids need an argument allowing leftover steps. XLVI needs only a positive lower bound for $p_0$. The new inputs exclude microscopic prefactors such as the number of bare links at fixed physical volume. These are sufficient inequalities and have not been established on the weak-coupling Wilson family.

## LII. Independent scaling and sharpness tests

For one oscillator of frequency $\omega>0$ take the Mehler kernel at physical time $\ell$, proportional to
\[
 \exp\left[-\frac{\omega}{2\sinh(\omega\ell)}
 ((x^2+y^2)\cosh(\omega\ell)-2xy)\right].
\]
Its pinned middle variance is $1/(2\omega\coth(\omega\ell))$ and its mixed log derivative is $\omega/\sinh(\omega\ell)$. Thus $q=1/(2\cosh(\omega\ell))$, so (50.1) yields the exact gap $\omega$. This check is direct Gaussian algebra, separate from the compact-manifold proof. For a tensor product of independent oscillators with the Euclidean metric, both maxima are attained at the lowest frequency. With $\omega_p=\sqrt{\mu^2+|p|^2}$, $\mu>0$, $p\in(2\pi/L)\mathbb Z^3$, and any finite momentum cutoff containing zero, $q$ is independent of the cutoff. At fixed $\ell$,
\[
 H_{\rm rms}^2=\sum_p \frac{\omega_p^2}{\sinh^2(\omega_p\ell)}
 \le C_{\ell,\mu}(1+L)^3 .
\]
The summand has exponential tails times a quadratic polynomial, and counting modes in unit radial shells gives the bound. For $\mu=0$ with the zero mode removed, the lowest frequency is $2\pi/L$ and $q\uparrow1/2$. The method detects the infrared obstruction in that control case. It does not generate a mass in an interacting theory.

**Verification.** WilsonSlab.lean checks scalar threshold, recurrence and maximum-principle algebra and the Gaussian identity. The physical kernel inequalities, tightness in the continuum and the phase-selection hypotheses remain analytical work. No originality claim is made for these estimates.

**Next checkpoint LIII.** Test the size of $CM$ for the physical gauge-projected kernel. Check even the free spatial-plaquette limit, since supremizing over rare orbits could destroy the strict threshold despite a true gap. A useful refinement is to retain the operator from one endpoint's gradient to the other in (50.2) instead of multiplying separate worst-case constants. A candidate success must supply a strict bound on the required sequence or replace that estimate, and justify thermal control and the reconstruction interface. Do not declare a gap from (50.1) without these inputs.


## LIII. A counterexample to necessity of the worst-boundary slab condition

Use a spatial test graph with one vertex and three self-loops. This graph is separate from the cubic boxes in XXXIV. Use the SU(2) fundamental kinetic Wilson factor, zero spatial potential and the gauge projection onto simultaneous conjugation. Identify SU(2) with the unit quaternions $S^3$. Write $Rz$ for an $SO(3)$ rotation acting on the imaginary part of $z$ and fixing its real part. Up to a positive constant the projected one-step kernel is
\[
 K_b(x,y)=\int_{SO(3)} \exp\left(b\sum_{j=1}^3 x_j\cdot R y_j\right)dR .
\]
This follows by projection at the common vertex. In the product unit-sphere metric the physical second-to-first eigenvalue ratio is exactly $r(b)=I_2(b)/I_1(b)$. Indeed one-link traces are invariant eigenfunctions attaining that multiplier. Every other nonconstant product mode has at least one nontrivial multiplier and the higher one-link multipliers decrease by XXXV. Projection commutes with the kinetic operator. Thus the true gap is positive for each $b>0$ and asymptotic to $3/(2b)$ as $b\to\infty$.

**Pinned middle-slice obstruction.** Choose the two endpoints $x_j=(0,e_j)$ and $y_j=(0,-e_j)$ for the three standard unit axes. To compute expectations of conjugation-invariant functions under $K_b(x,z)K_b(z,y)dz$, rotate the middle tuple using the first Haar integration. The remaining joint weight on $(z,R)$ is proportional to
\[
 \exp[b F(z,R)],\qquad F=\sum_{j=1}^3 (e_j-Re_j)\cdot\operatorname{Im} z_j.
\]
For a fixed $R$, the maximum over $z$ is $\sum_j |e_j-Re_j|$. Cauchy–Schwarz and the rotation trace bound give
\[
 F\le\sqrt{3(6-2\operatorname{tr}R)}\le\sqrt{24}.
\]
Equality requires a half turn $R=2nn^\top-I$ with $n_j^2=1/3$ for all $j$, since the three lengths must agree. The unique maximizing $z$ for each such $R$ is purely imaginary with entries $(e_j-n_j n)/\sqrt{2/3}$. Thus the invariant statistic $g(z)=\operatorname{Im} z_1\cdot\operatorname{Im} z_2$ takes only the values $\pm1/2$ there. The symmetry $R\mapsto D R D$, $\operatorname{Im}z_j\mapsto D_{jj} D\operatorname{Im}z_j$ for $D=\mathrm{diag}(-1,1,1)$, with scalar parts fixed, preserves the integration measure and $F$ and reverses $g$.

Take a smooth odd function $\eta$ equal to $1$ for arguments at least $1/4$ and $-1$ for arguments at most $-1/4$. The middle observable $\eta(g)$ is invariant. By compactness $F$ on $|g|\le1/4$ has maximum at most $\sqrt{24}-\delta$ for some $\delta>0$. An open neighborhood where $F>\sqrt{24}-\delta/2$ has fixed positive reference measure. Thus the middle probability of the transition region is at most $A e^{-b\delta/2}$. Its Dirichlet energy for $\eta(g)$ is at most that probability times the bounded squared gradient; the variance tends to one by symmetry. The gradient norm itself is invariant, so the joint computation applies to both terms. Hence $C$ in L grows at least exponentially in $b$.

At the all-identity tuple in both variables the mixed derivative in two unit tangent directions on the same link is zero after rotation averaging. To obtain a useful lower bound instead, set both link tuples to the central choices $\pm1$ on just the first link and identity on the others. The log cross ratio for the four resulting endpoint pairs is $4b$ exactly. Their distances are $\pi$ on each side. Integrating the mixed Hessian over those two geodesics gives $M\ge4b/\pi^2$. In particular $CM$ diverges although the true one-step gap is of inverse-linear order. This quantifies how independently taking the worst $C$ and the worst $M$ can lose physical information. It does not disprove the test for a thicker physical slab, nor does the example prove the same obstruction for a four-dimensional cubic box.

## LIV. A controlled repair on that graph by blocking and retaining projection

Keep the graph, and take $n=\lceil c(b+3/2)\rceil$ time steps. The physical kernel for the block is obtained by projecting the product of three free convolution powers only once, since projection commutes and is idempotent. For $d\ge2$ the absolute contribution of dimension $d$ to the normalized free kernel is bounded by $d^2 e^{-c(d-1)}$, by XXXV. The first and mixed second endpoint derivatives of this contribution are bounded in operator norm by $d^2(d-1)e^{-c(d-1)}$ and $d^2(d-1)^2e^{-c(d-1)}$. Indeed the $d$-dimensional representation is the symmetric tensor power of degree $d-1$ of the defining representation; differentiating a unit-speed group translation contributes at most $d-1$ by the product rule and unitarity. Separate left and right endpoints can each be differentiated this way.

All three series tend to zero as $c\to\infty$, uniformly in $b$ for the nonconstant terms. Taking products on three links and averaging over rotations preserves this convergence. The normalized block kernel therefore approaches one uniformly with its first and mixed derivatives approaching zero. For a kernel lying between $1-\epsilon$ and $1+\epsilon$, the middle density has max-to-min ratio at most $((1+\epsilon)/(1-\epsilon))^2$ relative to product Haar. Comparing the variance about the Haar mean and the gradient integral with Haar gives $C\le ((1+\epsilon)/(1-\epsilon))^2/3$, since the product of unit three-spheres has Poincaré constant $1/3$. Hence $CM<1/2$ for sufficiently large fixed $c$, uniformly in $b$. The block estimate recovers order $1/b$ in microscopic time at large $b$. No analytic continuation from this fixed graph to a large spatial lattice is justified. Products over a growing number of links would spoil the uniform near-constant argument.

**Status after LIV.** The single-slab sufficient conditions now have a positive control (massive Gaussian modes), a negative control (vanishing infrared frequency), and a gauge-invariant example of a misleading rare pinned boundary with a repair at fixed graph size. The central physical estimates at uniform physical scales are open. Next LV should investigate whether spatial locality or gauge-adapted weighted gradients yield volume-uniform control after time blocking without assuming a gap. Use a scale with fixed physical meaning and separate order-one bulk coefficients from the averaged Hilbert–Schmidt bound. One possible direction is to use the product of the two conditional score maps instead of separate worst-case Poincaré and derivative norms. Maintain the thermal and phase interface checks.


## LV. Remove volume loss from the gap test in the purely kinetic model

For zero spatial coupling work on the full unprojected product and only then restrict to physical states, as in XXXIV. Let the number of spatial links be arbitrary. Use the SU(2) unit-sphere metric and block $n=\lceil 4(b+3/2)\rceil$ steps. In LIV each of the three one-link series is bounded by
\[
 \sum_{j\ge1}(j+1)^2 j^2(1/50)^j\le\frac{4/50}{1-9/50}=\frac4{41}<\frac1{10}.
\]
Here $e^4>50$ and the polynomial weight ratio is $(j+2)^2/j^2\le9$. The one-link kernel therefore has mixed log derivative bounded by $(1/10)/(9/10)+((1/10)/(9/10))^2=10/81$. The full mixed log derivative is block diagonal, giving the same operator norm $M$. The middle law is a product. Conditional variance decomposition gives its Poincaré constant bounded by the maximum of the link constants, $C\le121/243$. Consequently $q\le1210/19683<1/2$ uniformly in the link count. L gives a volume-independent bound on the gap on the full state space, which persists on the physical subspace because the leading vector is invariant. The full normalized trace bounds the physical trace from above. The squared Hilbert–Schmidt bound in LI still counts spatial links, so the trace estimate is not uniform in the spatial cutoff. This is a control calculation where the exact kinetic spectrum was already accessible. The argument does not control the full interacting product or imply that keeping unphysical sectors always helps.

**Target for LVI.** Seek an invariant, spatially local replacement for kinetic tensorization at nonzero spatial coupling or a direct bound on the conditional response. Target the two inputs separately. At fixed physical thickness the gap test requires operator control, while the trace estimate needs smoothing over high spatial frequencies. Check potential circularity against the work in L–LV. Distinguish weak isotropic coupling from the electric-dominated regime in XXXVI. No claimed resolution or novelty.


## LVI. Control the interacting thermal trace by retaining spatial modes

**Result and scope.** Use XXXIV with $G=SU(2)$ on a finite cubic spatial box or a cubic torus with side at least four. In this section $N$ counts spatial links. Use one time step as the unit, $b>0$, $s\ge 0$ and $m\ge2$. Let $A_{ij}$ count the spatial plaquettes containing both distinct links $i,j$ and $A_{ii}=0$. Write $\lambda_r$ for its eigenvalues, counted with multiplicity. Each row sum is at most 12. Set $d=\sqrt{12}$. Assume
\[
 2b+12s<d,\qquad
 \alpha_r=\operatorname{arcosh}\frac{d-s\lambda_r}{2b},\qquad
 \alpha_*=\operatorname{arcosh}\frac{d-12s}{2b}.
\]
For $T$ the **unprojected** transfer in XXXIV, let $p_0^{\rm full}$ be the vacuum probability in its trace at $2m$ steps. Use $p_0^{\rm phys}$ for the same quantity restricted to invariant states. Let $\mu$ denote the opposite-slice pair law for the full ring, with density $T^m(x,y)^2/\operatorname{Tr} T^{2m}$ in kernel notation, and $\nu$ the product of its marginals. Then
\[
\boxed{
 -\log p_0^{\rm phys}\ \le -\log p_0^{\rm full}
 \ \le I_\mu(X;Y)
 \ \le D_{\rm KL}(\mu\Vert\nu)+D_{\rm KL}(\nu\Vert\mu)
 \ \le d\sum_{r=1}^N\frac{1}{\sinh^2(m\alpha_r)} .
}\tag{56.1}
\]
In particular the physical transfer gap is at least $\alpha_*$, uniformly in the box. The proof retains the frequencies until after the two response matrices have been multiplied. Section F gives a scaling test on which replacing all $\alpha_r$ by $\alpha_*$ loses control of the trace. The lattice conclusion applies at small Wilson parameters. It does not provide a weak-coupling continuum trajectory.

**A. Local response of a tilted three-sphere.** Identify the group with unit quaternions, with chordal distance $\delta(u,v)=|u-v|$ in $\mathbb R^4$. A conditional single-link law is $\eta_h(du)\propto e^{h\cdot u}\,du$ with Haar reference. We need for every chordally 1-Lipschitz function $f$
\[
 |\eta_h f-\eta_{h'}f|\le |h-h'|/d . \tag{56.2}
\]
The ingredients below also occur in [Bhattacharjee et al., v6, Appendix I, Lemmas 175–176](https://hexagonmath.org/pdf/2610.00341v6#page=95). They are included to separate the self-contained constant from a sharper external estimate.

First the variance-to-intrinsic-gradient constant of $\eta_h$ is at most $1/3$. Put $\kappa=|h|$ and let $\theta$ be polar angle from the field axis. In the degree $l$ sector of the $S^2$ harmonics the nonnegative diffusion operator is
\[
 L_l=-\partial_\theta^2-(2\cot\theta-\kappa\sin\theta)\partial_\theta+
       l(l+1)\csc^2\theta.
\]
Its radial weight is $w=\sin^2\theta\,e^{\kappa\cos\theta}$. For $\psi=\sin\theta\,e^{-a\kappa\cos\theta}$,
\[
 \frac{(L_1+r\kappa\cos\theta)\psi}{\psi}
 =3+(1+r-5a)\kappa\cos\theta+a(1-a)\kappa^2\sin^2\theta.
\]
Take $a=(1+r)/5$ for $r=0,1$. The right side is at least 3. Indeed the quadratic form of $L_1+r\kappa\cos\theta$ on $v$ equals the integral of this quotient times $v^2 w$ plus $\int\psi^2|(v/\psi)'|^2w$. Integration by parts has zero endpoint term for smooth nonradial modes and derivatives of smooth radial modes, which vanish at least linearly at the poles. For $l\ge1$ use $r=0$ and $L_l\ge L_1$. For a nonconstant radial eigenfunction $u$ with eigenvalue $\xi$, differentiation gives $(L_1+\kappa\cos\theta)u'=\xi u'$, so use $r=1$. Smooth eigenfunction completeness on the compact weighted sphere gives the stated variance bound.

Second, every unit linear statistic has variance at most $1/4$. With $t=\cos\theta$, $a_0(\kappa)=\mathbb E t$, integration by parts in the tilted density proportional to $\sqrt{1-t^2}\,e^{\kappa t}$ gives $a_0/\kappa=(1-\mathbb E t^2)/3$ for $\kappa>0$. This is the variance in each transverse direction. It decreases from $1/4$ because $|t|$ is tilted by $\cosh(\kappa |t|)$ and the derivative of $\mathbb E t^2$ is the covariance of $|t|^2$ with the increasing function $|t|\tanh(\kappa |t|)$. Consequently $a_0'\le a_0/\kappa$. This bounds the axial variance, and axial symmetry eliminates mixed covariances. The case $\kappa=0$ follows from rotational symmetry.

The derivative of $\eta_h f$ along a unit field direction is the covariance of $f$ with that linear statistic. A chordally 1-Lipschitz function has intrinsic gradient norm at most one almost everywhere. Cauchy–Schwarz and the two estimates give $1/\sqrt{12}$. Integrating in the field proves (56.2).

**B. Conditional comparison.** On the full ring each site is a spatial link at one time. A temporal neighbor enters its field with coefficient $b$, and each shared spatial plaquette with coefficient $s$. Quaternion multiplication on either side by a fixed unit and inversion preserve chordal distance. Thus changing a partner changes a single staple by exactly the displacement of that partner. With time adjacency $A_{\rm time}$ put
\[
 C=(s I\otimes A+b A_{\rm time}\otimes I)/d,\qquad G=(I-C)^{-1}.
\]
The same definition works on a pinned path by deleting endpoint sites. Row sums of $C$ are strictly below one, and all principal restrictions have nonnegative inverse Green matrices by the Neumann series.

For clarity, if $U$ is a remaining set of unfixed sites and two exterior conditions change the one-site fields at the same interior configuration by at most $d\,e_i$, the corresponding expectations of a function $f$ differ by at most
\[
 \operatorname{Lip}(f)^\top (I-C_{UU})^{-1}e,
\]
where the Lipschitz constants vary one coordinate at a time. Indeed the random-scan conditional expectation $P$ on $n=|U|$ sites maps the Lipschitz vector componentwise below $[I-(I-C_{UU})/n]\operatorname{Lip}(f)$ by (56.2), the triangle inequality and symmetry of $C$. Changing just the exterior for a single scan changes its output by at most $\operatorname{Lip}(f)^\top e/n$. Telescope successive powers under the other stationary law, using stationarity for its own scan. The error at the last power vanishes because the Lipschitz vector decays geometrically, hence oscillation goes to zero on the finite product. The geometric sum proves the bound. This is the classical Dobrushin comparison argument, cf. [Rebeschini and van Handel](https://arxiv.org/abs/1308.4117).


**C. Reveal lemma for an entire pair of slices.** Let $X,Y$ be disjoint sets of sites in this ring. Suppose changing $x_i$ and $y_j$ separately gives a four-point mixed difference of $F(x,y)$ bounded absolutely by $B_{ij}\delta(x_i,x_i')\delta(y_j,y_j')$, with $B_{ij}\ge0$. It suffices to treat Lipschitz $F$. Write $\mu$ for the joint law on these sets and $\nu$ for the product law. Then
\[
 \left|\int F\,d(\mu-\nu)\right|
 \le\sum_{i\in X,j\in Y} B_{ij}G_{ij}. \tag{56.3}
\]
This estimates the difference on a general two-slice test, including a nonseparable log kernel.

Reveal all ring sites in any fixed order. At each stage take the expectation of $F$ under the product of the two conditional marginals given the revealed prefix, averaged over the prefix. Initially this is the product test and finally the joint test. Given a prefix, take two independent draws $z,z'$ of the next site $k$ conditional on that prefix. Write $\rho_z,\tau_z$ for the respective $X,Y$ marginals after revealing $z$. The expected increment conditional on the prefix is
\[
 \tfrac12\mathbb E_{z,z'}\int F\,d(\rho_z-\rho_{z'})\,d(\tau_z-\tau_{z'}).
\]
This follows by expanding the four terms and averaging out each draw.

Let $R$ be the remaining set just before revealing $k$ and $H=(I-C_{RR})^{-1}$ extended by zero off $R$. For $i\in R$ put $u_i=H_{ik}/H_{kk}$ and put $u_i=0$ off $R$. Then $u_k=1$ and on $U=R\setminus\{k\}$ the column equation gives $u_U=(I-C_{UU})^{-1}C_{Uk}$. By B, the change of either marginal acting on a Lipschitz test $g$ is bounded by $\delta(z,z')\sum_i u_i\operatorname{Lip}_i(g)$, including the direct effect at $k$. Apply this first on $Y$ to the difference made by changing $x_i$ in $F$. The resulting function $x\mapsto\int F(x,y)d(\tau_z-\tau_{z'})(y)$ has $i$-th Lipschitz constant at most $\delta(z,z')\sum_j B_{ij}u_j$. Apply the comparison again on $X$. Since the conditional draws are independent unit vectors, $\tfrac12\mathbb E\delta(z,z')^2=1-|\mathbb E z|^2\le1$. The absolute increment is bounded by $\sum B_{ij}u_i u_j$.

On deleting $k$, the extended Green matrix changes to $H'=H-H_{\cdot k}H_{k\cdot}/H_{kk}$ by the block inverse formula. Thus $H_{ij}-H'_{ij}=H_{kk}u_i u_j\ge u_i u_j$ entrywise, since $H_{kk}\ge1$. Summing the decreases from $G$ to zero proves (56.3). Keeping the changing principal inverse here avoids charging the same propagation path at every reveal.

**D. Two Green matrices.** Let $K_m(x,y)$ be the kernel of $T^m$ with pinned endpoint slices. The mixed differences of $\log K_m$ obey the bound in C with matrix
\[
 B=\frac{b^2}{d}\left[(I-C_{\rm path})^{-1}\right]_{1,m-1}
\]
where $C_{\rm path}$ is restricted to the $m-1$ interior slices and the displayed block has spatial indices. Endpoint-only factors cancel. To see the formula, interpolate the first interior field on link $i$ by the straight segment from $b x_i$ to $b x_i'$ in ambient space. The log derivative of the interior integral is the expectation of $b(x_i'-x_i)\cdot Z_{1,i}$. Changing $y_j$ changes the field at $(m-1,j)$ by $b\delta(y_j,y_j')$. Part B bounds the change of this expectation uniformly along the segment. Integrating proves the mixed bound, also for $m=2$.

Take $X,Y$ to be time slices $0,m$ in a ring of $2m$ steps. The opposite block $G_{0,m}$ and $B$ are symmetric functions of $A$. In its $r$-th eigenmode their eigenvalues are
\[
 B_r=b\,\frac{\sinh\alpha_r}{\sinh(m\alpha_r)},\qquad
 (G_{0,m})_r=\frac{d}{2b\sinh\alpha_r\,\sinh(m\alpha_r)}.
\]
Indeed after extracting $d$ the time matrix has diagonal $2b\cosh\alpha_r$ and adjacent entries $-b$. On the path its inverse column with source at $m-1$ equals $\sinh(j\alpha_r)/(b\sinh(m\alpha_r))$ for $1\le j\le m-1$. On the ring the column with source at zero equals $\cosh((m-j)\alpha_r)/(2b\sinh\alpha_r\sinh(m\alpha_r))$ for $0\le j<2m$. Substitution gives zero away from the source and one there, with periodic wrap on the ring.

**E. Information and spectrum.** Since $\log(d\mu/d\nu)$ equals $2\log K_m$ plus separate endpoint functions and a constant, its integral against $\mu-\nu$ is at most
\[
 2\sum_{ij} B_{ij}(G_{0,m})_{ij}
 =2\operatorname{Tr}(B G_{0,m})=d\sum_r \operatorname{csch}^2(m\alpha_r)
\]
by C and D. The integral is exactly the sum of the two relative entropies. The vacuum estimate XLVII holds for the full kernel. The strictly positive vacuum is gauge invariant by XXXIV, and restriction reduces the normalized trace. This proves (56.1) without assuming a vacuum wave function estimate.

At fixed box the right side is $O_N(e^{-2m\alpha_*})$. If $\rho$ is any eigenvalue ratio off the vacuum, $\log(1+|\rho|^{2m})\le-\log p_0^{\rm full}$. Use $\log(1+t)\ge t/2$ for $0\le t\le1$ and take $2m$-th roots. This gives $|\rho|\le e^{-\alpha_*}$, independent of $N$. The argument takes large time at each cutoff only for this eigenvalue statement. The finite-time bound (56.1) is separately available for the same-circle question.


**F. A spatial smoothing test.** On the spatial torus of side $n\ge4$, let $k$ denote a centered integer wave vector with $|k_i|\le n/2$. In this paragraph $n$ counts spatial sites in one direction. Each momentum has three link modes. For any of their adjacency eigenvalues $\lambda$,
\[
 12-\lambda\ \ge\ 4\sum_{i=1}^3\sin^2(\pi k_i/n). \tag{56.4}
\]
To verify this, let $P$ be the unsigned plaquette-by-link incidence matrix, so $A=P^*P-4I$. For a plaquette of orientation $ij$ its Fourier row has entries $1+e^{2\pi \mathrm i k_j/n}$ and $1+e^{2\pi \mathrm i k_i/n}$ in columns $i,j$. Write $x,y,z$ for the moduli of the three corresponding one-direction factors, with $x$ associated to the selected row of $P^*P$. Its absolute row sum is at most $y^2+z^2+x(y+z)$. The deficit from 16 is at least $(4-x^2)+(4-y^2)+(4-z^2)$ since $4+x^2-x(y+z)\ge(x-2)^2$. This proves (56.4).

Suppose along a family within the comparison region that $s/b\ge\eta>0$, $m/n\ge\tau>0$ and $m\alpha_*\ge c>0$. Then the right side of (56.1) is bounded independently of $n$, even if $\alpha_*\to0$. Indeed
\[
 \sinh^2(\alpha_r/2)\ge (s/b)\sum_i\sin^2(\pi k_i/n)\ge 4\eta |k|^2/n^2 .
\]
Concavity of $\operatorname{arsinh}$ on the positive half-line and $|k|/n\le\sqrt3/2<1$ imply $m\alpha_r\ge 2\tau\operatorname{arsinh}(2\sqrt\eta)|k|=:a|k|$. It is also at least $c$. Thus the bound in (56.1) is at most
\[
 \frac{12d\,e^{-c}}{(1-e^{-2c})^2}\sum_{k\in\mathbb Z^3}e^{-a|k|}<\infty
\]
using $2m\alpha_r\ge c+a|k|$. For example choose $m=n$, $b=s=d/(12+2\cosh(c/n))$. Then $\alpha_*=c/n$. Using only $\alpha_*$ in (56.1) would give $3dn^3/\sinh^2 c$, which diverges. This example approaches a boundary of our sufficient test. It provides no evidence that the true correlation length diverges there or that a nontrivial continuum theory results.

**G. A sharp obstruction for this choice of coordinates.** All of B–F use only (56.2) for the local constant. [Theorem 178 in the same preprint](https://hexagonmath.org/pdf/2610.00341v6#page=96) states the sharp chordal bound $1/4$. Taking it as an external input permits $d=4$ throughout, giving $b=s<2/7$. The self-contained proof here gives $b=s<\sqrt{12}/14$. The preprint reports other tests up to $0.351$ using a different gauge and plaquette blocks. We do not claim an improvement of the isotropic threshold, priority for the local estimates, or verification of the entire preprint.

The ceiling $2b+12s<4$ is intrinsic to a uniform nonnegative single-link influence matrix in these temporal-gauge coordinates on the torus. At an interior site fix the two temporal neighbors opposite each other. Make two spatial staples equal to $+1$ and two equal to $-1$. This can be done by central signs on their disjoint three-link paths. The field at this site vanishes. At zero field the derivative of the single-link mean with respect to the field is $\operatorname{Cov}_{\rm Haar}(u)=I_4/4$. Moving any one partner infinitesimally moves the field by $b$ or $s$ times the chordal displacement to first order. A unit linear statistic aligned with that displacement is chordally 1-Lipschitz. Hence the corresponding comparison entries must be at least $b/4$ or $s/4$. Each row must dominate the row of $(s I\otimes A+b A_{\rm ring}\otimes I)/4$. The constant vector gives a spectral radius lower bound $(12s+2b)/4$. No choice of positive diagonal reweighting changes that radius. The adverse exterior can be chosen separately for each row, since the comparison requires a supremum over all exteriors. This obstruction does not apply to a multi-link update or to an averaged response inequality.

**Verification and remaining obligations.** WilsonSphere.lean passed Lean 4.33.0-rc1 with the six listed theorems depending only on the standard axioms printed there. It checks the trial-function algebra after differentiation, its lower bound, the scalar reveal inequality, the mode product, the spatial row bound and the periodic source identity. It does not formalize probability, the continuum limit or the full lattice proof. Independent rational arithmetic spot checks compared direct inverses with the mode formulas at $m=2,\ldots,9$, $b\in\{1/5,3/4\}$ and $e^{-\alpha}\in\{1/3,7/8,99/100\}$ with $d=4$. All 48 passed. On the five-site comparison matrix with $C_{ii}=0$, $C_{ij}=(1+i+j)/32$ for distinct indices numbered 0 through 4, all 120 orders satisfied $\sum_k u^{(k)}(u^{(k)})^\top\le G$ entrywise in exact rational arithmetic.

**Target for LVII.** Try replacing the single-link comparison in B and C by block conditional responses while keeping the mixed log-kernel estimate and the summable mode product. First determine when the Schur decrease still bounds the cost of revealing an entire block, accounting for the squared diameter or variance of a block and the choice of metric. A mere grouping of the old Neumann series cannot fix the spectral-radius obstruction in G. The real target is a nonperturbative response estimate compatible with the weak-coupling cutoff sequence and the reconstruction hypotheses of XLVI. The Yang–Mills mass gap remains open in this investigation.


## LVII. Temporal pairs exceed the one-link ceiling and reveal a limit of time blocking

**What changes.** Resample the two values of a spatial link at consecutive times together. The effective single-link marginal after integrating the other member of the pair is a small, explicitly bounded perturbation of a tilted sphere. Estimating that perturbation directly gives a strict gain over summing the repeated single-link influences. The comparison still controls the information between whole slices. A separate free-chain calculation bounds what any length of temporal block can achieve with the same form of comparison.

### A. Statement

Keep the finite-box SU(2) conventions of XXXIV and LVI. In particular the plaquette weight uses half the real fundamental trace, $b$ in the temporal direction and $s$ in the spatial directions. Assume
\[
  0<b\le\tfrac12,\qquad s\ge0,\qquad H=b+4s\le\tfrac32.
\]
Define the following scalar constants, with $p$ a response bound, unrelated to $p_0$.
\[
 r=b/4,\quad \epsilon=b^2H^2/96,\quad p=\tfrac14+\tfrac3{10}\epsilon,
 \qquad D=\frac{1}{p(1-r^2)},\quad c=rD.
\]
Assume $12s+2c<D$. Use the spatial adjacency $A$ of LVI with eigenvalues $\lambda_j$. Define
\[
 \gamma_j=\operatorname{arcosh}\frac{D-s\lambda_j}{2c},
 \qquad \gamma_*=\operatorname{arcosh}\frac{D-12s}{2c}.
\]
For odd $m\ge3$ on the ring of $2m$ steps the opposite-slice law of the full transfer satisfies
\[
 \boxed{
 -\log p_0^{\rm phys}(2m)
 \le I(X;Y)
 \le \frac{b^2}{p r c^2}\sum_j\operatorname{csch}^2(m\gamma_j).
 }\tag{57.1}
\]
In particular the physical transfer gap is at least $\gamma_*$ in lattice time units uniformly over spatial boxes. For even $m\ge4$ the vacuum bound alone follows with $m-1$ on the right by monotonicity of the vacuum-normalized trace. We make no claim here that mutual information is monotone in the length of the ring.

**Strict example.** At $b=s=179/625=0.2864$, $14b>4$, while $D>4$ and $(D-12s)/(2c)>800/799$. Thus $\gamma_*>1/20$ since $\cosh(1/20)\le(1-1/800)^{-1}$ by its power series. This is a gain over the one-link ceiling $2/7$ in LVI.G. It is a small gain in this method. [Bhattacharjee et al., v6](https://hexagonmath.org/pdf/2610.00341v6) report an isotropic test reaching $0.351$ using forest gauge and spatial plaquette blocks. Their Theorem 178 and Lemma 179 are the precedents for the sharp chordal inequality and the ball extension argument below. The proof below checks the local estimate only in the field range used here. We make no priority or best-threshold claim.

### B. A local certificate for the sharp quarter

For the law $\eta_h$ of LVI.A and a chordally 1-Lipschitz $f$, the bound needed here is
\[
 |\operatorname{Cov}_{\eta_h}(f,v\cdot x)|\le\tfrac14
 \quad (|h|\le 2,\ |v|=1). \tag{57.2}
\]
The argument in this subsection uses the finite rational certificate in WilsonPairs.py. Write $h=t e_1$ by rotation, $\sigma$ for uniform probability on $S^3$ and $Z(t)=\int e^{tx_1}d\sigma$. For a mean-zero analytic density $w$ relative to $\sigma$, let $w_j$ be its degree-$j$ spherical harmonics and put $Q(w)=\sum_{j\ge1}\|w_j\|_2^2/j$. Extend $f$ to the unit ball by the infimum of its boundary values plus Euclidean distance. This extension is 1-Lipschitz. The harmonic function with normal derivative $w$ has expansion $\sum_{j\ge1}\rho^jw_j/j$ at radius $\rho$. Its Dirichlet energy divided by sphere area is $Q(w)$. Green's formula and Cauchy–Schwarz therefore give $|\int f w\,d\sigma|\le\sqrt{Q(w)}/2$, since ball volume divided by sphere area is $1/4$. One can first apply this to finite partial sums, then pass to the $L^2$ limit on the boundary.

Use $w=(v\cdot(x-\mathbb E_{\eta_h}x))e^{tx_1}/Z(t)$. The axial and transverse densities are orthogonal in each harmonic degree by reflection, and all transverse choices are equivalent by rotation. It suffices to check $Q\le1/4$ for $v=e_1,e_2$. Put $U(t)=\int x_2^2 e^{tx_1}d\sigma=Z'(t)/t$ with its continuous value at zero, from LVI.A. Unmarked functions below are evaluated at $t$.

For $v=e_2$, the full squared norm, the degree-one squared norm and the degree-two squared norm of $w$ are respectively
\[
 U(2t)/Z^2,\qquad 4U^2/Z^2,\qquad 24(U')^2/Z^2 .
\]
Indeed the only contributing first and second harmonics are proportional to $x_2$ and $x_1 x_2$, whose Haar squared norms are $1/4$ and $1/24$. Bound all remaining weights in $Q$ by $1/3$. For $v=e_1$, the full squared norm is
\[
 [Z''(2t)Z^2-2Z'Z'(2t)Z+(Z')^2 Z(2t)]/Z^4
\]
and the degree-one norm squared is $4(Z''Z-(Z')^2)^2/Z^4$. Bound the remaining weights by $1/2$. Clearing denominators, it is sufficient that both of the following are nonnegative.
\[
\begin{aligned}
 R_T&=Z^2-\tfrac43 U(2t)-\tfrac{32}3 U^2-16(U')^2,\\
 R_A&=Z^4-2[Z''(2t)Z^2-2Z'Z'(2t)Z+(Z')^2 Z(2t)]\\
    &\hspace{2em}-8[Z''Z-(Z')^2]^2 .
\end{aligned}
\]

**Reproducible finite arithmetic.** The spherical moment series is $Z(t)=\sum_{i\ge0}t^{2i}/(4^i i!(i+1)!)$, obtained by integrating the density proportional to $\sqrt{1-x_1^2}$. Truncate the two residuals through degree 30 after taking derivatives. The first nonzero coefficients are $[t^4]R_T=1/1728$ and $[t^2]R_A=1/8$. For either residual, with first degree $k$, the sum of $\max(0,-[t^j]R)2^{j-k}$ for $k<j\le30$ is below $10^{-6}$ by exact convolution. All odd coefficients vanish. Each coefficient of degree $j$ of $Z,Z',Z'',U,U'$ is bounded in absolute value by $1/j!$ from its defining spherical integral. Thus each residual has coefficient bound $41\cdot4^j/j!$ by multiplying the exponential majorants. For $0\le t\le2$ the omitted absolute tail is bounded by
\[
 (t/2)^k \frac{41\cdot 8^{32}}{32! (1-8/33)} < (t/2)^k/50000
\]
for $t>0$, with zero tail at zero. Consequently $R_T\ge t^4/1800$ and $R_A\ge t^2/9$. This proves (57.2) on the required ball, including oblique directions. Integrating along a straight segment gives the corresponding $1/4$ bound on changes of expectation with the field.


### C. Integrate one member of the pair before estimating sensitivity

For a pair at adjacent times the conditional density with respect to two Haar measures is proportional to
\[
 \exp(b\,x\cdot y+h\cdot x+k\cdot y),\qquad |h|,|k|\le H .
\]
There is one exterior bond per member along time and at most four spatial staples. Integrating out $y$ gives a density for $x$ proportional to $e^{h\cdot x}Z(|k+bx|)$. Let $F(z)=\log Z(\sqrt z)$. Then
\[
  0\le F'(z)\le\tfrac18,\qquad -\tfrac1{192}\le F''(z)\le0 \quad(z\ge0).
\]
Indeed give integer $j\ge0$ weights proportional to $z^j/(4^j j!(j+1)!)$. The derivative $F'$ equals the expectation of $a_j=1/[4(j+2)]$, decreasing with $z$ by the covariance of $j$ with $a_j$. The second derivative of $Z(\sqrt z)$ with respect to $z$, divided by $Z(\sqrt z)$, is the expectation of $1/[16(j+2)(j+3)]\ge(2/3)a_j^2$. Jensen gives $F''\ge-(F')^2/3$. Use continuity at zero.

Linearize $F$ at $z_0=|k|^2+b^2$. On the unit sphere the remainder $R(x)$ satisfies
\[
 -\epsilon\le R(x)=F(z_0+2b k\cdot x)-F(z_0)-2bF'(z_0)k\cdot x\le0 .
\]
The marginal is the tilted sphere with field $\widehat h=h+2bF'(z_0)k$ further weighted by $e^R$. Here $|\widehat h|\le H(1+b/4)<2$ and $|k+bx|\le H+b\le2$.

For a chordally 1-Lipschitz function $g$ and a unit linear statistic $l$, interpolate the residual by $e^{uR}$, $0\le u\le1$. The derivative of their covariance under this interpolation is
\[
 \mathbb E_u[(g-\mathbb E_u g)(l-\mathbb E_u l)(R-\mathbb E_u R)].
\]
Its absolute value is at most $\epsilon e^\epsilon/\sqrt{12}$. Indeed the density ratio to the base tilted sphere is at most $e^\epsilon$, so each variance increases by at most that factor by testing about the old mean. The base variance bounds in LVI.A are $1/3$ and $1/4$. Since $\epsilon\le3/512<1/100$ and $e^\epsilon\le(1-\epsilon)^{-1}$, $e^\epsilon/\sqrt{12}<3/10$. By B, this gives the marginal covariance bound $p$.

For a two-coordinate test with separate chordal Lipschitz constants $(L_x,L_y)$, integrating $y$ conditional on $x$ gives a function with Lipschitz constant at most $L_x+rL_y$ by (57.2). Differentiating in $h$ uses only the covariance of this function with a unit linear statistic of $x$. Interchanging the variables handles differentiation in $k$. Hence the change of expectation along straight field segments is at most
\[
 (L_x,L_y)P\binom{|\Delta h|}{|\Delta k|},
 \quad P=p\begin{pmatrix}1&r\\r&1\end{pmatrix},
 \quad P^{-1}=D\begin{pmatrix}1&-r\\-r&1\end{pmatrix}. \tag{57.3}
\]
The single-link geometric series would have diagonal $1/[4(1-r^2)]$ in $P$. Here $p(1-r^2)<1/4$ since $p\le1/4+9b^2/1280$ and $r^2=b^2/16$. In particular $D>4$ and $c>b$. This is where independent treatment of the internal bond is avoided.

### D. Comparison and the cost of revealing a pair

Pair consecutive times separately for each spatial link, using the same pairing for all links. On the ring there are $2m$ sites per column. On a pinned path with $m$ odd, pair the $m-1$ interior sites. Use $\mathcal P$ block diagonal with blocks $P$. Let $J$ be the symmetric matrix assigning $sA$ within each slice and $b$ between temporal neighbors **outside** each pair, zero otherwise. The field displacement is bounded componentwise by $J$ times the spin displacement. Put
\[
 Q=\mathcal P^{-1}-J,\qquad G=Q^{-1}.
\]
The row sums of $\mathcal P J$ and $J\mathcal P$ are at most $p(1+r)(12s+b)<1$, because $1/[p(1+r)]=D-c$ and $12s+2c<D$. The same estimates hold after deleting any collection of whole pairs.

For a vector $e$ of additional field displacements, the change of expectation of a test with coordinate Lipschitz vector $L$ is at most $L^\top G e$. To prove it, resample a pair uniformly out of $q$ pairs. By (57.3) the Lipschitz vector after one scan is bounded above by $[I-(I-J\mathcal P)/q]L$, and the change of that scan due to exterior fields is at most $L^\top\mathcal P e/q$. Telescoping as in LVI.B gives the bound since $(I-\mathcal P J)^{-1}\mathcal P=G$. In particular $G\ge\mathcal P$ entrywise by the Neumann series. This argument applies to arbitrary additional fields as long as all interpolated conditional fields remain within the stated ball.

For a mixed test with coefficient matrix $B$ as in LVI.C, the pair version of the reveal lemma is
\[
 \left|\int f\,d(\mu-\nu)\right|
 \le\frac1{pr}\sum_{i\in X,j\in Y}B_{ij}G_{ij}. \tag{57.4}
\]
Here is the accounting for a reveal. Before revealing pair $E$ let $W$ be the current inverse on remaining sites, extended by zero outside. Write $U=W_{\cdot E} W_{EE}^{-1}$. It is the identity on $E$, zero on previously revealed sites, and equals $Q_{VV}^{-1}J_{VE}$ on the other remaining sites $V$ by the block column equation. Thus $U$ is entrywise nonnegative. The sensitivity to changing the revealed pair by the two chordal distances $\delta$ is bounded by $L^\top U\delta$.

Use the same two independent conditional draws of the revealed variable as in LVI.C, now of a pair. Each coordinate satisfies $\mathbb E\delta_a^2/2\le1$ even when the two members are dependent. Hence $\mathbb E\delta_a\delta_b/2\le1$. The double application of the marginal comparison bounds the reveal cost for entry $ij$ by $B_{ij}(U\mathbf 1)_i(U\mathbf 1)_j$. Deleting this pair decreases $W$ by $UW_{EE}U^\top$. Every entry of $W_{EE}$ is at least $pr$, because $W_{EE}\ge P$ entrywise. The decrease therefore pays at least $pr(U\mathbf 1)_i(U\mathbf 1)_j$. Telescoping proves (57.4). The factor $1/(pr)$ is a real prefactor cost of this proof. It is independent of the spatial volume at fixed $b>0$ and diverges as $b\downarrow0$.


### E. Return to the spatial modes

In $Q$ the temporal off-diagonals are $-c$ inside a pair and $-b$ across pairs. Replace all of them by $-c$ and denote the inverse by $\bar G$. The entrywise comparison $0\le G\le\bar G$ follows from the Neumann expansions about $D I$ since $c>b$ and $12s+2c<D$. This replacement is conservative and restores translation symmetry. With the path and ring inverses distinguished by superscripts, the mixed difference of $\log K_m$ is bounded as in LVI.D by
\[
 B=b^2\bar G^{\rm path}_{1,m-1}.
\]
The interpolation changes one exterior field by a straight segment, so the bound $H$ on the conditional fields still holds. In (57.4) bound the opposite block by $\bar G^{\rm ring}_{0,m}$. The two spatial matrices in this estimate have eigenvalues
\[
 B_j=\frac{b^2}{c}\frac{\sinh\gamma_j}{\sinh(m\gamma_j)},\qquad
 (\bar G^{\rm ring}_{0,m})_j
 =\frac{1}{2c\sinh\gamma_j\,\sinh(m\gamma_j)}
\]
by the two elementary time recurrences of LVI.D. Apply the reveal lemma to twice the log kernel, with separate endpoint functions canceled by equal marginals. The sum of relative entropies is at most $2\operatorname{Tr}(B\bar G^{\rm ring}_{0,m})/(pr)$. This proves (57.1) by XLVII. The eigenvalue argument in LVI.E requires only an unbounded sequence of odd $m$ at each fixed volume. LVI.F carries over with $s/c$ in the dispersion estimate, $\gamma_*$ in place of $\alpha_*$ and the prefactor $b^2/(prc^2)$ in place of $d$, provided this prefactor stays bounded for the family under consideration.

### F. Why longer time blocks alone have little room

This is an obstruction for a specified sufficient test. Take an isotropic torus $b=s=\beta>0$. Partition each time column into paths of arbitrary positive lengths, with every temporal bond between paths treated as an exterior edge. Consider **field response matrices** as in (57.3) that are nonnegative, bound each coordinate test under independent perturbations of the local fields at least in a neighborhood of zero, and are composed with the unsigned external interaction matrix $J$ of D. The proposed contraction test requires $\rho(\mathcal P J)<1$. No claim is made about other metrics, joint cancellations of exterior changes, gauge projection, or blocks that contain spatial neighbors.

At zero external fields a length-$L$ path is a Haar-started chain of rotationally invariant transitions. Put $a=Z'(\beta)/Z(\beta)$. It has $0<a<1$ and $\mathbb E[x_{j+1}\mid x_j]=a x_j$. Thus for any unit vector $v$, the derivative of the mean $v\cdot x_i$ in the direction $v$ of field $j$ is $a^{|i-j|}/4$, by the covariance formula and Haar variance. Any allowed response matrix on this block must dominate this matrix entrywise.

For $L=2$ the row sums in the lower comparison are $13\beta(1+a)/4$ since each member has one external temporal neighbor. Thus the pair test fails at $\beta=0.2875$ and above. For all lengths write $x=a^{i-1}, y=a^{L-i}$. The $i$-th row sum of the full comparison is at least
\[
 3\beta\,\frac{1+a-a(x+y)}{1-a}
   +\frac{\beta}{4}(x+y). \tag{57.5}
\]
The first term sums the twelve external spatial partners at every position along the path. The second counts the two exterior time bonds, including both when $L=1$. Since $a\le\beta/4$ by LVI.A, if $3\beta(1+a)\ge1-a$, this expression is at least
\[
 1-\frac{a(x+y)}{1+a}+\frac{\beta}{4}(x+y)\ge 1 .
\]
Here the coefficient of $3\beta$ is nonnegative. This lower bound is uniform over all lengths and time partitions. Applying the matrix to the all-ones vector gives spectral radius at least one.

To check the thresholds without a Bessel evaluation, $a\ge \beta/(4+\beta^2/6)$. Indeed in $(4+\beta^2/6)Z'(\beta)/\beta-Z(\beta)$ the coefficient of $\beta^{2j}$ divided by the corresponding coefficient of $Z$ is $j/3-j/(j+2)\ge0$ for integer $j\ge0$. Substitution gives $3\beta(1+a)>1-a$ at $\beta=2887/10000$ and the pair inequality stated above at $2875/10000$. Both failures persist as $\beta$ increases because $a'=\mathrm{Var}_{\eta_{\beta e_1}}(x_1)>0$.

**Whole periodic columns.** For the same separate-field test, putting a full periodic time column in one block also fails for all sufficiently large temporal circumferences at fixed $\beta\ge0.2887$. At zero field every covariance of $v\cdot x$ with itself at a time separation $j$ on a circle of length $T$ is nonnegative. It equals $\operatorname{Tr}(M_f K^j M_f K^{T-j})/\operatorname{Tr}(K^T)$ for $f(x)=v\cdot x$, since the mean vanishes. Here $K$ is the normalized free one-link convolution and $M_f$ denotes multiplication. Nonnegativity follows from the squared Hilbert–Schmidt norm of $K^{j/2}M_f K^{(T-j)/2}$ by XXXIV. For fixed $j$ as $T$ grows the covariance tends to $a^j/4$ by convergence of the free convolution to its constant mode. This convergence holds in trace norm for the long factor since the compact positive free operator has simple top eigenvalue one, a smaller second eigenvalue and square-summable eigenvalues. Sum the central term and any fixed number of neighbors on both sides. The liminf of the lower row sum is at least $3\beta(1+a)/(1-a)>1$. A finite number of terms already gives a strict violation for large $T$. Thus even mixing path and whole-column updates in a disjoint partition does not restore this test in long time.

### G. Verification, limitations and continuation

- WilsonPairs.py uses rational arithmetic for the two Taylor certificates, strict isotropic example and threshold substitutions. It also checked 40 inverse comparisons across four odd half lengths and five spatial eigenvalue parameters, and the Schur payment for all 24 reveal orders of a four-pair ring. The matrix examples are consistency checks. The proofs in D and E operate at arbitrary finite volume.
- WilsonPairs.lean compiled with Lean 4.33.0-rc1. Seven scalar statements cover the moment inequality, curvature, inverse pair, Schur payment, strict example, arbitrary-length row bound and numerical threshold substitutions. Printed axioms were propext, Classical.choice and Quot.sound. The analytic argument and the Python coefficient calculation have not been formalized in Lean.
- The strict lattice example is a check that the transformation changes the contraction region. It does not approach the weak-coupling limit. The comparison has retained the mode sum at a cost, and the lower bound on the unsigned time-block response shows why extrapolation along that direction is insufficient. No proof of a continuum mass gap follows.

**Target for LVIII.** Change the spatial part of the comparison. A useful first test is a block containing genuinely interacting spatial neighbors. Derive its conditional law including plaquette products and the actual correlations of the exterior staples. Test whether joint exterior response can beat the separate-field lower bound in F or whether a change of gauge or signed response is necessary. Track the block Schur cost and the spatial dispersion simultaneously. Compare against existing plaquette-block work and distinguish a gain over this particular procedure from a gain over published or preprint thresholds. Preserve XLVI's continuum obligations.


## LVIII. Spatial plaquette blocks with all four links active

**Claim and scope.** In the unprojected SU(2) transfer of XXXIV take an even cubic spatial torus of side $n\ge4$, with one orientation per spatial link. Time has either pinned ends or an even circle of $2m$ steps, $m\ge2$. Keep the physical invariant restriction for the spectral conclusion. In particular, no independently gauge-projected ring measure is substituted in an intermediate conditional. Write $b,s>0$ for the temporal and spatial Wilson coefficients. The following is a finite-lattice proof argument. It uses the chordal sphere estimate (57.2) and the variance estimate LVI.A.

Set
\[
 H=3s+2b,\quad r=s/4,\quad e=s^2H^2/96,\quad p=1/4+3e/10,\quad
 c=p\,sH/4+6e/5.
\]
Assume $H+s\le2$, $H(1+r)\le2$, $e\le1/100$, $2c<1$. Define
\[
 d_0=\frac{p(1-c)}{(1+c)(1-2c)},\quad
 d_1=\frac{pc}{(1+c)(1-2c)},\quad
 v=d_0,\quad u=\frac{2d_1+r(d_0+2d_1)}3,\quad
 K=v+3u=\frac{p(1+r)}{1-2c}.
\]
Require $0<u<v$ and $(9s+2b)K<1$. Then the physical transfer gap in lattice units satisfies
\[
 \boxed{-\log(\lambda_1/\lambda_0)\ \ge\
 \alpha_*=\operatorname{arcosh}\frac{K^{-1}-9s}{2b}.}\tag{58.1}
\]
More precisely the full opposite-slice information and the physical vacuum probability obey
\[
 -\log p_0^{\rm phys}(2m)\le I_{\rm full}(X;Y)
 \le \frac1u\sum_j\operatorname{csch}^2(m\alpha_j). \tag{58.2}
\]
The spatial spectrum used here is given in D. The bound holds for every integer $m\ge2$.

**Strict example.** At $b=s=313/1000$, the contraction factor $11sK$ is $76015047388801337/76153836379813330<1$, $1/u<78$, and $\cosh\alpha_*>1/(1-0.14^2/2)$. The positive series of cosh gives $\alpha_*>0.14$. This exceeds the range allowed by the time-only comparison of LVII.F. The gain concerns the method and the thermal estimate. It does not imply an improved threshold over the literature.

### A. A tiling and its exterior fields

In coordinates $x,y,z$ select the positive elementary faces with the following parities of their lower corner. For $xy$ take $(x,y)=(0,0)$ modulo two, for $yz$ take $(y,z)=(1,0)$ and for $zx$ take $(z,x)=(1,1)$. At fixed even $x$, every positive $x$-link belongs to exactly one selected $xy$ face, and at odd $x$ to one selected $zx$ face. For $y$ the split is even in $xy$ and odd in $yz$, and for $z$ even in $yz$ and odd in $zx$. Thus each spatial slice is partitioned into disjoint four-link blocks. Repeat at every time.

Any distinct elementary faces share at most one link. Orient the four block variables along the loop by inverting when needed. The exact conditional law is
\[
  \mathrm{const}\cdot \exp\left(s\,\operatorname{Re}(x_1x_2x_3x_4)
                   +\sum_{i=1}^4 h_i\cdot x_i\right)\prod_i d\sigma(x_i)
\]
where the real part is quaternion scalar part. Each $h_i$ sums three exterior spatial staples and two exterior temporal neighbors after isometries, hence $|h_i|\le H$. The other three links of each exterior spatial staple contribute three possible displacements, giving nine spatial entries per block member. Some exterior variables change two of the four fields. Counting incidences with multiplicity bounds the displacement by the triangle inequality. LIX examines the actual correlated changes.

### B. The local response after integrating just one link

Change only field $h_i$, and choose any one of the other three links, say $l$, for integration. Its integral contributes $Z(|h_l+s q|)$, where $q$ is the conjugated, cyclically ordered product of the three retained variables. Fix two retained variables, leaving $x$ as the remaining one. The marginal conditional log weight of $x$ is, up to a constant,
\[
 h_x\cdot x+F(z_0+2s\,g\cdot x),\quad
 z_0=|h_l|^2+s^2,\quad F(z)=\log Z(\sqrt z).
\]
Here $g$ is an isometric transform of $h_l$ and $|\Delta g|\le H\delta$ when one of those two retained variables moves chordal distance $\delta$. This follows from multiplication by unit quaternions and conjugation. Interpolate $g$ by a segment of norm at most $|h_l|$ with $z_0$ **fixed**. The argument of $F$ stays nonnegative.

By LVII.C the Taylor remainder after the linear term lies in $[-e,0]$ and the base field has norm at most $H(1+r)$. The covariance of a chordally 1-Lipschitz test with a unit linear statistic is bounded by $p$, by the residual interpolation proof there. This gives the coefficient $p$ for perturbing $h_x$. To vary $g$, differentiate the log weight along the segment. The linear score $2sF'(z_0)\Delta g\cdot x$ has covariance bounded by $ps|\Delta g|/4$. The rest of the score has absolute value at most $s^2 H|\Delta g|/48$ since $|F''|\le1/192$. The standard deviation of the test is at most $\sqrt{\exp(e)/3}<3/5$, using LVI.A and density comparison. Cauchy–Schwarz thus gives total change at most
\[
  \left(psH/4+s^2H^2/80\right)\delta=c\delta .
\]
This estimate controls each of the two neighbors of a retained link.

Let $A_3$ be the off-diagonal ones matrix of size three. Conditional comparison on the three retained links gives sensitivity to field $i$ bounded by column $i$ of $p(I-c A_3)^{-1}$, with diagonal $d_0$ and off-diagonal $d_1$. This follows by random-scan telescoping as in LVI.B since $2c<1$. Integrating a general four-link test first over link $l$ increases each retained Lipschitz coefficient $L_j$ by at most $rL_l$ by (57.2), since $|h_l+s q|\le2$. The field of the eliminated link is fixed throughout that comparison. Thus the coefficient paid at $l$ is $r(d_0+2d_1)$. Average the three upper bounds from choosing $l\ne i$. For a general field change telescope one field at a time. The final bound on the change of expectation is
\[
 L^\top P |\Delta h|,\qquad P=(v-u)I+u\mathbf1\mathbf1^\top ,
\]
with field lengths taken coordinatewise. This averaging is over three inequalities for the same integral, with no commutation of noncommuting group elements.


### C. Reveal cost and spatial matrix

Let $A$ be the spatial adjacency of LVI, $B$ the adjacency of the selected cliques $K_4$ (zero diagonal), $J$ the temporal bonds of weight $b$ plus $s(A-B)$ at every time. Write $\mathcal P$ for the direct sum of the four-link matrices. Row sums of both $J\mathcal P$ and $\mathcal P J$ are bounded by $(9s+2b)K<1$, preserved under deletion of entire blocks. Thus the random-scan argument of LVII.D gives the field comparison matrix
\[
 G=(\mathcal P^{-1}-J)^{-1}=(I-\mathcal P J)^{-1}\mathcal P.
\]
The same argument applies on pinned interiors. The conditional score terms need only be controlled for the endpoints being compared and for the field segments of B. The positive series implies $G\ge\mathcal P$ entrywise.

For a reveal of a block $E$, let $W$ denote the inverse on the current unrevealed set and $U=W_{\cdot E}W_{EE}^{-1}$. The block equation shows $U$ is nonnegative as in LVII.D. With two independent conditional draws of that block, half the expected product of any two chordal displacements is at most one by Cauchy–Schwarz. The Schur decrease $UW_{EE}U^\top$ dominates $u(U\mathbf1)(U\mathbf1)^\top$ entrywise. Summing over the reveals therefore bounds the absolute joint-minus-product expectation of a test with mixed coefficients $R_{ij}$ on opposite slices by $\sum_{i,j}R_{ij}G_{ij}/u$. This step would be unjustified if the four members were charged as independent draws within one block.

### D. Retain dispersion without simultaneous spatial diagonalization

Put $w=u/((v-u)K)$, $D=1/(v-u)-w$. Then $P^{-1}$ has diagonal $D$ and off-diagonal $-w$. The time diagonal of $G^{-1}$ is $DI-M$, with $M=s(A-B)+wB$. The time off-diagonals are $-bI$. The largest eigenvalue of $M$ is $9s+3w$ by constant row sum and nonnegativity. For its eigenvalues $\mu_j$, put $\cosh\alpha_j=(D-\mu_j)/(2b)$. Then $\min\alpha_j=\alpha_*$ since $D-3w=1/K$.

As in LVI.D the mixed differences of the log of the pinned half-circle kernel are bounded by $b^2 G^{\rm path}_{1,m-1}$ by ambient field interpolation. The spatial eigenvalues of this matrix and the opposite ring block $G^{\rm ring}_{0,m}$ are, respectively,
\[
 b\frac{\sinh\alpha_j}{\sinh(m\alpha_j)},\qquad
 \frac{1}{2b\sinh\alpha_j\sinh(m\alpha_j)} .
\]
Both are functions of the same $M$. Apply C to twice the log kernel as in LVI.E. Twice the trace of the product divided by $u$ bounds the sum of relative entropies, giving (58.2) by XLVII. The full vacuum is invariant and the physical restriction reduces the normalized trace. Taking roots as $m\to\infty$ at each fixed box gives (58.1).

The tiling breaks one-site translation symmetry. Comparing graph Laplacians in quadratic-form order gives
\[
 (9s+3w)I-M=s[9I-(A-B)]+w[3I-B]
 \ \succeq\ \min(s,w)(12I-A).
\]
Indeed both brackets are positive semidefinite by summing squared edge differences. By min–max the increasingly ordered eigenvalue deficits dominate the ordered comparison deficits. One may therefore bound the sum in (58.2) using LVI.F with $\min(s,w)/b$ in place of $s/b$. No equality of eigenvectors of $M$ and $A$ is needed. Uniform summability in that scaling test still requires its lower bounds on aspect ratio and scaled gap, and bounded $1/u$. This estimate is confined to the indicated even tori.

## LIX. An obstruction even for jointly changing the exterior of a plaquette

**Two tests.** Take $b=s=\beta$ on the same torus, time circumference at least four. First suppose a nonnegative block response matrix bounds independent changes of fields as in LVIII.B. At zero fields any three block members are independent Haar variables. The product $x_1x_2x_3x_4$ has tilted law with mean scalar part $a=Z'(\beta)/Z(\beta)$. Conditional on $x_1$, the mean of $\overline{x_2x_3x_4}$ is $a x_1$, by Haar change of variables. For any unit $z$ the test
\[
 f=z\cdot(x_1+\overline{x_2x_3x_4})
\]
has individual Lipschitz constants at most one. Its response to a unit change of $h_1$ in direction $z$ is $(1+a)/4$. Cyclic permutation works for every member. Thus each column sum is at least $(1+a)/4$. Composition with the unsigned exterior matrix gives spectral radius at least $11\beta(1+a)/4$. This rules out that test at $\beta\ge0.336$ by the lower bound on $a$ in LVII.F and monotonicity of $a$. The product test is related to the three-link test in Remark 18 of the reference below.

**Actual exterior perturbations.** Now allow a direct influence matrix $C$ with separate coordinates, counting each exterior link once per block. For each block $E$ and exterior coordinate $j$ it must bound a change in conditional expectation from varying $j$ by $\delta$ by
\[
 \delta\sum_{i\in E}C_{ij}\operatorname{Lip}_i(f)
\]
for tests with no direct dependence on $j$. It may account jointly for all field changes induced by that link. Entries are nonnegative, zero within a block and uniform in the exterior. The argument also applies to a gradient scan requiring this estimate only for gauge-invariant tests. We show
\[
 \boxed{\rho(C)\ge \beta(11+7a)/4.}\tag{59.1}
\]
Consequently even this direct test fails at $\beta\ge0.345$. This is a bound on a particular comparison procedure. It is not a spectral upper bound on the physical gap.

1. **Realizing zero fields.** For one selected face, start with identity exterior spatial links. In each of its four in-plane outward neighboring faces set the link parallel and opposite to the block edge to $-1$. Those four choices are distinct, each used in only one of the twelve exterior spatial staples. Each member now sees a spatial sum $+1$ from two positive and one negative staple. Choose the two temporal neighbors to sum to $-1$, for instance conjugate unit quaternions with real part $-1/2$. The block fields vanish. This construction is local to the particular block being tested.
2. **One or two hits.** A single exterior temporal or spatial link hitting one field moves it at speed $\beta$ per unit chordal speed, by isometry of products and inversion. Apply the product test above with $z$ aligned with that velocity. The column payment from this block is at least $\beta(1+a)/4$. A link that hits two fields has speed $\beta$ in each. Test the two affected members separately with unit linear statistics aligned with their respective velocities. Distinct members have zero cross covariance at zero field. Thus the column payment is at least $2\beta/4$ for this block, without assuming the two velocities independently selectable.
3. **Gauge-invariant witnesses.** In each test replace $z$ by the oriented product along an exterior detour with the same endpoints as the member under test. Both the member and the inverse complementary path transform by the same endpoint gauge matrices, so their dot products with the detour are Wilson loop observables. Run the detour two steps in a direction normal to the face, across on a parallel link, and two steps back. Either normal sign is available. Choose a sign avoiding $j$ since the two detours have no common link among the influencing exterior links. At side four the middle links may coincide but lie outside all the staples. The free middle edge can set $z$ to the desired value without changing any field. These tests are independent of $j$ and have unchanged block Lipschitz bounds. A separate exterior choice for each necessary coefficient is allowed by the uniform assumption.
4. **Incidences.** Each link has eleven outside incidences. Two are temporal. A spatial link can affect two members of a given other face precisely when it leaves a corner in a direction normal to that face. There are then two adjacent normal side plaquettes. Indeed the other exterior edges of a face occur just once, comprising the four opposite in-plane edges, eight in-plane extensions and eight opposite out-of-plane edges. At each vertex the tiling pairs six incident links in three perpendicular pairs, one pair of each orientation. Hence each link leaves exactly one perpendicular selected face at each endpoint. These two faces are distinct. There are two double hits and seven single hits per column. The lower column sum is $\beta[4+7(1+a)]/4$, proving (59.1) by applying the transpose to the ones vector. The same counting works for other disjoint elementary spatial face tilings. At $0.345$ the strict violation follows from $a\ge\beta/(4+\beta^2/6)$.

The locally closed tests show why merely restricting the same coordinatewise estimate to gauge-invariant observables does not remove its worst exteriors. A comparison on gauge equivalence classes using a different metric or a weighted average over exteriors is outside this lower bound.


### Dependencies, verification and next target

- The analytical route uses the physical restriction XXXIV, the vacuum information inequality XLVII, spherical variance LVI.A, the local chordal estimate LVII.B, and conditional comparison and revelation as in LVI–LVII. It assumes no gap or unknown vacuum estimate. The finite-size transfer statement does not settle the fixed-physical-volume limit or the phase and reconstruction hypotheses of XLVI. Only fundamental SU(2) is treated.
- [Bhattacharjee, Bhattacharya, Lockwood and Romanov, 2 November 2026, v6](https://hexagonmath.org/pdf/2610.00341v6), Lemmas 14–15 and Remark 18, use integration of a plaquette member and a related product witness for a forest gauge with three active links. Their preprint reports a test reaching $0.351$ with a different gauge and partner count. We adapted the idea to four active links, preserving the time direction, rather than importing their transfer conclusion. The comparison background is [Rebeschini and van Handel](https://arxiv.org/abs/1308.4117). No novelty or independent verification of the preprint as a whole is claimed.
- WilsonPlaquettes.py checks the strict constants, both response inverses and both obstruction inequalities with rational arithmetic. The first graph test incorrectly expected four double-hit exterior links per receiving face. There are eight, two for each of the four corners. Equivalently each sending link hits two faces twice. After fixing that assertion, the checks of tiling, incidence counts, zero-field signs and free detours passed at sides 4, 6, 8 and 10 (5,376 spatial links total). For side four the floating-point tests checked the Laplacian order and 768 pinned and periodic mode products by direct inversion. These finite checks support the algebra and counting only. Lean was unavailable in this workspace. Neither proof has been formally verified.
- The physical status remains open. In particular $0.14$ is a dimensionless lattice bound for the stated example and gives no lower bound along the required weak-coupling continuum sequence. LIX rules out a specified unsigned, coordinatewise worst-exterior route. The continuum conjecture has not been disproved.

**Target for LX.** The test in LIX can choose a different exterior for every entry. Change the order of averaging and taking norms. Work with a fixed joint ring law and compare conditional expectation operators on the invariant subspace, retaining cancellations with the other coordinates of each detour. First test an averaged block-gradient estimate on the exact four-link conditional law with random exterior staples. Derive the norms of the resulting products without assuming independence of successive exteriors or using the desired gap. Require a volume-independent decay exponent and an explicit bound on the squared spatial modes for the thermal trace, or identify a concrete counterexample and change approach. Keep the separate continuum obligations of XLVI.


## LX. An obstruction to averaging the local response, and a different operator

**Setting.** Keep the finite, unprojected temporal-gauge Wilson ring of XXXIV with $2m$ slices, $m\ge2$. Its transfer $T$ is symmetric, positive as an operator and has a strictly positive kernel. It commutes with simultaneous time-independent site gauge transformations. The invariant restriction is the physical transfer. All probabilities and norms below use the actual ring law unless a conditioning is specified. In particular the auxiliary dynamics introduced here is not physical time evolution.

**What fails locally.** Let $P_E$ integrate one four-link face of LVIII conditional on its exterior $z$. Perturb an adjacent exterior temporal link $j$ in a unit tangent direction $v(z)$, in the orientation of the receiving link $x_i$. The response after subtracting direct differentiation of the observable is
\[
  D_jP_E f-P_E D_j f=b\,\operatorname{Cov}_E(f,v\cdot x_i).
\]
The squared operator norm from the integrated conditional variance of $f$ to the exterior $L^2$ norm of this response is
\[
 b^2\operatorname*{ess\,sup}_z\operatorname{Var}_E(v\cdot x_i).
\]
The upper bound is conditional Cauchy–Schwarz. For the reverse inequality take $f=\chi(z)\,v(z)\cdot x_i$ with a cutoff supported where the variance approaches its essential supremum. The exterior derivatives of the cutoff cancel. Smooth cutoffs suffice by density or localization on open sets where the tangent is smooth.

This failure occurs even in the simultaneous gauge-invariant sector. Use the normalized projection of a parallel link at time $t+2$ to the tangent of $j$ at $t+1$, with $x_i$ at $t$, and stay off the parallel degeneracy. This construction is equivariant under the common site rotations. Variance-level cutoffs and cutoffs excluding the degeneracy are invariant. At the isotropic zero-field exterior of LIX the variance is $1/4$. Keeping the other three fields zero, align both temporal neighbors of $i$ with the identity while its spatial staple sum remains $+1$. Integrating the other block members gives a tilted sphere with nonzero axial field, with $v$ transverse. Its transverse variance is strictly below $1/4$ by LVI.A. Both cases have neighborhoods of positive measure at finite coupling. Thus replacing the supremum by the plain mean is invalid. This concerns a single subtracted response with the stated norm. It does not bound an entire product of updates from below.

**Change of method.** Update all even or all odd time slices as one layer. The aim is an estimate of averaged powers, leaving the correlations of successive exteriors intact. The projection and Chebyshev approach is related to [Gosset and Huang, 2015](https://arxiv.org/abs/1509.06360) on frustration-free systems. We derive the two-layer identity here to keep track of both the time scale and the thermal trace.

## LXI. Exact finite propagation of parity projections

Allow a subset of spatial variables at slice zero to be fixed to a value $z$. Use the conditional ring law. The fixed data are parameters, not random conserved modes. Let $\mathcal H_e,\mathcal H_o$ be the centered $L^2$ spaces of the even and odd slices. On their orthogonal direct sum put
\[
 B_z=\begin{pmatrix}0&\mathbb E[\cdot\mid e,z]\\
 \mathbb E[\cdot\mid o,z]&0\end{pmatrix}.
\]
It is a self-adjoint contraction, whose norm is the maximal correlation of the two layers. Each update integrates conditionally independent time slices, with arbitrary interactions inside each slice. There is no assumption that consecutive resamplings see independent surroundings.

For centered tests $f$ at time zero and $g$ at time $m$, embedded in their respective summands, one has
\[
 \langle g,B_z^k f\rangle=\mathbb E[\bar g f\mid z],
 \qquad 0\le k\le m,\quad k\equiv m\pmod2. \tag{61.1}
\]
Indeed each conditional expectation expands temporal support by at most one step, with fixed pins treated as parameters. Before step $m$, the input has support disjoint from slice $m$. If the target is on the conditioning layer the tower property preserves the correlation. Otherwise the old support and the target are on distinct slices, independent given the conditioning layer. Thus the joint expectation in the underlying probability space is unchanged at each step. Matching parity is needed only to read it as a direct-sum inner product. The same proof applies to separated sets at temporal distance at least $m$ when the parities match.

Any polynomial $q$ of the indicated parity, degree at most $m$ and $q(1)=1$ has the same matrix element. For $\|B_z\|\le\rho<1$, let $\alpha=\operatorname{arcosh}(1/\rho)$. Taking $q(x)=T_m(x/\rho)/T_m(1/\rho)$ with $T_m$ the first-kind Chebyshev polynomial yields
\[
 |\operatorname{Cov}(g,f\mid z)|\le\operatorname{sech}(m\alpha)\,\|g\|_2\|f\|_2 .
\]
The case $\rho=0$ follows directly. With no pins, one may restrict to simultaneous gauge invariants. A uniform bound $\rho$ on that sector on arbitrarily long rings at fixed spatial cutoff implies a physical gap at least $\alpha$ in time steps. In fact take the test $f=\psi_j/\psi_0$ for a normalized nonvacuum physical eigenvector of $T$. It is bounded at fixed cutoff for nonzero eigenvalue. In the ring spectral expansion of the opposite covariance the vacuum-to-$j$ and reverse terms contribute $2(\lambda_j/\lambda_0)^m/Z_{\rm norm}(2m)$ for a real eigenvector, where $Z_{\rm norm}$ is the vacuum-normalized full trace. Centering changes only diagonal matrix elements and the remaining terms are nonnegative. The variance is bounded at fixed cutoff, and $Z_{\rm norm}(2m)\to1$ by compactness and the square summability of the kernel spectrum. Taking roots gives the claim. This argument does not exchange the thermodynamic and ultraviolet limits.

**Sharp check.** A scalar Gaussian ring with conditional mean $\rho(x_{t-1}+x_{t+1})/2$ and diagonal precision one has parity norm $\rho$. This follows by diagonalizing the even-to-odd block of the precision matrix and expanding the resulting independent Gaussian pairs in Hermite polynomials. The time-constant mode realizes the largest canonical correlation. Solving the cycle recurrence gives opposite correlation $2r^m/(1+r^{2m})$ for $\rho=2r/(1+r^2)$, exactly the Chebyshev bound. A mere monomial would only give $\rho^m$.

## LXII. A thermal trace test from averaged moments of the actual updates

A maximal-correlation bound alone need not control the number of modes. At time zero order the spatial variables in disjoint blocks $E_i$ and let $z$ denote the previously revealed blocks, with their actual marginal law. For each prefix let $F_i$ embed the centered space of the next block, with its conditional marginal, isometrically into $\mathcal H_e$. Let $R$ embed centered tests of the opposite slice in its parity summand. Use the full spaces in this section. Define, for $k\ge1$,
\[
 M_k=\sum_i\mathbb E_z\|B_z^kF_i\|_{\rm HS}^2,\qquad
 \nu(S)=\sum_i\mathbb E_z\operatorname{Tr}
 [F_i^*B_z^2\,\mathbf1_{\{B_z^2\in S\}}F_i].
\]
Thus $M_k=\int_0^1 t^{k-1}d\nu(t)$. At each fixed lattice $M_1<\infty$. The first update is a conditional density operator and its centered squared Hilbert–Schmidt norm is the chi-squared divergence from independence between the next block and the opposite parity layer given the prefix. If the block's conditional density with respect to its own product Haar measure is bounded by $L$ even given all other coordinates, the same holds after marginalization and this divergence is at most $L-1$. Indeed integrate the square of the conditional density divided by its marginal, bounding one factor by $L$ before averaging. For the faces of LVIII one may take $L=\exp(2(s+4H))$ using the range of the block energy.

For any polynomial as in (61.1) with $q(0)=0$,
\[
 \boxed{
 -\log p_0^{\rm phys}(2m)
 \le I(X_0;X_m)
 \le \sum_i \mathbb E_z\|q(B_z)F_i\|_{\rm HS}^2
 =\int_0^1 \frac{|q(\sqrt t)|^2}{t}\,d\nu(t).
 }\tag{62.1}
\]
Use the continuous quotient at zero. The first step is XLVII and restriction to the physical subspace. For the second, expand mutual information by the chain rule on slice zero. Each conditional information is at most its chi-squared divergence, exactly the squared Hilbert–Schmidt norm of $R^*q(B_z)F_i$ by (61.1) and the centered density kernel. Dropping the projection onto the target costs an inequality. The last identity is functional calculus. This derivation makes no pairing of independent successive environments.

**Quantitative version.** Suppose $m\ge8$, $N$ is the number of spatial links, and
\[
 M_k\le C N k^{-3/2}\quad(1\le k\le m^2). \tag{62.2}
\]
Then $-\log p_0^{\rm phys}(2m)\le C' N/m^3$ with $C'$ depending only on $C$. If the spectral measure $\nu$ is also supported in $[0,\rho^2]$, the right side may be multiplied by $\operatorname{sech}^2(h\alpha)$ for $h=\lfloor m/2\rfloor$, $\alpha=\operatorname{arcosh}(1/\rho)$, with an absolute adjustment of $C'$. The support condition is unnecessary for the first conclusion.

To prove this take $l=\lfloor m/4\rfloor$, $d=1$ or $2$ chosen so $h+d$ has parity $m$, and
\[
 q(x)=x^d\,[U_{l-1}(x)/l]^2\,T_h(x/\rho)/T_h(1/\rho)
\]
with $U$ the second-kind Chebyshev polynomial. Use $\rho=1$ if there is no smaller cutoff. The degree is at most $m$. The sine formula bounds the squared quotient in (62.1) by
$\operatorname{sech}^2(h\alpha)\min\{1,l^{-4}(1-t)^{-2}\}$.
For $l^{-2}\le y\le1/2$ take $k=\lfloor1/y\rfloor$. On $[1-y,1]$ the weight $t^{k-1}$ is at least $1/4$, so the mass is at most a constant times $CN y^{3/2}$. For larger $y$ use $M_1$. The final interval of width $l^{-2}$ costs $O(CN/l^3)$. The successive shells of widths comparable to $2^j/l^2$ cost $O(CN l^{-3}2^{-j/2})$, summable. This proves the estimate.

**Physical meaning and caution.** At comparable space and time lengths $N/m^3$ stays bounded. For physical time spacing $a$, if $\rho\le\operatorname{sech}(a\Delta)$ uniformly for the unpinned invariant dynamics of LXI on long rings and (62.2) holds on the selected physical circles with uniform $C$, these are sufficient for the two spectral and thermal inputs to XLVI, subject to its reconstruction and totality hypotheses. The exponent $3/2$ is the specific power that compensates three spatial dimensions after the polynomial transformation. Bounds only for the average of a single resampling coefficient do not give (62.2). Measuring moments all the way to $m^2$ can still be difficult. The law used for the moments is the actual thermal law and one must prove estimates without assuming what they imply.


## LXIII. Derive the moment test in the controlled interacting regime

**Claim.** Use the even tori and strict hypotheses of LVIII. The parity norm, with any prefix of whole face blocks pinned on slice zero, satisfies
\[
 \|B_z\|\le \rho_*=\frac{2b}{K^{-1}-9s}=\operatorname{sech}\alpha_* .
\]
For families with $n$ and $m$ comparable, $m\alpha_*\ge c_0>0$, and $b,s,w,D,u$ bounded above and away from zero, (62.2) holds with a uniform constant. Here $N=3n^3$, and the constants may depend on the indicated bounds and aspect ratios. The claim includes approach to the boundary of the sufficient comparison with $\alpha_*$ of order $1/m$. It does not extend the allowed coupling region. The point is to test the new moment criterion without invoking the previously derived mass or trace inequality.

### A. Propagate an actual layer update

At any reveal stage delete all previously fixed rows and columns in the following comparison matrices. Write $M$ for the repeated within-slice matrix of LVIII.D, $J$ for the temporal adjacency with weight $b$, and
\[
 S=(D I-M)^{-1},\qquad W=SJ,\qquad
 G(z')=(D I-M-z'J)^{-1}=\sum_{a\ge0}(z')^a W^a S .
\]
Here $z'$ counts time moves and is unrelated to the values of pins. Updates have response matrix $W$ by LVIII.C restricted to one parity, since the perturbing temporal fields are $J$ times the vector of input displacements. For a test on one parity the vector of separate Lipschitz constants after projection is bounded by $W^\top$ times the old vector. The maximum row sum of $W$ is at most $\rho_*$ by the positive series and the full spatial row sum. Thus the sum of Lipschitz constants decays by $\rho_*^k$. At fixed volume bounded diameter and centering give $L^2$ decay with a prefactor depending on the test. For every Lipschitz test the spectral theorem then excludes mass outside $[-\rho_*,\rho_*]$. Density gives the norm assertion. This proof uses neither the physical eigenvalue ratio nor ring vacuum dominance.

### B. Bound a trace by walks that return to the revealed block

Write $E$ for the next four-link block, $G=G(1)$ for the current inverse, and $\mathbf1_E$ for its coordinate indicator. Then for $k\ge1$,
\[
 \|B_z^k F_i\|_{\rm HS}^2
 \le \frac{4L}{u^2}\mathbf1_E^\top W^{2k}G\,\mathbf1_E
 \le \frac{16L}{u^2}\operatorname{Tr}[(W^{2k}G)_{EE}]. \tag{63.1}
\]
Here $L$ is the conditional density ceiling in LXII. To see the first step, for a fixed block value $x$ let $f_x$ denote its conditional density given the odd layer, relative to product Haar on $E$. This is the first projection of the point density. Before integrating the remaining even variables the full conditional density at $x$ has Lipschitz row at most
$2 L\,\mathbf1_E^\top (J_s+J)$,
where $J_s$ contains only spatial bonds between different face blocks with their weights. Indeed both the log numerator and log normalizer change by at most the sum of the field displacements. The density is independent of the old values on $E$. Integrate over the even layer given the odd one, retaining the direct odd dependence and using A for the even dependence. Its Lipschitz row on the odd layer is at most
\[
 2L\,\mathbf1_E^\top (I+J_s S)J
 \le (2L/u)\,\mathbf1_E^\top W .
\]
Here $S=\mathcal P(I+J_s S)$ with $\mathcal P$ the direct sum of the responses $P$ of LVIII. Each block entry is at least $u$. Another $2k-1$ projections therefore give row bound $(2L/u)\mathbf1_E^\top W^{2k}$.

Taking the trace means integrating over $x$ the resulting function conditioned on the starting block being $x$, minus its stationary mean, with Haar weight. Indeed the centered conditional transition kernel on the block is the $2k$-step transition density divided by its stationary marginal density, minus one. The marginal cancels on the diagonal. The diagonal formula follows also by composing the $k$-step density with its adjoint, using Fubini and bounded positive smooth finite-volume densities. To compare the conditional and stationary expectations, vary the initial value of $E$ and apply the response $U=G_{\cdot E}G_{EE}^{-1}$ from LVIII.C. This costs at most twice the Lipschitz row times $U\mathbf1$, since the chordal diameter is two. By nonnegativity of $U$ and $G_{EE}\ge P$ entrywise, $U\mathbf1\le G\mathbf1_E/u$. This proves the first step. For the second, $W^{2k}G$ is positive semidefinite by writing it as
$S^{1/2} C^{2k}(I-C)^{-1}S^{1/2}$ with $C=S^{1/2}JS^{1/2}$. The indicator has squared norm four. All the matrices in (63.1) are deterministic upper bounds for the indicated prefix set, independent of its values.

### C. Remove the repeated visits in the sum over prefixes

The previous right side counts walks with at least $2k$ time moves. Bounding every prefix by the full inverse here loses the effect of revealing earlier blocks. Use first returns instead. For the current unpinned graph put $R(z')=(M+z'J)/D$. For the complement $V$ of the current block $E$ within this graph define
\[
 A_i=R_{EE}+R_{EV}(I-R_{VV})^{-1}R_{VE}.
\]
All coefficients in $z'$ are entrywise nonnegative. Block inversion gives $D G(z')_{EE}=(I-A_i(z'))^{-1}$. Also
\[
 \Phi(z')=\sum_i\sum_{l\ge1}\operatorname{Tr}(A_i(z')^l)/l
 =\mathrm{const}+\log\det Q_{\rm cut}(z')-\log\det Q_{\rm full}(z'),
 \qquad Q=D I-M-z'J.
\]
The cut deletes the entire zero slice. This follows by telescoping the Schur determinants, with each successive principal submatrix deleting the next whole block. The constant is independent of $z'$. Expanding both logarithms after factoring the time diagonal gives for $a\ge1$
\[
 [ (z')^a ]\Phi=
 \frac{\operatorname{Tr}(R_s^a)}{a}
 \left[\operatorname{Tr}((A_{\rm cycle}/2)^a)
            -\operatorname{Tr}((A_{\rm path}/2)^a)\right],
 \quad R_s=2b(DI-M_{\rm slice})^{-1}.
\]
The cycle has $2m$ vertices and the path has $2m-1$. The bracket vanishes for odd $a$. For even $a$ it lies in $[0,2]$ by eigenvalue interlacing, treating the positive and negative halves separately. A bound of one would be false since both extremal cycle modes survive as $a$ increases.

The eigenvalues of $R_s$ are $\operatorname{sech}\alpha_j$. By the min–max comparison of LVIII.D and (56.4), after ordering they are bounded by the ordered list of
\[
 (1+c_1/m^2+c_2|q|^2/n^2)^{-1},
\]
with three copies for each centered spatial momentum $q$ and constants $c_1,c_2>0$. The entries inside the parentheses are bounded above by a fixed constant, so summing Gaussian majorants gives
$\operatorname{Tr} R_s^a\le C e^{-c a/m^2}(1+n^3 a^{-3/2})\le C' N a^{-3/2}$
for $a\ge1$. The last inequality uses comparability of $m,n$. Therefore the sum of coefficients of $\Phi$ of degree at least $t$ is $O(N t^{-3/2})$ for $t>0$.

We need a uniform bound $\|A_i(1)\|\le\eta<1$. The diagonal entries of each current $G(1)$ are dominated by those of the full inverse by the nonnegative series. In the full graph the average diagonal is bounded: sum the preceding trace estimate over $a\ge1$, use $\|(D I-M_{\rm slice})^{-1}\|\le1/(2b)$, and bound the normalized time trace in absolute value by one. The degree-zero term is bounded by the same inverse norm. Translation symmetry by two spatial sites and one time step has at most 24 equal-size orbits (three link directions and eight parities), so the maximal diagonal is bounded as well. The norm of each four-dimensional diagonal block is at most its trace. Now use $D G(1)_{EE}=(I-A_i(1))^{-1}$ and symmetry and nonnegativity of $A_i(1)$ to bound its spectral radius strictly below one uniformly.

To finish, denote by $A_{i,\ge t}$ the sum of its coefficient matrices of degree at least $t>0$. The sum over $i$ of **all entries** of these matrices is $O(N t^{-3/2})$. Indeed the diagonal is paid by the linear term of $\Phi$, and each off-diagonal entry is paid by the quadratic term with the returning edge of weight $w/D$ inside the clique, which has degree zero in $z'$. This uses $w/D$ bounded below. In a product of $l$ returns carrying at least $2k$ time moves, some factor has degree at least $2k/l$. Using nonnegativity, cyclicity of trace, and the operator norm bound at one, the total tail of the traces of these products over prefixes is at most
\[
 l\,\eta^{l-1}\sum_i\sum_{a,b}(A_{i,\ge 2k/l})_{ab}
 \ \le\ C N k^{-3/2} l^{5/2}\eta^{l-1}.
\]
Summation over $l$ is finite. Because $W^{2k}G=\sum_{a\ge2k}W^a S$, (63.1) now proves (62.2). The computation is a block version of the determinant and return-walk technique, compare [Lawler and Limic, Random Walk: A Modern Introduction, chapter 9](https://www.math.uchicago.edu/~lawler/srwbook.pdf). It retains the spatial power without commuting the pinned spatial and temporal matrices. Only the full and cut matrices factor in the coefficient formula.


## LXIV. A sharp counterexample to extracting the thermal input from the parity gap alone

Take $N=m^3$ independent binary chains on a circle of $2m$ steps with single-chain transfer entries $(1+rxy)/2$ for signs $x,y$, $r=\exp(-1/m)$. In time units of spacing $1/m$ the transfer gap is exactly one. The parity norm is $\rho=2r/(1+r^2)=\operatorname{sech}(1/m)$ for the whole product, also after fixing any subset of the individual spins on slice zero. For the upper bound the conditional spin mean is $\rho(x_{\rm left}+x_{\rm right})/2$. Each of the two neighbors contributes $\rho/2$ to the total variation response to flipping that neighbor. Independent updates on one parity give the Lipschitz argument of LXIII.A, with a fixed spin only removing an update. Equality without pins follows by summing the spins over either parity of one chain. For prefixes before the final reveal there is still an unpinned chain giving equality.

Yet $p_0=(1+e^{-2})^{-N}$, which vanishes at fixed physical size as $m$ grows. The opposite correlation of each binary chain is $2r^m/(1+r^{2m})=\operatorname{sech}(1)$, saturating LXI. Its mutual information is the strictly positive constant $\tfrac12[(1+c)\log(1+c)+(1-c)\log(1-c)]$ with $c=\operatorname{sech}(1)$. The full information is $N$ times this constant. More directly each new spin has unit variance and $\|B_z^m F_i\|\ge c$ by (61.1). Jensen on its spectral probability law gives $\|B_z^{m^2}F_i\|^2\ge c^{2m}$, which by itself is too small to decide the moment test. Instead project onto the normalized even sum of that chain. The squared overlap with one spin is at least $c$ since all time correlations are at least $c$ and translation symmetry gives the overlap squared as the average over even separations. That sum is a $B_z^2$ eigenfunction of eigenvalue $\rho^2$. Therefore $M_{m^2}\ge Nc\rho^{2m^2}\ge Nc/e$ using $\log\cosh x\le x^2/2$. This violates (62.2) at its last scale. This example has no spatial dispersion. It is a finite-model obstruction to one implication, not a Yang–Mills disproof.

### Audit and continuation

- LX shows why a naive average of the response variance fails. LXI and LXII give separate sufficient estimates for the physical gap and the required thermal weight, conditional on the indicated parity and moment controls. LXIII rederives these controls only within the small-parameter SU(2) regime of LVIII and the stated scaling assumptions. LXIV rules out deducing the thermal bound merely from the correct parity norm scaling.
- WilsonParity.py checks eight finite binary two-spin-per-layer examples by enumeration. It compares the thermal cost, mutual information, conditional chi-squared sum, matrix elements of all allowed powers and both polynomial tests. It checks Schur determinants, moment positivity and time-trace coefficients on three matrix rings, 24 exact rational Chebyshev recurrences and five single-chain maximal correlations and opposite correlations by direct summation and singular values. All passed after correcting a row-order mismatch in the test and the attempted upper bound of one on the cycle-minus-path trace. The latter required the two-sided bound of two used in LXIII.C. These are independent finite checks, not formal verification. Lean was unavailable. Neither the comparison argument nor the moment bound is claimed to be novel.
- The original [Jaffe–Witten target](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf) remains open here. In particular no uniform estimate on the physical weak-coupling family or new continuum existence result has been proved. The [November assessment, section 9](https://alexisdpc.github.io/yang-mills/references/assessment-1-2026-11-10.pdf) is an external reference. The XLVI interface remains to be established, including phase and totality issues. No inference from already having the desired gap has been used to derive (62.2).

**Target for LXV.** Test a finite-size estimate on *products* of the parity projections. For a block of fixed physical temporal width consider the gap of the sum of conditional resampling projections on the pinned interior, with the exterior fixed only at its two ends. Work out a finite-size inequality or a counterexample for the passage to the full invariant parity norm at the required $a^2$ scale. Check the obstruction of LIII before taking any supremum over pins. In parallel with that mathematical test, try a spatially resolved, averaged estimate on $M_k$ directly, using positivity of the return norm instead of the unsigned influence matrix in LXIII. A local criterion must be proved in the Wilson law without inserting the spectral or thermal bound it is to explain. Do not count reproducing LVIII as an extension to weak coupling.


## LXV. A finite window inequality for the physical parity norm

**Scope.** Take the full unpinned Wilson ring of LXI with even circumference $R$ in time steps. One site in this section is a whole spatial slice. On the joint $L^2$ space let $P_i$ integrate site $i$ conditionally on all others, $Q_i=I-P_i$, and $\mathcal A=\sum_i Q_i$. These are orthogonal projections except for the sum. The $Q_i$ commute at nonadjacent sites by conditional independence. Strict positivity on a compact product gives only constants in the joint kernel. The operators preserve simultaneous gauge invariance. The auxiliary operator $\mathcal A$ is distinct from the physical Hamiltonian.

For an interval $I$ of $l\ge2$ consecutive sites, let $\delta_l$ be a common lower bound for the gap of $\sum_{i\in I}Q_i$ in the conditional law given the exterior. Only the two bounding slices matter. Use an essential infimum over their values, and the full conditional function space, unless a restricted inequality has been justified. Assume $R\ge2l$. Define
\[
 w_i=i(l+1-i),\quad A=\sum_{i=1}^l w_i=l(l+1)(l+2)/6,\quad
 S_j=\sum_{i=1}^{l-j}w_i w_{i+j},\qquad
 g_l=\frac{\delta_l A^2/l-A}{S_1}.
\]
If $\delta_l>6/[(l+1)(l+2)]$, then $g_l>0$ and
\[
 \operatorname{gap}(\mathcal A)\ge g_l,\qquad
 \|B\|^2\le\frac{2}{2+g_l},\qquad
 -\log(\lambda_1^{\rm phys}/\lambda_0)\ge
 \operatorname{arsinh}\sqrt{g_l/2}. \tag{65.1}
\]
The last step requires the bound on arbitrarily long rings at a fixed spatial cutoff and uses LXI. If $l$ is comparable to $1/a$ and the threshold is beaten by a fixed positive multiple of $l^{-2}$, the estimate has the required positive scale in physical units. No such margin is assumed on the weak-coupling sequence.

**Derivation.** This is a version of the weighted finite-size method of [Gosset and Mozgunov](https://arxiv.org/abs/1512.00088). Put $V_I=\sum_{i=1}^l w_i Q_{I_i}$. The sum of the forms $\langle f,V_I f\rangle$ is $A\langle f,\mathcal A f\rangle$. Subtract the conditional mean in each first slot, then apply Cauchy–Schwarz over windows. The summed conditional variances are at most $l\langle f,\mathcal A f\rangle/\delta_l$. Hence
\[
 \delta_l A^2\mathcal A/l\ \preceq\ \sum_I V_I^2
 \ \preceq\ S_1\mathcal A^2+(S_0-S_1)\mathcal A.
\]
Indeed adjacent products have coefficient $S_1$, and every other distinct pair commutes with positive product and has coefficient at most $S_1$. The autocorrelation of the zero-extended symmetric unimodal weights decreases with offset, by writing the weights as sums of nested interval indicators. No pair at distance $l$ contributes when $R=2l$. The discrete second difference of the weights gives $S_0-S_1=A$. Spectral calculus proves the first bound. The calculation only needs the summed conditional variance inequality on the desired sector. Deriving that weaker hypothesis from a plain average of local gap numbers is not justified.

For the second bound take a centered test $f$ depending on the even sites and $y=\prod_{i\ {\rm even}}P_i f$. Resolve $f$ into orthogonal components indexed by the subset of even projections $Q_i$ taking value one, using their joint decomposition. The empty component is $y$. For odd $j$, $Q_j f=0$. First apply all even $P_i$ outside the two neighbors of $j$, which commute with $Q_j$. Thus $Q_j y$ is minus $Q_j$ applied to the sum of the components with nonempty subset contained in those neighbors. Each such subset is charged at most twice over $j$. Therefore
\[
 g_l\|y\|^2\le\langle y,\mathcal A y\rangle
 \le2(\|f\|^2-\|y\|^2).
\]
The opposite parity follows by adjunction. This specializes the projection-product method of [Anshu, Arad and Vidick, Lemma 2](https://arxiv.org/abs/1602.01210). The argument uses the exact probability-space projections and does not require finite-dimensional spins.

## LXVI. Two tests of the local threshold

**Solvable bridge.** For the binary transfer of LXIV with ratio $r$, let $\rho=2r/(1+r^2)$. Under any two endpoint pins the gap for $l$ interior resamplings summed at unit rates is exactly
\[
 1-\rho\cos\frac{\pi}{l+1}.
\]
The centered sine-weighted sum of spins attains this value by the linear conditional mean. For the reverse direction the random scan $I-\mathcal A_I/l$ maps the coordinate oscillation vector below $[(1-1/l)I+\rho A_{\rm path}/(2l)]$ times that vector. Pairing with the positive first sine vector bounds every nonconstant eigenvalue. Thus at $r\to1$ the threshold cannot be reduced below the scale $\pi^2/(2l^2)$ asymptotically by a universal test, since the infinite-chain gap collapses. The constant six is only sufficient.

**Wilson obstruction, distinct from LIII.** Take a single unprojected kinetic SU(2) column, $s=0$, with endpoints $1,-1$ and any fixed $l\ge2$. The gap of the summed conditional projections tends to zero as $b\to\infty$. To see this, set $q=l+1$, and let $\theta_i$ be successive spherical distances. They sum to at least $\pi$. The energy exponent divided by $b$ is $\sum_i\cos\theta_i$. Its maximum occurs only at equal angles $\pi/q$ on a shortest semicircle. Indeed decreasing angles to total $\pi$ gives an upper bound attained on a semicircle. Averaging an unequal pair of sum below $\pi$ strictly increases the sum of cosines. If just one angle is $\pi$ and the others zero, first split that angle in half at no cost, then average with a remaining zero to increase strictly. All other unequal cases have a strictly improving pair. Equality in total length forces the shortest arc.

The pinned measure concentrates on those maximizers by compactness. At the first interior site, $f$ equal to a fixed imaginary coordinate has mean zero and limiting variance $\sin^2(\pi/q)/3$ by rotational symmetry. Its only nonzero resampling cost is the expected conditional variance at that site. This is at most the mean square error of predicting $f$ by the corresponding coordinate of the normalized sum of its two neighbors. Define the predictor arbitrarily if the sum is zero. The sum is nonzero on the maximizers, and the predictor is exact there. The bounded error therefore vanishes in expectation. Continuity at each finite $b$ gives the same upper obstruction to an essential-infimum test through neighborhoods of the antipodes. This also applies to the full product of independent columns if the test asks for the full conditional gap. It does not prove an obstruction for all invariant test classes or for growing windows. In particular LIII was about a different projected gradient estimate. This failure motivates coarse-time estimates that can tolerate a localized change of law.

## LXVII. Replace the hard reveals by a Gaussian observation

Fix a coarse step of $p$ microscopic steps on a circle of length $L=2mp$, $m\ge2$. Integrate out intervening times exactly, so each bond has kernel $T^p$. Use either a full positive Wilson transfer or its positive physical projected kernel consistently throughout. Write $F(t)=\log\operatorname{Tr}[(T/\lambda_0)^t]$. Denote the entire slice zero by $X$, its two coarse neighbors by $U,V$, and the opposite slice by $Y$. Embed $X$ as the vector of matrix entries in orthonormal real coordinates. It is bounded and has constant squared length. Introduce
\[
 Z_t=\sqrt{t}\,X+G,\qquad G\ \text{independent standard Gaussian}.
\]
The posterior for a fixed $Z_t=z$ adds only the one-slice factor $\exp(\sqrt{t}\,z\cdot X)$ up to a scalar. Let $B_{t,z}$ be the centered parity contraction of LXI in this posterior, and $f_{t,z}=X-\mathbb E[X\mid Z_t=z]$, embedded on the even side. Norms on vector tests sum the squared coordinate norms. Define
\[
 S_k=\tfrac12\int_0^\infty\mathbb E_z
 \|B_{t,z}^k f_{t,z}\|^2\,dt,\qquad k\ge1.
\]
Unlike the trace of the hard-reveal test, the initial budget here is an exact Shannon information. In fact
\[
 S_1=I(X;U,V)\le 2 F(2p)+F(2L-4p)-2F(L)
 \le 2 F(2p)-F(L). \tag{67.1}
\]
For any parity-matched polynomial as in LXII with $q(0)=0$,
\[
 F(L)\le I(X;Y)
 \le \tfrac12\int_0^\infty\mathbb E_z\|q(B_{t,z})f_{t,z}\|^2\,dt . \tag{67.2}
\]
The initial inequality is XLVII with the chosen transfer. In the full case it bounds the physical free energy as well.

**Proof.** The vector [I–MMSE identity of Guo, Shamai and Verdú](https://arxiv.org/abs/cs/0412108), applied first without and then with side information $D$, gives
\[
 I(X;D)=\tfrac12\int_0^\infty
 \mathbb E\|\mathbb E[X\mid D,Z_t]-\mathbb E[X\mid Z_t]\|^2\,dt .
\]
Indeed the difference of the two channel informations is $I(Z_t;D)$ by conditional independence. Its limit equals $I(X;D)$ by data processing and lower semicontinuity of relative entropy for $(Z_t/\sqrt t,D)\to(X,D)$. At zero signal the information is zero. The conditional variance decomposition gives the square. Conditioning on the full odd layer is equivalent to conditioning on $U,V$ for predicting $X$. This proves the equality in (67.1). For $D=Y$ the projection of the polynomial output onto the centered $Y$ tests is exactly the conditional mean difference by (61.1), also valid under a one-slice tilt. Dropping that projection gives (67.2).

For the upper bound in (67.1) write $K_t$ for the vacuum-normalized power kernel and $Z(t)=\exp F(t)$, unrelated to the Gaussian observation. The triple density is
$P=K_p(x,u)K_p(x,v)K_{L-2p}(u,v)/Z(L)$.
Compare it with the product probability
\[
 Q=\frac{K_{2p}(x,x)}{Z(2p)}
     \frac{K_{L-2p}(u,v)^2}{Z(2L-4p)} .
\]
The product-relative entropy dominates the mutual information and is bounded by $\log\int P^2/Q$ by Jensen. Integrate $u,v$ first. Each squared short kernel gives $K_{2p}(x,x)$, so the integral is $Z(2p)^2Z(2L-4p)/Z(L)^2$. Monotonicity of $F$ proves (67.1). This proof does not assume any control of the unknown vacuum vector.

**Consequences and limits.** If $\|B_{t,z}\|\le\operatorname{sech}\alpha$ almost everywhere, take $q(x)=x T_{m-1}(x\cosh\alpha)/T_{m-1}(\cosh\alpha)$, with $T_j$ here a Chebyshev polynomial. It follows that
\[
 \boxed{F(2mp)\le\frac{2F(2p)}{1+\cosh^2((m-1)\alpha)}.}\tag{67.3}
\]
More generally (62.2) with $S_k$ in place of $M_k$ suffices for the same $O(N/m^3)$ thermal conclusion by the identical spectral-measure proof, weighting each vector by half the integrated posterior law. This needs only coordinate responses and includes their actual posterior weights. The rough one-step bound is $S_1\le 2F(2p)$, which may still grow with the cutoff. A constant factor contraction at each doubling does not automatically compensate a microscopic $a^{-3}$ budget. In the independent-chain counterexample of LXIV the vacuum cost stays extensive at fixed physical length. Neither a bounded coarse-time budget nor posterior contraction on a weak-coupling sequence is assumed proved.


## LXVIII. A wider anisotropic interval, with and without posterior fields

**Claim.** In the fundamental SU(2) convention of XXXIV, on the open cubic boxes or spatial tori specified there, put $n=\lceil2b+3\rceil$, $x=ns$. For $x\le27/1000$,
\[
 \boxed{ -\log(\lambda_1^{\rm phys}/\lambda_0)
 \ \ge\ \frac1n\log\frac1{0.23+28x}. }\tag{68.1}
\]
Also, with $M$ spatial links and every integer $H>n$,
\[
 F_{\rm phys}(H)\le F_{\rm full}(H)
 \le1600 M\exp[-(H-n)/(100n)]. \tag{68.2}
\]
For $x\le1/50$, on the full transfer with coarse step $p=500n$, the posterior parity norm of LXVII is at most $1/3$ uniformly in $t,z,m$; in prose, this holds even for arbitrarily strong external linear fields on that one slice. In particular
\[
 F_{\rm phys}(2mp)\le F_{\rm full}(2mp)
 \le\frac{42 M}{1+\cosh^2((m-1)\operatorname{arcosh}3)} .\tag{68.3}
\]
All constants are sufficient. The main change from XXXVI is to keep the propagation delays in the weighted column response and account separately for a single exceptional time. No assertion here concerns large isotropic $s=b$.

### A. Column comparisons

The free one-link $n$-step density differs from one by at most $0.23$ uniformly. Indeed the character estimate in XXXV bounds this by $(1+q)/(1-q)^3-1$ with $q\le e^{-3}<1/20$. For the column resampling on a slab with both ends pinned, the path law on one link given the others has temporal weight $\prod k_b$ and one-site factors $\exp h_j$ with $|h_j|\le4s$, except possibly a specified time $p$ with an additional arbitrary linear field. Changing one exterior spatial coordinate at time $u$ changes the marginal at that time in total variation by at most $s$ per shared spatial plaquette. In fact the oscillation of the log tilt is at most $4s$, giving $\tanh(s)\le s$ by the likelihood-ratio bound of XXXVI. This remains true with arbitrary fixed additional fields.

After coupling that marginal maximally, conditional on disagreement run in both time directions by steps of $n$. Each step with no exceptional time in its strict interior contracts the endpoint disagreement probability by a factor at most
\[
 \tau=0.23+4x.
\]
To check this, the kernel over the step is between the free kernel times $\exp(\pm4s(n-1))$. The log likelihood ratio for two different starting spins as a function of the arrival spin has oscillation at most $2\log(1.23/0.77)+16s(n-1)$. The future message and the field on the arrival spin cancel from the ratio. The oscillation bound divided by four inside a hyperbolic tangent gives the stated estimate. Couple the arriving spins maximally, fill the intervening bridges conditionally, and couple identically after agreement. For a final incomplete step use just the last disagreement bound. If a segment has the exceptional time strictly inside it, use the trivial factor one for that segment. This construction bounds all intermediate discrepancies for one coupled path. There is no independence assertion for different resamplings.

For nonnegative integer distance $d$ put $g(d)=\tau^{\lfloor d/n\rfloor}$. Without the additional field, a perturbation at time $u$ costs at most $s g(|v-u|)$ per incidence at time $v$. With the field, replace $g$ by $\tilde g(d)=\tau^{\max(0,\lfloor d/n\rfloor-1)}$ when the propagation crosses the exceptional time. For a fixed target $v$, only sources to one side can require this loss. If $v=p$ neither side needs it. A change at the initial boundary of a column gives source $g(v)$ on that column, without $s$, provided there is no exceptional field or $p$ is a multiple of $n$. In the latter case all steps from the initial boundary have the special field at most at an endpoint. The same is true in reverse for a slab of length $2p$.

### B. Sum the feedback before taking the large-time limit

Choose $\delta>0$ and $a_0=e^\delta$ with $\tau a_0<1$. Weight a target at distance $v$ from the changed boundary by $e^{\delta v/n}$. Let $d_{i,v}(f)$ denote single-coordinate oscillation. The transpose of the discrepancy matrix above acts on this oscillation vector when a column is integrated. Equivalently, for propagation of input discrepancies in the weighted supremum norm the row bounds, using at most 12 spatial partners, are
\[
 R_0=\frac{24x a_0}{1-\tau a_0},\qquad
 R_* = 12x a_0\left[1+\frac{1+a_0}{1-\tau a_0}\right].
\]
Here $R_0$ applies without an exceptional field and $R_*$ with one. Indeed $\sum_{d\ge0} e^{\delta d/n}g(d)\le n a_0/(1-\tau a_0)$, while the analogous sum for $\tilde g$ is bounded by $n a_0[1+a_0/(1-\tau a_0)]$. Counting zero twice only enlarges these bounds. The source has weighted norm at most $a_0$.

For precision, let $C$ map interior discrepancies to the above bounds and $B$ map boundary discrepancies to the corresponding sources. Under the average of the $M$ column resamplings, interior oscillations are bounded by $[I-(I-C^\top)/M]d$ and the extra boundary oscillation by $B^\top d/M$. Repeated scans make the interior oscillation tend to zero if $R<1$, where $R$ is the applicable row bound. Stationarity at fixed endpoints and the vanishing oscillation identify the limit as the pinned expectation. Summing the geometric series gives the usual response matrix $(I-C)^{-1}B$. Thus changing an arbitrary subset of a boundary gives the uniform coordinate response bound
\[
 A_v=\frac{a_0}{1-R}e^{-\delta v/n} .\tag{68.4}
\]
This means the change of a test is bounded by the sum of its coordinate oscillations times those response coefficients. For a single boundary coordinate changed, the **sum over target links at a fixed time** has the same bound. Indeed the identical row calculation works in the norm $\sup_v e^{\delta v/n}\sum_i |d_{i,v}|$ on input discrepancies because spatial column sums are also at most 12. Both versions concern nonnegative deterministic bounds, not products of independent boundary configurations.

For no additional field, $R_0<1$ whenever $0<\delta<-\log(0.23+28x)$. On the full ring with coarse step $p$, conditioning a parity layer splits the integrations into independent $2p$-step pinned bridges. The two ends of each contribute at most $A_p$ in row sum. Hence the coarse parity norm is at most $2 A_p$ by the oscillation and spectral argument of LXIII.A. For all sufficiently large $p$ this is less than one. Apply LXI at this coarse scale on arbitrarily long rings at fixed spatial cutoff, so the gap in microscopic units is at least $\operatorname{arcosh}(1/(2 A_p))/p$. Send $p$ to infinity at fixed $n,\delta$ and then take the supremum over $\delta$. This proves (68.1) without assuming a thermal bound.

### C. Two separate checks on the thermal cost

At $\delta=1/100$ use $a_0\le100/99$. For $x\le27/1000$, $R_0<1$. In XLVIII the endpoint-integral ratio is still between $1/2$ and $2$ since $(1.23/0.77)\exp(8x)<2$. Its oscillation at time $n$ is at most two, and a change of an interior spatial neighbor costs at most $8s$ per incidence by differentiating the two logs or bounding the log ratio difference. Thus the absolute log cross ratio for one changed initial link and arbitrary terminal change is at most
\[
 2(2+96x)\frac{a_0}{1-R_0}e^{-\delta(H-n)/n}.
\]
Here (68.4) is applied from the terminal end to a function supported in the first $n$ steps, and taking a logarithm costs the initial factor two. The prefactor is less than 1600. Telescope over links. For clarity, the vacuum-normalized Markov kernel has the same cross ratios. Integrate the cross-ratio inequalities against its stationary marginal in both coordinates to bound its diagonal density by the exponential of the log bound. Integrating the diagonal gives the normalized trace, proving (68.2). This counts bare spatial links and does not by itself survive spatial ultraviolet removal.

For the Gaussian observation of LXVII use the ambient link coordinates of the full transfer. It adds one linear field per column at a single time. For $x\le1/50$, $R_*<1$ at the same $\delta$ and $2a_0/(1-R_*)<43$. At $p=500n$, $2 A_p<43e^{-5}<1/3$. All even or odd updates are independent coarse bridges given the other parity. A field on a conditioned endpoint is constant on that bridge. The bridge with a field on its midpoint was handled above. Thus the norm bound holds in each posterior without a cutoff on the observed values. Finally $F_{\rm full}(2p)\le M(2ps+\log 1.23)<21M$. Normalize the free kernel to integrate to one. The full vacuum eigenvalue is at least one by the constant test and Jensen, since the Haar mean of $V$ is zero. The spatial weight is at most $e^{2psM}$ over the circle and the free return density per link is at most $1.23$ by further convolution. Equation (67.3) now gives (68.3). This is a check of the soft-observation method in a regime where the direct trace method also works.

### D. Continuous time, spatial cutoff retained

Set $b=1/h$, $s=\kappa h$ with $0\le\kappa<27/2000=0.0135$. Then $hn\to2$ and eventually $ns\le27/1000$. By (68.1) and the fixed-box min–max convergence of XXXVII, the physical sector of $-\frac12\sum_e\Delta_{S^3,e}-\kappa V$ has a gap at least
\[
 \tfrac12\log\frac1{0.23+56\kappa}>0
\]
uniformly over the indicated spatial boxes. The earlier sufficient interval was $\kappa<1/200$. This is an improvement within this ledger's estimate, with no priority claim. It remains an electric-dominated Hamiltonian with fixed spatial lattice spacing. It does not give continuum four-dimensional Yang–Mills, nor does it give a bound at large isotropic Wilson parameters.


## LXIX. The posterior integral counts returns with a reciprocal length weight

**A scalar iteration fails.** At $m=2$ in (67.3) the guaranteed factor per doubling is $c=2/(1+\cosh^2\alpha)$. To absorb a starting budget proportional to $2^{3J}$ in $J$ doublings by this bound alone needs $\prod c_i=O(2^{-3J})$. For a constant factor this requires $\cosh^2\alpha\ge15$. Even strict contraction at every scale can give a bounded total gain. Use the independent signs of LXIV, spacing $a=2^{-J}$ and coarse stride $p=2^i$. On the four-site coarse ring the zero-field norm is $\operatorname{sech}(pa)$ by the same conditional mean calculation. A uniform almost-everywhere posterior estimate cannot lower that value, since the correlations of the two parity sums approach the zero-field correlations as $t\downarrow0$ with bounded $z$. Thus $\alpha_i\le 2^{i-J}$ and $\sum_{i<J}-\log c_i=O(1)$ by the quadratic bound at zero. The information cost really stays extensive in this example. This rules out a deduction from strict contraction alone.

### A. Exact benchmark with spatial modes

Use a finite Gaussian field on a time circle of $2m\ge4$ sites with $N$ real spatial coordinates at each site. Write the precision as $D-W$, with positive definite block diagonal $D$ in time, symmetric $W$ joining opposite time parities only, and $D-W>0$. For the application below $W$ only joins nearest times. Let $E$ embed the time-zero block into the whole space. Observe the zero slice as in LXVII. The posterior precision is $D_t-W$, $D_t=D+tEE^*$. The quadratic term of the Gaussian observation must now be retained. Set
\[
 R_t=D_t^{-1}W,\qquad R_{\rm cut}=D_{\rm cut}^{-1}W_{\rm cut},
\]
where the cut deletes time zero. Define $S_k$ as in LXVII with the centered observed slice as test. Then for $k\ge1$
\[
 \boxed{S_k=\frac12\sum_{j\ge k}
 \frac{\operatorname{Tr} R_0^{2j}-\operatorname{Tr}R_{\rm cut}^{2j}}{2j}.}\tag{69.1}
\]
Traces are on the finite linear coordinate spaces. The computation is exact for the indicated Gaussian model.

**Proof.** Center in the posterior. Conditional prediction of coordinates across a parity is linear, with matrix $R_t$. Its $2k$-step covariance with the original slice is $E^* R_t^{2k}(D_t-W)^{-1} E$. The trace equals the squared norm of the $k$-step prediction by self-adjointness of the parity operator. Expand the inverse as $\sum_{r\ge0}R_t^rD_t^{-1}$. Odd total powers disappear by parity. Each even term is positive semidefinite by similarity to powers of $D_t^{-1/2}WD_t^{-1/2}$, whose spectrum is inside $(-1,1)$ by positivity and parity symmetry. Cyclic differentiation gives
\[
 -\frac{d}{dt}\operatorname{Tr}R_t^{2j}
 =2j\operatorname{Tr}(E^*R_t^{2j}D_t^{-1}E).
\]
Integrate the nonnegative terms. As $t\to\infty$ the zero row block vanishes and the remaining diagonal block is $R_{\rm cut}$, proving (69.1). A separate check at $k=1$ sums the log determinants to give $\tfrac12\log[\det(E^*(D-W)^{-1}E)\det(D_{00})]$. This is exactly the Gaussian slice information given its neighbors in the nearest-time case.

### B. The sharp scale of the budget

For a translation-invariant nearest-time Gaussian field suppose each independent real spatial mode has normalized Jacobi matrix $\rho_q A$ with $0\le\rho_q<1$, $A$ the average of the two time neighbors. Then
\[
 \frac14\sum_{j\ge k}\frac{\sum_q\rho_q^{2j}}{j}
 \ \le S_k\le\
 \frac12\sum_{j\ge k}\frac{\sum_q\rho_q^{2j}}{j}.\tag{69.2}
\]
Indeed the cycle trace minus the path trace for $A^{2j}$ is between one and two. The cycle eigenvalues are $\cos(\pi r/m)$ for $0\le r<2m$, the path eigenvalues $\cos(\pi r/(2m))$ for $1\le r<2m$. Subtracting gives one plus the alternating sum of $\cos^{2j}(\pi r/(2m))$ for $0\le r<2m$. The alternating sum is nonnegative by the nonnegative Fourier coefficients of the even power. The upper bound two also follows by interlacing separately on positive and negative half-axes. In fact the alternating sum is zero for $j<m$.

For the massive scalar nearest-neighbor action on a periodic spatial cube of side $P$ in lattice units, put $N=P^3$ and $\rho_q=[1+(\mu^2+4\sum_{i=1}^3\sin^2(\pi q_i/P))/2]^{-1}$. If $0<\mu\le1$ and $P\mu\ge c_0>0$, then with constants depending at most on $c_0$,
\[
 S_k\le C N k^{-3/2}e^{-c k\mu^2}.
\]
Indeed using centered integer momenta, $\rho_q^{2j}\le e^{-c j(\mu^2+|q|^2/P^2)}$. Summing three Gaussian series gives $C e^{-c j\mu^2}(1+P^3j^{-3/2})$. The first term is absorbed into the second after halving the exponent using $P\mu\ge c_0$. Equation (69.2) gives the claim. For $1\le k\le\min(P^2,\mu^{-2})$, sum $k\le j\le 2k$ and $|q_i|\le P/(8\sqrt k)$ for the reverse bound $S_k\ge c N k^{-3/2}$, since each retained power is bounded below by a positive constant. Thus the exponent in (62.2) is attained for the soft observation. As $\mu\downarrow0$ at fixed $P$, even $S_1$ diverges from the zero mode alone.

**Interpretation.** Equation (69.1) identifies how the extra factor $1/j$ enters the desired three-dimensional estimate. It comes from integrating a response against the observation strength. Using only a worst-case parity norm loses the distribution of spatial frequencies. The mass in this example is an input. Substituting a massive covariance for the Wilson law would assume the key infrared property. Compare the linear Gaussian update analysis of [Roberts and Sahu (1997)](https://www2.stat.duke.edu/~scs/Courses/Stat376/Papers/ConvergeRates/GibbsSampling/RobertsSahu1997.pdf) and the return analysis in LXIII. No priority claim is made.


## LXX. The first physical response of noisy SU(2) links

Work with the **physical** Wilson transfer, represented by its independently gauge-averaged endpoint kernel on Haar link variables. Indeed the gauge projection commutes with the full transfer, so the powers in the ring are the projected powers and the gauge group at any one slice acts independently. Use unit quaternion coordinates $X_e\in S^3$ on each of the $M$ links, one orientation per edge. Fix a finite open cubic box or periodic cube of side at least five, the latter restriction excluding winding four-cycles. Let $\mathcal P$ contain each unoriented elementary spatial plaquette once. Put $W_P=\operatorname{ReTr}(X_P)/2$ and $\bar W_P=W_P-\mathbb E W_P$ in the unobserved ring. Leave $m,p,b,s$ and the box fixed and use the posterior of LXVII. For $k\ge1$ fixed put
\[
 D_k(t)=\mathbb E_z\|B_{t,z}^k f_{t,z}\|^2,\qquad
 S_k=\tfrac12\int_0^\infty D_k(t)\,dt .
\]
Here $B_0$ is the unobserved parity operator. Then
\[
 \boxed{\lim_{t\downarrow0}\frac{D_k(t)}{t^3}
 =\frac1{16}\sum_{P\in\mathcal P}\|B_0^k\bar W_P\|^2.}\tag{70.1}
\]
The statement is an expansion, allowing the displayed coefficient to vanish. At $b=0$ it vanishes because distinct times are independent.

### A. Why linear spatial Fourier compression fails for these coordinates

For all $t$ the output Gram matrix averaged over the observation,
$\mathbb E_z\langle B_{t,z}^k f_{e,a},B_{t,z}^k f_{e',a'}\rangle$,
is diagonal in edges and scalar in the four components of each edge. In fact rotate the slice-zero links and the Gaussian observations together. The joint law and conditional updates are equivariant. A central sign at a vertex incident to just one of two different edges reverses the mixed entry. Independent left and right rotations on a single edge force a scalar block. On a symmetric periodic cube these scalars agree. Thus diagonalizing this Gram matrix in spatial momentum cannot give the dispersion of LXIX.B. The statement concerns charged coordinate tests after averaging and does not preclude dispersion of gauge-invariant functions. At $t=0$ the first update annihilates every charged coordinate outright.

### B. Derivation and normalization

Write $O$ for the odd layer, $u=\sqrt t$, and compare the priors of $X$ conditional on $O$ and unconditional. Both are invariant under independent vertex gauge transformations on slice zero. Products involving a forest of distinct edges have the product Haar average, including arbitrary powers on these edges, since the vertex actions are transitive on forest assignments. Hence all moments through degree three coincide. At degree four a difference requires a four-cycle, with each edge used once. For such a cycle write
\[
 W_P(X)=\sum_{a,b,c,d} C^P_{abcd} X_{e_1,a}X_{e_2,b}X_{e_3,c}X_{e_4,d}.
\]
Conjugate a link in the coefficient whenever its orientation is reversed. Of the $4^4$ entries exactly 64 are $\pm1$ and the rest zero, by multiplying quaternion basis elements. Gauge averaging the product tensor gives $C^P W_P/64$. To see uniqueness, gauge-fix three consecutive links to one. The remaining invariant must be a conjugation-invariant real linear form in the holonomy, hence a multiple of its real part. Contracting with $C^P$ fixes the factor. This is also the single-cycle instance of the invariant tensor construction in [Baez, Spin Network States in Gauge Theory](https://arxiv.org/abs/gr-qc/9411007).

The first update is the difference of the two conditional means of $X$ tilted by $e^{uz\cdot X}$, one with $O$ and one without. In expanding their quotients the denominators agree through order three. For the output coordinate $(e,a)$, each plaquette containing $e$ contributes at order $u^3$ exactly
\[
 \frac{1}{64}
 \sum_{b,c,d} C^P_{abcd} z_{e_2,b}z_{e_3,c}z_{e_4,d}
       B_0\bar W_P ,
\]
with $e$ listed first. The six permutations cancel $3!$. At fixed $z$ all further conditional updates converge on bounded tests in supremum norm to the unobserved ones, since every posterior density ratio is bounded between $\exp(\pm 2u\sqrt M |z|)$. Therefore replacing $B_0$ by $B_0^k$ gives the leading term after $k$ updates. For the limit in the squared norm, Taylor's theorem for the tilted means through second order bounds the difference divided by $u^3$ by $C_M|z|^3$, using bounded fourth cumulants under every tilt. Subsequent conditional expectations are supremum contractions. One may couple $z=G+uX$ and evaluate on the original ring with independent standard $G$, so dominated convergence applies.

At fixed output edge the products of three distinct Gaussian link coordinates are orthogonal for different plaquettes, and for different choices of their three components. Summing squared coefficients over the output components gives $64/64^2$ per edge. Four choices of output edge give $1/16$. This proves (70.1).

**Independent check at $k=1$.** The density of $Z_t$ relative to standard Gaussian is the average of $\exp(u z\cdot X-u^2 M/2)$. The conditional and unconditional densities first differ at degree four, by the same tensor contraction over all four links with coefficient $u^4/64$ times $B_0\bar W_P$. Squaring the density difference and using the quadratic expansion of relative entropy gives
\[
 I(Z_t;O)=\frac{t^4}{128}\sum_P\|B_0\bar W_P\|^2+o(t^4).
\]
For domination, both densities and reciprocals are bounded by $\exp(u\sqrt M|z|+u^2M/2)$ and the scaled difference by a polynomial times such an exponential for $u\le1$. This agrees with $\frac12\int_0^tD_1(v)\,dv$. There is no bound on the remainder uniform in volume or cutoff. A low-signal expansion cannot by itself control the entire integral.


## LXXI. Bounds on both ends of the observation integral for the physical Wilson law

**Correction in LXXIII.** The original small-signal argument in A omitted cyclic components. Use (73.1) instead of the last term of (71.1). The order $O(Mt^3)$ and large-signal bound remain valid.

Keep the finite SU(2) setup of LXX with $b,s\ge0$. The following estimates require neither a gap nor a vacuum probability lower bound. They hold for every $k\ge1$ and every stride $p$ at the stated cutoff. Put $a(t)=10\sqrt{t(4+t)}$, $H=2b+4s$. Then
\[
 \boxed{\displaystyle
 D_k(t)\le M\min\left\{1,\ \frac{36H^2}{t^2},\
 4\left(\frac{a(t)^3}{1-a(t)}\right)^2\right\}.}\tag{71.1}
\]
Use the last term only for $a(t)<1$ and the middle term for $t>0$. In particular the two ends $0\le t\le\epsilon$ and $T\le t<\infty$ cost at most $C M\epsilon^4$ and $18 M H^2/T$ respectively in $S_k$, for $a(\epsilon)\le1/2$. The constants in the first bound are independent even of $b,s$.

### A. A random set of edges in the observation likelihood

Parity contraction reduces the estimate to $D_1$. For a fixed edge $e$, any predictor $h_e(z)$ gives
\[
 \mathbb E\|\mathbb E[X_e\mid O,z]-\mathbb E[X_e\mid z]\|^2
 \le\mathbb E\|\mathbb E[X_e\mid O,z]-h_e(z)\|^2
\]
by conditional orthogonality. Use the single-link Haar predictor $h_e(z)$ under tilt $\exp(\sqrt t z_e\cdot X_e)$. Using zero instead gives the bound one per edge.

Condition first on $O$ and on the gauge orbit of the slice $X$. Before observation the law on this orbit is the pushforward of independent Haar vertex rotations of any orbit representative, by invariance and uniqueness of invariant probability on a compact orbit. Leave the factor at $e$ in place. For every other edge $d$ write the likelihood, with $v_d=\sqrt t z_d$, as
\[
 e^{v_d\cdot X_d}=e^{-|v_d|}+
 \big(e^{v_d\cdot X_d}-e^{-|v_d|}\big).
\]
Call the second alternative open. Conditional on the vertex variables, the auxiliary edge choices are independent and the open probability is bounded by $1-e^{-2|v_d|}\le2|v_d|$. If the endpoints of $e$ are disconnected by the open edges, deleting the retained factor at $e$ leaves independent vertex models on the two components. Each is invariant under simultaneous left rotation of its vertex variables, so both endpoint rotations are independent Haar. Reinstating the factor gives precisely $h_e(z)$ as the mean. In the connected case the error is at most two. Thus even after mixing orbits the error norm is bounded by twice the sum over simple alternate paths of the products $\prod_{d\in\gamma}2\sqrt t |z_d|$. The comparison holds pointwise in $z,O$. It never asserts that the posterior edges are independent.

There are at most $5^l$ such paths of length $l$ on the cubic graph, and $l\ge3$. Conditional on $X$ the observation noises are independent and $\mathbb E[|Z_{t,d}|^2\mid X]=4+t$. Hence the $L^2$ norm of each product is $(2\sqrt{t(4+t)})^l$. Apply the triangle inequality before squaring and sum the geometric series. This proves the small-$t$ estimate without a simultaneous bound on the maximum of the observed fields. Compare [van den Berg and Maes (1994)](https://doi.org/10.1214/aop/1176988728) for percolation comparisons. Here the expansion is applied to the auxiliary observations on a gauge orbit.

### B. Large signals from the microscopic conditional law

Restore the integrated microscopic time slices and temporal links in the projected Wilson ring. This is legitimate by the Haar gauge projector at each step and the semigroup product. Given all other microscopic links, the prior at $e$ is Haar tilted by some $h\cdot X_e$ with $|h|\le H$, since the link occurs linearly in at most two temporal and four spatial plaquettes. The odd layer $O$ never fixes this link. In the posterior the additional field is $v=\sqrt t z_e$. Thus the conditional mean given $O,z$ is a mixture of $m(v+h)$, where $m(w)$ is the Haar mean under field $w$ and $h_e(z)=m(v)$.

The derivative of $m$ is the tilted covariance. At $r=|w|>0$ its operator norm is at most the trace, bounded by $2\mathbb E(1-\hat w\cdot X_e)\le3/r$. Indeed the density of $y=1-\hat w\cdot X_e$ is proportional to $e^{-ry} y^{1/2}(2-y)_+^{1/2}$ for $y\ge0$. The last factor is decreasing and reduces the mean relative to a gamma variable of shape $3/2$ and rate $r$. If $|v|\ge2H$ integrate the derivative along the segment to get $|m(v+h)-m(v)|\le6H/|v|$. For smaller nonzero $|v|$ the same bound follows from the trivial bound two. Finally, conditioning on the unit link and integrating the four-dimensional Gaussian,
\[
 \mathbb E |v|^{-2}
 =t^{-1}\int_0^\infty(1+2r)^{-2}e^{-tr/(1+2r)}\,dr
 =\frac{1-e^{-t/2}}{t^2}.
\]
This gives (71.1). As a separate check, the zero-field case $H=0$ forces $D_k(t)=0$ identically, as it must for independent Haar links.

### C. What remains after the two truncations

For the thermal criterion (62.2) with $S_k$, one can now discard both tails within $O(M k^{-3/2})$ by choosing $\epsilon_k=\epsilon_0 k^{-3/8}$ with $a(\epsilon_0)\le1/2$, and $T_k=(1+H^2) k^{3/2}$. The finite interval still grows with $k$ and with the microscopic couplings. The two bounds alone have no decay in $k$. In particular this truncation supplies no physical gap. It isolates the missing estimate in the intermediate signal range for the actual projected Wilson transfer.


## Verification and handoff after LXXI · 17 December 2026

- LXV–LXVI are conditional-projection estimates and obstruction tests. The SU(2) counterexample is in the full pinned column space. It does not disprove a physical mass gap.
- LXVII and LXX–LXXI are finite-cutoff identities or bounds. LXVIII gives a stronger sufficient anisotropic interval including a continuous-time limit with spatial cutoff retained. LXIX is a Gaussian comparison and a scalar counterexample. The Wilson parity dynamics do not have the Gaussian linear closure. None of these entries verifies a new four-dimensional continuum statement.
- Independent rederivations include the determinant check of (69.1), the entropy coefficient in LXX and the inverse-square moment by a Poisson mixture. WilsonWindows.py ran with assertions enabled. Exact checks cover sufficient constants, 79 window lengths and eight finite quaternion orbit identities. Numerical checks passed for 13 projection matrices in finite examples, 16 information inequalities, eight binary observation integrals (maximum absolute discrepancy below $3.0\cdot10^{-14}$), eight weighted column matrices, eight truncated Bessel tests, 16 Gaussian integrated predictions, cycle versus path traces and seven inverse-square moments. Finite subgroup checks test normalization only. No general theorem rests on quadrature or truncation. No Lean executable was available for these entries.
- The weighted window and projection-product methods have the precedents cited in LXV. The information identity used in LXVII is classical. The random-edge expansion in LXXI works after conditioning on a spatial gauge orbit. No control of independent observations on successive parity sweeps is presumed. This differs from testing a physical cube average directly. No estimate along the continuum tuning is imported from the literature.

**Target for LXXII.** Work on the intermediate integral in LXXI.C. Test a nonlinear analogue of the return difference in (69.1) on the actual projected kernel. A specific test is the integrated loss $S_j-S_{j+1}$, which equals half the integrated squared residual of predicting the $j$-step response from the other layer by orthogonal projection. Seek a $C M j^{-5/2}$ estimate on these losses and a separate terminal bound $S_{m^2}\le C M/m^3$, or a bound on all losses beyond $m^2$ with justified summability. Losses only up to the terminal scale cannot exclude slowly decaying modes. First test the proposed comparison against independent slow chains and against the gauge-invariant plaquette response in (70.1). If closure fails, use invariant loop observables with an explicit estimate on the information left outside their span. Preserve the distinction between a thermal bound, decay at a positive physical rate, and construction of a nontrivial continuum theory for every compact simple group. The Clay problem remains open in this record.


## LXXII. The integrated residual test fails without terminal control

Keep the positive physical transfer and posterior definitions of LXVII. For each posterior let $f$ be its centered vector of observed coordinates and $B$ its alternating conditional-expectation operator. Define
\[
 L_j=S_j-S_{j+1}=\tfrac12\int_0^\infty\mathbb E_z\|(I-B^2)^{1/2}B^j f\|^2 dt,\quad j\ge1.
\]
This is an averaged conditional prediction residual, and is nonnegative and nonincreasing in $j$ by spectral calculus. For any fixed finite Wilson cutoff, the posterior density at each fixed $(t,z)$ is strictly positive and bounded above and below against product Haar. Equality in both conditional contractions then requires a test measurable on both layers, hence constant. Consequently $B^{2k}$ tends strongly to zero on the centered space. Since $S_1<\infty$, dominated convergence gives
\[
 S_k=\sum_{j=k}^{\infty}L_j.\tag{72.1}
\]
This identity gives a sufficient all-scale loss test, $L_j\le CMj^{-5/2}$ for every $j\ge1$. It does not justify stopping the sum at a finite scale. No uniform rate is used in the proof.

**Counterexample to the truncated loss test, including the soft observation.** Take $N$ independent copies of the binary time ring in LXIV, with circumference $2m$, spin coordinates $X\in\{-1,1\}$, and single-link transfer $(1+rxy)/2$ with $r=e^{-m^{-4}}$. Observe each spin on slice zero in its own Gaussian channel. The posterior law factors over chains, and each coordinate's alternating conditional predictions remain in that chain. Set $U$ equal to a neighbor and $O$ equal to the opposite parity. The probability of disagreement is
\[
 \eta=\Pr(X\ne U)=\frac{(1-r)(1-r^{2m-1})}{2(1+r^{2m})}
 \le m^{-7}.
\]
For one coordinate the spectral inequality $(1-x^2)x^{2j}\le1-x^2$ on $[-1,1]$ implies
\[
 \frac{L_j}{N}\le\frac12\int_0^\infty
     \mathbb E\operatorname{Var}(X\mid O,Z_t)dt
 =H(X\mid O)\le h_2(\eta)
\]
where $h_2$ denotes the binary entropy in natural units. The equality follows by conditional I-MMSE with the limiting observation of a discrete variable, even though the integral of the unconditioned continuous-coordinate variance would generally diverge. Also $S_1/N=I(X;O)\ge\log 2-h_2(\eta)$. Thus for $m\ge2$,
\[
 L_j\le C N j^{-5/2}\quad(1\le j\le m^2),
 \qquad S_{m^2}\ge N(\log2-m^2 h_2(m^{-7})).
\]
In particular the desired loss rate throughout the proposed finite iteration range coexists with a terminal budget tending to $N\log2$. This is an obstruction to inferring the thermal estimate from finite-range residual bounds, even when using the exact, integrated nonlinear posterior operator. The model has no gauge constraint and the physical gap tends to zero when the microscopic spacing is $1/m$. It does not disprove any Wilson-specific terminal estimate.

**Decision.** Retain (72.1) as a sufficient criterion only with tail control. Directly applying another projection to an already slowly evolving response does not produce uniform access to its conserved information. We now change the observation analysis to include the gauge constraint before the parity iterations.

## LXXIII. Correction to the orbit expansion and a uniform replacement

In LXXI.A the assertion that all components of open edges have Haar endpoint rotations is false in general. If the observation fields are fixed, simultaneously left-multiplying the vertex rotations conjugates the edge variables and can change their observed likelihoods. For an explicit limiting example, take a component that is a simple cycle with representative holonomy a noncentral quaternion $h$. Large fields selecting a fixed edge assignment in that orbit force the root gauge rotation into one coset of the centralizer of $h$, which is a proper subgroup. Two disjoint cyclic components can therefore bias a link joining them even when there is no open path between its endpoints. The claimed factorization needs an additional tree condition.

Here is a repair that retains the $O(Mt^3)$ small-signal bound independently of volume and couplings. Keep the hypotheses and notation of LXXI, including the independent conditional auxiliary edge choices with open probabilities bounded by $2\sqrt t|z_d|$. For an observed edge $e=(u,v)$, exclude $e$ from the random open graph as before. If $u$ and $v$ are disconnected and the component of $u$ is a tree, drop the retained edge factor at $e$. Root that tree at $u$. Under independent Haar vertex rotations, the change to its root rotation and its edge variables is measure preserving onto the product Haar space, by recursively solving for the child rotation from each edge. The root rotation is independent Haar even with arbitrary nonnegative likelihoods on the tree edges. The variables of the other components are independent of this root. Consequently the joining edge has Haar law, and reintroducing the factor at $e$ gives exactly the single-link predictor in LXXI.A. This holds after conditioning on the gauge orbit, and then after mixing orbits.

The bad event is contained in the union of an alternate open path from $u$ to $v$, of length at least three, and a simple open cycle reached by a simple path from $u$, with the path edge-disjoint from the cycle. A cycle has length at least four. Encode the second witness by a path followed by a cycle, with a marked splitting point. There are at most $(l+1)6^l$ witnesses with $l$ distinct edges. The probability bound for any fixed witness is the product of its edge bounds, since conditional on the vertex rotations and the fields the choices are independent. Use the same conditional Gaussian product estimate and $L^2$ triangle inequality as in LXXI.A, then sum the two witness classes. With $d=12\sqrt{t(4+t)}<1$, this gives
\[
 D_k(t)\le4M\left(\frac{d^3}{1-d}+\frac{d^4(5-4d)}{(1-d)^2}\right)^2.\tag{73.1}
\]
The first summand bounds the alternate paths and the second sums $(l+1)d^l$ for $l\ge4$. Conditional orthogonality and contraction justify the same estimate for all $k\ge1$. This replaces the last entry in the minimum of (71.1). The large-signal estimate in LXXI.B is unaffected. In particular its two-tail scaling conclusion still holds, with a smaller absolute $\epsilon_0$ if necessary.

**Scope.** This repairs the argument without inserting any assumption on the size of the conditional cycles or on decay of the physical spectrum. It does not control the intermediate observation range. A tree-only path calculation cannot be extended to a cyclic gauge orbit by attributing independent Haar rotations to its endpoints.

## LXXIV. Replace noisy observations by a random subgraph of the physical slice

The corrected orbit argument can be supplemented with a channel comparison that works for the exact projected SU(2) Wilson probability law at **every** signal strength. Keep the finite spatial graph, and let $D$ be the opposite slice, the odd parity, or any other collection of variables outside the observed slice that is fixed by the independent gauge transformations of that slice. Write $X_E$ for the spatial link variables, $Z_t$ for their independent Gaussian observations. For a random subset $A\subseteq E$ write $r(A)=|A|-|V|+c(A)$ for its cycle rank, counting isolated vertices as components. With
\[
 p(t)=\min\{1,e^{4t}-1\},
\]
let $A$ include each edge independently with probability $p(t)$, independently of the Wilson law. Then
\[
 \boxed{I(D;Z_t)\le\mathbb E_A I(D;X_A)
              \le 2H\mathbb E_A r(A),\qquad H=2b+4s.}\tag{74.1}
\]
The first comparison is an inequality of mutual informations, not a bound on the pointwise posterior prediction losses $L_j$.

### A. Derivation of the channel comparison

Denote the single-link channel by $K_x=N(\sqrt t x,I_4)$ for $x\in S^3$. For any probability law $Q$ on the sphere, center $f\in L^2(Q)$. By Cauchy–Schwarz, the squared norm of its conditional mean after observing the channel output is at most
\[
 \|f\|_2^2\int\frac{\operatorname{Var}_Q(K_x(z))}{(QK)(z)}dz
 =\|f\|_2^2\,\mathbb E_{x\sim Q}\chi^2(K_x\Vert QK).
\]
Convexity of the reciprocal gives
\[
 \mathbb E_x\chi^2(K_x\Vert QK)
 \le\mathbb E_{x,y}\chi^2(K_x\Vert K_y)
 \le e^{4t}-1
\]
since Gaussian shifts at squared distance $t|x-y|^2$ have chi-square divergence $e^{t|x-y|^2}-1$. Ordinary conditional contraction improves the upper bound to one. Apply this to $f=dP/dQ-1$ to obtain the uniform chi-square contraction. Integrating it along $Q_u=(1-u)P+uQ$ yields the KL contraction with the same coefficient. Indeed $D(P\Vert Q)=\int_0^1\chi^2(P\Vert Q_u)du/u$ by differentiation and monotone endpoint limits. Finite divergence cases suffice for the information application; the infinite upper bound is automatic.

For any auxiliary conditioning variable $C$ coming from the other edges' channels, conditional on the input link the single output is independent of $(C,D)$, and hence
\[
 I(D;Z_{t,e}\mid C)\le p(t)I(D;X_e\mid C).
\]
The right is the conditional information of an independent erasure channel revealing $X_e$ with probability $p(t)$ and reporting the reveal flag. Replace the Gaussian channels one at a time, leaving the other output variables as $C$. The replacements use the chain rule and finish at the expectation over independent masks in (74.1). This is the erasure comparison of [Polyanskiy and Wu, Strong data-processing inequalities for channels and Bayesian networks](https://arxiv.org/abs/1508.06025), here with an explicit Gaussian sphere coefficient. Their [information-percolation work](https://arxiv.org/abs/1806.04195) also analyzes comparisons to randomly revealed inputs. We make no novelty claim for the information-theoretic inequality.

### B. Gauge elimination on each mask

For fixed $A$, take a spanning forest $F\subseteq A$. The joint distribution of $X_F$ conditional on any entire slice gauge orbit and $D$ is product Haar. This follows by the recursive tree-variable change in LXXIII, applied separately to all trees. Thus $I(D;X_F)=0$. Reveal $A\setminus F$ in arbitrary order. Given every other microscopic link the remaining link density relative to Haar is bounded by $e^{2H}$, as its Wilson action has a linear field of norm at most $H$. This upper bound remains under all the preceding disclosures and $D$ by averaging the microscopic conditional density. For a link $e$ with preceding disclosures $C$, the identity
\[
 I(D;X_e\mid C)
 =\mathbb E D_{\rm KL}(P_{X_e\mid D,C}\Vert\mathrm{Haar})
 -\mathbb E D_{\rm KL}(P_{X_e\mid C}\Vert\mathrm{Haar})
 \le2H
\]
uses the actual gauge-projected probability, realized by restoring temporal links. There are exactly $r(A)$ such reveals, proving (74.1).

A useful purely geometric bound is
\[
 \mathbb E_A r(A)\le
 M\min\left\{p,\ \frac{5^3p^4}{1-5p}\right\}\quad(5p<1).
\tag{74.2}
\]
Use only $Mp$ when $5p\ge1$. The rank is bounded by the total number of simple cycles present, since the fundamental cycles of any spanning forest are distinct simple cycles. On the stated cubic spatial graph each simple cycle has length at least four. For any fixed unoriented edge fix its direction to count cycles starting with it; the remaining $l-1$ steps have at most five choices each. This overcounts the cycles and gives (74.2). For small $t$, $p(t)=O(t)$, so the resulting information bound is of order $M H t^4$. LXXIII separately gives an order $Mt^4$ bound with no $H$ factor. The advantage here is that masks with no cycle have exactly zero information, with no expansion in the Wilson couplings. A mask with multiple cycles must keep their joint invariant data, even if they are in distinct spatial components.

### C. Terminal benchmark and limits

On a graph consisting of one simple cycle of length $l$, every proper mask is a forest. The exact comparison simplifies to
\[
 I(D;Z_t)\le p(t)^l I(D;X_E).
\]
This mirrors the order-four information expansion of LXX for a plaquette, with the small-signal exponent equal to the cycle length. It does not assume independent plaquettes. For an arbitrary graph one may combine (74.1) with the previous trace comparison $I(X;U,V)\le 2F(2p_0)-F(2mp_0)$ of (67.1), with $p_0$ the coarse temporal stride. The cycle-rank bound is useful only when the masks eliminate many redundant coordinates. As $t$ grows the comparison becomes the original slice information test and gives no uniform temporal decay. In particular differentiating (74.1) to bound $D_k(t)$ would be invalid, since derivative inequalities do not follow from upper bounds on cumulative information. This is a second, independent route to the low-signal regime and a description of its limitation.

## LXXV. An information-preserving observation on cycle variables

To leave the charged-link obstruction behind, fix a spanning tree $F$ of a connected spatial box with root $o$. For vertex $u$ let $P_u$ be the oriented path product from $o$ to $u$ along $F$. For each chord $e=(u,v)$ define $Y_e=P_uX_eP_v^{-1}\in SU(2)$. There are $r=M-|V|+1$ chords. Keep $(X_F,Y)$ as coordinates on the slice.

**Exact descent.** This change of coordinates preserves product Haar: holding $X_F$ fixed, each chord changes by independent left and right multiplication. Under vertex rotations, all $Y_e$ transform by the same conjugation by the root rotation. The subgroup with root rotation fixed to one acts transitively on the tree link assignments with $Y$ unchanged. Since the physical transfer kernel has independently gauge-invariant endpoints, in these coordinates its kernel depends only on $Y$ and $Y'$, and is invariant under separate simultaneous conjugations at both endpoints. The embedding of functions of $Y$ into the full slice space is isometric, and the original physical transfer factors through its image. Integration over the redundant tree variables is exactly a normalized Haar integral. All nonzero eigenvalues, including the vacuum and the physical thermal trace, agree with those of the reduced kernel. Null spaces outside the image do not contribute to positive-time traces. Furthermore the same factorization holds on every time ring, so $X_F$ is independent Haar conditional on the entire cycle variables at all times and on all the other tree variables. For the opposite slice or odd layer $D$, therefore,
\[
 I(X;D)=I(Y;D).
\]
This is an exact finite-lattice gauge fixing, including its residual root conjugation, not a replacement of the Wilson dynamics.

**A different channel with the same limiting information.** Observe $Y$ in independent ambient Gaussian noise $Z'_t=\sqrt tY+G'$. Define $D'_k(t),S'_k$ as in LXVII using these $r$ quaternion coordinates and the actual reduced transfer ring. Equations (67.1)–(67.3), including the Chebyshev thermal criterion with $S'_k$, follow unchanged because the sufficient information is preserved and the conditional expectations still propagate one temporal step. At zero signal, the single-chord imaginary components have conditional mean zero by root conjugation invariance, whereas the real part is the based fundamental Wilson loop. Thus
\[
 D'_k(0)=\sum_{e\notin F}\|B_0^k(\operatorname{Re}Y_e-
                 \mathbb E\operatorname{Re}Y_e)\|^2.\tag{75.1}
\]
This is in the unobserved physical dynamics. In contrast to the original Gaussian observations, the invariant trace components appear at order zero. The same upper bounds $D'_k(t)\le r\min\{1,36H^2/t^2\}$ hold. In the microscopic link law, condition on the tree variables and all links except this chord. The map from the chord to $Y_e$ is an orthogonal transformation of quaternion coordinates. Every other based cycle coordinate is fixed. The prior field therefore has norm at most $H$ and the observation is just the additional linear field. Averaging the conditional mean of that link and applying the large-signal proof of LXXI.B establishes the bound, irrespective of how long its fundamental cycle is.

**Limitation and next choice.** Some fundamental cycles for a spanning tree can be macroscopically long. Formula (75.1) contains precisely those long-loop responses, so independence or a bounded spatial support of these tests cannot be presumed. The prior observation scheme remains useful at short signals through the corrected LXXIII. The new channel removes gauge redundancy exactly at all signals and preserves the Wilson spectrum but it does not establish the missing estimate. A potentially useful next step is to select spanning forests inside spatial blocks, then connect their roots along an additional tree. Quantify the information of the crossing chords and of the relative conjugation frames, retaining both in the actual reduced transfer. Discarding relative frames merely because two blocks contain independent tree variables would repeat the error corrected in LXXIII.

## Verification and handoff after LXXV · 17 December 2026

- Recovered (72.1) independently by telescoping and spectral convergence. The binary counterexample explicitly keeps the Gaussian observation integral. Its entropy bound relies on the discreteness of the test model and is not imported into the continuous Wilson law.
- LXXIII corrects the component factorization in LXXI.A and replaces its unverified explicit small-signal constant with (73.1). The scaling and large-signal conclusion survive. This correction is needed even at finite cutoff.
- The uniform channel comparison and finite-mask estimate (74.1) were derived separately using Cauchy–Schwarz and the conditional entropy chain rule. Their literature precedents are linked in LXXIV. No novelty is claimed for general erasure comparisons. LXXV uses standard maximal-tree gauge fixing with an exact information identity and a different Gaussian channel.
- WilsonErasure.py passed: eight binary entropy bounds, the exact Q8 tree-variable bijection and disconnected-cycle counterexample, four rational rank polynomials with all 128 masks, 28 Gaussian contraction quadratures and 4096 exact cycle coordinate and gauge-equivariance checks. These checks support the finite analogues and constants, not the continuum steps. No Lean executable was available. All analytic statements concern finite lattices, positive cutoffs, or the explicitly labeled comparison models.
- The prior anisotropic mass estimate has not been improved in this cycle. The new results avoid a false inference of thermal control from small residuals and preserve the invariant physical transfer when changing observation coordinates.

**Target for LXXVI.** Use the hierarchy of rooted trees in LXXV to analyze local cycle information and joining frames. Prove an explicit bound on the contribution of crossing chords to $S'_k$ using actual conditional transition laws, or construct a counterexample to the proposed block decomposition. Track the residual budget after combining blocks, and separate any factor caused by the spatial boundary area from physical-volume scaling. Do not infer the thermal estimate from a truncated derivative estimate or from gauge fixing alone. If that program also lacks scale control, investigate a different spectral test on the unobserved invariant Wilson operator rather than iterating the same observation losses. Full continuum existence for all compact simple groups and a positive physical gap remain open in this investigation.


## LXXVI. Exact information accounting for joining spatial blocks

Use the physical Wilson transfer from Section 2. Partition the connected spatial graph into connected vertex blocks $V_i$, with internal edges $E_i$ and crossing edges $C$. Select a rooted spanning tree inside each block. For an internal chord define $U_e=P_u X_e P_v^{-1}$ using paths from the root of its block. For a crossing edge define $W_e=P_u X_e P_v^{-1}$ using the two respective roots. The same Haar coordinate change as LXXV applies, with independent residual root gauge rotations in the various blocks. Let $U$ and $W$ be the corresponding collections. Denote by $[U]$ the joint collection of independent simultaneous conjugacy orbits, one orbit per block.

For $D$ comprising the opposite temporal slice, or the opposite parity on a Wilson ring, the **exact decomposition** is
\[
 I(X;D)=I([U];D)+I(W;D\mid U).
 \tag{76.1}
\]
The internal tree variables are independent Haar conditional on $U,W,D$, since tree fixing with each root held fixed acts transitively on the tree assignments. After integrating $W$, the marginal of $(U,D)$ is invariant under independent root conjugations. Conditional on $[U],D$, the orbit representatives have the unique invariant orbit law, independent of $D$. Thus $I(U;D)=I([U];D)$, and the information chain rule gives (76.1). No factorization between different block orbits is asserted. In particular, replacing $I([U];D)$ by a sum of unconditional individual block informations would omit possible joint information.

With $H=2b+4s$ as in LXXI, write $c=|C|$. The following bound holds even if the internal spatial couplings are large:
\[
 0\le I(W;D\mid U)\le 2Hc.\tag{76.2}
\]
To see this, restore microscopic temporal links and condition additionally on the tree assignments. Their distribution is independent of $U,W,D$. Given those trees and all microscopic links except a single crossing edge, the corresponding $W_e$ is an orthogonal image of a Haar variable with its Wilson linear tilt of norm at most $H$. Its density relative to Haar is bounded by $e^{2H}$. This remains true after averaging with only $D,U,W_{<e}$ disclosed. Apply the conditional information identity in LXXIV.B one crossing edge at a time. In particular, a sequential Gaussian channel which first observes $U$ to completion and then $W$ has an integrated crossing budget at most $2Hc$ by conditional I-MMSE. This is a bound for that ordered channel, not a claim about the crossing-coordinate portion of the simultaneous Gaussian interpolation in LXXV.

For cubic blocks of side $q$ dividing a periodic spatial box of side $N$ (with $q<N$), the exact number of crossing edges is $3N^3/q$. For a hierarchy formed by merging blocks, each crossing edge is assigned only at its first joining level. Regroup the initial crossing reveals in this order, keeping all earlier disclosures as conditioning data. The total number of charged crossing-edge reveals across the hierarchy is at most the number of edges crossing the initial partition; a new coordinate system alone supplies no improvement in the temporal rate. In particular $2Hc$ scales with boundary area, and at a single macroscopic partition it can diverge in physical continuum units.

### A. An obstruction on the actual physical kinetic Wilson transfer

Consider two disjoint oriented elementary square loops attached by a single bridge $w$ between their roots. Use the physical Wilson kernel with $s=0$, $b>0$, on this graph. This is also a local motif embedded in a larger cubic kinetic lattice, with the other links unused by the witness. Let $A,B$ be the two loop holonomies and write their imaginary quaternion parts as $v(A),v(B)\in\mathbb R^3$. The function
\[
 f(X)=v(A)\cdot\operatorname{Ad}_{w}v(B)
\]
is gauge invariant. Haar averaging the bridge gives zero conditional expectation given all internal links. At $s=0$ the vacuum is the constant vector, with product Haar marginal, and the physical Markov transition on invariant tests is exactly the product kinetic evolution restricted to such tests. For SU(2) the one-link normalized convolution eigenvalue on spin $j$ is $k_j(b)=I_{2j+1}(b)/I_1(b)$, where $I_l$ is the modified Bessel function. The matrix coefficients of each loop edge in $f$ have spin $1/2$, while the bridge is spin one. Consequently
\[
 K_{\rm phys} f=k_{1/2}(b)^8 k_1(b)f,\qquad
 \mathbb E f^2=3/16,\quad |f|\le1.\tag{76.3}
\]
The second equality follows from two independent Haar holonomies, with coordinate covariance $I_3/4$ on the imaginary parts. The dot product is invariant under residual conjugation but is not determined by the two individual loop traces. Thus even on a tree of blocks with no coarse chord, a crossing link can transmit physical information by carrying a relative conjugation frame.

At temporal separation $L$ in the stationary kinetic vacuum chain, set $D=X_L$. Comparing the actual joint law to the law with $W$ and $D$ made conditionally independent given $U$ gives a difference in the expectation of $f(X_0)f(X_L)$ equal to $(3/16)(k_{1/2}^8 k_1)^L$. Its expectation under the conditional product is zero by the Haar bridge average given $U$. Pinsker's inequality yields
\[
 I(D;W\mid U)\ge\tfrac12\left[\tfrac3{16}
    (k_{1/2}^8 k_1)^L\right]^2>0.\tag{76.4}
\]
If there are $J$ such motifs on distinct crossing edges at a planar interface, use the full cubic kinetic graph with two vertex blocks and disjoint local squared loops inside them. The reduced crossing variables are independent Haar conditional on all internal data in this vacuum. Therefore the chain rule and that conditional independence give $I(D;W\mid U)\ge\sum_{e\in C}I(D;W_e\mid U)$. Each selected bridge witness is a function of $W_e$ and $U$, so (76.4) gives the lower bound with the factor $J$. The motifs can be spaced by a fixed number of lattice units along the interface, making $J$ proportional to lattice boundary area. At $b\to\infty$ with $L/b$ tending to a fixed positive constant, $k_j(b)=1-2j(j+1)/b+O_j(b^{-2})$ for the two fixed spins, so the lower bound per motif tends to a positive value. This exact comparison model is not the interacting isotropic continuum sequence. It rules out dropping relative frames or deducing a sub-area information bound simply from a block tree.

## LXXVII. A physical transfer theorem for completely cut cross-plaquette interactions

Now allow arbitrary nonnegative Wilson spatial couplings inside each block. Retain every crossing link and every vertex gauge constraint, but remove the spatial plaquette action involving crossing links. This defines a specific auxiliary Wilson transfer $T_{\rm cut}$; it is not the original interacting lattice transfer. Let $T_i$ be the unprojected transfer within block $i$, $P_i$ its full vertex gauge projector, and $K_b$ the normalized crossing-link kinetic convolution. In temporal gauge
\[
 T_{\rm cut}=\bigotimes_i T_i\otimes K_b^{\otimes c}
\]
before restricting by the full global gauge projector $P_G$. The factorization follows because the spatial multiplier is independent of all crossing links. Write $\lambda_{0,i}$ for the top eigenvalue of $T_i$ and $Z_i(L)=\operatorname{Tr}(P_i T_i^L)$. Work at finite cutoff and positive integer $L$. The kernels are strictly positive and trace class, and the top block eigenvector is invariant by uniqueness and gauge equivariance.

Peter-Weyl decomposes each crossing-link space into $V_j\otimes V_j^*$ for SU(2), on which $K_b$ is the scalar $k_j(b)$. These crossing representations are conserved by $T_{\rm cut}$ and the gauge projector. For a fixed set of spins $\mathbf j$ let $P_{\mathbf j}$ be the corresponding crossing-sector projection. Its physical transfer norm satisfies
\[
 \|(P_G T_{\rm cut})|_{\mathbf j}\|\le\prod_i\lambda_{0,i}
                         \prod_{e\in C}k_{j_e}(b).\tag{77.1}
\]
The all-zero crossing sector is exactly the tensor product of the block physical Hilbert spaces, and its top eigenvalue attains $\prod_i\lambda_{0,i}$. Therefore the physical cut vacuum eigenvalue is that product, and the normalized physical gap is at least the minimum of the block gaps and $-\log\sup_{j>0}k_j$. These are dimensionless per-transfer gaps. If the quotient crossing graph is a tree, all crossing representations must be integer spin: apply the central gauge transformation $-1$ at all vertices on one side of any bridge cut. More generally the half-integer crossing edges must form an even subgraph of the quotient multigraph, by applying that transformation to each block. This improves the allowed minimum crossing energy on a tree. For other compact groups the norm bound holds for nonnegative normalized representation eigenvalues, and the central characters must balance at each block.

### A. Trace estimate relative to physical block traces, without charged block partition functions

Define the twisted block trace $F_i(g)=\operatorname{Tr}(U_i(g)T_i^L)$, where $U_i$ acts by vertex gauge rotations. It is real and nonnegative, since it is the integral of the nonnegative block kernel with one argument gauge transformed. Its integral against product vertex Haar is $Z_i(L)$. For every oriented crossing edge from $u$ to $v$, the twisted trace in spin $j$ is $k_j(b)^L\chi_j(g_u)\overline{\chi_j(g_v)}$. Thus the full projected trace is an integral of the product of the block twisted traces and crossing-edge character sums. Absolute convergence follows from $\sum_j(2j+1)^2k_j^L<\infty$ for the Wilson kinetic kernel (smooth on a compact group, or directly by the Bessel formula). Positivity of each sector trace and $|\chi_j|\le2j+1$ imply
\[
 1\le\boxed{\frac{\operatorname{Tr}(P_G T_{\rm cut}^L)}
                       {\prod_i Z_i(L)}}
 \le\sum_{\mathbf j\;\text{central parity allowed}}
          \prod_{e\in C}(2j_e+1)^2 k_{j_e}(b)^L.\tag{77.2}
\]
The lower bound is the zero crossing sector. To derive the upper bound per sector, integrate its character expression against the nonnegative $\prod F_i$ and use the absolute character bound. No bound by unprojected block trace is needed. Normalizing by the vacuum eigenvalues gives exactly the same quotient for thermal traces.

For a more explicit SU(2) form put
\[
 A_L=\sum_{j=1,2,\ldots}(2j+1)^2 k_j^L,\qquad
 B_L=\sum_{j=1/2,3/2,\ldots}(2j+1)^2 k_j^L.
\]
Then the right side of (77.2) is bounded by
\[
 (1+A_L)^c\sum_{S\;\text{even}}
       (B_L/(1+A_L))^{|S|}.\tag{77.3}
\]
Here the sum includes parallel-edge two-cycles in the quotient graph. On a tree the sum is one. More generally, any even subset decomposes into edge-disjoint simple cycles; choosing one decomposition deterministically gives an injection into families of cycles. Consequently the sum is bounded by the product over simple cycles of $1+t^{|\gamma|}$ with $t=B_L/(1+A_L)$, and also trivially by $(1+t)^c$. The center tests are necessary conditions only, with additional intertwiners required in general.

This uses the standard representation decomposition and group projector (see [Burgio et al., The basis of the physical Hilbert space of lattice gauge theories](https://arxiv.org/abs/hep-lat/9906036) and [Oeckl and Pfeiffer, The dual of pure non-Abelian lattice gauge theory as a spin foam model](https://arxiv.org/abs/hep-th/0008095)). The estimate (77.2) is a direct trace comparison derived here for the cut transfer; novelty is not asserted. Unlike the crude count in (76.2), it explicitly suppresses the crossing degrees of freedom at positive temporal length.

### B. Uniform disappearance of crossing sectors in a cut-model scaling limit

Use the free SU(2) return-kernel estimate in XXXV and LXVIII.A with $n=\lceil 2b+3\rceil$: $\sum_{j>0}(2j+1)^2 k_j^n\le0.23$. Scalar positivity implies for $L\ge n$,
\[
 A_L+B_L\le0.23^{\lfloor L/n\rfloor}.
\]
Indeed each block of $n$ powers costs at most $0.23$ per nontrivial representation, and the first block has the summed bound. Thus (77.2) gives
\[
 0\le \log\frac{\operatorname{Tr}(P_G T_{\rm cut}^L)}
                       {\prod_i Z_i(L)}
 \le c\,0.23^{\lfloor L/n\rfloor}.\tag{77.4}
\]
In particular, suppose along a sequence $a\downarrow0$ that $b(a)=O(\log(1/a))$, $L(a)\ge c_0/a$ for some $c_0>0$ and $c(a)=O(a^{-d})$ for fixed $d$. The right side tends to zero. This is an unconditional statement under these scaling hypotheses about the **cut** transfer with arbitrary internal spatial coupling. It does not require a gap or a trace bound inside blocks. The proof controls the ratio even if both individual physical block and total physical traces grow. It does not show that the blocks themselves possess bounded thermal traces and cannot be applied with cross-plaquettes still present.

## LXXVIII. The first interaction correction has exact surface scaling

An instructive test of restoring the omitted cross-plaquettes is available for the continuous-time lattice Hamiltonian of XXXVII, with spatial cutoff retained. Work on an open cubic box or periodic lattice of side at least five, partitioned into rectangular vertex blocks (individual intervals along each axis). Put
\[
 H_0=-\tfrac12\sum_e\Delta_{S^3,e}-\kappa_{\rm in} V_{\rm in},\qquad
 H(g)=H_0-gV_\times,\qquad
 V_\times=\sum_{p\;\text{cross}} \phi(X_p)
\]
on the physical gauge-invariant space, $V_{\rm in}$ the sum of internal plaquettes, $\phi=\operatorname{ReTr}/2$, $g\ge0$. Internal couplings may also be inhomogeneous. Denote the number of cross plaquettes by $J$. Let $P$ project to trivial crossing-link representations (Haar averaging all crossing links) and $Q=I-P$. The zero crossing-sector vacuum energy $E_0$ is the sum of the physical block energies and equals the cut vacuum energy by the product argument of LXXVII. The kinetic penalty of a nontrivial crossing SU(2) spin is $2j(j+1)\ge\delta=3/2$, so $Q(H_0-E_0)Q\ge\delta Q$ independently of internal couplings. If the quotient crossing graph is a tree, one may use $\delta=4$. The estimates below use any such lower bound.

**Exact interaction identity.** Every cross plaquette contains either two or four crossing edges for this rectangular partition, and distinct cross plaquettes have distinct sets of crossing edges. For a two-edge set the two crossing edges are parallel nearest neighbors which determine the plaquette. A four-edge set is the entire elementary square. On the indicated periodic sizes no pair is shared by different elementary squares. Every occurrence of a crossing link in the trace is linear in its quaternion coordinates, including an inverse occurrence. Haar integration gives
\[
 PV_\times P=0,\qquad
 PV_\times Q V_\times P=\frac{J}{4}P,\qquad
 \|QV_\times P\|=\frac{\sqrt J}{2}\quad(P\ne0).
 \tag{78.1}
\]
For the middle equality expand the square. A pair of distinct plaquettes has a crossing link in their symmetric difference; integration gives zero. A repeated plaquette has $\int\phi(X_p)^2dX_e=1/4$ for any one crossing link, holding all others fixed, by Haar invariance. The operator identity on the zero crossing sector follows. More generally for real couplings $g_p$ the squared norm of the corresponding off-diagonal interaction is exactly $\sum_p g_p^2/4$. The proof uses the physical subspace and its crossing Haar projector, which commutes with all gauge rotations. It avoids an estimate linear in $J$ for the off-diagonal norm.

### A. A quantitative gap test in the controlled finite-system regime

To keep notation short use equal $g$ and set
\[
 d=\delta-gJ,\qquad \beta=g\sqrt J/2.
\]
For $d>0$, $Q(H(g)-E_0)Q\ge dQ$, by $\|V_\times\|\le J$. Put $A=P(H_0-E_0)P$, and let $\gamma>0$ be the first nonzero eigenvalue of $A$ (or a lower bound), with unique block-product vacuum. If a threshold $t$ satisfies
\[
 0<t<\min(d,\gamma),\qquad
 \beta^2<(d-t)(\gamma-t),
 \tag{78.2}
\]
then the physical gap of $H(g)$ is at least $t$.

For the proof write $H'=H(g)-E_0$ in $P,Q$ blocks. The $P$ diagonal is exactly $A$. For $t<d$ the $Q$ diagonal of $H'-t$ is invertible positive. Completing the quadratic form gives the Schur complement
\[
 A-tP-g^2 PV_\times Q[Q(H'-t)Q]^{-1}QV_\times P,
\]
bounded below by $A-(t+\beta^2/(d-t))P$. All vectors in $P$ orthogonal to its single vacuum have positive form by (78.2), so the full form is positive on a codimension-one subspace and has at most one spectral eigenvalue below $t$. Compact resolvent follows from the elliptic kinetic operator on a finite product of compact spheres and the bounded potential, also on the invariant subspace. The vacuum variational energy of $H'$ is at most zero by (78.1). Therefore its gap is at least $t$. The same block equations give for its normalized ground state $\psi_g$
\[
 \|Q\psi_g\|\le (\beta/d)\|P\psi_g\|.
\]
These are actual Hamiltonian estimates in the specified regime. For example one may take $t$ approaching $\min\{d/2,\gamma-2\beta^2/d\}$ if this is positive. The correction has a sum-of-squares boundary numerator, yet the condition $d>0$ still shrinks with boundary area. The proof neither covers arbitrary coupling nor controls the continuum cutoff. At discrete temporal spacing the corresponding plaquette factor is an exponential multiplier; (78.1) refers to its linear potential in the continuous-time Hamiltonian, not to the full exponential.

## LXXIX. Why a global projection onto the bare block vacuum sectors can fail

The requirement in LXXVIII that the excited crossing sector stay above the bare cut vacuum energy is a serious limitation, rather than a harmless constant. Test it on the fully solvable independent two-level model on $n$ sites,
\[
 H_0=\sum_{i=1}^n\delta |1_i\rangle\langle1_i|,\quad
 V=\sum_{i=1}^n(|1_i\rangle\langle0_i|+|0_i\rangle\langle1_i|)/2,
 \quad H=H_0-gV.
\]
The bare projection $P$ onto $|0\cdots0\rangle$ has $PVP=0$ and $PVQVP=(n/4)P$, exactly the same algebra as (78.1). The single-site ground energy is
\[
 e_-=\tfrac12(\delta-\sqrt{\delta^2+g^2})<0
\]
and the true many-site gap is exactly $\sqrt{\delta^2+g^2}$ for every $n$ by tensorization. Nevertheless, an excited-sector vector consisting of $|1\rangle$ at the first site and the dressed single-site ground vector at each of the other sites is in $Q$ and has energy $\delta+(n-1)e_-$ relative to the **bare** ground energy zero. This tends to minus infinity for fixed $g>0$. So $QHQ$ need not stay above the bare vacuum even for a system whose true gap is uniform and explicitly positive. The use of the bare energy in the Schur complement is the obstruction. This auxiliary example does not claim that the Wilson Q-sector has the same behavior. It rules out a volume-uniform theorem using only the algebra (78.1), the free penalty $\delta$, and the bare-sector energy comparison.

**Next route.** Exploit the selection rule from (78.1) locally rather than requiring a global bare sector to remain empty. At finite cutoff, each fundamental Wilson plaquette multiplier changes every touched link spin by $\pm1/2$ by the SU(2) tensor product rule. In the cut transfer, the crossing sectors are conserved even when the internal dynamics are interacting. This identifies precisely the virtual joining excitations produced by the omitted plaquettes. One can investigate vacuum-energy cancellation via a local dressed block projection or a connected expansion for the transfer trace relative to the dressed vacuum. The example above requires that any such comparison be anchored to a common interacting vacuum energy. An argument based merely on the norm of each creation operator cannot justify convergence: the spectral denominator and connected expansion at the desired running couplings must be proved.

## Verification and handoff after LXXIX · 17 December 2026

- LXXVI is a finite-cutoff gauge-variable change and conditional information estimate. Its bridge obstruction uses the actual kinetic physical transfer in the stationary vacuum chain. The finite-area lower bound is not claimed at nonzero spatial interactions.
- LXXVII bounds the exact physical projected cut transfer relative to the product of *physical* block thermal traces. Its trace-ratio limit is proved under the indicated scaling assumptions even without any block gap, but does not apply to the original full Wilson action after restoring crossing plaquettes.
- LXXVIII establishes a quadratic, area-sized off-diagonal interaction norm and a gap criterion in a controlled continuous-time finite-spatial-cutoff regime. The global Q-sector assumption cannot simply be replaced by the kinetic penalty, as the exactly solvable LXXIX example illustrates.
- Independent algebra checks used the finite quaternion group, an exact Z2 gauge-invariant Fourier basis, finite character sums and direct matrix diagonalization. WilsonBlock.py passed 512 quaternion motif evaluations, 64 conditional means, six truncated SU(2) character/return tests, 12 physical Z2 trace comparisons and their sector checks, 60 diagonal and 1770 off-diagonal exact cross-plaquette checks, 100 Schur complement matrix tests, and nine two-level counterexample parameter checks. Truncated numerical sums are calibration checks, not the analytic tail proof. The finite group checks verify analogous algebra and do not replace the SU(2) Haar derivations. No Lean executable was available.
- Comparison with the original Peter-Weyl gauge basis and spin-foam duality literature is given in LXXVII. No mathematical priority is asserted. The full Clay existence and mass gap requirements remain open in this investigation; the earlier controlled anisotropic interval is not extended by the cut-model limit.

**Next LXXX.** Investigate whether local dressing of a crossing-link representation sector can cancel the area-sized vacuum-energy shift while preserving a positive sector penalty. Start with two crossing plaquettes sharing one crossing link and compute the exact connected second-order vacuum energy and effective interaction, using the physical Wilson Hamiltonian with arbitrary internal block dynamics where possible. Test if the candidate expansion has uniform connected bounds or if small internal gaps invalidate its denominators. In discrete time, retain the precise Wilson exponential plaquette factors and their representation selection rules. Do not equate the cut thermal ratio to the full thermal ratio. If no controlled extension exists at the running weak-coupling sequence, change to an uncut physical spectral test.

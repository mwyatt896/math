# Yang–Mills §§1243–1248 · What the finite representatives must preserve

20 December 2026 · Six parallel research branches and joint verification

**Conclusion.** A finite representative must retain endpoint information while also paying a positive cost under the eight erasures. Every finite linear combination consisting solely of erasure residuals misses the endpoint exactly. The two tasks therefore require different constructions. Keep physical observables as the representatives and use compensated residuals to test their loss.

A second route reduces the required box estimate to a single directional trace test. Neither route supplies the missing physical estimates at present. No physical mass gap is claimed.

## §1243 · Exact endpoint test

Fix the selected theory, its positive unit-time transfer $S$, a finite sum $z$ of centered words and an endpoint projection $P$ in the finite real Wilson space. Write

$$M=\|z+S^2z\|^2,\qquad H=2(\|Sz\|^2+\|S^2z\|^2),\qquad
D_\epsilon=\frac{\max(H-\epsilon,0)^2}{H+\epsilon}.$$

For $\epsilon>0$, the old three moment tests for $f$ and some predictor $y$ are equivalent to

$$|\|f\|^2-M|\le\epsilon,\qquad \|Pf\|^2\ge D_\epsilon.$$

The cross target equals $H$ by self-adjointness. Conditional expectation maximizes overlap with the admissible predictors at fixed norm. For any nonzero $f$ admitting positive rescaling, some scaling passes precisely when

$$\frac{\|Pf\|^2}{\|f\|^2}\ge \frac{D_\epsilon}{M+\epsilon}.$$

Endpoint1248 proves these reductions, including the statement for the actual endpoint algebra. A separate scale per word does not by itself provide a jointly linear physical realization.

## §1244 · Two independent states and one positive law

The continuum pair can be chosen in principle. Start with the nonzero centered token excitation. If each of three fixed boosts preserved its line, the translation coefficient would be constant along the six null lines obtained by contraction. These span spacetime, forcing translation invariance, contrary to vacuum uniqueness. Thus one boost gives an independent second state. PairAndTorus.md proves the argument on paper. Boost.py verifies the rational matrices only.

Phase1248 imports the upstream finite reflection theorem. Given one bounded admissible interior selector $h\ge\ell>0$, the common law with weight $h(U)h(\theta U)$ has normalizer at least $\ell^2$ and is reflection positive for every admissible probe pair. This applies before choosing linear combinations. Identifying this law with the required cutoffs and proving convergence of the centered mixed readings, repeated-site norms and endpoint data remain open. A constant selector gives the original mixture. Transport by a square root of a density can change centering.

## §1245 · A seven-link extraction for adjacent trace products

For a finite four-dimensional SU(2) lattice use normalized traces, $r_j=I-P_j$ for one-link resampling, $L=\sum_jr_j$, $D(f)=\sum_j\|r_j f\|^2$ and $R(f)=\|Lf\|^2$. For a pair of plaquettes sharing a link $e$, let $A$ be their seven-link union and $F_A$ the product of the two traces. Remove its shared-link Haar average and compensate the touching action $s_A$ with $T_A=e^{-s_A}(I-Q_e)F_A$. For $f=u+v$ with $u$ a sum of continuous single-face readings and $v=\sum b_A F_A$, the calculation yields

$$\langle T_A,Lf\rangle=7b_A\langle T_A,F_A\rangle.$$

Thus one can extract the adjacent products first, then the prior single-trace directions without restoring the pair readings. The resulting paper bounds are

$$D(v)\le J R(f),\quad D(f)\le[2J+4K(1+325J)]R(f),$$

where $J=39900e^{72|\beta|}$ and $K=144\cosh^2(24|\beta|)$. The constants are independent of volume at fixed coupling and deteriorate rapidly with coupling. The estimate concerns a restricted class and heat-bath time. The full remaining kernel and physical time comparison are open.

Residual.md details the proof. Residual1248 checks the scalar assembly only. The lattice support check passed 13,755 integer-lattice comparisons and 604,485 periodic comparisons for sides 4 through 9. PairAndTorus.md gives the lifting argument for larger periods. At zero coupling the trace product on three disjoint squares escapes both extractions but has generator eigenvalue 12. Invisibility by itself does not imply slow decay.

## §1246 · A conditional bridge with fewer tests

Local1248 uses a dictionary of finite Wilson observables $v_i$ and arbitrary eight-component witnesses $w_i$. Write $R_8 f=((I-P_c)f)_c$. For the matrix

$$H_{ik}=\langle R_8 v_i,w_k\rangle+\langle R_8 v_k,w_i\rangle
-\langle w_i,w_k\rangle-\eta\langle v_i,v_k\rangle,$$

positive weights $u_i$ with $H_{ii}u_i\ge\sum_{k\ne i}|H_{ik}|u_k$ imply $\|R_8 f\|^2\ge\eta\|f\|^2$ on the entire dictionary span. This follows by completing squares and allows overlapping atoms. The row condition is sufficient. Failure does not settle the actual lower bound.

**Necessary control.** Joined1248.budgetAngle (Lean declaration Selection.budgetAngle) proves that every nonzero signal paying this cost has endpoint fraction at most $1-\eta/8$. Local1248.blind1248 gives zero fraction for any finite sum of color residuals, even across colors. Adding an independently adjustable endpoint-only component would create a zero-cost direction. A viable family must couple both parts.

**Joint theorem.** For $0<\eta<8$, the selected positive contractive transfer with the required Laplace law, a positively scalable class, and a common certified pair budget, it suffices to meet the §1243 fraction test only for centered word sums satisfying

$$\|Sz\|^2>\frac{16-\eta}{16+\eta}\|z\|^2,\qquad
\epsilon=\frac{\eta M}{2(\eta+32)}.$$

The price estimate holds at all sufficiently late volumes and then sufficiently fine meshes per volume. The matched rays are required at arbitrarily late volumes and arbitrarily fine meshes there. The checked implication Selection.joint1248 excludes energies in $(0,\operatorname{artanh}(\eta/16))$. Using exact matching to arbitrary precision gives the older, stronger rate with denominator 8. This reduction trades rate for a single relative tolerance and a restricted test set.

**Circularity check.** A prior contraction of the indicated size makes the slow set empty. The theorem is a conditional contradiction scheme. To obtain an independent proof, derive the representative rule from the Wilson law before checking decay. The team has not proved the two uniform physical inputs.

## §1247 · Two alternatives

**Trace law.** Boxes1248 reduces the box seed to a single directional requirement on a compatible rectangular transfer law. At $n=R/a$ and spatial side $2n$ require

$$2\log\operatorname{Tr}(T^n)-\log\operatorname{Tr}(T^{2n})\le 1/400.$$

Four scale doublings give the cube discrepancy at $16n$ with threshold $1/1120$. The conditional rate is $\log(2)/(256R)$. The new LooseID condition accepts cofinal one-sided comparisons with controlled errors instead of exact representations of every limiting probe. The actual trace law, its purity bound and nonzero insertions are still required. A twofold degenerate leading space shows why general trace positivity is insufficient. See Boxes.md.

**Slow-mode compression.** The finite SU(2) analysis uses a degree truncation once on a slow eigenvector. With cutoff error $e_D$ and a uniform two-replica bound $Z\preceq(1-g)G$ on the retained centered space, a positive eigenvalue $s\ge1/2$ obeys $(1-4e_D^2)s^{2m}\le1-g$. No factor of the number of steps multiplies the tail. The scalar implication is checked, the analysis and physical hypotheses are separate. See Slow.md.

## §1248 · Verification and decision

The six concurrent branches overlapped the planned waves. All 48 assignments were investigated. Several reached a conditional reduction or an explicit obstruction. The following register records scope, including the ones that remain open.

| Assignments | Evidence and outstanding work |
|---|---|
| 01–06 | Endpoint proof checked. Seven historical LVII scalar proofs recovered in Pairs1248. Slow-mode bounds derived. Upstream and common-law conditions identified. Slow-test vacuity audited. |
| 07–12 | Continuum pair exists by the boost argument on paper. Finite tilt and endpoint optimization checked. Repeated-site control, actual joint convergence and centering transport remain open. |
| 13–18 | Seven-link extraction, disjoint controls, two successive kernels and an explicit missed direction. Geometry tested and constants checked. Full integral backfill and remaining kernel open. |
| 19–24 | Pairwise witness certificate, conditional Wilson floor and impossibility of residual-only representatives checked. Physical dictionaries and row margins open. |
| 25–30 | Directional test, relaxed insertions and degenerate controls. Physical law, uniform pressure input and nonzero insertions open. |
| 31–36 | Retained-space reduction, compactness risk, edit-radius and adaptive detection limits, scalar control tests. Uniform compressed estimate open. |
| 37–42 | Span and cutoff requirements specified. No uniformity or filter removal established on the physical trajectory. Reflection result covers the upstream Gauge interface. Restricted trace argument remains SU(2). |
| 43–48 | Joined conditional theorem and independent box reduction checked. Cached replay, comparison controls, historical recovery, and report completed. Full historical backfill, upstream final import and unconditional mass gap remain open. |

The nine round modules produced 51 explicit axiom reports, covering 48 public theorems, two definitions and one instance. Seven theorems are historical recoveries. There is also a private arithmetic helper. The logs report only standard axioms. No upstream build was restarted. The local round relies on the existing §1242 environment and the checked upstream interfaces. No numerical count here measures progress toward the missing physical estimates.

**Next experiment.** Fix the boosted pair before examining loss. For the same proposed finite images, compute the two-by-two norm, endpoint and erasure matrices, with real and imaginary combinations where required. Check endpoint fractions and loss simultaneously on the norm quotient. Use the seven-link compensated functions as auxiliary witnesses only after computing their actual pairings with color erasures. Keep the directional pressure experiment independent. If this fails, preserve the first failing combination and its normalization instead of enlarging the span prematurely.


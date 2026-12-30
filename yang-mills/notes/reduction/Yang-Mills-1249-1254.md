# Yang–Mills §§1249–1254 · Two physical cuts and a parity correction

20 December 2026 · Six parallel branches with a joint audit

## Decision

Prioritize the conditional expectations at two separating cuts of the same periodic Wilson measure. This fixes a candidate representative before any gap estimate is tested. It also identifies a precise defect that must be controlled. In parallel, test the improved trace-purity condition. Keep the three-plaquette result as an independent heat-bath estimate until there is a physical comparison.

**The continuum mass gap remains open.** Existence is used through the existing selected-theory interface. The direct import of the last upstream proof remains pending. No upstream rebuild was run. No physical seed, uniform loss margin or unproved matching hypothesis is counted as a theorem.

## §1249 · A pair of independent continuum states

WyattBoost.pair now proves in Lean that for every selection there is a centered nonzero word-core vector x and a boost B of rapidity log 2 with U(B)x in that same core and outside the complex line through x. The proof takes the earlier token excitation. If every boost of that rapidity preserved its line, unitarity and continuity would force invariance along every null line. Every translation is a sum of two such translations. The unique vacuum condition then contradicts centering. Word-core membership follows from covariance of the common domain.

The direction is existential. The theorem supplies no universal lower bound on the Gram determinant. In particular it is not a uniform conditioning theorem for a growing family. The selected pair still needs a common finite realization.

## §1250 · Repair after a change of measure

Write $Q=rP$, $h=\sqrt r$ and $e=1$ in real $L^2(P)$, with both h and e unit vectors. The transported vector $x=hF$ for a Q-centered F is orthogonal to h. One common reflection

$$Ux=x-\frac{\langle h+e,x\rangle}{1+\langle h,e\rangle}(h+e)$$

makes it orthogonal to e and preserves all pairings between transported vectors. The denominator is at least one. If $h+e$ is endpoint-readable, the eight erasure residuals and the projected matching tests are preserved. Otherwise, for any endpoint-readable approximation y, the erasure energy of the change is at most $8\|x\|^2\|h+e-y\|^2$. This bounds the change vector. Mixed terms must be included when comparing total energies. Selector1254 checks the Hilbert and finite Wilson statements. The actual phase selector, endpoint approximation and convergence of mixed readings remain to be proved. In particular a tilt that is symmetric at one cut need not be symmetric at another.

## §1251 · Why the previous search could be circular

For $f=e+r$ with endpoint reading e and one color residual r, the endpoint projection is e, squared norms add and total loss is at least $\|r\|^2$. However, if a fixed relative slope $a>0$ obeys $\|r\|^2\ge a\|e\|^2$ and arbitrarily accurate matching holds, the resulting moment comparison already forces

$$(1+2a)\|Sz\|^2\le\|z\|^2.$$

Graph1254 checks the graph calculation and the implication from the limiting inequality. Angle.md shows that the §1248 slow-ray test and the uniform loss bound are mutually incompatible on every genuinely slow word. The old contradiction theorem is correct. Searching for a passing example inside a nonempty slow cone cannot yield a physical proof. Test independently defined Wilson readings without filtering on the desired spectral conclusion.

## §1252 · Two separating cuts

Use a periodic time circle of length $2B$, with $B>2$ in physical units and the cuts aligned to lattice slices. Let $X_t$ be the spatial links on slice t. For a centered real observable O strictly between 1 and B, define under the same reflection-symmetric finite probability

$$F=E[O\mid X_0],\quad L=E[O\mid X_0,X_B],\quad Y=E[O\mid X_1,X_{B+1}].$$

Angle.md gives the finite factorization argument on paper. For $C_r=E[O(\theta_r O)]$ the two reflected readings are $C_0=\|L\|^2$, $C_1=\|Y\|^2$. Also $\langle F,Y\rangle=\|F\|^2$. The opposite slice adds

$$\Delta=\|L-F\|^2=C_0-\|F\|^2\ge0.$$

In an exact two-state periodic example of length eight, $\Delta=129600/10764961>0$. The example tests the inference, not the Wilson coefficient. For several observables apply the identities to every real combination, including the realification of complex coefficients.

### What Lean verifies

Let $0<\eta<8$ and $q=1-\eta/8$. If $\mathcal E(F)\ge\eta\|F\|^2$, Y is orthogonal to each erasure residual of F, and the overlap above holds, Selection.seam proves $\|F\|^2\le q\|Y\|^2$. The proof compares each residual to $F-qY$. This permits Y to use the common exterior, which can include data outside the old endpoint algebra.

Thus the candidate on paper satisfies $C_0\le qC_1+\Delta$. Selection.seamExclusion proves spectral exclusion up to

$$m=-\log\sqrt{1-\eta/8+\delta}$$

given the contractive physical Laplace law, a common floor on the admissible signals and SeamData with $0\le\delta<\eta/8$. Specifically for each centered word sum z at every positive accuracy, one needs cofinal finite witnesses satisfying the orthogonality and overlap identities, $\|Y\|^2\le\|z\|^2+\epsilon$ and $\|Sz\|^2\le\|F\|^2+\delta\|z\|^2+\epsilon$. Physical identification of the two reflected limits and $\Delta\le\delta C_1+o(1)$ suffice on paper. The theorem does not assert those identifications. One fixed vector at a time suffices for convergence if the margin is common. The floor is eventual in volume, then eventual in mesh at each volume. Witnesses are cofinal in that same order.

### A second checked test using positive time lags

Selection.lagExclusion uses only an upper estimate $\|f\|^2\le\|Sz\|^2+\epsilon$ and a lower estimate $\|P_{\rm end}f\|^2\ge\|S^2z\|^2-\epsilon$ on that ordered family, with a common floor. It yields rate $-\log\sqrt{1-\eta/8}$. These target squared norms are the moments at lags two and four. To get a finite candidate let A be conditional projection from a middle slice to a protected endpoint and g a fixed endpoint reading. Then $f=A^*g$ has squared norm $\langle g,AA^*g\rangle$ and endpoint projection of squared norm at least $\langle g,(AA^*)^2g\rangle$. These alternating conditional moments need an actual comparison with the continuum lags. It is not automatic on a periodic lattice.

## §1253 · Applying the next Wyatt operator to three faces

Take the product $F_A$ of normalized SU(2) traces on three connected squares, with link union A. The compensated witness removes the unweighted Haar mean in each of the nine or ten links, then divides out the touching Wilson weight. The earlier missing-link argument fails on ten local configurations. In each, a link outside the competing update's star has opposite incidence parity in the two shapes. Its central sign flip preserves Haar measure, reverses the compensated integrand and cancels the competing term.

TripleGeom.py reduces 190 middle-square choices to 12 shapes and checks 2,270,590 comparisons. The exceptions split into four path against path and six corner against path. Triple.md gives the quantitative paper argument, including the lift for periods at least 12. With $D$ the sum of one-link squared residual norms and $R$ the squared norm of their sum, the extracted triple component v satisfies

$$D(v)\le48{,}860{,}720\,e^{102|\beta|} R(f).$$

This is volume independent at fixed coupling. The constant deteriorates rapidly with coupling. Triple1254 checks the scalar assembly and combination with the prior layer. The support, sign and integral arguments are on paper with a finite Python check. The estimate concerns the heat-bath generator. Converting it to a physical erasure estimate still requires a comparison. A fourth face can introduce additional enclosed squares, so support uniqueness must be retested.

## §1254 · Directional trace estimate

For the same compatible rectangular law, write $d(n)=2\log\operatorname{Tr}(T^n)-\log\operatorname{Tr}(T^{2n})$ on spatial side $2n$ and $n=R/a$. The normalized spectral tail bounds give $d(2n)\le54d(n)^2$ and cube discrepancy at $2n$ at most $100d(n)^2$ for $d(n)\le1/72$. The two alternative implications are checked in Purity1254.

| Sufficient directional estimate | Box radius | Conditional rate after supplying the corresponding insertions |
|---|---|---|
| Previous bound $1/400$ | $16R$ | $\log(2)/(256R)$ |
| $1/72$ | $16R$ | $\log(2)/(256R)$ |
| $1/335$ with $n\ge7$ | $2R$ | $\log(2)/(32R)$ |

The factor of eight compares conditional rates at the same initial R, with compatible insertions at the corresponding new radius. No numerical physical gap has been inferred. Both routes require the rectangular law's cube values to match the actual Wilson partition functions at every eligible size.

## Verification and next test

Seven round modules were replayed against cached dependencies using Lean 4.32.0. There are 36 public theorem reports and two definition reports. The private arithmetic helper is covered by the theorem using it. The companion archive includes the source, reports, exact controls and the previous source checkpoint. The full import and older historical backfill remain incomplete.

The highest-value next test is to take the same two realified physical readings across the two cuts and compute the three matrices $C_1$, $\Delta$ and the erasure loss of F. Keep the original symmetric law while testing reflection. Measure the worst relative defect and the minimum loss on the same coefficient space. Require a demonstrated margin $\eta/8-\delta>0$ before extending the family. Track which combination fails first and whether that failure comes from the opposite slice, the loss estimate or the selected-phase identification. The trace-purity check remains independent.


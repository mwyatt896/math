# Yang–Mills §§1273–1284 · Which time comparisons suffice?

20 December 2026 | Six teams and joint verification

**Decision.** Use fixed physical words, selected arbitrarily late time pairs and two separate estimates for the near and far cuts. A test over all temporal placements at fixed volume is too strong. The continuum identification and a common positive physical margin remain open. The 84 planned assignments were grouped into six briefs. This report records the results and unresolved parts by topic, without counting the assignments as independently completed proofs.

## §§1273–1274 · From physical readings to five lags

Take the positive unit-time operator S in each phase, a word w and the difference v = (I−S)w. Write $M_d(v)$ for the phase average of the real part of $\langle S^d v,v\rangle$. At each phase, and after averaging when integrable,

$$M_d(v)=M_d(w)-2M_{d+1}(w)+M_{d+2}(w).$$

Thus the comparisons at $2n$ and $2n+2$ share one raw lag and use five in total. An error of at most ε/4 per raw lag gives error at most ε per difference. Physical1284 checks the operator identity, constructions with separated probes and assembly under explicit reflection and comparison inputs. Physical.md gives a finite construction with the difference of two spatial plaquette traces one unit apart. The chosen physical units must be converted to lattice steps. Matching their normalizations and local content to renormalized continuum tags remains an independent obligation.

### Joint theorem · Arbitrarily late successful comparisons suffice

For each word put $f_n=M_{2n}(v)$ and $a=q^2$, with one $0<q<1$ shared by all words. Positivity and self-adjointness give

$$ f_{n+2}-2af_{n+1}+a^2f_n \ge 0.$$

At a phase the left side is $\|(S^2-aI)S^nv\|^2$. Set $D_n=f_{n+1}-af_n$. A single $D_n>0$ implies $D_{n+j}\ge a^j D_n>0$ forever. Consequently it suffices to prove

$$\forall k\ \exists n\ge k,\qquad f_{n+1}\le af_n.$$

Sparse1284 proves this implication for the actual phase averages under even-moment integrability, then derives the spectral exclusion on $(0,-\log q)$ assuming the requisite phase continuity and the displayed test for each word. The successful shifts may depend on the word. This changes the comparisons one must construct. It is equivalent to the full moment condition under positivity. A handful of numerically successful shifts cannot certify it. Nor can an absolute error tending to zero with n suffice by itself. For each chosen n, remove comparison errors before using the sign.

## §§1275–1276 · Combining the near and opposite cuts

On a periodic nearest-plaquette lattice of length $2B$ let $X_i$ denote spatial links at time i. Let h lattice steps equal one physical unit, $2h\le B$, and let centered O have support after h through $t<B$, excluding outward temporal bonds from t. Define

$$F=E[O|X_0],\quad L=E[O|X_0,X_B],\quad Y=E[O|X_h,X_{B+h}].$$

Let p be the number of spatial links per slice, $p=3V$ in four dimensions with V spatial sites. For the normalized plaquette action of coupling β put $b=1-e^{-4p|\beta|}$. Combining Uniform.md and Info.md gives the following finite paper estimate, stronger than the one-step version when h exceeds one.

$$\boxed{\|L\|^2\le b^h\|Y\|^2+b^{B-t}\|O\|^2.}$$

**Near end.** Let $Z_i=(X_i,X_{-i})$, with $Z_0=X_0$. Put $z_i=\|E[F|Z_i]\|^2$. The two-strip minorization of Info.md gives $z_h\le b^h\|F\|^2$. By slab separation $E[Y|X_0]=F$. Both components of the Y record are outside the open interval $(-h,h)$, including its boundary. Thus $\|F\|^2=\langle E[F|Z_h],Y\rangle$. Cauchy gives $\|F\|^4\le z_h\|Y\|^2$, which implies the claimed near term even if F vanishes.

**Far end.** Conditional on $X_0$, the Markov bridge of Uniform.md gives $e_s=\|E[O|X_0,X_s]-F\|^2$ with $e_{s+1}\le b e_s$ for $t\le s<B$. Orthogonality gives $\|L\|^2=\|F\|^2+e_B$. One can restart the estimate at any $s\ge t$ using $b^{B-s}e_s$ if the raw observable norm is large.

Join1284 checks the scalar assembly and a variable-rate version of decay. The Gibbs law, link separation and shell identifications are paper arguments. This is a direct comparison of norms. It does not construct an admissible high-credit trial.

### Uniformity test

Write $u=e^{-4p|\beta|}$. If $hu\to0$, then $1-b^h\le hu\to0$. No fixed contraction follows from that estimate. A more selective target uses guaranteed conditional squared losses $r_i$ on the propagated word span. The checked variableLoss gives $z_h\le e^{-\sum r_i}z_0$. A positive lower bound η for that sum, together with a vanishing far error in the ordered limits, would give $q^2=e^{-\eta}$ and exclusion below η/2 after the physical comparisons are supplied. A uniform bound for the cumulative loss remains open.

### A failed stronger target

The reflection $s\mapsto B+h-s$ exchanges the cuts. It reverses the sign of $\|Y\|^2-\|L\|^2$. A reflection-stable span containing a nonzero prediction cannot have a strict relative margin for every placement. An exact finite 1+1 dimensional Z₂ Wilson strip gives the gain matrix $\operatorname{diag}(3600,-3600)/61681$. Uniform.md also gives a paper argument for nonzero midpoint prediction in finite SU(2). These placements move with the box. The obstruction does not refute the fixed-word ordered limit.

## §§1277–1278 · Recursive record refinement

With fixed sweep T, residual $r=y-Tq$ and trial projection $Q_D$, put $d_D=Q_DT^*r$. For $D\subseteq E$ the improvement in the guaranteed squared update is exactly $\|d_E-d_D\|^2$. At an old optimum a reading u with $\langle Tu,r\rangle\ne0$ breaks stationarity. The cumulative squared corrections are bounded by the initial squared error. Refine1284 also checks a finite collection criterion for geometric decrease of the score deficit. The Wilson collection must still obey gauge symmetry and support restrictions, avoid revealing the target and deliver uniform overlap. The iteration cannot remove the cut-exchange obstruction above.

## §§1279–1280 · Information estimates

Info1284 checks conditional increment and risk inequalities, orthogonal assembly and iteration. Info.md derives the opposite-slice bound $b^B$ for squared prediction in the finite Wilson model. Its two-strip argument supplies the h-step near term above. The next task is to measure the smallest conditional loss on the propagated physical span at each separator, retaining the worst linear combination and quotienting by zero variance.

## §§1281–1282 · The eleven-face collision

For the two equal-incidence families of the previous checkpoint, the extreme-frequency Haar Gram matrix has the form $d\begin{pmatrix}1&r\\r&1\end{pmatrix}$. Exact rational enumeration found 24 connected common bridge choices among 56.

| Cases | d | r |
|---|---:|---:|
| 16 | 49/782757789696 | 1/20575296 |
| 8 | 1/17179869184 | 1/8503056 |

Each direct class has two members. No exterior rival passed the incidence search. Subtracting r times the other projected witness leaves signal $d(1-r^2)>0$ and kills the rival. Collision.md derives the vertex factorization and the resulting degree-88 squared extraction bound for this class under the earlier interpolation assumptions. The calculation concerns projected Haar coefficients. It supplies neither the full Wilson covariance nor conditioning for arbitrary class sizes. Pairwise independence does not imply joint independence.

## §§1283–1284 · Independent audit

The five-face degree remains 40 under the earlier paper assumptions. Cost.md clarifies use of the unweighted sum of squared coefficients in assembly and tightens the witness supremum via a spanning tree. The resulting factor on the prior squared upper bound is at most $4^{-5}(2/3)^{22}$ for support of at least twelve links. The frame and lattice hypotheses remain outside Lean.

Seven modules passed an incremental joint import with 33 theorem reports under the standard axioms. The previous ledger of 1,646 plus 33 yields 1,679 reported statements. Only the new statements were audited here. The upstream rebuild stayed paused. The verification archive contains the six notes, exact checks, logs, inventory, source and prior checkpoint. The historical Lean backfill remains incomplete.

**Next experiment.** Fix one separated word and retain the same five raw time lags at both cuts. At fixed shift test a whole physical block of conditional losses on the propagated span and estimate the far term after a positive smoothing interval. Pass mesh then volume at that fixed shift. Repeat on an unbounded set of shifts and seek one rate for the dense family. A change in record is justified only when the residual overlap test succeeds and the physical observable stays admissible.


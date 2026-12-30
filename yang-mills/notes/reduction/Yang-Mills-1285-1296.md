# Yang–Mills §§1285–1296 · Same-direction loss and sparse physical comparisons

20 December 2026 · Six research branches and joint verification

**Decision.** Use the three-even-lag comparison where a shared additive constant is the only nuisance. Retain the five-lag test wherever affine drift is present. Test a single propagated physical direction across a whole block. The main missing input is a common contraction in the continuum scaling regime on the same observables whose physical limits are identified.

The 96 assignments were consolidated into six briefs. This report records achieved results and open items by brief. It does not claim 96 independent completions, a new continuum construction or a proof of the mass gap.

## §§1285–1286 · The same initial direction

Let $g_i=E[F\mid Z_i]$, $g_0=F$ and $z_i=\|g_i\|^2$ on a common probability space. Choose nonnegative weights with $\sum w_i\le s^2$, $s>0$, and tests satisfying

$$\|T_iF-T_ig_i\|\le\|F-g_i\|,\qquad
w_i\|T_i g_i\|^2\le z_i-z_{i+1},\qquad
\sum_i w_i\|T_i F\|^2\ge\gamma\|F\|^2.$$

Then Loss1296 gives
$$z_0-z_h\ge \frac{\gamma}{(1+s)^2}z_0.$$

This separates initial coverage from local losses. The proof charges the movement of each signal to the total squared loss by orthogonal projection. In the exact eight-point example of Loss.md each step has some zero-loss direction, yet the two steps together lose at least half the squared norm for every initial direction. Repeating the same record gives a counterexample to automatic improvement. This example is outside Wilson theory.

A heatbath residual on a disjoint later slice annihilates every initial reading supported on the first slice. Such tests alone cannot prove the coverage hypothesis. A fixed scalar-test budget also faces a dimension obstruction on large spaces. The proposed next test should use vector-valued observables pulled back to common initial coordinates, with independently proved comparisons.

## §§1287–1288 · Two physical tests

Let S denote the positive unit-time contraction in each phase. Write $m_j$ for the phase average of $\mathrm{Re}\langle S^j w,w\rangle$ for a word w, and $a=q^2$, $0<q<1$ common to the words. The current results are sufficient criteria in the existing selection and reconstruction framework.

### New three-lag route

For each word define $D_n=m_{2n}-m_{2n+2}$. It suffices for arbitrarily large n to have

$$\boxed{(1+a)m_{2n+2}-m_{2n+4}-a m_{2n}\le0.}$$

Equivalently $D_{n+1}\le aD_n$. To see why, set $x=S^nw$ at one phase. The integrand of $D_n$ is $\|x\|^2-\|Sx\|^2$. The integrand of $D_{n+2}-2aD_{n+1}+a^2D_n$ is

$$\|(S^2-aI)x\|^2-\|S(S^2-aI)x\|^2\ge0.$$

A positive excess at one n would remain positive at every later n, so the sparse test implies all shifts. Moreover
$$\|S^n(I-S)w\|^2\le\|S^nw\|^2-\|S^{n+1}w\|^2.$$
Indeed $(I+S)$ expands norms by positivity. Apply it to $(I-S)x$ and expand $\|x-S^2x\|^2$ using contractivity. Thus the centered even moments are bounded by $D_0 q^{2n}$. Three1296 proves this argument through conditional exclusion on $(0,-\log q)$ for the selected theory. The hypotheses include even norm integrability and phase continuity of the centered norm and dyadic moments. The signed inequality itself still needs physical proof.

Three readings with absolute errors u, v, w require a safety allowance $au+(1+a)v+w$ by Pivot1296.threeError. A common constant cancels. A slope in the three consecutive readings contributes $a-1$ times that slope. This route needs only three raw values but can be sensitive to drift.

### Five-lag alternative

For $R_i=m_{2n+i}$, Physical1296 checks the single signed probe combination

$$H_a(R)=R_2-2R_3+R_4-a(R_0-2R_1+R_2).$$

It cancels any shared affine offset. A common per-lag absolute error ε costs at most $(4+2a)\epsilon$. A divergent background must be cancelled before taking limits. See Physical.md for precise requirements on the probes. Do not take a coupled sequence of growing n and cutoff in place of the ordered limits at fixed n. In either route choose the physical readings before inspecting the desired sign. Arbitrary probe existence could otherwise be circular.

## §§1289–1290 · Which surviving directions are physical?

At one phase set $d_j=m_j-2m_{j+1}+m_{j+2}$ using that phase's moments and let ν be its energy measure for w. Survival1296 verifies
$$d_{j+2}-q^2d_j\le (1-q)^2(1-q^2)\,\nu(0<E<-\log q).$$
A strictly positive excess after all errors at the selected phase would therefore force positive spectral mass inside the proposed gap. It could not be discarded as vacuum. A failed estimate, a finite-cutoff excess or an averaged excess does not by itself imply this conclusion about the selected phase. No such physical violation was established.

## §§1291–1292 · Simultaneous separation at finite depth

Gram.md gives a paper proof for every finite equal-incidence class of elementary squares in the ordinary four-dimensional lattice, including multisets. Periodic examples need a consistent lift. For the projected SU(2) Haar coefficients, order the eight signed half-edge directions as

$$+0<+1<+2<-0<+3<-1<-2<-3.$$

The leading monomial of each corner bracket records which direction wins. At the earliest differing square base the link counts and three selected winning counts determine all six plane multiplicities. The six equations have an integer inverse. This distinguishes leading monomials for the entire class, which is stronger than pairwise independence. Pivot1296 proves the local algebra and finite minimal-base induction given these equations. The geometric identification, Haar polynomial calculation and determinant estimate remain on paper.

For N families with k squares and s support links, the projected Gram satisfies the explicit paper bound

$$\lambda_{\min}(G)\ge (2^s/4^k)\,2^{-16kN}/e.$$

This bound can become extremely small. It gives direct separation at finite depth. It supplies no uniform conditioning or general control of exterior conditional updates. GramCheck.py verified the full direct class of a connected sixteen-face triple, normalized off-diagonal $1/33232930569601$, and no surviving exterior rival among the relevant stars for this example. Backfill1296 proves row-sum conditioning estimates and checks the previous two eleven-face matrix types.

## §§1293–1294 · Spatial-volume independent finite Wilson comparison

For the finite nearest-plaquette Wilson law in Blocks.md let $\alpha=18\tanh|\beta|$. When $0<\alpha<1$, the coupling argument gives, for disjoint free link records A and D at plaquette adjacency distance at least d,

$$\|E[f(A)\mid D]\|^2\le\alpha^{2d}\|f(A)\|^2$$

for centered square-integrable f, also with pinned links. Each free link participates in at most six four-link plaquettes. The influence bound has row sum at most α. The key step is iterating the conditional round trip k times at fixed cutoff. Its oscillation factor is bounded by $|A|\alpha^{2dk}$. Applying the bound to a top eigenfunction and taking kth roots removes the cardinality factor. Compactness and boundedness of the finite kernel justify the eigenfunction step on paper. Blocks1296 checks supporting inequalities, not the full coupling and operator argument.

For the two-cut setup of §1276 with $2h\le B$ and $t\le s<B$ this yields
$$\|L\|^2\le\alpha^{2h}\|Y\|^2+
  \alpha^{2(B-s)}\|E[O\mid X_0,X_s]-F\|^2.$$

The rate is independent of spatial volume in this strong-coupling regime. The weak-coupling continuum scaling is outside it. At larger β the useful object to seek is a repeated influence bound $C\rho^k$ with a common $\rho<1$ per physical block. The finite prefactor C may depend on the cutoff when the iteration limit is taken there first. Establishing the common rate remains open.

## §§1295–1296 · Audit and next decision

Seven Lean modules passed a joint import audit with 33 theorem reports using only standard axioms. The running ledger now totals 1,712 statements by addition to the prior reported 1,679. The historical ledger was not rebuilt. Both Python checks ran with assertions enabled. The complete historical Lean backfill, Wilson realization, large-coupling estimate and continuum comparison remain outstanding. The expensive upstream build stayed paused.

**Next experiment.** For one fixed separated physical word construct a common, calibrated set of three even-lag readings and a five-lag control. Use the five-lag route if an affine drift survives. Track the same direction through a complete physical block. Test whether a repeated conditional comparison can separate the cutoff-dependent prefactor from a stable rate. Retain any violating direction with its error budget. A weak-coupling estimate and an identification of these readings with the reconstructed moments must hold together before the sparse spectral theorem applies.


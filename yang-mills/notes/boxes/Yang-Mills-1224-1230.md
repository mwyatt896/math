# Yang–Mills §§1224–1230

## Finite Wilson estimates and the remaining correlations

20 December 2026 • Six research branches • Lean 4.33.0-rc1

### Main result

For a finite portion of the four-dimensional integer lattice, the SU(2) Wilson heat-bath generator satisfies two volume-independent inequalities. The first covers every continuous observable at sufficiently small coupling. The second holds at every fixed finite coupling for sums of arbitrary continuous functions of individual plaquette holonomies. The second includes nonlinear readings, with no bound on polynomial degree. A product coupling different plaquettes is outside that theorem in general.

The unresolved question is whether observables involving several plaquettes can develop slow collective modes. The physical transfer operator and the continuum limit require separate estimates.

### Setup and scope

Use a finite link set embedded injectively into the oriented links of the integer lattice. Every action term uses four distinct links. Their support is an elementary square, and the action has no duplicate supports. In the Wilson interpretation the four entries are ordered so their product with the last two inverted follows the plaquette boundary. The Lean estimates require the incidence conditions and work for any ordering of those four entries. They apply in particular to finite open boxes with the usual ordering. A periodic quotient needs its own incidence checks.

Write $W_p=U_aU_bU_c^{-1}U_d^{-1}$, $\tau(W)=\operatorname{Re}\operatorname{Tr}(W)/2$, and

$$
d\mu_\beta=Z^{-1}\exp\left(\beta\sum_p\tau(W_p)\right)\prod_e dU_e .
$$

The measure on each link is normalized Haar. Lean uses the unit-quaternion representation of SU(2) and proves the group and Haar identification. For a real continuous observable, let $P_j$ average one link with its exact conditional Wilson law. Define

$$
r_j f=f-P_j f,\quad Lf=\sum_j r_j f,\quad
D(f)=\sum_j\Vert r_j f\Vert _2^2,\quad R(f)=\Vert Lf\Vert _2^2.
$$

These constants use the **sum** of link updates. Normalizing by the number of links would change the constants. Here $L$ generates a stochastic update process. Physical Euclidean time evolution uses a different operator.

## 1224. From local readings to one observable

The six squares incident to one central link give 18 other links. Choose one additional square per neighbor, meeting that 19-link set only at its assigned neighbor. The six parallel neighbors use the next transverse axis cyclically. The 12 transverse neighbors extend axially away from the central link. There are 44 exterior links, of which 42 occur once and two occur six times.

Lean checked the integer geometry and gauge invariance. With all exterior spectator links fixed to the identity, one sum of closed traces realizes the 18 one-link readings simultaneously. All neighbors and the center can vary together. Values on those slices do not determine an $L^2$ energy. To measure energy, for each spectator square $S_i$ delete the action terms touching it. If $A$ is the full log weight and $A_i^{\rm out}$ the remaining log weight, set

$$
T_i=\tau(W_{S_i})e^{A_i^{\rm out}-A},\qquad
h_i=T_i/\Vert T_i\Vert _2,\qquad q_i=\langle h_i,f\rangle.
$$

The compensating factor cancels every density term involving any chosen link of the square. For every $j\in S_i$, $P_j T_i=0$. Thus $q_i=\langle h_i,r_j f\rangle$ on all four links. A link belonging to one test square and missing another makes the corresponding off-diagonal pairing with the other **raw** trace vanish. The diagonal pairing is strictly positive.

Consequently every signed vector $q\in\mathbb R^{18}$ has a continuous gauge-invariant realization where those squares are closed faces. The explicit realization is linear in the requested readings. Even the full normalized 18-vector is feasible.

**Lean entry points** include `YMWitness18.attainable_cost`, `YMLiftCost.linkZero`, `YMLiftCost.matched` and `YMLiftCost.wilson18`.

## 1225. The cost of simultaneous realization

Let $B=24|\beta|$. The energy on the 44 exterior links alone is at least $(13/6)\Vert q\Vert ^2$. The visible links add at least $\Vert q\Vert ^2$. This proves the earlier $6/19$ upper fraction under the actual finite Wilson law.

For the stronger result, assume at most six action faces per link and the local conditions in `YMWitness18.Regular`. These require the spectator faces with their specified readings, no repeated or nested action supports, and agreement of the local incidences with elementary lattice squares. Put $\rho=1+5\tanh^2|\beta|$. Then

$$
\left(3+\frac1\rho\right)\Vert q\Vert ^2
\le \inf_{f\,\mathrm{realizing}\,q}D(f)
\le 9\cosh^2(B)\Vert q\Vert ^2.
$$

Lean proves the lower bound for every continuous realization and exhibits one invariant realization satisfying the upper bound. No optimizer needs to exist. The upper estimate uses the local multiplicities and the scalar inequality $w^2+1\le 2\cosh(B)w$ for $e^{-B}\le w\le e^B$.

For shared exterior links, pairing two independent central sign changes on private links bounds the normalized off-diagonal entries by $\tanh^2|\beta|$. On each overlapping block the off-diagonal entries can also be represented by a second Gram matrix. Its diagonal is at most $\tanh^2|\beta|$. Disjoint blocks are orthogonal. This gives a lower bound of $1-\tanh^2|\beta|$ for the full normalized 18-test Gram matrix.

At $\beta=0.447$ the 18 squared coefficients sum to at most $0.28313D(f)$. On the span of the 18 **compensated** tests, $D(f)\ge 2.9089\Vert f\Vert _2^2$. The two results refer to different sets of observables. The upper realization cost is very loose, about $4.68\times10^9\Vert q\Vert ^2$ at that coupling.

**Lean entry points** include `YMRightInverse.twoSided`, `YMLiftCost.regular447`, `YMJointWilson.lower18` and `YMJointWilson.span447`.

## 1226. A blind spot and its repair

There is a direct counterexample to the idea that all energy is visible in the 18 readings. A central plaquette has strictly positive central-link residual energy, but every spectator coefficient is zero. Adding the test centered on that plaquette detects it. One compensated test per distinct action square recovers every coefficient in a linear combination of their traces.

An independent check concerns proposed residuals arising from different observables. For a pair of links, condition on the exterior and draw two independent pairs. For $h=r_i-r_j$ take the four-corner difference

$$
C=h(u,v)+h(u',v')-h(u,v')-h(u',v).
$$

Weight the squared difference by the smaller of the original and crossed two-sample densities, relative to the common product base. Centering before the swap gives an upper bound of eight times the conditional variance of $h$. Counting unordered link pairs with their number of shared faces gives total penalty at most $288D$, improving the provisional 576. If there are $m$ shared faces, the smaller density is at least $e^{-4|\beta|m}$ times the original density for normalized traces.

For residuals of one true observable, this penalty vanishes exactly. It can eliminate incompatible data. It cannot penalize an actual slow mode.

**Lean entry points** include `YMLiftCost.centralBlind`, `YMLiftCost.repair`, `YMLiftCost.recover`, `YMSwap.variance`, `YMSwap.wilson`, `YMSwap.annihilate` and `YMSwap.wilsonLower`.

## 1227. The small-coupling estimate for every continuous observable

For finite portions of the integer lattice described above, Lean proves

$$
\boxed{(6e^{-2|\beta|}-5)\operatorname{Var}_{\mu_\beta}(f)\le D(f)}
\qquad |\beta|<\tfrac12\log(6/5)\approx0.09116078.
$$

This closes the finite-volume comparison proposed in §§1213–1215. The threshold is sufficient. It gives no critical coupling and no positive bound at 0.447.

1. Freeze the exterior of a square. Every other face uses at most one of its four links. Absorb those terms into four independent reference measures.
2. Use the reference product variance inequality with the true tilted conditional predictions as candidate predictors. The remaining tilt is bounded by $|\beta|$. Integrating the exterior gives $R_p(f)\ge e^{-2|\beta|}D_p(f)$, where both sums run over the face.
3. Two distinct links belong to at most one common face. Nonadjacent cross terms are nonnegative, since the relevant pairing equals the energy of a double residual. At most six faces meet a link. Summing gives $R(f)\ge (6e^{-2|\beta|}-5)D(f)$.
4. An initial volume-dependent positive Poincaré bound and the trial function $f-tLf$ upgrade this to the displayed variance estimate without losing the constant. This step uses control on **all** continuous functions, including the trial functions.

**Lean entry points** include `YMReferenceFace.faceCost`, `YMLiftCost.farSquare`, `YMGlobalWilson.bochner`, `YMTriangularRange.poincare`, `YMGlobalWilson.window` and `YMFiniteLattice.smallCoupling`.

## 1228. Nonlinear single-plaquette observations at every finite coupling

Choose independently for each face a continuous real function $\phi_p$ on SU(2). Class functions give gauge-invariant observables in the usual geometric ordering. Set

$$
f(U)=\sum_{p}\phi_p(W_p(U)),\qquad K_\beta=144\cosh^2(24|\beta|).
$$

Then the verified inequality is

$$
\boxed{R(f)\ge K_\beta^{-1}D(f).}
$$

The coefficient is positive at every fixed finite coupling and independent of volume and polynomial degree. At 0.447 it is approximately $1.33\times10^{-11}$. Its size matters. The result alone gives no useful uniform constant when $|\beta|$ tends to infinity.

For example, a sum of terms such as $a_p\tau(W_p)+b_p\tau(W_p)^2$ is covered. A product $\tau(W_p)\tau(W_q)$ for distinct faces generally lies outside the class. Even if a function belongs to the class, applying $L$ can take it outside. Consequently the upgrade in §1227 cannot be repeated on this restricted estimate alone.

### Proof mechanism

Subtract each reading's own Haar mean to obtain $F_p$. These changes leave the residuals unchanged. For any one of the four links, Haar integration of $F_p$ with all other links fixed gives zero. Form $T_p=F_p\exp(A_p^{\rm out}-A)$, $H=\sum_p T_p$, and

$$
M=\sum_p\Vert T_p\Vert _2^2,\qquad V=\sum_p\Vert F_p\Vert _2^2,\qquad Z=\sum_p\langle T_p,F_p\rangle .
$$

The following is the key change from estimating one link at a time.

| Identity or bound | Reason |
|---|---|
| $\langle H,Lf\rangle=4Z$ | Each of the four face links contributes the same pairing. For each exterior link, some side of the chosen square shares no face with it. That side annihilates the exterior contribution. |
| $\Vert H\Vert _2^2\le96M$ | Each row has at most 96 potentially interacting tests, counted by $6+6\cdot3\cdot5$. |
| $D(f)\le24V$ | A link meets at most six faces and each face uses four links. |
| $M+V\le2\cosh(24\lvert\beta\rvert)Z$ | Pointwise control of the compensating exponential, followed by integration. |

Cauchy gives $16Z^2\le96M R(f)$, and the last line gives $MV\le\cosh^2(24|\beta|)Z^2$. Together they imply the stated estimate. The zero-mass case is covered separately. The factor-four identity holds after pairing with the test. It does not assert that $Lf=4f$.

**Lean entry points** include `YMReferenceLattice.separate`, `YMFaceRead.average`, `YMFaceData.aggPair`, `YMFaceData.schur96`, `YMFaceUpper.totalUpper`, `YMFaceData.viaPairing` and `YMFiniteLattice.nonlinear`.

## 1229. Applying the next operator to the remaining directions

There is now an explicit reduction for a general continuous $f$. Here $T_p$ again uses the ordinary trace $\tau(W_p)$ as in §1224. Extract the coefficients

$$
v_p=\frac{\langle T_p,Lf\rangle}
{4\langle T_p,\tau(W_p)\rangle},\qquad
u=\sum_p v_p\tau(W_p),\qquad g=f-u.
$$

Lean proves $\langle T_p,Lg\rangle=0$ for every action face. It also proves $D(u)\le K_\beta R(f)$ and $R(u)\le19D(u)$. This extraction uses a single trace direction per face. The nonlinear theorem in §1228 is broader on its stated class. It does not automatically enlarge this extraction to all nonlinear directions.

The remaining sufficient estimate at fixed coupling is

$$
 D(g)\le c R(g)
 \quad\text{for all continuous }g\text{ with }\langle T_p,Lg\rangle=0\quad\forall p,
$$

with the **same** $c\ge0$ across volumes. Under this hypothesis Lean proves

$$
\operatorname{Var}(f)\le
\big[2K_\beta+4c(1+19K_\beta)\big]D(f).
$$

Indeed, the energy of the sum is bounded by twice the two component energies. The squared generator norm of the remainder is at most $2R(f)+2R(u)$. Substitution gives the stated loss and the variance upgrade. The new condition excludes the extracted plaquette directions, but leaves infinitely many observables at fixed volume. A bound on this kernel has not been established at general coupling.

**Next test.** Use products on pairs of adjacent faces, subtract their explicit trace component, and measure cancellation in the resulting generator. Pairs with disjoint supports give a control. A lower bound useful for the full problem must persist as the number of coupled faces grows. A sequence with normalized energy one and generator norm tending to zero would falsify the proposed residual bound.

**Lean entry points** include `YMSpanEnergy.residual`, `YMLiftCost.spanUpper`, `YMFiniteLattice.reduce` and `YMFiniteLattice.fromResidual`.

## 1230. Independent physical test and verification boundary

For a positive transfer operator $T$, lattice spacing $a$, physical window $\tau>0$, and $N=\lceil\tau/a\rceil$, one can test a translated reading $z=T^n x$ using the triangular time average

$$
N^{-2}\sum_{j,k=0}^{N-1}\langle T^{|j-k|}z,z\rangle
\le q\Vert z\Vert ^2+\delta^3 .
$$

The verified limit theorem assumes a common $0<q<1$, the positive operators and estimates eventually along the chosen limit, $a,\delta,\delta\Vert y\Vert \to0$, convergence of $an$ to $t$, of the correlation to $C$ and of the product of norms to $G$. It gives $|C|\le G\exp(-mt)$ with $m=-3\log(q)/\tau$. This is conditional. Establishing the required estimate for physical Wilson observations and constructing nonzero limiting states are outstanding. See `YMTriangularEndpoint.limit`.

### Earlier backfill

The full continuous-test half-trace distribution has now been verified. Left multiplication by unit quaternion rotations preserves Haar probability. Differentiating the invariant integrals and summing the three imaginary directions gives $(k+4)m_{k+2}=(k+1)m_k$. The moments agree with the radial law. Uniform polynomial approximation extends the identity to every continuous real function. Transport to matrix SU(2) gives

$$
\int f(\tau(U))\,dU=\frac2\pi\int_{-1}^1 f(x)\sqrt{1-x^2}\,dx.
$$

In the central-sign experiment at $\beta=0.447$, the sum of absolute half-scaled responses at the two frozen scores lies strictly between 1.20119 and 1.20120. This is an exact bound on the stated test using matrix Haar exponential moments and the integer-lattice score list. It gives no direct estimate of the physical mass. See `YMOrbitSU.semicircle`, `YMOrbitSU.tilted` and `YMOrbitSU.joint`.

| Workstream | Status in this package |
|---|---|
| Earlier Lean corpus | Every declaration in the §1223 index was recovered. Two older tensor helper theorems now also have explicit reports. |
| Haar half-trace law, matrix moments and central-sign score experiment | Verified for the stated experiment. The general periodic geometry identification is separate. |
| §§1213–1215 finite Wilson comparison | Verified on the specified finite sublattices with continuous observables. |
| §1221 bounded rectangle test | Verified on continuous fields. Extension to the completed space and a coercive lower bound remain open. |
| §1222 simultaneous realization and energy | Verified for the patch and conditions specified above. |
| Earlier temporal numerical bounds around 0.443–0.446 | The full chain of interval decisions and inherited analytic estimates remains outside this Lean proof. |
| Older sphere/strip elliptic argument and compression | Spectral decomposition, elliptic solvability, domain and integration-by-parts details, and the complete compression argument remain unverified as a chain. |
| General residual inequality and physical limit | Open. No construction of the continuum theory, proof of a physical mass gap, or extension to all compact simple gauge groups is claimed. |

### Reproduction

The verification archive contains 229 Lean modules and 14,456 source lines. Its 847 distinct axiom reports cover 839 theorem declarations, six definitions and two instances. These counts include helpers and conditional statements. The allowed axiom set is `propext`, `Classical.choice` and `Quot.sound`. The index distinguishes the source from the module printing each report. A second clean build with the packaged replay program matched every archived report. The original §1223 index had 429 reports, all retained. The difference of 418 includes five intervening review statements and previously unindexed helpers.

Use Lean 4.33.0-rc1 with a built Lake project containing Mathlib revision `5eec30bc56ed5a23be2e27c544a949ba0bceddeb`. The archive includes sources, a source manifest, proof logs, index and replay program. Lean and Mathlib are external dependencies.

    python3 Replay1230.py --check-only
    MATH_PROJECT=/absolute/path/to/project YM_JOBS=3 python3 Replay1230.py

The first command checks source hashes and stored reports only. The second rebuilds in a new temporary directory with the pinned toolchain and compares the resulting reports. A successful replay verifies the statements as written, including all their hypotheses.

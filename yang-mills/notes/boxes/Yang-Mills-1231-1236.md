# Yang–Mills §§1231–1236

## From a finite box to a conditional continuum gap

20 December 2026 · Six parallel branches · SU(2) cutoff calculations and an abstract spectral criterion

**Main result.** We can reduce the long-distance estimate to one small log-partition discrepancy, a positive-time two-point bound and separated four-point control at each fixed separation. The last two inputs can use the same cubic geometry. The reduction is proved in Lean for specified spectral data. The needed estimates and identifications along a physical Yang–Mills continuum trajectory remain open.

The useful change is the order of the estimates. For each fixed separation, first remove the mesh and then grow the volume. The unwanted periodic contribution disappears in this process. Only afterwards do we let the separation grow. The four-point bound may deteriorate with separation as fast as it likes, provided it is finite and uniform in the relevant cutoffs at each fixed separation.

**Where to read the proof.** The complete conditional statement is `YMSameBox.exclusion` in `YMSameLimit.lean`. The trace calculation that supplies its numerical hypotheses is `YMSameBox.fromTrace` in `YMSameTrace.lean`. The alternative using a second time period ends in `YMTorus.exclusion`. These theorems expose the remaining inputs in `Data`, `Readings` and `Inputs`. They are sufficient conditions. The existential tests allow auxiliary witnesses for each estimate. An application to Yang–Mills must show how those witnesses arise from the actual cutoff family and the claimed limiting correlations.

### Proof map

Green means a proved calculation on the stated finite model. Yellow means a proved implication requiring additional inputs. Red means the Yang–Mills input or conclusion is still open.

```mermaid
flowchart TD
  A["SU(2) cutoff and Haar law"] --> B["Smeared limits and field matching"]
  P["Wilson derivatives at zero"] --> D["Physical box estimate"]
  L["Rectangular Wilson trace identity"] --> C["All spatial periods"]
  D --> C
  C --> T["One cube and four points"]
  C --> U["Two time periods"]
  B --> T
  B --> U
  E["Replica variance estimate"] --> G["Common decay on generators"]
  T --> G
  U --> G
  G --> F["Sector energy exclusion"]
  H["Nontrivial continuum fields and density"] --> F
  F --> M["Yang–Mills gap for every group"]
  classDef good fill:#dcfce7,stroke:#17803d,color:#123f25
  classDef cond fill:#fef3c7,stroke:#b7791f,color:#5b3105
  classDef gap fill:#fee2e2,stroke:#b91c1c,color:#651414
  class A,P good
  class C,T,U,G,F cond
  class B,D,L,E,H,M gap
```

The arrows show research dependencies. The box routes and replica route are alternatives. In particular, the small-coefficient calculation at the origin does not prove the physical box estimate.

## 1231 · Match the finite cutoff before passing to a limit

On the four-dimensional periodic lattice of side $\ell$, the number of positively oriented faces is $6\ell^4$. Write $\tau(U)=\operatorname{Re}\operatorname{tr}(U)/2$. With the quaternion-to-matrix map applied to each link, the action is

$$
-\beta\sum_p(1-\tau(U_p))=-6\beta\ell^4+\beta\sum_p\tau(U_p).
$$

Transport of normalized product Haar and cancellation of the constant in the normalized law give equality of the two finite descriptions, including complex smeared products with the same weights, insertions and normalizations. `YMCutoff.sameHierarchy` transports an ordered limit in either direction. `orderedBound` and `continuumBound` allow a mesh error depending on the period and a separate volume error. They preserve the order of the limits.

The periodic chart checks for sides at least four give the local incidence and separation conditions used by the finite Wilson estimates. `YMCutoffPeriodic.lean` instantiates the earlier local results. The stochastic heat-bath operator is different from translation in physical Euclidean time.

**Boundary.** This supplies a finite matching theorem and a limit transport argument. It does not construct a renormalized continuum hierarchy. The November development was not imported or rebuilt. We use local Lean structures and must connect them to the exact upstream objects, the selected cutoff parameters and the same family of smeared observables.

## 1232 · Reduce the required tests to individual words

Let $S_x$ be a positive contraction on the complex Hilbert space of phase $x$ and $v_w(x)=(I-S_x)w(x)$. Fix $0<q<1$. The sufficient test on each generator is

$$
\int \operatorname{Re}\langle S_x^{2^j}v_w(x),v_w(x)\rangle\,d\mu(x)
\le A_w q^{2^j},\qquad j=0,1,\ldots .
$$

Only the rate is common. Each $A_w$ can be different. The squared norms and moments must be continuous and integrable as functions of phase, and the measure must give positive mass to every nonempty open set.

The phase argument and dyadic inequalities give a norm bound on each difference. Taking finite sums then gives a norm bound with a new prefactor. A second dyadic argument eliminates that prefactor before taking the closure. If the original words span densely at $x$, their differences have dense span in $\operatorname{Fix}(S_x)^\perp$. The result is the one-step quadratic form bound on that whole complement. See `YMReconstruct.generators` and `YMReconstruct.denseDifferences`.

Two safeguards matter. A test at one time on individual words would not suffice. A zero Hilbert space or entirely stationary word family would also pass decay tests vacuously. `YMReconstruct.survivor` gives a nonzero difference when two consecutive correlations of a word differ. Finding such a physical word and identifying the vacuum remain necessary.

## 1233 · Propagate a single finite-box test to all large spatial periods

Fix one action throughout the rectangular comparisons. `YMTraceBox.Law` requires cyclic and swap symmetry of the log partition function and a common nonnegative summable transfer spectrum for each spatial triple and all allowed temporal lengths. The maximal eigenvalue must be positive. It is counted once as distinguished, with any remaining multiplicity in the list. Strict separation is not assumed.

For the log partition function of the cube write

$$
\Delta(n)=16\log Z(n,n,n,n)-\log Z(2n,2n,2n,2n).
$$

One bulk term proportional to the four-volume cancels exactly. `YMTraceBox.Law.everyGap` proves that, for $n\ge\max(13,m)$ with $m$ the minimum valid side,

$$
\Delta(n)\le 1/1120
\quad\Longrightarrow\quad
\frac{\lambda_i(s)}{\lambda_0(s)}
\le \exp\!\left(-\frac{\log 2}{16n}\right)
\qquad(s\ge8n).
$$

Here $i$ ranges over all entries after the distinguished top state of the spatial $s^3$ transfer spectrum. The result includes odd sizes. The argument first uses $\Delta(2n)\le560\Delta(n)^2$. Two exact doublings give the smaller discrepancy needed to cover a whole interval of starting lengths $[8n,16n)$. The rectangular comparisons for $2u$ and $2u+1$ then allow repeated integer halving from any larger side. The constants are sufficient and have not been optimized.

At mesh $a>0$, choose a physical lag $h>0$ and an integer $k$ with $ka\ge h$. If $na\le R$, then `physicalStep` gives

$$
(\lambda_i/\lambda_0)^k\le q=\exp\!\left(-\frac{h\log 2}{16R}\right).
$$

The same $R$ must work across the cutoffs in the argument. This is what makes the rate physical.

**Independent checks.** The finite gauge-averaged SU(2) temporal kernel has a positive quadratic form on the specified continuous tests. A second proof with kernel minors gives a doubling inequality without choosing an eigenbasis. Under its slab identities and box seed, opposite-slice covariance obeys $560|\operatorname{Cov}|^2\le r^2 2^{-2^j}$ on the dyadic boxes for a bound $|f(x)g(y)|\le r$. These results do not yet identify the full periodic Wilson partition and all inserted words with the required spectral trace. Opposite-slice estimates alone also leave fixed-separation questions unanswered.

## 1234 · Establish an initial estimate for the Wilson integral

For the actual periodic SU(2) integral with product Haar probability, write $u_n(t)$ for the average normalized plaquette trace. The two boxes use exactly the same bare action coefficient. For $n\ge2$ we checked

$$
\Delta_\beta(n)=6(2n)^4\int_0^\beta \big(u_n(t)-u_{2n}(t)\big)\,dt,
\qquad u_n(0)=0,\quad u_n'(0)=\tfrac14 .
$$

Thus $\Delta_\beta(n)$ and its first two derivatives vanish at $\beta=0$. The local compensation proof gives $|u_n(t)-t/4|\le447t^2$ and, for $\beta\ge0$,

$$
|\Delta_\beta(n)|\le28608 n^4\beta^3.
$$

The box seed follows when $32040960 n^4\beta^3\le1$. The derivative, cancellation and bound proofs are in `YMSeedWilson.lean`, `YMSeedCancel.lean` and `YMSeedBound.lean`.

A fixed lattice application is already possible **conditional on the rectangular law and the matching of the cube log partitions up to one bulk term**. If $m\le4$ and $0\le\beta\le1/2017$, start at side four, double twice and use `fourToAll`. For every $s\ge128$ this gives $\lambda_i/\lambda_0\le e^{-\log(2)/256}$. The estimate just proved at small $\beta$ does not control the growing Wilson coefficient required on the intended continuum trajectory.

A second route in `YMSeedWindow.lean` gives a volume-independent sufficient seed for $\beta\le1/24000$ given a covering and deletion recurrence. The two-child contraction and its consequences were formalized. Realizing that recurrence on the paired Wilson measures above side 24 remains a hand argument in the source comments.

## 1235 · Control periodic contributions without a zero-time norm

### Preferred route through one cube

Normalize the transfer operator by its maximal eigenvalue. Set $r_0=1$ and let all other $r_i$ be the nonleading ratios. The index $0$ here corresponds to `none` in Lean. For side $s$, write $Z'_s=1+\sum_{i\ne0}r_i^s$. A squared time difference has model coefficients

$$
c_{ij}=|A_{ij}|^2(r_i^k-r_j^k)^2,\qquad c_{00}=0.
$$

With a positive separation $b$, compare the first reading and a later reading at $t=b+kd$,

$$
C_s(t)=\frac{1}{Z'_s}\sum_{i,j}r_i^{s-t}r_j^t c_{ij}.
$$

The first row decays by $q^d$ and its initial weight is at most $C_s(b)$. There is a genuine problem with the other rows. When both indices are excited, a comparison with the same earlier reading alone can encounter nearly equal eigenvalues. Applying the next obstruction step to these rows gives the following separate estimate.

Let $B$ represent a pair of insertions with an intervening time $t$. Its required diagonal is

$$
|B_{ii}|=(Z'_s)^{-1}\sum_j c_{ij}r_j^t \qquad (i\ne0).
$$

For $g>0$ with $2t+g\le s$, set

$$
F_s(t,g)=\sum_{i,j}r_i^{s-2t-g}r_j^g |B_{ij}|^2 .
$$

If $\sum_{i\ne0} r_i^s\le\epsilon^2$ and $\epsilon>0$, the proved bound is

$$
C_s(b+kd)\le q^d C_s(b) + \epsilon\big(1+F_s(t,g)\big).
$$

Indeed, multiplying the unwanted row by $\epsilon$ bounds it by $r_i^s+\epsilon^2r_i^{s-2t}|B_{ii}|^2$. Sum the diagonal terms and use positivity to dominate them by the full four-point sum. `YMSameBox.thermal` checks summability and the inequality. `YMSameBox.fromTrace` derives the decomposition from normalized summable pair traces and the matching diagonal. The gap $g$ permits a separated product. The application must make it large enough in **physical units** to separate the supports of the actual smeared insertions. A single lattice step need not suffice.

For $s\ge2^{j+1}8n$, `YMSameBox.tail` gives $\epsilon=2^{-j}$. For each fixed $d$, take the mesh limit at each suitable period and then the outer volume limit with $j\to\infty$. The fourth-moment bound $F_d$ may depend on $d$ and the word. The first reading must have the same finite limiting bound for all $d$ of that word. `YMSameBox.limit` then gives $C(d)\le C_{\mathrm{first}}q^d$.

**What has to be shown for Wilson words.** A candidate is the product of a time-differenced insertion, a transfer power and its adjoint, divided by $Z'_s$. The four-point sum must be identified with a controlled separated observable, including its normalizing factors, support widths, reflection convention and contact terms. The diagonal identity and summability are explicit hypotheses. The argument permits individual fixed-separation bounds. It does not infer these from positivity or from the existence of individual continuum moments without the necessary matching and uniformity.

### Alternative through two periods

At fixed spatial side $2s$, compare temporal length $2s$ at reading $b+kd$ to length $s$ at reading $b$. If $b\le s$, $2kd\le s$ and the short normalized trace tail is at most one, `YMTorus.twoPeriods` proves

$$
C_{2s}(b+kd)\le2q^d C_s(b).
$$

The notation here changes only the time period. Every pair except the removed top–top pair has at least one factor below the rate. `shortTrace` supplies the denominator estimate from the initial box. This route needs compatible insertions and a bounded reading on the shorter rectangle. It is a useful fallback if the four-point identification is harder.

### Independent replica route

`YMReplicaIntegral.identity` verifies the two-independent-futures variance identity for the specified stationary compact-state kernel. The Gram estimate, window count and Hilbert-space estimates give a second way to seek control in physical time. For $z=T^n x$, a sufficient estimate is

$$
\|z\|^2-\|T^kz\|^2\ge\eta\|z\|^2-\delta^3,\quad
1\le k,\quad 4k\le\lceil\tau/a\rceil,\quad 0<\eta<1.
$$

Under the convergence, positivity and error hypotheses of `YMReplicaRate.limit` the resulting rate is $-2\log(1-\eta)/\tau$. This includes the requirement that $\delta\|y\|\to0$ for the second reading and a finite limit for the norm product. A lower bound on the squared shell pairings for the physical words is still needed.

## 1236 · Energy exclusion in a continuum sector

Given the stated projection and diagonal-measure laws and nonnegative energy on the supporting cone, `YMSectorPower.times` constructs a positive contraction whose integer powers have the required Laplace identities. `YMContinuumGap.criterion` composes this with the generator test. The same-cube and two-period versions take the further step of obtaining those tests from their respective cutoff inputs.

With all the hypotheses in force, at each phase $x$ with dense generating span, the spectral projection satisfies

$$
P_x\left(\left\{p:0<E(p)<\frac{\log 2}{16R}\right\}\right)=0.
$$

The conclusion is conditional. It neither constructs the physical spectral measure nor proves the existence of a nonstationary excitation. In particular it says nothing about uniqueness of the zero-energy sector on its own. There is no claim here of a complete continuum theory, a mass gap for physical four-dimensional SU(2), or a construction for every compact simple gauge group.

## Lean audit and historical backfill

| Scope | Result |
|---|---|
| §1230 archive | All 229 earlier source hashes and all 847 reports preserved. The earlier `YMReconstruct.lean` retains its original name. The new density proof is `YMReconstructWords.lean`. |
| Current archive | 304 Lean modules, 21,161 source lines, 1,200 theorems, 6 definitions and 2 instances with individual axiom reports. |
| Added since §1230 | 75 modules and 361 theorem declarations. These include 19 statements from the two planning pilots. The other 342 are additional statements. |
| Build and audit | All 304 modules compiled in a separate build tree. An independent fresh replay of the 301-module tree matched its stored reports. The final three same-cube modules were then compiled in both the working and separate build trees. |
| Numerical work | 1,200 cells with two directional witnesses per cell, fitted spatial bounds, temporal checks at four base values and three weighted cases. All six generated Lean inputs regenerated byte for byte. |
| Sphere, strip and compression | Regular radial and angular mode comparisons, integration by parts under directional regularity, normalized score estimates, Hilbert-space resolvent and compression inequalities under the stated hypotheses. |
| Open historical work | Full spectral decomposition and regularity for the tilted sphere, remaining elliptic domain and solvability details, application of the spatial and temporal inequalities to the actual fields, and the full chain of earlier inherited comparisons. |

Counts include supporting lemmas and conditional statements. The replay scans for placeholders and checks each declaration against its printed axiom list. Only `propext`, `Classical.choice` and `Quot.sound` are permitted. There is no `sorry`, new axiom declaration or `native_decide` in the indexed Lean sources. The index is complete for this source tree. The historical mathematical backfill remains partial.

### Numerical bounds from the improved formulas

The latest §§1126–1132 expressions were used at all four parameter values. The table gives strict one-sided rational bounds from the compiled statements. The final column specifies the extra weighted temporal test where one was run.

| Bare coefficient | Spatial cost below | Interior margin above | Pinned margin above | Quotient below | Weighted parameter |
|---:|---:|---:|---:|---:|---:|
| 0.443 | 2.207136443 | 0.049143978 | 0.215582920 | 0.948779647 | 0.145 |
| 0.444 | 2.218309026 | 0.036103039 | 0.203435548 | 0.964081482 | Base only |
| 0.445 | 2.229502351 | 0.023040672 | 0.191272834 | 0.978229462 | 0.130 |
| 0.446 | 2.240714407 | 0.009958891 | 0.179094962 | 0.991113150 | 0.140 |

At $0.446$ the weighted expression is strictly between $2.997536492$ and $2.997536493$. The input calculations use integer or rational decisions in the kernel. `YMNumeric.check446` also connects the same spatial cost to the real-valued temporal tests. `YMFit.realEnvelope` handles the cell interpolation given a valid witness bound. The numerical checks do not by themselves show that the approximating expressions dominate the physical quantities. This table concerns an older finite estimate and does not certify the small-box test at these four values.

### Reproduction

Unpack the archive and work in its top directory. Python 3, Lean 4.33.0-rc1 and a built Mathlib checkout at revision `5eec30bc56ed5a23be2e27c544a949ba0bceddeb` are required for a fresh build. Set `MATH_PROJECT` to the Lake project holding that checkout in `.lake/packages/mathlib`. The verification archive contains local proof sources. It does not bundle the toolchain, Mathlib or the upstream continuum project.

```sh
python3 Replay1236.py --check-only
YM_JOBS=2 python3 Replay1236.py
```

The first command checks the hashes, import order and archived proof reports. The second checks the Mathlib revision, builds in a clean temporary directory and compares the new reports. `--index` regenerates the CSV. The numerical Python generators in `numeric/` are optional and are only used to propose witnesses. Run them inside that subdirectory so the root Lean sources remain unchanged.

```sh
cd numeric
python3 YMFitData.py >YMFitInputs.log
python3 YMFitResults.py
python3 YMSectorGenerate.py
```

## Next research decision

Prioritize the same-cube construction. It uses positive separations in the original geometry and permits different four-point bounds at each fixed distance. The first concrete test is a single nonstationary smeared Wilson word. Derive its normalized pair trace and folded diagonal identity, realize its four-point sum on separated supports, and verify that the same sequence produces the target sector correlation. Keep the physical box estimate as an independent, parallel priority. Better arithmetic near $0.446$ alone cannot establish either missing result.


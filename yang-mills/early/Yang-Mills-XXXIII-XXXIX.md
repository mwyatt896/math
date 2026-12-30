# Yang–Mills research checkpoint · Wyatt operators XXXIII–XXXIX

**17 December 2026 · Status: partial results.** This is a mathematical working note. It gives a proof argument for an anisotropic lattice estimate, a failure test and a conditional route to the continuum. The operator numbers track research steps. They do not denote an established named technique. No novelty claim is made.

## 0. Scope and audit

The Jaffe–Witten problem asks for a nontrivial four-dimensional quantum Yang–Mills theory on $\mathbb R^4$ with the required axiomatic properties and $\sigma(H)\cap(0,\Delta)=\varnothing$ for some $\Delta>0$, for every compact simple gauge group [1]. The gap concerns the physical Hamiltonian above the vacuum.

The November 2026 validation [2] reports a Wightman construction via a fixed-physical-volume Wilson continuum limit, then subsequential infinite-volume convergence, phase decomposition and reconstruction. Its authors explicitly leave the gap and uniqueness across volume subsequences open. The November 25 statement [3] distinguishes the first checked submission from later unassessed material. I have not rebuilt that construction. It is external input to the proposed interface in XXXIX. No result here proves a mass gap in that construction.

**Dependency audit.** XXII–XXVIII concern one-dimensional response models, XXIX–XXXI transported internal vectors and XXXII a damped adjoint product. Their proofs are not inputs to XXXIV–XXXIX. In XXXI the corrected Haar leading coefficient within the earlier derivation was $k/(4^{k-1}(k-1)!)$. No assumption about that coefficient is used here. The new estimates start from the Wilson action. Statements in this note are analytical arguments unless the Lean file explicitly checks them.

## XXXIII. A comparison that cannot work

Suppose the auxiliary estimate of XXXII applies with fixed $\tau>0$ to $N(a)\ge R/a-1$ factors. Then for an internal orthonormal basis in dimension three,
\[
\mathbb E\|\mathcal T_{N(a)}\|_F^2\le
3\exp\!\left[-(1-e^{-8\tau})N(a)/(3\beta(a)+2)\right].
\]
When $\beta(a)=O(\log(1/a))$, any fixed positive power of the right side, even multiplied by a fixed polynomial in $1/a$, tends to zero at every fixed $R>0$. Thus a proposed bound by this expression on a renormalized physical correlation with nonzero limit is impossible. For instance a nonzero excited positive-time vector has strictly positive $\langle v,e^{-RH}v\rangle$ for finite $R$, by the spectral theorem. This refutes that specific uniform comparison. A scale-dependent replacement must follow from the dynamics.

There is a second obstruction. A product kinetic kernel can have a fixed gap before spatial weighting and a vanishing normalized gap after weighting. On $m$ bits take the tensor power of the symmetric stochastic matrix with diagonal $3/4$ and off-diagonal $1/4$. Its gap is $1/2$. Multiply on both sides by the projector onto the two constant bit strings. The two surviving eigenvalues are $(3/4)^m\pm(1/4)^m$. The normalized gap is $2\cdot3^{-m}/(1+3^{-m})$. Strictly positive weights approximating the projector give the same obstruction by continuity. This is a counterexample to a general inference about spatial weighting, not a Wilson counterexample.

## XXXIV. The physical lattice transfer kernel

Take a finite cubic spatial box with open boundary or a spatial torus of side at least four, one orientation per link and plaquette. Time has open ends for kernel calculations. Take a compact connected matrix Lie group $G$ with faithful unitary representation of dimension $m$. Write $\phi(g)=\mathrm{Re\,Tr}(g)/m$ and use Haar probability. Denote the spatial link count by $M\ge1$, spatial configuration by $x$, and $V(x)=\sum_{p\ {\rm spatial}}\phi(x_p)$. Use nonnegative temporal and spatial Wilson parameters $b=\beta_t$ and $s=\beta_s$.

In temporal gauge, up to an irrelevant positive scalar, the one-step operator on $L^2(G^M)$ is
\[
T=M_s K_b^{\otimes M}M_s,\qquad M_s=e^{sV/2},\qquad
K_b(x,y)=k_b(x^{-1}y),\quad k_b(g)=e^{b\phi(g)}/Z_b.
\]
Indeed, a temporal plaquette pairs corresponding links, and half the spatial action belongs to each adjacent step. Integrating temporal gauge transformations supplies the gauge projector. The displayed operator commutes with simultaneous site gauge transformations and its restriction to their invariant functions is the physical transfer operator [4,5]. For positivity, $\phi$ is a normalized real part of a character and is positive definite. Products and positive sums preserve positive definiteness, hence so does the exponential. The kernel is continuous and strictly positive on a compact space. Its leading eigenvalue $\lambda_0>0$ is simple with a strictly positive continuous eigenfunction, necessarily invariant. These facts also follow from the compact self-adjoint spectral theorem and the improving effect of the positive kernel on nonnegative functions. The normalized gap in lattice time units is $-\log(\lambda_1/\lambda_0)$, with $\lambda_1$ the largest nonvacuum physical eigenvalue.

**Result to be proved.** Suppose for an integer $n\ge1$ the free temporal density obeys
\[
\frac12\operatorname{osc}\log k_b^{*n}\le\frac14,\qquad ns\le\frac1{100}.\tag{1}
\]
Then every nonleading eigenvalue, even before restricting to gauge invariants, satisfies
\[
|\lambda|/\lambda_0\le (2/3)^{1/n}.\tag{2}
\]
A slightly different sufficient condition replacing the first inequality is $\|k_b^{*n}-1\|_\infty\le1/4$. The same proof works for either condition. XXXV gives explicit choices of $n$. No thermodynamic or space-continuum limit is used.

## XXXV. Resolve temporal memory by distributing one rotation

Use the bi-invariant metric induced by $\|A\|^2=\mathrm{Tr}(A^*A)/m$ on the Lie algebra. Write $D_G$ for its diameter. For $g=\exp A$ along a shortest geodesic, transform a path from $1$ to $1$ into a path from $1$ to $g$ by replacing the variable $x_j$ by $e^{jA/n}x_j$. Product Haar measure on the interiors is preserved. The temporal plaquette factor now reads $\phi(x_{j-1}^{-1}e^{A/n}x_j)$.

Introduce a scalar $u$ multiplying $A$ and denote the transformed log weight by $F(u)$. The trace bound $|\mathrm{Tr}(U A^2 V)|/m\le\|A\|^2$ for unitaries $U,V$ gives
\[
 F''(u)\ge-b\|A\|^2/n .
\]
The bridge expectation at $u=0$ of $F'(0)$ vanishes because the integrated density $k_b^{*n}(e^{uA})$ is even. Jensen's inequality and Taylor's bound imply
\[
 k_b^{*n}(g)\ge k_b^{*n}(1)\exp[-bD_G^2/(2n)].
\]
The density has its maximum at identity by positive definiteness of the convolution power. Hence (1)'s first condition holds with $n=\max(1,\lceil bD_G^2\rceil)$, since $\tfrac12\operatorname{osc}\log k_b^{*n}\le bD_G^2/(4n)$. This argument covers all the compact connected groups specified above.

**Sharper SU(2) choice.** In the fundamental representation take $n=\lceil2b+3\rceil$. For $b=0$ the density is constant. Otherwise the multiplier in dimension $d=1,2,\ldots$ is $I_d(b)/I_1(b)$, obtained by integrating $\sin(d\theta)/\sin\theta$ against the class density proportional to $e^{b\cos\theta}\sin^2\theta$ and dividing by $d$ [6]. For $j\ge1$, $r_j=I_{j+1}/I_j$ solves
\[
r'_j=1-(2j+1)r_j/b-r_j^2,\qquad r_j\sim b/(2j+2)\quad(b\downarrow0).
\]
These follow from the power series of $I_j$. At $r_j=b/(b+j+1/2)$ the right side is $-(j+1/2)^2/(b+j+1/2)^2<0$, whereas the barrier is increasing. Thus $r_j\le b/(b+3/2)$. With $q=(b/(b+3/2))^n\le e^{-3}<1/20$, the character bound $|\chi_d|\le d$ gives
\[
\|k_b^{*n}-1\|_\infty\le\sum_{d\ge2}d^2q^{d-1}
=\frac{1+q}{(1-q)^3}-1<\frac14.
\]
Here $\log(1+u)\ge u/(1+u)$ and the series for $e^3$ through order eight exceeds 20. The factors $d^2$ count both the coefficient and character bound.

## XXXVI. Conditional columns, boundary influence and the physical eigenvalue ratio

Use total variation $\sup_A|\mu(A)-\nu(A)|$. Two probabilities related by a tilt $e^f$ have distance at most $\tanh(\operatorname{osc}(f)/4)$. To see this, the normalized ratio $R$ ranges from $a$ to $b'$ with $\mathbb ER=1$ and $b'/a\le e^{\operatorname{osc} f}$. Linear interpolation of $(R-1)_+$ at the two endpoints bounds its expectation by $(1-a)(b'-1)/(b'-a)$. Maximizing at fixed ratio gives the formula, with zero distance for constant $f$.

**A. Conditional propagation.** With both time endpoints of the entire lattice fixed, resample the full interior history of one spatial link, called a column. Given all other columns its weight is the nearest-neighbor time chain $k_b$ with one-site factors $e^{h_t(x)}$ where $|h_t|\le4s$, since a spatial link belongs to at most four spatial plaquettes. A block of $n$ time steps, with only its interior site weights included, has kernel between
\[
 e^{-4s(n-1)}k_b^{*n}(x^{-1}y)
 \quad\text{and}\quad
 e^{4s(n-1)}k_b^{*n}(x^{-1}y).
\]
Any forward message past $y$, including its local potential and future endpoint, multiplies both kernels when comparing two initial values of $x$. It cancels from their likelihood ratio. The log ratio has oscillation at most $2\operatorname{osc}\log k_b^{*n}+16s(n-1)$.

Thus the total variation distance of the conditional endpoint laws is bounded by
\[
 t\le \tanh(\tfrac12\operatorname{osc}\log k_b^{*n}+4s(n-1))
 \le 1/4+4ns <3/10 .
\]
For the alternate free density bound use $\tanh(\frac12\log((1+\epsilon)/(1-\epsilon)))=\epsilon$ and $\tanh(x+y)\le\tanh x+y$ for $x,y\ge0$. This also holds backwards. A pinned terminal point agrees automatically.

Couple block endpoints maximally, sample interior bridges conditional on those endpoints, and couple the entire future identically once endpoints agree. From different starting spins at time $u$ the probability of disagreement at time $v$ is at most $t^{\lfloor|v-u|/n\rfloor}$ in the corresponding time direction. At non-endpoint times use the probability that the last completed block endpoint had not yet coupled.

**B. Spatial perturbation.** Change a single exterior spatial link at time $u$. Each shared plaquette changes $h_u$ by a function of oscillation at most $4s$. Telescoping over shared plaquettes gives a change in the resampled spin's marginal at $u$ of at most $s$ per plaquette. Conditional on that spin, the two half chains have identical specifications. Apply A in both directions. The resulting bound per shared plaquette on the probability of a disagreement at $v$ is
\[
 s\,t^{\lfloor|v-u|/n\rfloor}.
\]
Changing the initial endpoint of the column gives $t^{\lfloor v/n\rfloor}$ instead. The opposite endpoint has an analogous estimate. Interior variables in a column interact with at most $4\cdot3=12$ other spatial links at a fixed time, counted with multiplicity.

**C. Summation without a spatial-volume loss in the exponent.** Set $\alpha=\log(3/2)/n$. Write $\delta_{i,v}f$ for the oscillation of a real bounded function when only link $i$ at time $v$ changes. For a slab with fixed endpoints $0,H$, let
\[
 D(f)=\sum_{i,\,0<v<H}e^{-\alpha v}\delta_{i,v}f,\qquad
 B(f)=\sum_i\delta_{i,0}f.
\]
Here $f$ may depend on the endpoints as parameters. Let $A$ choose one of the $M$ columns uniformly and replace $f$ by its conditional expectation given the other columns and both endpoints. The resampled column has zero sensitivity to its previous interior values. For the remaining coordinates, coupling and telescoping over disagreements add to their previous oscillations. The weighted interior cost per resampled coordinate is at most
\[
 R=12s\sum_{j\in\mathbb Z}e^{\alpha|j|}t^{\lfloor|j|/n\rfloor}
 \le\frac{36ns}{1-(3/2)t}<\frac23.
\]
Indeed each group of $n$ nonnegative indices has weight at most $n(3/2)^{\ell+1}t^\ell$ for group $\ell$, and doubling overcounts zero. At the initial boundary $e^{\alpha v}t^{\lfloor v/n\rfloor}\le3/2$. Consequently
\[
 D(Af)\le(1-1/(3M))D(f),\qquad
 B(Af)\le B(f)+3D(f)/(2M).
\]
The combination $B+(9/2)D$ cannot increase. The same argument applies with the weights reversed for the terminal boundary.

The interior oscillations go to zero at fixed finite slab because all weights are strictly positive. The conditional law given the endpoints is preserved by each resampling. Thus $A^j f$ converges uniformly to the conditional expectation, with error bounded by the total interior oscillation. No uniqueness theorem for infinite lattices is needed. For $f$ depending only on slice $l$ the total sensitivity of this expectation to the initial endpoint is at most
\[
 (9/2)e^{-\alpha l}\sum_i\delta_i f ,
\]
and to the other endpoint at most $(9/2)e^{-\alpha(H-l)}\sum_i\delta_i f$.

**D. Convert to a spectral statement.** Take a real nonleading eigenfunction $\psi$ with eigenvalue $\lambda\ne0$, the positive leading eigenfunction $\psi_0$ and set $f=\psi/\psi_0$, continuous and bounded. Under the normalized Markov kernel $P(x,dy)=T(x,y)\psi_0(y)\,dy/(\lambda_0\psi_0(x))$, the conditional law of the interior given endpoints is precisely the Wilson slab just used. This follows by cancellation of successive eigenfunction factors. For a slab of length $2l$, the range of the middle expectation over both endpoints is at most $9 e^{-\alpha l}\sum_i\delta_i f$. Averaging over the terminal endpoint gives
\[
 (|\lambda|/\lambda_0)^l\operatorname{osc}f
 =\operatorname{osc}P^lf
 \le9e^{-\alpha l}\sum_i\delta_i f.
\]
Taking $l$-th roots as $l\to\infty$ at fixed spatial box proves (2). The prefactor depends on the box, but the exponent does not. This is a bound on the vacuum-normalized physical transfer matrix. The Markov kernel was introduced solely to identify the conditional measure.

## XXXVII. Continuous time with a fixed spatial lattice

In the SU(2) fundamental convention put $b=1/h$, $s=\kappa h$, $0\le\kappa<1/200$ and let $h\downarrow0$. Then $n=\lceil2/h+3\rceil$, $nh\to2$ and $ns<1/100$ eventually. The estimate yields
\[
 \liminf_{h\to0}-h^{-1}\log(\lambda_1/\lambda_0)
 \ge \tfrac12\log(3/2).
\]
The limiting Hamiltonian in these units is
\[
 H_\kappa=-\tfrac12\sum_e\Delta_{S^3,e}-\kappa V,
\]
where $\Delta$ has nonpositive spectrum on the unit three-sphere.

Here are details justifying passage of the first two eigenvalues at each fixed spatial box. In the tensor harmonic basis the free $K_h=K_{1/h}^{\otimes M}$ has multipliers $\prod_e I_{d_e}(1/h)/I_1(1/h)$. For fixed integer $d$ the one-link multiplier is $1-(d^2-1)h/2+O_d(h^2)$. This follows directly by scaling $\theta=\sqrt h z$ in the class integral, expanding $\sin(d\theta)/(d\sin\theta)=1-(d^2-1)\theta^2/6+O_d(\theta^4)$ and using the normalized radial Gaussian second moment 3. Gaussian domination follows from $1-\cos\theta\ge2\theta^2/\pi^2$ on $[0,\pi]$, with fourth moments $O(h^2)$ and the second moment $3h+O(h^2)$ by Taylor expansion of the density.

Thus $A_h=(I-K_h)/h$ converges on finite harmonic sums to the free Hamiltonian. On the complement of $\sum_e(d_e-1)<D$, its quadratic form is bounded below by
\[
 h^{-1}\big[1-(1+3h/2)^{-D}\big]\longrightarrow 3D/2.
\]
Each cutoff space is finite dimensional. The remaining term $(K_h-M_s K_h M_s)/h$ is uniformly bounded at fixed spatial volume and tends strongly to $-\kappa V$, by the norm expansion of $M_s$ and strong convergence of $K_h$ to identity.

For the min–max upper bound approximate the first two limiting eigenvectors by finite harmonic sums in the free form norm. For the lower bound take a sequence realizing the lower limit and orthonormal lowest eigenvectors of $(I-T)/h$ through the index in question. The upper bound and uniform perturbation bound give bounded free energies. The displayed tail estimate gives squared mass outside each cutoff at most $O(1/D)$ in the limit. A diagonal subsequence therefore converges in norm to an orthonormal family. On every fixed linear combination the free energy is lower semicontinuous by finite cutoffs and the bounded perturbation converges in expectation. Min–max on their span gives the reverse bound. The same proof works after gauge projection because the harmonic cutoffs commute with this projection. For eigenvalues $\lambda_i=1-h E_i(h)$ this proves $-h^{-1}\log(\lambda_1/\lambda_0)\to E_1-E_0$.

**Conclusion.** At fixed spatial spacing and in these units the finite-box Hamiltonian gap is at least $\log(3/2)/2$ uniformly in the spatial box for $0\le\kappa<1/200$. This is an electric-dominated regime. Sending time spacing to zero here does not remove the spatial cutoff or establish a relativistic continuum spectrum.

## XXXVIII. Exact obstruction to the worst-exterior estimate

This tests the proof method in XXXVI. Work with fundamental SU(2) and an interior spatial link in a large enough box. Use free time ends, so the untilted history of that link has Haar one-time laws and transition density $k_b$. Freeze the environment of the column. Each of its four spatial staples consists of three distinct exterior links, disjoint between staples. Consequently one can arrange any four desired unit quaternions at each time. These are admissible conditioning values. By continuity, arbitrarily nearby values have positive probability at finite coupling.

Fix one of the 12 spatial neighbors at time $u$. At other times choose cancelling staples, for instance two of each sign. At time $u$ take the three staples excluding the affected one to sum to zero, using a regular triangle in a two-plane of $\mathbb R^4$. Changing just the selected neighbor can set the fourth staple to $+1$ or $-1$. The resulting two column measures are tilts of the free chain by $e^{\pm s x_0(u)}$, where $x_0$ is the scalar quaternion coordinate. This construction is repeated separately for each influence coefficient. The worst exteriors need not agree.

Put $r(z)=I_2(z)/I_1(z)$ for $z>0$, $r(0)=0$. By the fundamental multiplier and symmetry, the two expectations of $x_0(v)$ are $\pm r(s)r(b)^{|u-v|}$. Since $|x_0|\le1$, the TV distance at $v$ is at least $r(s)r(b)^{|u-v|}$. Therefore the row sum of the **entrywise supremum** influence matrix for estimating this column's response at $v$ has, far from the time ends, the lower bound
\[
 12r(s)\frac{1+r(b)}{1-r(b)}. \tag{3}
\]
For pinned finite ends the same limiting example follows by first choosing finitely many $u$ around $v$ and pushing the endpoints away. Free convolution powers converge uniformly to Haar by XXXV. A single-site tilt is bounded for fixed coupling. One then enlarges the chosen set of $u$.

For an elementary bound let $a=\mathbb E_z[x_1^2]$ under the spherical tilt $e^{zx_0}$. Infinitesimal rotations in the $(0,1)$ plane applied to $x_1 e^{zx_0}$ and $x_0 x_1 e^{zx_0}$ give $r(z)=za$ and $1-4a=z\mathbb E_z[x_0 x_1^2]\le za$. Thus $r(z)\ge z/(z+4)$. The row exceeds one from the same time slice alone when $s>4/11$. On $b\to\infty$, $s=\kappa/b$ we have $r(b)=1-3/(2b)+O(b^{-2})$ and $r(s)=s/4+O(s^3)$. Expression (3) tends to $4\kappa$. This explains why the small parameter in this method is a product of temporal and spatial couplings, up to constants.

**Failure scope.** This rules out a row-sum contraction via independently maximized single-coordinate TV influences in this column scheme in the indicated range. It does not bound typical exteriors, force multiple Gibbs states, rule out different gauge choices, or imply any failure of a physical gap.

## XXXIX. A continuum test insensitive to static mixtures

Fix a physical time $u>0$. For a positive-time field word or finite linear combination $F$ with separated smooth compactly supported smearings, let $C_F(t)$ be its reflection-paired Euclidean autocorrelation with extra time separation $t$. In a reconstructed component it is $\langle F,e^{-tH}F\rangle$ in OS notation. Choose $0<r<1$ and set $\Delta=-\log(r)/u$. Define
\[
 D_r(F)=C_F(2u)-(1+r)C_F(u)+rC_F(0).
\]
The polynomial $p_r(x)=x^2-(1+r)x+r=(1-x)(r-x)$ kills the vacuum and every time-independent contribution. Its sign on $0\le x\le1$ is negative precisely when $r<x<1$. Consequently $D_r\ge0$ on a dense linear testing set is equivalent to the absence of energies in $(0,\Delta)$, by bounded functional calculus. Testing only a fixed list of individual observables would not suffice.

**Mixture form.** Assume a common countable family of such tests is total in almost every phase, with measurable component spectral measures and integrable squared norms. If the mixed correlations satisfy $D_r\ge0$ for all finite combinations of forward translates by multiples of $u$ of each test, set $x=e^{-uE}$ and push its positive spectral measure forward to $[0,1]$. Integrate over phases. Then
\[
 \int |p(x)|^2 (1-x)(r-x)\,d\bar\mu_F(x)\ge0
\]
for all polynomials $p$. Continuous approximation to a bump supported inside $(r,1)$ excludes all mixed mass there. Positivity then excludes mass in that interval in almost every phase for that test. Intersecting countably many full-measure sets and using totality proves the phasewise conclusion. The argument avoids assuming that a negative contribution in one phase could never be cancelled at only three fixed times.

**Proposed interface to [2].** For the renormalized, separated insertions in the validation, hold physical supports and $u$ fixed. Take the cutoff limit at fixed physical volume first, then the selected subsequence of volumes. A lower bound on the corresponding three-term combination with defect tending to zero in those limits, for one common $r<1$ and all required tests, would suffice under the stated OS correspondence and density hypotheses. The rigorous matching of the precise family of time smearings, component totality and transfer representations to [2] still requires checking. The inequality itself is unproved for that Wilson sequence. The test is an equivalent spectral formulation with explicit inputs, not a gain in the physical bound.

## Verification and independent comparison

The companion archive contains WilsonBounds.lean, Lean-check.txt, check_series.py, numerical-check.txt and instructions. Lean 4.33.0-rc1 with Mathlib checked the scalar Bessel barrier algebra, finite geometric series and row bounds, the conditional resampling invariant, the finite diagonal spectral criterion and several obstruction inequalities. The printed proof dependencies use only standard Lean axioms. It does not formalize path measures, the full conditional comparisons, infinite-dimensional limits, or a Yang–Mills gap. The numerical cross-check uses class quadrature and truncated characters, not rigorous interval bounds.

Strong-coupling clustering and positive physical transfer operators are classical [4,7]. Shen, Zhu and Zhu [8] also prove strong-coupling decay. Shen [9] considers large couplings on disjoint coordinate planes and small ones elsewhere. Our temporal plaquettes share one time direction and the allowed spatial coupling shrinks with the temporal coupling. These are different parameter restrictions. The argument uses block influence estimates of Dobrushin type. It has not been established as new or independently reviewed. The cutoff bound does not compete with optimized isotropic strong-coupling thresholds.

1. A. Jaffe and E. Witten, [Quantum Yang–Mills Theory, §4](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf).
2. Yang–Mills group, [November validation repository](https://github.com/yang-mills-group/YM) and [validation report, §§4–6, accessible copy](https://alexisdpc.github.io/yang-mills/references/assessment-1-2026-11-10.pdf).
3. [Fourth committee statement, November 25, 2026](https://www.kitp.ucsb.edu/sites/default/files/4th-Statement-About-Quantum-YangMills-Theory_Nov-25.pdf).
4. M. Lüscher, [Construction of a selfadjoint, strictly positive transfer matrix for Euclidean lattice gauge theories](https://doi.org/10.1007/BF01614090), 1977.
5. G. Kanwar and M. Wagman, [Real-time lattice gauge theory actions](https://arxiv.org/abs/2103.02602), especially the Euclidean transfer kernel.
6. [Character expansion for SU(2), arXiv:hep-lat/9806018](https://arxiv.org/pdf/hep-lat/9806018), p. 6. Normalize the kernel by the trivial multiplier.
7. K. Osterwalder and E. Seiler, [Gauge field theories on a lattice](https://doi.org/10.1016/0003-4916(78)90039-8), 1978.
8. H. Shen, R. Zhu, X. Zhu, [A stochastic analysis approach to lattice Yang–Mills at strong coupling](https://arxiv.org/abs/2204.12737).
9. H. Shen, [Anisotropic lattice Yang-Mills: mass gap at semi-strong couplings](https://arxiv.org/abs/2611.39042), preprint.


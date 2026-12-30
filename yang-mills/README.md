# Yang–Mills theory on the Wilson lattice

> **Work in progress · 30 December 2026.** These AI-assisted research notes contain proposed proofs, finite calculations and partial Lean formalizations. Independent review of the analysis and novelty is pending. The four-dimensional continuum mass gap remains open in this work.

[Research index](INDEX.md) · [Reproduction guide](CHECKS.md) · [Latest checkpoint, §§1573–1584](notes/spin/Yang-Mills-1573-1584.md)

## Publication candidates and potential significance

**The clearest potential improvement is the weak-coupling decay bound for one elementary plaquette.** The second candidate asks how many low-energy states there are. The third asks how much information about those states survives when we discard spin labels. Each could be reviewed independently of the continuum program.

Rank reflects the suggested order for preparing papers, weighing significance, comparability with other work and the evidence available here. The comparison covers selected work available by **30 December 2026**, including unrefereed preprints.

**Source dates** come from the manuscripts or, for ranks 3, 5 and 6, the saved UTC checkpoints. The [first GitHub upload of this folder](https://github.com/mwyatt896/math/commits/main/yang-mills/) was on **30 December 2026**. The source dates establish no public priority.

| Rank | Source date | Finding and source | Comparison with the frontier | Potential significance if verified |
| ---: | --- | --- | --- | --- |
| **1** | 18 Dec 2026 | [Real plaquette, P24–P26](papers/463-476/point.tex). Axial inverse correlation length at most $C\beta^{-1/64}$. | [Tanaka, Thm. 1.3](https://hexagonmath.org/2612.05597v1) reports $K_N\beta^{-1/384}(\log\beta)^{35/32}$ on the shared $SU(N)$ domain. | A sharper bound on the same observable. The exponent improves from $1/384$ to $1/64$ and the logarithmic factor disappears. |
| **2** | 18 Dec 2026 | [Low-energy multiplicity, P16](papers/463-476/mesospectral.tex) and [shrinking bands, M5](papers/565-577/resolve.tex). At least $cv\beta^{-3/7}$ excitations in one band, plus a distinct-level count in another regime. | A vanishing [global gap](https://doi.org/10.5281/zenodo.24157182) alone gives no such count. No matching count was found in this review. | Would show that many energies contribute to the low-energy spectrum, including distinct levels at zero momentum. |
| **3** | 21 Dec 2026 | [Spin concentration and compression, §§1575–1578](notes/spin/Yang-Mills-1573-1584.md). Most labels have scale $\sqrt{\beta}$, yet a list retaining half the squared norm can require exponentially many entries. | [Mihajlovic, §41](https://arxiv.org/pdf/2611.11534v1#page=236) treats a Hamiltonian vacuum and a hard cutoff. The proposed bound covers arbitrary chord-label lists in a Wilson transfer spectral window. | Would quantify both which coordinates can be discarded and how large the surviving description must be in this basis. |
| **4** | 19 Dec 2026 | [Fixed-spacing $SU(2)$, §§788–790](notes/coupling/Pinned-767-790.md). Proposed physical energy gap above $0.0529$ through $\beta_s,\beta_t\le 0.613$ on spatial tori with every side at least four. | Rajabu reports [0.46 for sides at least five](https://doi.org/10.5281/zenodo.25433563) and [0.8123 for large even tori](https://doi.org/10.5281/zenodo.25503119). | The potential gain is the coupling range available for small, odd and unequal periods. The highest reported endpoint is already larger. |
| **5** | 21 Dec 2026 | [Weighted Schur elimination, §§1579–1580](notes/spin/Yang-Mills-1573-1584.md). Under local energy and separation hypotheses the centered gap is at least $d/4$ at any depth. | Related to [multiresolution localization](https://arxiv.org/abs/1503.03467). The specific induction from pivot bounds needs a novelty review. | Could control the cost of eliminating many successive blocks without multiplying a loss at each step. |
| **6** | 21 Dec 2026 | [Four time slices, §§1581–1582](notes/spin/Yang-Mills-1573-1584.md). A contrast between two Fourier powers tests a gap on the physical time scale. | The scalar identity is elementary. The candidate contribution is the converse with [controlled projection error, §1507](notes/spin/Yang-Mills-1501-1512.md). | Could replace a long-time estimate by a uniform matrix inequality at three nonzero lags. Its positive margin remains open. |
| **7** | 20 Dec 2026 | [Finite-box propagation, §1233](notes/boxes/Yang-Mills-1231-1236.md). One small doubling defect gives an explicit gap on every sufficiently large spatial cube. | [Grover](https://arxiv.org/abs/2611.07400) and [later work](https://rstation.ai/problems/yang_mills/papers/4) allow larger purity deficits. | The value is an [explicit conditional Lean theorem](formal/1236/YMPeriod.lean#L72-L75) covering odd sizes as well as even ones. |

## Evidence and scope

The two directions of the gap estimates matter. At weak coupling, an **upper bound** on a decay rate says that correlations persist for at least a certain distance in lattice units. At strong coupling, a **lower bound** on a transfer gap implies decay at fixed lattice spacing. A continuum result would require a nontrivial limiting theory and a positive lower bound in matched physical units. The estimates below leave that step open.

### 1. A fixed elementary plaquette at weak coupling

Read [Volume XIV, pp. 92–96](papers/463-476.pdf#page=92) with the [transfer representation](papers/463-476/spectral.tex). The common setting with [Tanaka's 21 December preprint](https://hexagonmath.org/pdf/2612.05597v1) is four-dimensional fundamental $SU(N)$, $N\ge2$, with the normalized real trace and periodic infinite-volume limits along even temporal extents. Both measure a spatial plaquette at separation along a perpendicular axis. Volume XIV proposes the estimate for any positive-dimensional compact connected Lie group with a faithful unitary representation. The comparison here uses only the overlap.

The proposed uniform covariance error in P24 is $O(\beta^{-1/8})$. The leading signal is of order $j^{-8}$. With $j=\lfloor c\beta^{1/64}\rfloor$ and $c$ small, the signal should dominate the error at both $j$ and $2j$. A positive spectral representation then turns their ratio into P26. The rate can still be zero.

**Review first** the cancellation of the annular remainder, the reflection argument for different period parities, the derivatives of transported paths in P25 and the moment bounds supplied by G1. The [finite tests](papers/463-476/check.py) cannot establish a uniform covariance estimate.

### 2. Multiplicity and distinct energies

[Volume XIV, pp. 66–82](papers/463-476.pdf#page=66) uses a growing probe, even spatial periods and the infinite-time limit at fixed spatial volume $v$. With $r=\lfloor c\beta^{1/7}\rfloor$ and each period at least $10r^2$, [P14](papers/463-476/modes.tex) proposes $m_{\rm lat}\le C\beta^{-1/7}$. P16 counts excitations with multiplicity at energies of that order. [Remondière's infinite-volume result](https://doi.org/10.5281/zenodo.24157182) concerns a different limit and a global gap.

[Volume XXII](papers/552-564.pdf) supplies local estimates for [Volume XXIII](papers/565-577.pdf). For the [simple Lie algebra setting](papers/565-577/setting.tex), write $t=\lfloor\min(\beta^{1/3.80},L_{\min}/C_*)\rfloor$. Take $b\to\infty$ with $b=o(t)$ and fix $0\le a<x$. The proposed lower bound on the rank of the energy band $(a/b,x/b]$ is

$$
c_{a,x}\frac{v}{b^3}\log\min\{b,t/b\}.
$$

At zero momentum the proposed number of **distinct** levels grows at least as fast as the logarithmic factor. Review the passage from local estimates to moments and the polynomial test in M5. Read [the correction in XXIV, p. 86](papers/578-595.pdf#page=86) alongside XXIII, DLXXII.15. It restores a term of order $t^{-4}$ that the draft argues leaves the limiting constant unchanged.

### 3. Concentration and the cost of pruning spin labels

Start with the [spin coordinates and tail estimates](notes/spin/Yang-Mills-1525-1536.md) and the [final derivation](notes/spin/Yang-Mills-1573-1584.md). Use a periodic $SU(2)$ spatial slice with $V$ vertices, $3V$ links and periods at least six. Write $j_e$ for twice the spin. For fixed $\varepsilon,L>0$, the draft bounds the relative norm of the compression to networks with at least $\varepsilon(3V)$ outliers from $c\sqrt\beta\le j_e+1\le C\sqrt\beta$ by $e^{-LV}$.

Let $b_0$ be the Gram norm and $0<\tau\le1$. For a unit vector in the spectral window $[\tau b_0,b_0]$, §1577 proposes that retaining half its squared norm requires at least

$$
(\tau/2)e^{-CV}\beta^{V-4}
$$

distinct label arrays on links outside a spanning tree, even allowing all tree labels and intertwiners. The stronger concentration statement in §1578 assumes $V\ge\log\beta$ and sufficiently large $\beta$. This limits coordinate pruning. Other bases, compact tensor representations and the gap inside the window remain separate questions.

### 4. An explicit fixed-spacing interval

The [earlier strip comparisons](notes/coupling/Yang-Mills-731-766.md) feed the [pinned estimate](notes/coupling/Pinned-767-790.md). The convention is half the fundamental trace. Both spatial and temporal coefficients may vary independently from zero to the listed endpoint. The physical conclusion uses full spatial tori and the vacuum limit in time. Arbitrary pins apply to the raw heat-bath estimate only.

| Endpoint | Raw heat-bath floor | Proposed one-step physical energy floor | Replayed minimum comparison margin |
| ---: | ---: | ---: | ---: |
| 0.600 | 0.02165 | 0.3776 | 0.021657308356 |
| 0.613 | 0.00043 | 0.0529 | 0.000430842010675 |

The [reconstructed rational checker](checks/coupling/Wilson-Pinned-Check.py) verifies the two numerical enclosures. The analytic conditional-angle bounds, comparison with the heat bath and conversion to physical transfer energy still require review.

Compare on the isotropic line. The [19 December benchmark](https://doi.org/10.5281/zenodo.25433563) already includes odd and unequal spatial periods of at least five. The [21 December benchmark](https://doi.org/10.5281/zenodo.25503119) assumes all four periods even and at least 1,012. A free-boundary calculation answers a different question. No overall endpoint record is claimed.

### 5. A depth-independent lower bound

The [banded case](notes/spin/Yang-Mills-1561-1572.md) leads to the [weighted version](notes/spin/Yang-Mills-1573-1584.md). Each lifted pivot and the final centered block must have energy floor $d$. The exponential weights must satisfy the separation inequality and change the Hermitian part by at most $d/16$. Under these assumptions the claimed $d/4$ bound survives any number of eliminations.

The key practical obstacle is that the sufficient block width can exceed the entire available range of the Wilson grading. A useful ordering and the energy floors still need proof. Compare [Owhadi](https://arxiv.org/abs/1503.03467) and [Schäfer, Sullivan and Owhadi](https://arxiv.org/abs/1706.02205) on localization and matrix compression.

### 6. Four slices at a fixed physical stride

For the normalized transfer $A$, take readings at $0,k,2k,3k$. Let $S_\omega$ be the expected squared modulus of their Fourier sum divided by four. [Section 1581](notes/spin/Yang-Mills-1573-1584.md) gives

$$
2S_\pi(f)-S_{\pi/2}(f)=\langle f,(I-A^k)^3 f\rangle.
$$

At lattice spacing $a$ and $k=\lceil T/a\rceil$, a fixed $\eta>0$ with $S_{\pi/2}\le(2-\eta)S_\pi$ on **every linear combination** in the finite dictionary would give a centered transfer deficit of order at least $a$ under the [relative error hypothesis](notes/spin/Yang-Mills-1501-1512.md). The [scalar identities](formal/1584/E1584.lean) leave the uniform estimate to be established.

### 7. From one finite box to larger cubes

For the same action at every size, set $\Delta(n)=16\log Z(n^4)-\log Z((2n)^4)$. Under the [rectangular transfer assumptions](formal/1236/YMTraceBoxLaw.lean), [everyGap](formal/1236/YMPeriod.lean#L72-L75) gives, for $n\ge\max(13,m)$ with $m$ the minimum valid side,

$$
\Delta(n)\le 1/1120
\quad\Longrightarrow\quad
\lambda_i(s)/\lambda_0(s)\le e^{-\log(2)/(16n)}
\qquad(s\ge 8n)
$$

for every entry after the distinguished top state on the spatial cube of side $s$. The required small defect on the physical trajectory is still missing.

For the **total** purity $Q=e^{-\Delta}$, the input implies $1-Q\le1/1120$. [Grover](https://arxiv.org/abs/2611.07400) allows $1/450$ in four dimensions, and the [2 December refinement](https://rstation.ai/problems/yang_mills/papers/4) allows $1/69$. These numbers compare sufficient input thresholds. The exact hypotheses, propagated sizes and outputs differ.

## Reproduce or review

See the [research index](INDEX.md) for the manuscripts and the two overlapping records beginning at §767. [CHECKS.md](CHECKS.md) describes the computational scope, stored Lean reports and outstanding checks.

```bash
cd yang-mills
python3 -m pip install -r requirements.txt
python3 check.py
```

For a review, please cite the section and equation, identify the hypothesis at issue and give the nearest prior theorem or a counterexample where possible.

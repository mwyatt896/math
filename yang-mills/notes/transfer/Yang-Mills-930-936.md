# Yang–Mills 930–936 | Persistent predictions force stable threshold events

19 December 2026. Research derivations after §§839–929. Unit-coupling SU(2) Wilson bridge on even tori with spatial periods at least four. Fix one seam and outer horizon h. The Markov records X_j have centered predictions f_j and I_j=E f_j². For l<b the §840 law gives E[f_l|X_b]=f_b. Stop at extinction. L_j denotes the weighted operator of §922, distinct from the lattice side length. No formal verification or uniform gap claim.

## 930. Persistence on a strip

Let ε=log(I_l/I_b) and g_j=f_j/√I_j. For l≤j≤b,
    E[g_j g_b]=√(I_b/I_j),    ‖g_j−g_b‖²≤ε.
This holds for the actual predictions before any spectral projection. Write d_j=log(I_{j−1}/I_j). For interior arrivals §927 gives ⟨g_j,L_j g_j⟩≤exp(d_j)−1. For a departure j the §863 block estimate bounds the distance of g_j to functions of X_j outside any specified k-link block by cosh(k)√(1−exp(−d_{j+1})). On at least half the departures, the distance of the same terminal g_b to each such retained-record space is therefore at most √ε+cosh(k)√(2ε/(b−l)). This individual mean-square result does not by itself permit choosing the block after seeing hidden values. Section 936 addresses simultaneous changes.

## 931. A constraint on the transport of derivatives

Let g(X),h(Y) be centered unit readings on neighboring slices with correlation σ. For X and Y tangent fields W,V let A,B be the squared norms of their full weighted divergences. Write α=E∇g·W, β=E∇h·V, and C=E Σ_i W_i·O_i V_i using the matched temporal rotations before gauge integration. Integration by parts gives the mixed divergence inner product −C. Cross pairings of readings with opposite divergences vanish. Hence
    |α−β|² ≤ 2(1−σ)(A+B−2C).
For a singular pair satisfying E[h|X]=σg one can also project h−σg onto the Y divergence and the outward centered fluctuation of the X divergence. The latter is the negative outward score contraction centered given X. Its inner product with h−σg is −σα, by conditional independence and integration by parts. Its inner product with the Y divergence is −C. With A_out its squared norm,
    1−σ² ≥ β²/B + (σα−Cβ/B)²/(A_out−C²/B).
Use the Gram pseudoinverse for singular cases. The singular-pair hypothesis is additional and need not hold for the seam predictions.

## 932. What low energy forces outside a polynomial family

For gradients of physical polynomials of total degree ≤q let P be their orthogonal projection in the marginal vector-field space. By §924 and weighted Cauchy,
    ‖P∇g‖² ≤ [18+(531/2)q²] ⟨g,Lg⟩.
Indeed take the supremum over unit gradients in this span. For fields W_i in a finite dictionary put z_i=E∇g·W_i and M_ij=E W_i·ΓW_j. The sharper estimate ⟨g,Lg⟩≥zᵀM⁺z tends to equality for nested dense polynomial vector fields in left-invariant frames by finite-volume ellipticity. Gradients alone need not approximate Γ⁻¹∇g. Thus a persistent normalized reading with substantial ordinary gradient energy has very little of that energy in any fixed polynomial gradient space. A lower bound on its total gradient has not been assumed.

## 933. Extract a nontrivial event, including rare tails

For centered unit readings g,h on the same path space with correlation c and absolute values at most M, take a median m of their equal mixture. For σ=±1 and t>0 set A={σ(g−m)>t}, B={σ(h−m)>t}, s=Pr(A)+Pr(B)≤1. Write Δ for symmetric difference. Integrate with weight 2t dt and sum over signs. The total integral of s equals 2(1+m²). That of Pr(A Δ B) is at most
    E[|g−h|(|g−m|+|h−m|)] ≤ 2√(2(1−c)(1+m²)).
For opposite signs this follows by bounding the sum of the two squared distances by the square of their sum. Restricting to s≥1/(8M²) discards at most one unit of denominator since |m|≤M and t≤2M on nonempty sets. The retained denominator is at least 1+m². Some pair therefore satisfies
    s≥1/(8M²),    Pr(A Δ B)≤ηs,    η=2√(2(1−c)).
For η<1 each event has mass at least (1−η)/(16M²) and at most (1+η)/2. Applied to g_l,g_b, one may take M=e/√I_b by the seam bounds and η≤2√ε. This selection keeps an event whose probability is at least (1−η)I_b/(16e²). The event need not be balanced.

## 934. Stopping at a change in projected direction

For threshold a>0 let w_j be the normalized projection of g_j onto centered L_j modes of eigenvalue ≤a, embedded on the common path. Section 927 gives sin² angle(g_j,w_j)≤(exp(d_j)−1)/a. Start at l and stop at the first s≥l+1 with a null projection or angle(w_{l+1},w_s)≥θ for 0<θ≤π/2. A null initial projection stops immediately. Every completed strip costs log loss at least
    min{log(1+a sin²(θ/3)), −2 log cos(θ/3)}.
Otherwise both projection angles and the intervening angle between g_{l+1} and g_s are less than θ/3. Restart at s. These are deterministic stops from the joint law. They give a sufficient test if linearly many strips complete, without proving they do.

## 935. Rare shared phases outside the Wilson model

Use n link-disjoint plaquettes with conditional product-Haar tilts exp(±τΣ Z_i)/Z(τ)^n, 0<τ<1, and prior π=exp(−√n) on the plus sign. Here Z(τ) is the one-plaquette Haar normalizer. Given X draw a sign from its posterior and then a fresh slice from that sign. The reversible positive semidefinite transfer has rank at most two and nonconstant eigenvalue
    s=1−E Var(1_plus|X)/(π(1−π)) ≥ 1−Z(τ)^(−n)/√(π(1−π)).
The inequality follows by bounding the posterior uncertainty integral by the geometric mean of the weighted densities. Their unweighted affinity is Z(τ)^(−n). For U=exp(Z_1) the two conditional means differ by a nonzero constant d. After j≥1 applications the variance equals d²π(1−π)s^(2j−1), by projection onto the centered posterior sign. It stays subexponentially small over O(n) layers. This positive gauge-invariant model lacks the local Wilson temporal action. It shows why one cannot limit the search to balanced events.

## 936. Reapply the test to posterior odds on the entire strip

Take A at l and B at b from §933 and let p_j(x)=Pr(B|X_j=x) for l≤j<b. Use the classifier p_j>1/2. By Markov factorization, p_j(X_j) is the posterior given the entire history from l to j. Positivity gives a continuous version, with 0<p_j<1 for the nontrivial events above.

**Wilson sensitivity.** For a change to any k individual spatial links of the full endpoint record at j, the log odds of p_j change by at most 4k. Indeed, in the unnormalized forward integral the spatial half-weight at j cancels in the odds. With temporal gauges retained the k changed links affect at most k outgoing action terms, each changing by at most two. The integral over either B or its complement changes by a factor between exp(−2k) and exp(2k). This comparison is simultaneous for every pair of inputs. More generally replace 2k in the action bound by the sum of the changed quaternion chord lengths.

**One stopping time for all slices and all edits.** Set q=1/(1+exp(4k)). Stop at the first j<b where either A holds and p_j≤1−q, or A fails and p_j≥q. Here A is the original event at l. At the stop the conditional probability of A Δ B is at least q. Summing over the disjoint possible first stops yields Pr(stop)≤Pr(A Δ B)/q. On no stop all classifiers agree with A even under arbitrary changes of at most k links at each j. Therefore
    Pr(any edited classifier disagrees with B) ≤ (2+exp(4k)) Pr(A Δ B).
There is no count of subsets or strip length in this estimate. Changes are to the classifier inputs on an original sampled path. This is not a dynamical perturbation of the Wilson law.

Dividing by Pr(B), the relative error is at most 2(2+exp(4k))η/(1−η). For ε→0 take k=floor((1/8−δ) log(1/ε)), 0<δ<1/8, capped at the available links. Then this error tends to zero. If the final variance is exp(−o(N)) and h proportional to N, log(I_1/I_h)=o(N) since I_1≤e². Partition the interior into disjoint strips of length m tending to infinity with m(1+log(I_1/I_h))/N→0. Some strip has ε→0 by averaging. Its terminal event has probability ≥exp(−o(N)), and the original seam would force simultaneous robust classification throughout that strip. If ε=0, positivity already rules out a nonconstant common reading.

**Remaining obligation.** To rule out slow decay it would suffice to exclude this sequence of robust events for the actual seams and horizons. The argument is necessary under subexponential final variance. It gives no independent Wilson boundary expansion estimate. No uniform physical gap or continuum construction follows.

## Verification

Wilson-930-936.py uses exact rational forward propagation on binary count chains. It checks 81 independent-bit examples and a rare two-component resampling model. For a 25-bit, eight-step control with three edits the conservative bound exceeds one. A 37-bit control with the same transition parameters gives a nontrivial bound. These checks address the stopping and editing calculation, not the Wilson asymptotic estimate.

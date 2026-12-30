# Yang–Mills 937–943 | Posterior boundaries, color refresh and gauge averaging

19 December 2026. Research derivations after §§839–936. Unit-coupling SU(2), even cubic spatial tori of side at least four. Fix a reflected bridge and interior strip l to b of m=b−l steps. A at l and B at b are the threshold events of §933. Write δ=Pr(A Δ B), π=Pr(B), p_j=Pr(B|X_j), p_b=1_B. The Markov property makes p_j the posterior given the whole history to j. Hence
    Σ_{j=l}^{b−1} E(p_{j+1}−p_j)²=E p_l(1−p_l)≤δ,
    E|p_j−1_A|=δ,     E|p_j−1_B|=2 E p_j(1−p_j)≤2δ.
The last equality uses conditional Bernoulli variance. All perimeter claims concern the actual slice marginals. No formal verification or volume-uniform gap claim.

## 937. Spatial boundary cost

Let Γ_j be the full conditional score covariance of §920, μ_j the X_j marginal. Differentiating the outgoing transition quotient gives ∇p_j=Cov(p_{j+1},S_j^+ | X_j), where S_j^+ is the outgoing temporal score before integrating gauges. Its covariance is bounded by Γ_j, since the two sides are conditionally independent. Consequently
    Σ_j ∫ ∇p_j·Γ_j⁻¹∇p_j dμ_j ≤ δ.
Define Per_j(E) by integrating the marginal density times √(n·Γ_j⁻¹n) over the boundary with unit normal n. On 1/4≤p_j≤3/4 the distance to 1_A is at least 1/4, so the band has probability ≤4δ. Coarea and Cauchy give
    ∫_{1/4}^{3/4} Σ_j Per_j({p_j>t}) dt ≤ 2√m δ.
In particular some common regular threshold has average weighted perimeter ≤4δ/√m. The smoothness of each preterminal posterior follows from the finite positive kernels. Regular thresholds suffice by Sard's theorem. This is weighted perimeter, not ordinary surface area.

## 938. Resample an entire color

For each departure j and color C condition on the full path except that color at j, retaining X_{j+1} and B. Draw p'_j from an independent conditional redraw of the missing links. These are independent spherical tilts by the Wilson color property. Because p_{j+1} is retained,
    E(p'_j−p_j)²=2 E Var(p_j|retained) ≤2 E(p_j−p_{j+1})².
Summing over j and the six colors gives ≤12δ. Thus the sum of probabilities of going from ≤1/4 to ≥3/4 or conversely is ≤48δ.

For a hard threshold put F_{j,C}(t)=Pr(1_{p_j>t}≠1_{p'_j>t}). Its integral over the central band is the expected absolute difference of the two values clipped to that band. Different clipped values require at least one reading to be at distance ≥1/4 from 1_A. For j>l, A is retained, so this has probability ≤8δ by equal conditional laws. At j=l use 1_B instead, giving ≤16δ. In fact for every j one can use the retained X_{j+1} and the reference label T=1_{p_{j+1}>1/2}. Its error against B is ≤δ by history optimality. Thus E|p_j−T|≤3δ. We use the simpler uniform 16δ event probability from B throughout. Cauchy yields
    ∫_{1/4}^{3/4} Σ_j (1/6)Σ_C F_{j,C}(t) dt ≤ √(32m) δ.
This estimate holds for arbitrary nonlinear thresholds of the actual posterior. It does not require independent resampling of different times jointly.

## 939. Fixed erasures

If R reveals all but k specified links of X_j, write q=E[p_j|R]. A log-odds diameter D on each fiber gives
    q(1−q) ≤ cosh²(D/4) (E[√(p_j(1−p_j))|R])².
Indeed for a=√p_j and b=√(1−p_j), let α≤a/b≤β. Average (a−αb)(a−βb)≤0 and use AM–GM to bound the ratio of second moments to squared cross moment by (α+β)²/(4αβ). Thus E Var(1_B|R)≤cosh²(D/4)δ by Jensen. Section 943 gives D≤2.61k. The fixed-erasure result is different from a simultaneous statement after seeing the input.

## 940. Entropy version

Let H be binary entropy in nats. For any retained record R_{j,C} of §938, conditional Jensen since X_{j+1} is retained gives
    E[H(E[p_j|R_{j,C}])−H(p_j)] ≥ 0.
For an upper bound use instead arrivals l<j≤b and retain X_{j−1} when resampling color C at j. Then E[p_j|X_{j−1}]=p_{j−1}, so
    Σ_{j=l+1}^b E[H(E[p_j|R_{j,C}])−H(p_j)] ≤ E H(p_l) ≤ H(δ).
The last inequality follows by predicting B with A and taking the entropy of the error bit. This bound is per color. It measures uncertainty of an auxiliary Bernoulli draw with mean p_j. Conditioning the original terminal event on all path variables would be a different experiment.

## 941. Bound on transmission of very rare events

On one clean temporal bond let V be the number of spatial vertices and N=3V. Remove the spatial weights. The integrated temporal kernel K satisfies 1≤K≤Z(q)^(V−1), q=N/(V−1), where Z(t) is the normalized Haar moment of exp(t Re g). Jensen gives the lower bound by zero Haar mean of each action term. On the cubic torus a uniform spanning tree includes each edge with probability 1/q by edge transitivity. Jensen over trees replaces the action by q times its sum over tree edges for an upper bound after averaging. Integrating successive leaves gives Z(q) per tree edge.

For the two active endpoints of §864 the bridge likelihood-ratio diameter for the next-slice distributions is at most R=Z(q)^{4(V−1)}, including arbitrary common positive future weights and normalization. Thus Pr(B|A)≤Rπ for events on that active path separated by at least one transition. If δ≤η(Pr(A)+π) with η<1/3 then π≥(1−3η)/[(1−η)R]. This excludes only events below an exponential scale. It does not exclude the subexponential events of §936.

## 942. Balanced Wilson events can be edit resistant

Choose n proportional to N link-disjoint spatial squares on one clean slice, each with a pivot of the same color. For instance tile alternate coordinates by disjoint unit squares of fixed orientation. Let S count positive traces. Given all other links, the pivot signs are independent Bernoulli variables with probabilities in [a,1−a], a=exp(−12)/2, by the one-link Haar minorization. Their characteristic function has modulus ≤exp(−2na(1−a)sin²(t/2)). Fourier inversion on [−π,π] and sin(|t|/2)≥|t|/π give sup_j Pr(S=j)≤C/√n after averaging.

For an integer median M the event S>M therefore has probability 1/2+O(n^−1/2). Any k link changes move S by at most k. The chance that some such change flips its label is O((k+1)/√n). This vanishes for k=o(√N). Thus balanced-event robustness to logarithmically many spatial edits is possible under the genuine Wilson law. This example has not been shown to be temporally persistent or to be a seam threshold.

## 943. Gauge-averaged edit bound and a common boundary test

Fix one changed input link in a clean outgoing transition, and condition on the other temporal gauge vertices except its two ends. On removing that edge the two endpoint gauge quaternions U,V are independent tilts of field length ≤5, from the other five incident bonds at each vertex. The removed term is U·O V with O orthogonal. Only O changes. The integration factors for the deleted-edge law are common. By §874 both mean lengths are ≤r=(√109−3)/10<0.745. By §917 the log normalizer Hessian for a spherical tilt is ≤Id/4 at every field. Hence log E exp(w·U) ≤ w·EU+|w|²/8 and likewise for V. Integrating first U then V and using Jensen for the lower bound gives
    −r² ≤ log E exp(U·O V) ≤ r²+(1+r²)/8.
Thus changing one input link changes the integrated log kernel by at most 2r²+(1+r²)/8. Integration over the other gauges preserves these ratio bounds. Posterior odds use two such integrals, over B and its complement. Spatial factors at the current X cancel. Telescoping gives log-odds diameter ≤[4r²+(1+r²)/4]k < 2.61k for k positive, improving §936's 4k. The argument uses the clean outgoing bond, not the modified seam itself.

Add the §937 and §938 integrals. Since 2(2+√32)<16 there is a common regular t in [1/4,3/4] with E_j={p_j>t} and
    (1/m)Σ_j [Per_j(E_j)+(1/6)Σ_C F_{j,C}(t)] ≤ 16δ/√m.
For this same t, stop the posterior martingale the first time its value is on the wrong side of the safety thresholds q and 1−q relative to A, where q=1/(1+3 exp(2.61k)). Outside this stop, every posterior after at most k input edits agrees in classification with A at every departure. At the stop, the conditional probability that A differs from B is at least q. Therefore
    Pr(any edited departure classification differs from B) ≤ (2+3 exp(2.61k))δ.
For k=0 this gives ≤5δ. All of the selected events thus have mass within 5δ of π. The estimate concerns classifier inputs on the original path. It does not perturb the physical dynamics.

By §933, δ/π≤2η/(1−η) with η≤2√ε for log loss ε. Consequently simultaneous relative error vanishes for k=floor(c log(1/ε)) and c<1/5.22, and fixed-erasure relative Bayes error vanishes for c<1/2.61. For a hypothetical subexponentially decaying seam, §936 supplies m→∞, ε→0, π≥exp(−o(N)). Such a seam must admit a common threshold with both relative weighted perimeter and relative color-refresh disagreement tending to zero on average, in addition to temporal agreement. An independent lower bound excluding that combination for Wilson seam posteriors is open. No uniform physical gap or continuum construction follows.

## Controls

Wilson-937-943.py checks 54 rational finite count chains, posterior variance telescoping, independent conditional redraws given the preceding count, integrated threshold disagreement and the arithmetic majorant 2.60885625. The synthetic chains use the previous record for conditioning and the endpoint label at the initial time as reference. They do not sample the Wilson measure, verify coarea formally or establish a volume bound.

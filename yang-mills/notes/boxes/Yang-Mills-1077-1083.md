# Yang–Mills §§1077–1083 | A joint estimate across scales

Continuation of §§1070–1076. Conditional criterion on the centered physical sector. No new Wilson endpoint or continuum theorem is claimed.

## 1077. Lean ledger

Run sh CheckWilson.sh in the unpacked bundle with leanprover/lean4:v4.33.0-rc1 installed. The six independent Std files compile with 19 theorem declarations and 19 axiom reports. Two depend on no axioms. The remainder use only propext, Classical.choice and Quot.sound. The run log is included. The script rejects warnings, errors and sorryAx and checks axiom report counts. The files are separate lemmas, not a chained construction.

| File | Count | Scope |
|---|---:|---|
| Wilson1070 | 4 | Previous rational MAD implications, block step and angle bound |
| WilsonResolvent | 6 | §§1052,1060 rational reciprocal bounds and safety factor |
| WilsonAlignment | 2 | §§1064,1072 five scalar coordinates and omitted sums over rationals |
| WilsonTilt | 1 | §1067 cross-multiplied monotonicity for nonnegative rationals |
| WilsonCycle | 3 | §1073 frame telescoping and obstruction, explicit negative identity on rational four-vectors |
| WilsonScale | 3 | Square positivity, list inequality and conditional half-gap over ordered rings |

## 1078. Audit boundary

The rational backfill does not yet instantiate Haar conditional laws or transfer theorems. Missing bridges include the sphere covariance bounds, conditional projections and domains, weighted Bochner estimates, the resolvent compression, physical vacuum limits and uniformity. Numerical checks at β=.443 remain conditional. The general cycle obstruction works even for arbitrary invertible site frames. The explicit square tests ambient rational coordinates, without constructing the SU(2) measure.

## 1079. Replace repeated losses by a single estimate

Fix a positive self-adjoint contraction T at one physical time, centered. Write H=I−T. Take nested orthogonal projections I=P₀≥…≥Pₘ, Pₘ₊₁=0, and Qᵢ=Pᵢ−Pᵢ₊₁. Define

    D = Σ Qᵢ H Qᵢ,    U = Σ Qᵢ H Pᵢ₊₁,    H = D + U + U*.

Assume D≥gI with g>0. Set x=D^{1/2}f and y=4D^{-1/2}Uf. If ‖y‖²≤‖x‖² for all f, expansion of ‖x+y‖² gives

    2⟨f,Hf⟩ = 2‖x‖² + Re⟨x,y⟩ ≥ ‖x‖² ≥ g‖f‖².

WilsonScale.halfGap checks this scalar-coordinate implication for arbitrary finite lists. The Hilbert-space identity is analytical. More generally ‖D^{-1/2}UD^{-1/2}‖≤η<1/2 yields H≥(1−2η)D by Cauchy. The projection choice and the diagonal floor are independent obligations.

## 1080. Why this can beat successive multiplication

On n scalar layers take H=(I+(S+S*)/4)/2 for the one-step shift S. The off-diagonal norm is at most 1/4, so T=I−H is a positive contraction. D=I/2 and the normalized upper part is a shift divided by four. The gap is at least 1/4 for every n. At each cut dropping the first remaining coordinate, testing the two neighboring coordinate vectors gives relative leakage at least 1/4. Thus even the sum of its squares grows at least as (n−1)/16.

Conversely H=(I+11ᵀ)/4 in dimension three has gap 1/4 but the last column of the normalized upper part has norm 1/√2. An absolute upper-part bound can discard advantageous signs. These are abstract tests, not Wilson configurations.

## 1081. Conditional prediction and two replicas

In finite-volume temporal gauge, for the symmetric Wilson kernel K and positive top eigenpair (λ,h), the stationary kernel is K(u,v)h(v)/(λh(u)) against slice Haar measure. Its invariant density is proportional to h². Restrict to gauge-invariant functions and take T to be the n-step kernel. Use nested gauge-invariant records Bᵢ with Pᵢ conditional expectation, ending in the trivial record on centered functions.

For a real centered reading z define Rᵢ(z) as the expectation of the product of two time-n readings. Sample a shared record Bᵢ from stationarity, sample two initial slices independently given that record, then evolve independently. Conditional independence gives Rᵢ(z)=‖PᵢTz‖². Consequently with zᵢ=Pᵢ₊₁f,

    ‖Uf‖² = Σ [Rᵢ(zᵢ)−Rᵢ₊₁(zᵢ)].

Indeed Pᵢ₊₁ is orthogonal to Qᵢ and the Qᵢ ranges are mutually orthogonal. The changing zᵢ prevents ordinary telescoping. A single fixed f in all terms would test a different quantity.

## 1082. Wilson test to pursue

Since D≥gI, a sufficient condition for §1079 is

    16 Σ [Rᵢ(zᵢ)−Rᵢ₊₁(zᵢ)] ≤ g ⟨f,Df⟩.

This uses the unnormalized prediction differences. Relative prediction error on a single fixed family alone cannot replace it. On a finite span, polarize both sides and test positive semidefiniteness. Extension requires a dense family with uniform bounds or a separate estimate of the complement. A finite-rank retained projection cannot preserve a fixed positive fraction of every vector of an infinite-dimensional prediction range.

## 1083. Remaining physical assumptions

At n a→τ>0 a uniform g and the joint estimate would give a limiting rate at least −log(1−g/2)/τ under the convergence and reconstruction assumptions of §1075. No such g or joint bound has been established on a Wilson continuum trajectory. The next test is to choose explicit nested loop records and compare the replica matrix with the diagonal energy on a common span. A negative direction falsifies this sufficient estimate for that choice. A finite pass alone cannot prove it uniformly.

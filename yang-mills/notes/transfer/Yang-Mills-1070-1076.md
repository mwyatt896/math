# Yang–Mills §§1070–1076 | Verification, alignment and scale transitions

Research note for the four-dimensional SU(2) Wilson measure exp(β Re Tr U_p/2), even spatial periods ≥4 and open time strips. This continues §§1042–1069. The lattice conclusion depends on their analytic hypotheses. The scale argument below is a sufficient criterion.

## 1070. Verification ledger

Run lean +leanprover/lean4:v4.33.0-rc1 Wilson1070.lean and python3 Wilson-1070-1076.py. Lean with Std checks four rational propositions. The axiom reports contain propext, Classical.choice and Quot.sound. No default toolchain was configured, so the command pins the installed version.

| Dependency | Status |
|---|---|
| §§993–1005 tilted gaps, weighted Bochner identity and transfer | Analytical inputs |
| §§1007–1041 pair compression, moments and temporal estimates | Analytical inputs |
| §§1042–1055 conditional averaging, derivative counts | Manual argument and finite geometry checks |
| §§1056–1069 conditional split and variance | highMeanMAD checks the rational implication given its inequalities |
| §1071 range | angleRange checks the rational lower endpoint bound |
| §1072 alignment | alignedMAD checks the rational final implication given the gain |
| §1074 block energy | blockStep checks rational rearrangement given Young's bound |
| Endpoint and cosh bounds | Python rational checks |

No real-valued probability, operator theorem or full numerical loop is formalized by these four statements.

## 1071. Adversarial audit

The local §1043 text stopped at x=3.12 although 16(.443)²=3.139984. The consolidated §§1042–1055 already uses 3.24. For 0<x≤3.24 the logarithmic derivative is bounded below by 1/3.24−.119/3−32/(48·16)>0. This repairs the shorter justification without changing the code.

In the weighted Bochner expansion retain each ordered mixed square before grouping by color. For fixed retained i, parallel exterior links incur at most 4×½×½=1 and perpendicular ones 2×½×1=1. Their displacements avoid the spatial and temporal neighbors. The diagonal uses only the base gap 3. This audit found no duplicate charge there. It does not validate all preceding compression estimates.

## 1072. The variance gain forced by alignment

In the high-mean case of §1063 write a=G(6b), m_i=E Z_i=r_i e_i and δ=5+20a²−μ<1/2. Each r_i≤a. Exact expansion gives

    δ = 4 Σ(a²−r_i²) + Σ_{i<j}|m_i−m_j|²
      = 2 Σ_{i<j}(a²−m_i·m_j).

Since a²>11/40, every dot product is positive. Thus Σ e_i·e_j ≥10−δ/(2a²). Cauchy yields Σ(e_i·e_j)²≥10(1−δ/(20a²))²>10(10/11)². The mean axes are also the tilt axes.

In §1064 the product trace lower bound for C_i,C_j retains an additional (v−j)²(e_i·e_j)², by trace monotonicity for positive semidefinite factors. With v=.19 and j=.12 the variance therefore gains more than 40(.07)²(10/11)²>.16. Since 15 E|x−y|≥Var x≥14.312+.16, one may use .964 in the high-mean branch. Keep the low-mean test and .95 safety factor unchanged.

## 1073. What transfers from Family 215

The [ClassicalON comparator](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/ComparatorChallenges/ClassicalON.lean) specifies finite square-lattice subgraphs with nonnegative scalar bonds and no field. This is a challenge statement with a placeholder, not a proof file. See also the [scope note](https://github.com/openai/math/blob/main/lean/docs/215.md). We checked the statement, not the separate solution build.

In a plane of parallel quaternion links, conditioned plaquettes give U_x·R_xy U_y, with orthogonal left/right multiplication from the side links, and frozen exterior neighbors supply h_x·U_x. Site rotations trivialize every bond on a connected positive-weight component exactly when every cycle product is identity. Propagate a frame along a spanning tree. The leftover edges impose precisely the cycle constraints. A single central −1 side link with the others identity gives holonomy −I on a square. Even a flat patch can have exterior fields. Two disconnected spins with identical nonzero fields have positive uncentered correlation at arbitrary separation. Therefore the comparator cannot be used directly in general. A viable next target is connected correlation decay under quantified twists and exterior fields, followed by control of gauge-invariant observables.

## 1074. Reapply the reduction to interscale loss

On the centered physical Hilbert space let 0≤T≤I be a normalized transfer over a fixed time interval. Split into coarse and discarded sectors with diagonal compressions A,D and off-diagonal B mapping coarse to discarded. Suppose I−D≥δI, I−A≥gI with δ,g>0. Define

    θ = ‖(I−D)^(-1/2) B (I−A)^(-1/2)‖.

For defect energies c and f the absolute cross pairing is ≤θ√(cf). Symmetric splitting gives a gap at least (1−θ)min(g,δ). Splitting instead as 2θ√(cf)≤2θ²c+f/2 gives

    gap(T) ≥ min((1−2θ²)g, δ/2).

The latter preserves more of a small coarse gap when θ<1/2 and the discarded sector has room. For nested compressions of the same operator, θ_j≤θ*<1/√2 and uniformly bounded Σθ_j² give a positive lower product Π(1−2θ_j²), by −log(1−u)≤u/(1−2θ*²). Multiply this product by the minimum of the terminal gap and all discarded half-gaps. This allows square-summable leakage even when Σθ_j diverges. For example θ_j=1/(j+2), j≥0, makes the symmetric product vanish while the quadratic product stays positive. Positivity alone gives only θ≤1. No such Wilson scale estimates are established here.

## 1075. Physical time and nontriviality

Apply §1074 within each cutoff to a transfer blocked over n_a lattice steps with n_a a→τ>0. Center on the physical vacuum and use gauge-invariant records. A uniform defect η∈(0,1) implies a physical rate at least −log(1−η)/τ in the limit by positivity and spectral calculus. This requires uniform estimates in the cutoff and spatial volume, not comparisons of different time intervals without rescaling.

If centered reflected norms and shifted matrix elements converge on a dense block algebra with a strongly continuous reconstructed semigroup, the norm bound passes by density. A nonzero finite limiting reflected norm must survive for at least one centered observable. If the one-step lattice rate stays above a positive constant as a→0, all positive-time centered matrix elements vanish. Strong continuity then forces the centered space to be zero. Thus the fixed β result cannot by itself supply that continuum limit.

## 1076. Reproduction and next test

| β | Cells | Cost at zero weight | Tested lattice rate |
|---|---:|---:|---:|
| .443 | 120 | 2.995961213 | .101 |
| .443 | 300 | 2.991961609 | .145 |
| .444 | 300 | 3.005192233 | unresolved |

At 300 cells the old cost at .443 was 2.992055896. The previous diagnostic exponent was already .144664, so the improvement in the diagnostic exponent is about .000855. The larger change in the reported tested rate reflects conservative rounding. No phase boundary or priority claim follows.

Next estimate the relative block coupling directly as a bilinear defect inequality on coarse gauge-invariant loop readings and orthogonal residuals. It suffices to prove B* (I−D)^(-1) B ≤ ε_j (I−A) with summable ε_j, a uniform margin below 1/2, and the independent discarded and terminal gap bounds at fixed physical time. The resulting criterion still requires a continuum construction.

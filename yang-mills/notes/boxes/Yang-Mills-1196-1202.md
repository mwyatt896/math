# Yang–Mills 1196–1202 | Overlapping patch estimates

## 1196. Geometry
YMCover.overlap enumerates two-square patches on a finite additive abelian lattice with four direction labels. A link occurs in at most 21 patches. For each of three transverse choices it can occupy four positions along the long axis or three along the short axis. Periodic identifications can reduce the count.

## 1197. Product benchmark
YMTensor.tensor proves the sum of expected coordinate variances bounds the variance above for a continuous observable under a product of two compact second-countable Hausdorff Borel probabilities. The interacting Wilson law is not assumed to factor.

## 1198. Why coverage alone fails
YMCorrelated computes the two-sign example with disagreement probability ε in (0,1). For the sum of the signs, the ratio of summed conditional variances to total variance is 2ε. Every state has positive probability. Complete coverage alone gives no uniform lower bound.

## 1199. Divide each pair once
Let Qᵢ be self-adjoint residual projections and L their unnormalized sum. Set uᵢ=‖Qᵢf‖² and Cᵢⱼ=⟨Qᵢf,Qⱼf⟩. For each ordered distinct pair assign aₚᵢⱼ equal to reciprocal multiplicity on patches containing both indices, zero elsewhere. YMAssembly.distribute proves the accounting inequality if uncovered pairs have Cᵢⱼ ≥ 0. YMAssembly.commute proves that sign for commuting projections. Wilson commutation and coverage of every noncommuting pair require verification.

## 1200. Local test and global conclusion
Use membership weights wₚᵢ and assume for every patch and test vector

    ∑ᵢ ∑ⱼ≠ᵢ aₚᵢⱼ Cᵢⱼ ≥ −δ ∑ᵢ wₚᵢ uᵢ.

If ∑ₚ wₚᵢ ≤ k, δ ≥ 0 and kδ < 1, YMPatch, YMBochner, YMRange and YMAssembly.gap give

    (1−kδ) ‖x‖² ≤ ∑ᵢ ‖Qᵢx‖²

on the range of L. YMAssembly.extend passes inequalities to the closure for continuous maps. The proof sums local inequalities to obtain ‖Lf‖² ≥ (1−kδ)⟨Lf,f⟩ and tests positivity on a shifted vector. It uses no inverse and no finite-dimensional spectral assumption.

The 21 bound applies when i indexes links, with Qᵢ the single-link residual and p the two-square grouping. This is not a count of neighbors of a block update. A uniform δ < 1/21 suffices under the pair hypotheses. The prior seven-edge slab bound does not establish this local test. A uniformly random single update divides the Dirichlet form by the number of links. Identifying the closed range with the centered sector and relating stochastic dynamics to physical time are separate tasks.

## 1201. Haar backfill
YMRotations proves the unit quaternion real coordinate has normalized Haar mean zero and second moment 1/4 using explicit unit translations. A full radial distribution does not follow from those two moments. The SU(2) matrix identification, trace pushforward and earlier temporal, elliptic and compression applications remain open.

## 1202. Next test and replay
Compute pair multiplicities by relative location. For each patch test the signed local quadratic form against boundary-conditioned Wilson projections, including the earlier central flip. Search for a violating vector before attempting a uniform bound. A sparse family of negative directions would motivate changing the patch weights.

Run sh CheckWilson1132.sh and MATH_PROJECT=/absolute/path/to/project sh CheckYM1202.sh with Lean 4.33.0-rc1 and prebuilt Mathlib 5eec30bc56ed5a23be2e27c544a949ba0bceddeb. Dependencies are external. Checks ran in batches with 184 Std and 171 Mathlib declaration reports including helpers. No continuum gap is established.

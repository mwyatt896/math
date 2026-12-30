# Independent audit of the infinite-volume argument

I found no failure of the density inversions or signs in soft.tex and selection.tex under their stated assumptions. This review concerns the mathematical implications, with no claim of formal verification.

## One useful strengthening of the entropy comparison

For any of the three groupings in the proof, put the separator at plane n in X_n and the independent-prior variables of the next strip in J_n. Cylinder blocks are formed from R_n=(J_n,X_{n+1}) in the unimodular lattice coordinates. Let ν be the given stationary augmented Gibbs law, and ν̂ the chain having the same triples. For every finite transverse rectangle A, put

d_A=E_ν D(ν(R_{0,A}|X_0) || π_A).

With reference product prior π and relative entropy rate h(ν), finite-box chain rules give

h(ν̂) ≤ sup_A d_A/|A| ≤ h(ν).

For the second inequality condition first on finite B in the preceding separator and tile the transverse rectangle by disjoint translates of A with B inside the larger rectangle. B sets may overlap because they are conditioning data. The first plane is discarded and the relative entropy per site then bounded below by the finite-B quantity divided by |A|. Increase B to the whole plane. The first inequality uses coarsening of conditioning on the observed history of a transverse rectangle. The Markov kernel conditional on its entire past is the original kernel given X_n.

For each box Q use its internal-factor Gibbs law G_Q. Both laws have identical internal log expectations, since all factors are in triples. Hence

D(ν̂_Q || G_Q) − D(ν_Q || G_Q) = D(ν̂_Q || π_Q) − D(ν_Q || π_Q).

For the original Gibbs law, D(ν_Q || G_Q) is at most a constant times boundary area. Indeed after conditioning on the boundary the difference in potential J comes only from crossing factors. Jensen bounds the log norm from below by E_{G_Q} J. Both expectations of |J| cost at most the boundary area times a constant since each affected sensor has bounded first moment even after omission of some local factors. Under free internal factors the sensor conditional on links is Gaussian with a bounded mean, not necessarily the mean with both factors retained. Compact terms are bounded. This proof also gives finiteness of h(ν) and h(ν̂).

Thus the two entropy rates are **equal** and D(ν̂_Q || G_Q)=o(|Q|). To extract DLR identities, pack separated copies of any finite block with any larger finite surrounding neighborhood at fixed positive density. Conditional on the rest, G_Q factors on the packed blocks into their Gibbs laws. Superadditivity and conditioning on fewer sites bound the specific entropy below by that density times the expected conditional discrepancy for one block. Therefore each discrepancy vanishes and neighborhood exhaustion gives DLR. Neither ergodicity nor uniqueness is required.

## Density test and reconstruction

For the finite replacements y of coordinates in the most recent observed layer, write B for the remaining observed data and Z for the unobserved complement. If k(y|B,Z) is the single-region conditional density and g(y|B) the marginal density given B, then

g(y'|B)/g(y|B)=E[k(y'|B,Z)/k(y|B,Z)|B,y].

This follows by multiplying by g(y|B) and integrating against the posterior. Use positive prior densities and first assert equality for almost every pair. After removing observed factors, all unknown features are bounded, giving continuous functions of replacements, including unrestricted finite sensor replacements. Full support upgrades equality to all replacements simultaneously for each finite coordinate set.

The D2 pairing uses every incoming edge exactly once. Its reweighting is strictly positive on compact sets. Holding U' fixed while exhausting all I is important because the forward corner factor can depend on L outside I. The strictly positive-definite exponential kernel determines the weighted law on every I. Exhaustion then allows removal of the corner factor as a known function of L. The full matrix tube has interior, and compactly supported measures on S_J are identified by their Laplace transforms on an open set. This step cannot simply be repeated at zero tube width.

The line argument in D4–D5 uses full support before conditioning on S. The recurrence norm subspaces are measurable by compact projection of the stated witnesses. The finite exclusion net may be chosen separately after fixing Y because the existence of a second compatible candidate at positive distance is a measurable compact-projection event. The link law bounded below given the other links remains so given Y and the other primed tangentials. Both laws used for inversion are Gibbs and stationary. A countable intersection suffices for the lines and finite replacement sets.

The first Markov comparison uses physical layers (Y_{n−1},U_n), where all factors are nearest-layer. Its induction begins with a pair, so all factors involving the preceding layer are observed. The second comparison recovers a next *physical* layer conditional on a shared augmented triple. To pass to the whole past, generate physical layers first. Earlier sensors need only that past, and new sensors are conditionally sampled from that past and the next physical layer. Conditional independence gives the posterior from just Y_{n−1}, U_n, Z_n even when there is no infinite-plane likelihood ratio. The midpoint argument in selection of the axial transfer uses precisely the same logic with U_n, A_n, Z_n. In particular the midpoint sensors alone separate the two halves, not the artificial pair of Haar factors.

## Selection and finite-volume signs

A corner between t and −t never occurs. Thus slice and slab weights do give real symmetric kernels. Even L is essential both to the Schatten bound and to factoring out the larger absolute eigenvalue to power L−2. For the signed ratio z and c=cos(ω), the cyclic sum is (c−z−z^{L−1}+z^L c)/(1−2zc+z²) on the grid. Its derivative in c is (1−z²)(1−z^L)/(1−2zc+z²)². The extension at z=±1 refers to the finite sum at the grid angles. The source test exp(τD⁺) disseminates to one copy per cell and changes only β for fixed κ. Fatou applies to β²p'' before either parameter limit. The pressure integration has leading factor ∫(wβ²)'/β=1 and incurs an O(r^−4) error via the original finite-cylinder first derivative. A liminf-selected coupling and successive subsequences produce the asserted domination. They do not give this upper bound at a predetermined β.

## Odd observables

I also rederived the sign in (O3), including complex transverse sums. The conjugate lower insertion times the opposite ordered upper insertion contributes −|A_ab|² since the matrix is skew under transpose in a real eigenbasis. Thus each axial iteration bounds the entire absolute far tail by the near-window sum. The finite-volume positive transfer is essential here, so this proof does not transfer unchanged to the tube model. The Wick signs in (O4), Laplacian normalization, four polynomial derivatives, signed minors of (O6), and fixed-partition argument for (G3) are consistent. For (G4), if e_j t diverges, set b=max(√t,√(t/e_j)) as in the manuscript. Then b=o(t) and b e_j diverges, contradicting the existence of j physical projected vectors in a fixed scaled band. The short-distance local bounds remain dependent on the prior-volume arguments. In the 3.80 calculation the most fragile shell costs I checked are s^{1.68}/B³≤t^{−4.02} and s^{−.11}/B≤s^{−2.01} up to fixed factors. Neither sign nor exponent check establishes a physical continuum-scale lower bound.

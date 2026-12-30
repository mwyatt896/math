# Yang–Mills §§1537–1548 | Spatial elimination and the first interacting correction

## Executive result

B extends the single Schur correction bound to a spatial tree with all protected boundary charge sectors retained. The cost is the sum of the node thresholds relative to local norms, weighted by exp(β times the number of plaquettes crossing each node's global cut). This avoids an extra product over ancestors. The sum itself may grow rapidly with the tree. A gives a reason to change the choice of retained coordinates. At weak coupling even the vacuum is concentrated on high-cycle spin networks. C also identifies a limitation of unsigned replica connectivity. D gives a separate sufficient criterion using a spacetime variance budget. Neither a uniform protected-rank estimate nor a continuum gap follows.

## Additional calculation | The first shared-edge effect at strong coupling

The following paper argument concerns fixed finite geometries as β tends to zero. In addition to F's open pair consider open rectangular spatial grids (including the elementary cube), and cubic spatial tori with even periods ≥8. Work in the gauge invariant sector containing the vacuum. Put χ=2t for a fundamental plaquette character. Let q be the ratio of label-one to constant temporal single-link eigenvalues. Then q=β/4+O(β³). Write v for the variance of χ under a single Haar plaquette tilted by exp(βχ/2).

Index matrices by spatial faces. Let L be the unoriented face adjacency matrix for sharing a link, D_L its diagonal degree matrix, and C the matrix whose off-diagonal entries count elementary cubes containing both faces, with diagonal zero. With λ₀ and λ₁ the largest two transfer eigenvalues, the expansion is

    λ₁/λ₀ = q⁴ v + q⁸ λ_max(D_L+L+C) + O_geometry(β⁹).

Thus the single-plaquette gap minus the adjacent-pair gap is 2q⁸+O(β⁹). This agrees in sign with the three exact calculations in F. The remainder is not uniform in volume.

### Derivation

Use the spin Gram of §1525 without truncation. Divide the temporal convolution by its constant eigenvalue and the spatial multiplication by its Haar partition function. The Gram now has entries √(d_i d_j) E_W[ψ_i ψ_j] in a real Haar orthonormal basis, with d_i the temporal label products and E_W spatial Wilson expectation. Its constant diagonal is one. The degree-four sector consists of χ_i on elementary squares with multiplier q⁴. Degree six consists of fundamental simple six-cycles with multiplier q⁶. Indeed support has no leaf, a chord of a square is impossible, and labels on a simple cycle agree. Two independent cycles need at least seven edges on these grids because distinct vertices have at most two common neighbors. Odd total degree is excluded by bipartiteness and vertex parity. Higher sectors have norm O(β⁸) by the Taylor tail at fixed volume. The spatial multiplier differs from identity by O(β) in supremum norm, so off-diagonal blocks gain one extra β in addition to the square roots of the two temporal orders.

For products of at most six elementary plaquette characters with repetitions, the set of faces occurring oddly must have even incidence on every link by center flips. A nonempty such set of size at most six is a cube boundary. To see this, a chosen face needs four distinct side neighbors. In the five remaining slots the opposite edges of these neighbors must close. Equivalently lift the connected patch to the cubic lattice (periods ≥8), fill its mod-two boundary surface by finitely many cubes, and count at least two exterior faces per nonempty column along each of three axes. Six permits only one cube. For repeated even powers at most three distinct faces occur, whose holonomies are Haar independent by peeling a free edge. The Haar product of the six characters around a cube is 1/16. Orient the faces coherently and integrate each edge using fundamental matrix orthogonality. Each of twelve edges gives 1/2 and each of eight vertex index loops gives 2.

It follows by expanding through fourth order that the spatial covariance of the face characters is v Id + (β/2)^4 C/16 + O(β⁵). The independent-face contributions give exactly the first term through that order. A six-cycle character paired with a face has spatial inner product β/4+O(β²) if their symmetric difference is another face, and O(β²) otherwise. Indeed the linear term requires edge parity and then the Haar product on the three-path graph is 1/2 by integrating two independent relative holonomies. A shared-edge pair yields one such cycle, with no second chord since two chords would require a four-cycle with a diagonal, two vertices with three common neighbors, or a non-bipartite subgraph. In these grids one can also see uniqueness by listing the unit edges among the six vertices of the two squares. The incidence matrix N from faces to these six-cycles therefore satisfies NNᵀ=D_L+L.

At a spectral parameter T near q⁴, eliminate the constant. The correction to the face block replaces its spatial second moment by covariance up to O(β¹⁰), since the mean is O(β) and 1/(1−T)=1+O(β⁴). The resulting block on degrees ≥6 is O(β⁶). Its coupling from faces is q⁶ N+O(β⁷) on degree six and O(β⁷) higher. For T between q⁴/2 and 2q⁴ its resolvent expansion starts with T⁻¹ Id and relative remainder O(β²). Hence by inertia the largest nonvacuum eigenvalue lies in this interval and equals q⁴+O(β⁶). Substitution gives the positive correction q⁸ NNᵀ+O(β⁹). More explicitly, threshold comparisons on either side of the top effective eigenvalue with the uniform remainder bound bracket the largest nonvacuum root. Finally λ₀ in this normalization is 1+O(β⁶) by the squared vacuum coupling, so division does not affect the displayed orders.

### Geometry checks

Geometry.py enumerates shared links, six-cycle incidence and cube incidence. Row sums of D_L+L+C give the leading coefficient on regular examples. For the three-face chain direct diagonalization gives 3.

| Geometry | Leading interaction coefficient |
|---|---:|
| Disjoint squares | 0 |
| Adjacent pair | 2 |
| Three-face chain | 3 |
| Planar 2 by 2 | 4 |
| Elementary cube | 13 |
| Periodic 8 by 8 by 8 | 34 |

A second exact check in Geometry.py uses shifted total temporal and spatial Taylor degrees four at β=1. In this deliberately low cutoff, the Gram has only the constant and face sectors. With p faces and n links the temporal constant is the Taylor sum through degree four of exp(nβ) times the nth power of the one-link Haar moment generating function of t. The face multiplier at β=1 is 1/256. Compute spatial entries similarly with p independent traces, adding 1/256 for each common cube on distinct face pairs by the sixth moment above. For the four larger examples the face block has constant row sum h and the vacuum couples with common entry b. If a is the constant diagonal, the exact correction at T=a/2 after eliminating all faces is p b²/(T−h). The script verifies h<T and the cumulative inequality on matrices of ranks 4, 5, 7 and 1537. These are truncated tests, not full-gap enclosures. Only the experiments in F include certified omitted tails.

## Verification boundary

The six branch reports follow. All mathematical arguments beyond the listed Lean implications and finite checks require independent review. The nested archive preserves earlier work. The upstream rebuild remained paused.


# §§1537–1538 | The low-cycle sector is small at weak coupling

Paper argument. Use the spatial periodic SU(2) lattice with periods ≥6, n=3V links, β large. In the §1525 Haar-orthonormal spin-network coordinates write S for the links with positive label, and b(S) for their cycle rank, the number of chords after a spanning forest is removed. Let P select all networks with

    b(S) ≤ 2V−2−εV

for fixed ε>0. Write G for the exact spin Gram operator or the §1525 doubly truncated one with (1−δ)(1−η)≥1/2, and b₀ for its norm. For all sufficiently large β depending only on ε,

    ‖P G P‖ / b₀ ≤ exp(−ε V log β).

This is an obstruction to keeping only low-cycle networks and discarding dense ones. The estimate includes the vacuum. It does not separate the leading eigenvalues.

## §1537. Upper bound per chord

Drop common constant factors, take the spatial weight W=exp[−β∑_p(1−t_p)] with normalized traces, Z=∫W dx on product Haar, and divide the temporal convolution by its constant eigenvalue. The temporal multiplier on a network is ∏ r_{j_e}, where r_j=λ_j(β)/λ_0(β) from §1533. We have 0<r_j≤1 and

    ∑_{j≥0} (j+1)² r_j = exp(β)/λ_0(β) ≤ C β^(3/2)

by the on-diagonal kernel and integration on the ball of radius β^(−1/2). The exact Gram is temporal square root times spatial multiplication times temporal square root, restricted to the physical sector. In the same normalization the truncated diagonal entries are bounded by the exact ones by Taylor positivity and spatial pointwise comparison.

For a fixed S, set its forest links to identity by vertex gauge. The remaining chords under Haar still have independent Haar law, since their left and right rotations depend only on forest links. Invariant orthonormal networks of this support and fixed chord labels restrict to an orthonormal family in the tensor product of the prescribed chord harmonics. Their squared values at any configuration sum to at most the product of (j+1)² over chords by the harmonic addition formula. Discarding the factors r_j on the forest and summing chord labels bounds the trace on this support by Z(C β^(3/2))^b(S). There are ≤2^(3V) supports. This argument includes all intertwiner multiplicities.

## §1538. A high-cycle trial for the leading eigenvalue

Write L=log β, d=floor(√β/L²), N=∑_{j=0}^d(j+1)² and

    q(t)=∑_{j=0}^d(j+1)U_j(t)/N,
    h(t)=β^(−2)+(1−β^(−2))q(t)².

Then |q|≤1, q(1)=1, and ∫q²=1/N by Haar character orthogonality. Thus 0<h≤1 and ∫h²≤2β^(−4)+2/N. Also 1−q(t)≤C d²(1−t) by averaging cos(kθ) with |k|≤d and t=cos θ.

Select 2V−2 plaquettes with independent Haar holonomies. To construct them, first use the nonwrapping rectangular box with its spanning tree. Induct from the one-dimensional interval by adding a new height direction, retaining the tree at the base and all nonwrapping height links. After the base nontree links are introduced, introduce every horizontal edge of each successive layer by the vertical plaquette above its predecessor. For each direction take one free wrap edge and traverse a transverse nonwrapping tree to introduce the other wrap edges, one per wrapping plaquette, with transverse edges already present. The tree has V−1 edges and three wrap roots are free. Every other link enters its introducing holonomy exactly once with previous factors only, proving independence by triangular Haar change of variables.

Take f the product of h over these plaquettes. It is neutral and gauge invariant. Each link degree is ≤8d as each belongs to at most four spatial plaquettes. Section 1533 gives the inverse temporal quadratic form

    ⟨f,D⁻¹ f⟩ ≤ exp[3V·8d(8d+3)/β] (2β^(−4)+2/N)^(2V−2).

For the numerator use the spatial probability W/Z. Restricting every link to a ball of radius β^(−1/2) gives −log Z≤C V log β. By Jensen applied to the inverse weight, β E∑_p(1−t_p)≤−log Z. The inequality −log h≤C L(1−h) on [β^(−2),1] now gives

    E[−log f²] ≤ C L d² V L/β ≤ C V/L².

Consequently ∫W f²≥Z exp(−C V/L²) by Jensen. Testing the exact Gram on D^(−1/2) f proves

    log(λ_top/Z) ≥ (2V−2)(3L/2−6 log L)−C V.

For the truncated top lose at most log 2 by §1514. Combining with §1537 proves the stated bound, absorbing O(V log L) into ε V L/2. The trial only needs to belong to the exact space.

For any unit vector in the spectral window [τ b₀,b₀], 0<τ≤1, its squared P component is at most exp(−ε V L)/τ by positive operator order. Omitting this low-cycle block therefore fits the cumulative Schur estimate in §1528. The complementary networks occupy almost every link in the joint large-volume weak-coupling limit. Indeed each proper connected vertex subset has at least six boundary links. Each direction containing a mixed coordinate line contributes at least two, and directions without mixed lines replicate all other contributions by their periods. Thus a component on m<V vertices has at most 3m−3 edges and cycle rank ≤2/3 of its edges. A spanning component costs at most one extra cycle above that bound. Hence b(S)≤2|S|/3+1. No estimate here excludes sparse excitations relative to a dressed vacuum, or controls the gap inside the dense sector.


# §§1539–1540 | Recursive Wilson cuts with a single global Schur bound

## §1539. A spatial tree of protected modes

Work on a finite spatial SU(2) Wilson lattice with simple elementary squares, β>0 and normalized trace. Use §1531's ungauged transfer on every link subset v, with temporal exponential exp(β∑ x_e·y_e) and spatial weight exp(β∑ t_p) split equally between endpoints, using only plaquettes wholly in v. Denote it by T_v and its norm by λ_v. Every positive compact operator here is on product Haar before gauge restriction unless stated otherwise. The leading eigenvalue is positive and simple with a positive gauge-invariant eigenvector, by strict kernel positivity. The final physical operator is the compression to invariants, optionally with the neutral projection. It has the same top λ by vacuum invariance and removal of temporal connectors. 

Take any binary tree partitioning the links. Write h_v for the number of plaquettes meeting both v and its full complement vᶜ. At a split into l,r let M be multiplication by exp((β/2)∑ t_p) for the plaquettes in v crossing that split. Compute bottom up

    H_v = M (R_l ⊗ R_r) M,        H_leaf = T_leaf,
    R_v = H_v 1_(τ_v,∞)(H_v),    D_v = H_v − R_v.

Use thresholds τ_v>0 except at the root, where τ=0. All positive-eigenvalue directions above τ_v are protected, including every charge multiplet and its multiplicities. One must match boundary charges as in §1531 if reducing by symmetry. An independent gauge projection at a shared boundary can remove physical states. For single-link leaves the initialization is spherical harmonic diagonalization. Retained child bases give finite parent Gram entries by integrating M² between child tensors, weighted by square roots of retained eigenvalues. The protected rank is ≤tr(T_v)/τ_v, using the continuous positive kernel trace on compact Haar space. This can be extremely large. 

By order of positive tensor factors, 0≤R_v≤H_v≤T_v. For each nonroot v set r_v≥τ_v/λ_v. A computable choice is τ_v/‖H_v‖ when H_v is nonzero, or choose τ_v as a positive fraction of ‖H_v‖ to protect its top. If H_v=0, D_v=0 and its charge can be omitted. Then

    0 ≤ T_root − R_root,     ‖T_root − R_root‖ ≤ ε λ,
    ε = ∑_{v nonroot} r_v exp(β h_v),      λ=λ_root.

**Proof.** At each internal node expand T_v−R_v as D_v plus the conjugation by M of

    (T_l−R_l) ⊗ T_r + R_l ⊗ (T_r−R_r).

This is an exact positive expansion with one contribution E_v per discarded node propagated to the root. In that contribution replace every retained sibling by its exact T. This enlarges it in positive order. Since the seam multipliers commute with one another and with operators on untouched links, each such enlargement refactors exactly as

    E_v ≤ M_cut (D_v ⊗ T_(vᶜ)) M_cut.

Here M_cut includes only the h_v plaquettes touching both sides of the global v cut. All other ancestral plaquettes outside v belong to the exact complementary operator, even if they cross several intermediate child boundaries. Hence ‖E_v‖≤exp(β h_v) τ_v λ_(vᶜ).

In the unshifted normalization λ≥λ_v λ_(vᶜ). Indeed the exact root transfer is the analogous cut product with T_v replacing D_v. Swap Gram factors to put M_cut² between the two square roots of T_v ⊗ T_(vᶜ). Test against the product vacuum. Under its squared density each crossing trace has mean zero. The restriction of its edges to either child is a forest, and the gauge group at all child vertices acts transitively on assignments to a forest. Hence each forest marginal is product Haar, and the two vacuum factors are independent. Jensen gives mean M_cut²≥1, without assuming independence between different plaquettes. This proves the budget by summing and survives root compression. In particular there is no product of penalties over all ancestors. For N nonroot nodes one can choose r_v=ε₀ exp(−β h_v)/N to ensure total charge ≤ε₀. The required ranks may grow rapidly with seam area and N.

## §1540. All discarded spatial blocks charged once

Write P for the final physical projection. Factor the positive expansion of P T_root P into columns from the positive square roots of P R_root P and all P E_v P. The resulting Gram on the direct sum has blocks A,U,C, with A representing the retained columns. The nonzero spectrum equals the physical spectrum. The full discarded block satisfies ‖C‖=‖∑ P E_v P‖≤b=ελ, including all off-diagonal overlaps. For t>b the positive inertia above t is exactly that of

    A−t Id + Δ,    0≤Δ=U(t Id−C)⁻¹U*≤ b A/(t−b).

This follows by §1528's quadratic maximization, valid also for these compact operators since the discarded resolvent is bounded. Eliminating discarded spatial blocks in any order gives the same total correction. In particular every discarded pivot is ≤−(t−b) Id by maximizing over previous eliminated coordinates with retained input zero. No additional factor proportional to the number of elimination steps occurs after forming ε. The Gram construction provides a proof device. Computing the individual corrections would require the discarded data.

Without those data let a₀,a₁ be the top two retained physical eigenvalues with zeros appended, ε<1. Min-max on the spatial side gives 0≤λ_i−a_i≤ελ for i=0,1. Thus |λ₁/λ−a₁/a₀|≤ε by writing λ₁/λ=(a₁/a₀)(a₀/λ)+(λ₁−a₁)/λ. This supplies an additive gap comparison using only the protected recursion. The retained space may contain many collective near-vacuum directions. Neither a volume-independent rank bound nor a uniform retained separation follows. The construction uses the exact untruncated Wilson spatial factors. Any extra integration or representation truncation errors must be accounted for independently.

B1548.lean verifies three scalar steps, covering local charge conversion, finite budget summation and pivot arithmetic. The tree decomposition, vacuum comparison and operator argument are paper proofs pending review.


# §§1541–1542 | Where a replica exchange certificate loses the signal

## §1541. A positive bridge event for antisymmetric correlations

Paper result. Use two independent stationary Wilson samples on a finite spatial torus with even periods ≥6 and normalized real trace. Keep temporal connectors. In the slab between spatial slices 0 and T≥1 the endpoint factors of the stationary measure are separate copies of wφ at each end. Every other factor is a spatial plaquette at interior times or a temporal plaquette. For each such plaquette p write W_p=exp(β(t_p+t'_p)). Let m_p be its minimum over the 16 ways of swapping the replicas on subsets of its four links. Expand W_p=m_p+(W_p−m_p). Given both configurations the resulting marks are independent, with probability m_p/W_p for inactivity.

Join all four links on each active plaquette. Also join all spatial links of the initial slice and all spatial links of the final slice separately. Write B for a connection from one end to the other. On its complement swap all link pairs in the initial component. This preserves product Haar, active factors, every inactive minimum and both endpoint factors. It negates any antisymmetric initial reading and leaves final readings unchanged. Hence for bounded antisymmetric two-copy readings F,G,

    E[F₀ G_T]=E[F₀ G_T 1_B],    |E[F₀ G_T]| ≤ ‖F‖∞ ‖G‖∞ Pr(B).

For example F(x,x')=f(x)−f(x') gives twice the single-copy covariance with the corresponding difference at T. The construction gives the largest independently swappable nonnegative inactive factor at each plaquette, since such a factor must be bounded by every version of W_p.

## §1542. Weak coupling makes the unsigned test saturate

In any one spacetime coordinate plane choose k vertex-disjoint temporal plaquettes. For one plaquette write t=x·v and t'=x'·v' using one link and the complementary staple in unit quaternion coordinates. Put D=2−t−t', r=|x−x'|. Swapping that link reduces the trace sum by

    u=(x−x')·(v−v') ≥ r²−2r√D ≥ r²/2−2D.

Indeed |x−v|²+|x'−v'|²=2D. The maximal reduction is at least max(0,u) and hence ≥r²/16−D/4. Multiply the inactivity bounds and use Cauchy to obtain

    Pr(all k inactive) ≤ (E exp(−β∑r²/8))^(1/2) (E exp(β∑D/2))^(1/2)
                       ≤ (C β^(−3/4))^k,     β≥1.

For the first factor the selected links are independent Haar in each copy by local vertex gauge invariance and disjoint endpoints. The single integral is O(β^(−3/2)) by radial Haar measure sin²θ dθ and 1−cos θ≥2θ²/π². For the second, use the subset form of the chessboard argument of §1480, for the temporal plaquette orientation. In an even periodic spacetime box of N sites the maximum of log expectation per inserted plaquette is attained by inserting every parallel plaquette, giving the upper bound (Z(β/2)/Z(β))^(1/N) per insertion. The tree estimate there is ≤C₀(1+β)^(6/N), hence uniformly bounded after the stationary time limit at fixed β. Multiply for the two independent copies. No independence of plaquette traces is required.

Take a rectangular array of L consecutive spatial cells and T temporal cells in that plane, L less than the spatial period. A nearest-neighbor active top-to-bottom path gives B. Otherwise there is a left-to-right inactive path allowing diagonal steps. To see this add an active row on top and follow the lower interface of its edge-connected active region across the rectangle. The cells outside that region along the interface are inactive and consecutive ones touch at least at a corner. Erase loops. A path of k cells has k≥L and contains at least k/9 vertex-disjoint cells by greedy packing. Take L at most half the period to avoid extra periodic neighbors. There are at most T 8^(k−1) choices of path. Therefore for q=8(Cβ^(−3/4))^(1/9)<1,

    Pr(B) ≥ 1−T q^L/[8(1−q)].

Thus at sufficiently large β the unsigned connection probability approaches one even for polynomially growing T as L grows. Any smaller local inactive factors with the same swap invariance only increase connectivity under the common uniform coupling of marks. This rules out a volume-uniform decaying bound on this particular bridge probability. It does not rule out fixed-volume asymptotic rates extracted by taking T→∞ first, signed cancellations inside the connected event, other replica decompositions or a physical mass gap.

C1548.lean checks only the scalar swap, interpolation and sign arithmetic. The exchange identity, chessboard input and geometric counting are paper arguments.


# §§1543–1544 | Wilson gluing through conditional variance

This paper route uses the periodic four-dimensional Wilson law directly. It avoids vacuum normalization and the interface area factor from comparing the largest and smallest crossing weight. The price is control of maximal correlations in conditional measures. No bound of the required size is presumed.

## §1543. A recursive seam budget

Use SU(2), periods ≥5, normalized traces and positive β. For a spacetime link region B and frozen exterior let K(B) bound the conditional variance of every real square-integrable function by K(B) times the sum of its single-link conditional redraw variances over B, averaged in that law. Use uniform bounds over exterior data. On singletons K=1.

Choose two subregions A,C covering B, with overlap O. In the conditional law on B let ρ be the maximal absolute correlation of functions of B minus A with functions of B minus C (zero for a trivial side). This quantity can be computed on just the two facing boundaries. In the link graph joining links sharing a plaquette take on each exclusive side all its links adjacent to its complement in B, including wrap interfaces. Given those boundaries, the two exclusive interiors decouple from one another and from the opposite boundary by the Gibbs factorization. Replacing both readings by their predictions from their own boundaries preserves covariance and can only decrease the norms. Integration over the overlap is still required to obtain the boundary joint law.

On centered functions the two conditional expectation projections P,R onto the exclusive sides have ‖P+R‖≤1+ρ. Indeed on the direct sum of their ranges the squared norm of the addition map is ≤1+ρ by the cross inner-product bound. Thus

    (1−ρ) Var_B f ≤ E Var_A f + E Var_C f.

If both child constants are ≤K', the right side is at most K' times the single-link variance sum over B plus a repeat of that sum over O, by conditioning. Randomize the cut using fixed weights with maximum link inclusion probability p in O and mean correlation at most r uniformly in the exterior. Then

    K(B) ≤ K' (1+p)/(1−r).

For m disjoint candidate overlaps take p≤1/m. Tori require cutting at both ends, with disjointness applying to the unions of both buffers. After iterating over the worst child at each level, a valid constant is

    K ≤ K_leaf ∏_j (1+p_j)/(1−r_j).

A finite leaf of l links has K_leaf≤exp(12βl) by product Haar variance tensorization and density comparison. For the latter, each variance or single-link cost is an infimum of integrated squares, so only the ratio of largest to smallest density enters. At most 6l plaquettes vary. Singletons avoid this exponential cost. Finite regions have r<1 by strict uniform density comparison with product Haar, which alone deteriorates with size. The product must be estimated for the actual hierarchy, including all time and space cuts.

## §1544. From the seam budget to a transfer gap without volume loss

Write Δ=18 for a bound on the link graph degree and use a proper coloring with b≤19. Write P_i for conditional expectation refreshing one link and Q_i=Id−P_i. Nonadjacent updates commute by conditional independence. For centered f apply all updates sequentially by colors. Write f_j=P_j f_(j−1), f₀=f, g=f_N, d_j=‖f_j−f_(j−1)‖ and D=∑d_j²=‖f‖²−‖g‖². Immediately after update i, Q_i f_i=0. Later nonneighbors cannot increase this residual norm by commutation, while a neighbor j adds at most d_j. Therefore

    ∑_i ‖Q_i g‖² ≤ Δ² D,     ‖f‖² ≤ (1+KΔ²) D.

The second inequality applies the global single-link bound to g. For color c write P_c^all for its full refresh projection, the product of its commuting updates. Let u_c be the input minus the output of that color step. Then ∑‖u_c‖²=D, and u_c is orthogonal to the color projection's range. Consequently

    D ≤ 2⟨f,f−g⟩ = 2∑_c ⟨(Id−P_c^all)f,u_c⟩,
    Var f ≤ 4(1+KΔ²) ∑_c ‖(Id−P_c^all)f‖².

Take periodic time length tending to infinity at fixed finite spatial torus and β, with a uniform K along the sequence. Let v be a centered unit physical transfer eigenmode with eigenvalue λ in [0,1). In the finite periodic law test the last inequality on the sum of v(X_t) over t=1,...,T, centered there. Conditional on the color exterior, different times depend on disjoint independent refreshed variables, since v only reads spatial links. Each summand's conditional variance costs at most the squared prediction error using v at the next time with multiplier λ. For a given color ensure the next slice is outside that color by refining the coloring by time parity on even time tori, using b≤38. Equivalently retain b≤19 by conditioning additionally on the refreshed links of all other times for each individual variance, which does not change the averaged variance by conditional independence. The predictor is then measurable. The bound is the same for every color.

First pass to infinite time at fixed T. Finite-window convergence uses simplicity of the strictly positive compact transfer at fixed volume, without a uniform spectral estimate. Nonzero eigenmodes are bounded by kernel smoothing. Each prediction error tends to 1−λ². Divide by T and let T tend to infinity. The limiting variance per time is (1+λ)/(1−λ) by summing the geometric covariance sequence. Thus

    (1+λ)/(1−λ) ≤ 4 b (1+KΔ²)(1−λ²),
    1−λ ≥ 1/[2√(b(1+KΔ²))].

This also holds trivially for λ=0. Hence K=O(a⁻²) uniformly in spatial volume would suffice for a physical-order lower bound in dimensionless lattice units. The square-root dependence avoids demanding a constant redraw gap. It does require a gluing budget log K_leaf + ∑[log(1+p_j)−log(1−r_j)] ≤ 2 log(1/a)+O(1). Establishing this for the weak-coupling trajectory is open. A proof controlling only invariant readings would also need to justify every intermediate projection step.


# §§1545–1546 | Recovering the radial response by a commutator

Paper argument in the finite stationary SU(2) setting of §§1524 and 1534. Assume β≥1. Use the same gauge-invariant real L² observable f, link X, remaining slice U, adjacent record Y, conditional mean m, star predictor b and costs S=E(f−m)², J=E(m−b)². Freeze U. Write H=βh for the spatial staple sum times β, t=β(q+p) for the two transported temporal neighbors times β. For a variable t set

    Z(y)=∫ exp(y·x) dx,     M(y)=∇ log Z(y),     B(y)=DM(y),
    m(t)=∫ f(x,U) exp((H+t)·x) dx / Z(H+t).

Here dx is normalized Haar on the unit three-sphere. B is the strictly positive tilted covariance matrix. Unless specified, derivatives are in t, evaluated at the actual t. Derivatives of positive order j of m are bounded by C_j times the conditional standard deviation of f. This follows by differentiating the quotient with |x|=1 and subtracting the mean at the evaluation point as a fixed constant. All derivatives of M have absolute bounds depending only on their order.

## §1545. The radial equation

Let A_i be left quaternion multiplication by each imaginary basis unit. Write L_i=(A_i t)·∇, and D=Δ+2M(H+t)·∇. Both numerator and denominator of m solve Δu=u since |x|=1. Thus Dm=0. Rotations commute with Δ and B(y)A_i y=A_i M(y) by equivariance. Consequently

    D(L_i m) = 2 [ B(H+t) A_i H ] · ∇m.

In detail, the drift commutator is 2(A_i M−B A_i t)·∇m. Hence the three angular readings and their first two derivatives give six linear measurements of the four gradient components. The last three can see a radial derivative invisible to the first three.

Write R for the six-row matrix with rows (A_i t)/β and B(H+t) A_i H/β, interpreted as covectors. Write L for the four-by-six matrix with columns A_i q and A_i p. On the good set G_σ require both matrices to have smallest of their four singular values at least σ, with 0<σ≤1. The L condition permits changes of t in all directions by moving the neighbors. It holds for some σ>0 whenever q and p are not parallel.

For H≠0, R has full rank for almost every t. The first three rows span the tangent space for t≠0. Failure then requires B(H+t)t parallel to H. This real analytic condition fails for t perpendicular to H and nonzero because t·B t>0. Its zero set is null. The sum q+p has a density by the full-rank derivative away from parallel pairs and the positive conditional link densities. Also H=0 is null on ordinary spatial tori of periods ≥5 by varying one staple link. These statements at fixed lattice do not give quantitative weighted nondegeneracy for arbitrary f.

## §1546. A finite-order criterion

For fixed integer k≥1 define the full conditional moment response

    W_k(σ)= E[1_{G_σ} ∑_{j=1}^k ‖Cov(f,X^⊗j | U,Y)‖²].

There is a constant c_k>0 depending only on k such that, if S>0,

    J/S ≥ c_k [ σ^(6k+4) W_k(σ)/S ]^(k+2).

This covers radial responses and arbitrary finite orders on the good set. No volume, global polynomial degree or explicit coupling loss enters except through σ and the measured share W_k/S. In particular an inverse-polynomial lower bound on that share at inverse-polynomial σ would give an inverse-polynomial gain for fixed k.

### Proof

Use parameter coordinates z consisting of one vertex rotation parameter and six temporal rotation parameters. Rotate the spatial star at v by exp(−z₀ A_i/β), leaving connectors unchanged. Rotate the two transported neighbors q,p independently by left quaternion exponentials with parameters z₁,…,z₆ divided by β. These rotations are realized on the original two links by Haar isometries with fixed connectors. Evaluate the function m−b on the resulting configuration and call this L²-valued function N_i(z). Exactly as in §1534, the first term equals m evaluated with t replaced by exp(z₀ A_i/β)t(z₁,…,z₆), using the original H,U. The predictor b is independent of z₀, since the entire rotated spatial star is integrated out.

For |z|≤1 the joint real law changes by a bounded factor. Only boundedly many action terms change, each by O(|z|/β) before the coupling factor. Thus ‖N_i(z)‖₂≤C√J. All positive derivatives up to any fixed order of its first term have norm at most C_k√S by the conditional derivative bounds, bounded derivatives of the transformed t, and the same change of law. No derivative bound on b is needed.

Set R₀=√(J+S), τ=c (√J/R₀)^(1/(k+2)), with c small depending only on k. Use forward mixed differences at zero of step τ with exactly one z₀ difference and j other differences, 0≤j≤k+1. The z₀ difference cancels b identically. Dividing by τ^(j+1) gives norm ≤C_k√J/τ^(j+1). The error relative to the corresponding derivative is ≤C_k τ√S by averaging that derivative over the difference box and using one more derivative. Therefore the pulled-back functions (L_i m)/β at t(z₁,…,z₆) have derivatives through order k+1 at zero bounded in L² by C_k R₀ τ. If J=0 let τ tend to zero.

On G_σ the linear derivative of the temporal map is L. Restrict the input to a four-dimensional subspace using its minimum-norm right inverse at zero. For clarity, order-j derivatives of (L_i m)/β in t are bounded in restricted L² by C_k σ^(−2j) R₀ τ. To see this use the chain rule and apply the right inverse to each input after differentiation. Equivalently use the local inverse of the temporal map restricted to the orthogonal complement of its kernel. Its first derivative has norm ≤1/σ and the order-j inverse derivative has norm ≤C_j σ^(−(2j−1)) by implicit differentiation: every term of order j≥2 has one outer inverse and at least two lower inverse derivatives whose orders sum to j. All forward derivatives of positive order are bounded. Composing with this inverse proves the claimed bound pointwise in terms of the pulled-back jet, then in restricted L².

The six-vector R∇m consists of the three functions (L_i m)/β and their images under D/2. Its derivatives through order k−1 thus have restricted L² norm ≤C_k σ^(−2k−2) R₀ τ. Differentiate this matrix identity up to k−1 times. The entries of R and their derivatives are uniformly bounded. Solving at each order costs at most σ⁻¹, giving ∇^j m for 1≤j≤k bounded by C_k σ^(−3k−2) R₀ τ in restricted L². Finally differentiate m Z and subtract m times the corresponding derivative of Z, dividing by Z. All remaining terms contain a positive derivative of m times a bounded tilted moment. This gives

    W_k(σ) ≤ C_k σ^(−6k−4) (J+S) [J/(J+S)]^(1/(k+2)).

For J≤S rearrange, and for J>S use W_k≤kS. This proves the criterion with σ^(6k+4) inside the bracket. The exponent is deliberately conservative.

### Remaining issue

Almost-sure rank and completeness of polynomial moments imply eventual visibility for each fixed nonzero conditional residual as σ decreases and k grows. They do not yield a common k, σ or lower response for physical slow modes. That requires controlling concentration near singular frames and high conditional harmonic order. No mass gap is inferred.


# §§1547–1548 | A shared-edge Wilson pair and its disconnected control

## 1547. Exact interacting reduction

These are spatial squares with free boundaries and stationary time. The adjacent pair is a theta graph with paths X,Y,Z of lengths 3,3,1 between the same endpoints. Denote normalized traces of XZ⁻¹,YZ⁻¹,XY⁻¹ by u,v,w. For the disconnected control use two copies of one square. Its transfer is a tensor product, so its leading eigenvalue ratio is the one-square ratio.

For a degree l Taylor truncation of exp(β(1+t)) write the character polynomial as ∑ a_j U_j(t) as in §1535. Normalize by a_0 and write b_j=a_j/((j+1)a_0). On the adjacent pair each path has a common twice-spin label, and a triple (p,q,r) is allowed exactly when |p−q|≤r≤p+q with even p+q+r. Indeed at each bivalent vertex the two representations must agree and at the trivalent endpoints the SU(2) tensor product rule gives one invariant. By link convolution the temporal eigenvalue is b_p³ b_q³ b_r. The spatial density is the product of the two normalized polynomials in u,v.

Construct the Haar orthogonal basis by Gram–Schmidt on u^i v^j w^k in increasing total degree with (p,q,r)=(i+k,j+k,i+j), keeping all labels ≤3. Each monomial uses at most these labels pathwise, with matching parity. Lower triples occur earlier, and each admissible triple has one monomial. The variables have joint support with interior since they are the three pairwise inner products of independent Haar unit quaternions. Thus the triangular construction really recovers all 23 retained states. The disconnected system retains 16.

Moments are rational. By character convolution the Haar integral of U_p(u)U_q(v)U_r(w) vanishes unless p=q=r, when it equals 1/(p+1). Expand powers using the Chebyshev recurrence. For this unnormalized basis let G be its Gram matrix with spatial density, and D diagonal with entries Haar norm squared divided by temporal eigenvalue. Positive inertia of G−tD counts eigenvalues above t. The log records rational brackets for the leading two. Exact row scaling by positive numbers preserves pivot signs in Gaussian elimination. Every pivot is checked nonzero, and the brackets are checked in the opposite elimination order. At normalized threshold 1, eliminating all nonconstant indices in either order gives identical positive Schur correction, with negative discarded pivots. That retained constant coordinate is not assumed to be the physical vacuum.

## 1548. Enclosures including both tails

Deleting labels >3 costs at most the largest deleted temporal eigenvalue times the supremum spatial density by the positive sandwich in §1526. The code enumerates every allowed triple up to l. If the retained eigenvalue intervals are [L,H],[P,R] and the loss bound is b, the polynomial gap is enclosed by [1−(R+b)/L,1−P/(H+b)]. Enlarge each end by the Taylor error of §1536 using nine factors for the adjacent graph or five for one disconnected factor. All decisions and outward rounding use rational arithmetic. The printed diagnostics alone use floats.

| β | Taylor l | Disconnected gap | Adjacent gap |
|---|---:|---:|---:|
| 1/2 | 13 | [0.999772862,0.999772865] | [0.999772758,0.999772761] |
| 1 | 17 | [0.997051973,0.997051976] | [0.997033421,0.997033425] |
| 2 | 22 | [0.978088085,0.978088128] | [0.976856466,0.976857267] |

At all three couplings the shared-edge gap is strictly smaller. At β=2 the reduction is between 0.001230818 and 0.001231662. This establishes a finite-geometry effect, without a monotonicity theorem for gluing or a volume-uniform estimate. These are one-step ratios in open spatial geometry. The analytic representation argument remains a paper proof.



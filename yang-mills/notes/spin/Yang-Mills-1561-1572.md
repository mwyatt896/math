# Yang–Mills §§1561–1572 | Boundary cancellation and depth-independent Schur control

## Findings

The combined C–D argument below gives a sufficient condition for a depth-independent gap bound in a banded coordinate ordering. It bootstraps coercivity of the entire eliminated prefix from individual pivots. Branch A controls remote boundary dependence at strong coupling and gives a separate signed test at arbitrary coupling. B isolates one connected cumulant per term, and E excludes exactly time-translation-invariant obstructions using a nonzero temporal frequency. The conditional estimates do not establish a uniform gap on the weak-coupling trajectory.

## Combined paper theorem | Wide blocks prevent accumulation of lift errors

Use a finite positive semidefinite energy matrix 0≤H≤Id with one-dimensional vacuum kernel. For example H=Id−G/λ for the normalized truncated spin Gram of §1525. Partition the original orthonormal coordinates into ordered blocks I₁,…,I_N and a final retained set R. Write Q_j for the coordinate space of the first j blocks, Q₀=0. Assume the discarded compressions are invertible. Use the graph of nonzero off-diagonal entries of H.

At step j let V_j consist of the lifts satisfying (Hy)|_{Q_j}=0, with V₀ the full space. The jth discarded lift is Z_j=V_(j−1) ∩ Q_j. Equivalently it is obtained by minimizing energy over earlier coordinates at fixed block-j values and later coordinates zero. Use the true lifted norm as in D. Suppose:

1. Every z in Z_j satisfies ⟨z,Hz⟩≥d‖z‖² for one common 0<d≤1. On V_N orthogonal to the vacuum require the same bound.
2. For 1≤i<j≤N the graph distance from Q_i to the complement of Q_(j−1) is greater than (j−i−1)w, with integer w≥2/√d.

Then the centered gap satisfies g≥d/4, independently of N. The final retained gap is a genuine hypothesis. The intermediate hypotheses are local pivot tests in the induced metrics, not lower bounds on the entire discarded union.

### Proof

Q_p is the energy-orthogonal sum of Z₁ through Z_p, since subtracting the minimizing lift leaves only earlier coordinates. Prove by induction that the compression on Q_p is ≥d/4. The base p=1 follows from the pivot. Suppose all shorter prefixes have this bound.

Take i<j≤p, z in Z_i and y in Z_j. Neighboring indices use ordinary Cauchy. Otherwise put k=(j−i−1)w. Relative to the prefix Q_(j−1) write y=(y_in,y_out), C the prefix compression and U the off-diagonal block into the prefix. Then C y_in=−U y_out. By induction the spectrum of C is in [d/4,1]. The Chebyshev residual polynomial r_k from D with lower endpoint d/4 satisfies r_k(0)=1 and sup |r_k|≤2 exp(−k√d) on this interval. Thus

    y_in = −p_(k−1)(C) U y_out + r_k(C)y_in,    p_(k−1)(t)=(1−r_k(t))/t.

The first term reaches at most k graph steps from the exterior and vanishes on Q_i. Hence

    |⟨z,y⟩| ≤ 2 exp(−2(j−i−1)) ‖z‖ ‖y‖.

The resulting symmetric majorant has diagonal and nearest neighbors one and row sums ≤3+4/(exp(2)−1)<4. By 2ab≤a²+b², the squared norm of a sum of lifts is ≤4 times the sum of their squared norms. The pivot bounds and exact energy orthogonality prove the induction step. For the final step add V_N perpendicular to the vacuum as block N+1. The identical argument uses the now established prefix bound on Q_N. The resulting sum represents an arbitrary vector up to a vacuum multiple, whose removal cannot increase norm. This proves g≥d/4.

### Application and limits

For a scalar coordinate grade changing by at most b per graph edge, consecutive grade intervals of width at least bw suffice, with the last retained interval unrestricted. Total twice-spin changes by at most 4l for spatial Taylor degree l, by the representation selection rule. If d is of order a, width of order l/√a in total label suffices. Such widths may exceed the entire available grade range. Graph locality is not physical spatial locality. One must demonstrate useful blocks, their pivots and the final centered energy floor before applying this to a continuum trajectory. Charge the §1514 approximation error once. The result complements C's criterion which needs no graph assumption.

## Additional experiments | Actual lift angles in a low-cutoff model

Scales.py uses the §1548 degree-four total spatial and temporal Taylor matrices at β=1. The original coordinates comprise the constant and elementary face characters. Keep the constant to the end. Discard first a group of k faces, then the remaining p−k. Use an end face for a three-face chain, half the faces on the planar square and cube, and one orientation on the periodic torus. For these equitable splits the face block has constant row sum h. Its first diagonal block has row sum u and its first-to-second block has row sum v. If λ is the top eigenvalue, extension into the first group has norm squared

    R = k v² / [(p−k)(λ−u)²].

Indeed the map is (λ Id−G₁₁)⁻¹G₁₂. It is entrywise nonnegative with constant row and column sums by the partition counts. The uniform singular directions attain the row-column norm bound. The squared largest cosine of the two discarded lift spaces is R/(1+R). The top eigenvalue is bracketed by rational bisection in the uniform two-coordinate block. Reported numbers are rounded.

| Geometry | Squared largest cosine |
|---|---:|
| Three-face chain | 7.36e−13 |
| Planar 2 by 2 | 2.20e−13 |
| Elementary cube | 1.69e−13 |
| Periodic 8 by 8 by 8 | 2.38e−34 |

These figures are dominated by the severe degree cutoff and the large constant direction. They test two lifts, not a decay exponent. They cannot be interpreted as volume scaling or full transfer estimates. F's two-plaquette experiments separately include bounds for omitted terms. Its pressure derivative compares the shared pair to independent squares, not the discarded-operator response of §1553.

## Verification status

Depth1572 checks the finite symmetric row-sum inequality. C1572 and D1572 verify selected inequalities in their notes. The operator arguments, group integrals and extrapolation questions remain outside these Lean checks. See the ledger and the six reports below.


# §§1561–1562 | Local comparison and cancellation outside a collar

## §1561. An exterior-independent test for a signed discarded block

Use the ungauged temporal transfer of §1539, on a finite spatial SU(2) lattice, normalized Haar. Write x for links inside a region S and y for the others. Let T and U be their internal transfers and M_y the multiplication by exp(β∑ t_p(x,y)/2) over crossing spatial plaquettes. The exact parent Y and the comparison term X for a nonzero positive semidefinite interior discard D have kernels in exterior variables

    Y(y,z)=U(y,z) M_y T M_z,       X(y,z)=U(y,z) M_y D M_z.

Allow the kernel of D to change sign. Choose any continuous positive unit field u_y in interior L², for instance the normalized M_y times the interior vacuum. Then

    ‖X‖/‖Y‖ ≤ sup_(y,z) ‖M_y D M_z‖ / ⟨u_y,M_y T M_z u_z⟩.

Indeed take an arbitrary unit test F, put h(y)=‖F(·,y)‖₂. Its X form is bounded by integrating h(y)h(z) times the numerator times the positive U kernel. The corresponding denominator integral is exactly the Y form on h(y)u_y. This proof never takes the entrywise absolute value of D. For a field depending only on the seam, only seam configurations occur in the supremum. A common spectator tensor inside S cancels exactly if the local kernels split and the trial field uses its vacuum.

For example let D be rank one, d times the projection on a unit ψ, and Ω the interior vacuum. Put Z_y=‖M_y Ω‖², μ=Ω² dx, μ_y=M_y² μ/Z_y, and take u_y=M_y Ω/√Z_y. Define J(dx,dx')=Ω(x)T(x,x')Ω(x') dx dx'/‖T‖. The local bound becomes

    (d/‖T‖) sup_(y,z) √(a_y a_z) / b_yz,
    a_y = 1+Cov_μ((ψ/Ω)²,M_y²)/Z_y,
    b_yz = 1+Cov_J(M_y²(x),M_z²(x'))/(Z_y Z_z).

This follows by substitution, using both marginals of J equal to μ. In particular a_y≤1+ε and b_yz≥1−δ>0 suffice with penalty (1+ε)/(1−δ), irrespective of total seam area. These are tests, not automatic estimates. The denominator can be small for unfavorable exterior pairs.

For a general node of §1540 a local comparison can still be applied if its discard is majorized in positive order by a sum of local insertions. Each insertion replaces T_S by D_S in the exact regional transfer, keeping every other factor, including internal crossings of S. Tensoring with the exact exterior and restoring the full boundary by conjugation turns each insertion into the global X above with that S. Apply the test separately and sum. A residual ≤ε times the exact node transfer costs at most ε after the lift. No such inexpensive majorization is presumed for a general spectral cutoff.

## §1562. Approximate spectator cancellation for an interacting Wilson exterior

Suppose the replacement is localized as above and has a continuous nonnegative kernel D. Write R for any set of spatial plaquettes whose links are at graph distance at least ℓ≥1 from S. In the graph on spatial links two links are adjacent if they share a spatial plaquette. Independently of the number of plaquettes in R, scale their Wilson couplings from zero to β in X and Y together. Subscripts 0,1 denote those endpoints. If q=14 tanh β<1, then

    |log(‖X₁‖/‖Y₁‖) − log(‖X₀‖/‖Y₀‖)| ≤ 8β |S| q^ℓ/(1−q).

Use an even periodic time length N≥6 and interpolate the log ratio of traces of Nth powers, divided by N. Both path laws are positive. The derivative equals β/N times the sum of differences in expectation of the indicated plaquette traces at all times. Conditional on all values of S at all times, both exterior distributions are the same Wilson specification with possibly different pinned data. Temporal gauge here means the transfer has linkwise temporal weights exp(β x·x'). There is no time-periodic connector integral in this trace. This is valid for the full Haar comparison norm; the exact top is invariant, and the enlarged discard is an upper bound before projection.

Couple the exterior Gibbs laws at any two pinned configurations by repeated random-site maximal coupling. One changed neighbor modifies a conditional log weight by a function of oscillation ≤4β per incidence, hence total variation ≤tanh β per incidence. Indeed the likelihood ratio has max/min ≤exp(4β), and maximizing mean absolute deviation at fixed range and mean one gives the stated bound. There are twelve spatial neighbor incidences and two temporal ones. The influence matrix H is symmetric with each incidence assigned tanh β and row sums ≤q. Let B be the pinned spacetime sites. The disagreement vector on the free sites after a random update is bounded by its old vector times (1−1/n)Id+H_free/free/n plus H_free/B 1/n, where n is the free site count. Iteration from arbitrary stationary marginals bounds limiting upper disagreements at site i by the sum of all weighted walks to B, hence by ∑_{k≥ℓ} (H^k 1_B)_i for sites in R. This argument is uniform in the pins, so averaging over any two inner laws, including different laws produced by D and T, preserves the estimate.

Each trace is bounded by one and each link enters at most four spatial plaquettes. Summing the differences thus costs at most 8 times the sum of these walk bounds. Summing over starting sites uses the column sums ≤q and |B|=N|S|. Integrate over the interpolation parameter, divide by N and take N to infinity. Even powers recover the norm by compactness and the Hilbert–Schmidt property, also if a nonnegative kernel has negative eigenvalues.

For a signed continuous kernel the same upper bound on the final charge holds with ‖X₀‖ replaced by the norm with kernel |D| inserted at the core, by pointwise domination and the even-power argument. That replacement can be costly. The §1561 criterion avoids it. For ℓ chosen to remove all terms outside a collar, the truncated exterior beyond the collar has common spectator factors which cancel. Neither uniform decay as β grows nor localization of an arbitrary discarded eigenprojector follows from this strong-coupling argument. These results are paper proofs pending review.


# §§1563–1564 | One connected cumulant at a time

Paper argument. Use the stationary finite SU(2) lattice, exposed plaquette grid, scaled centered readings x_i, generalized Wick products W_S, conditional means μ_i, conditional variances σ_i²≥u=1/8192 and transfer defect D(f) of §1551. All polynomials are square-free, the family is downward closed, and f is a centered combination of orders 1 through K. This is a restricted observable space.

## §1563. An identity avoiding products of amplified cumulant norms

Write f=∑ f_j in Wick orders and Nf=∑ j f_j. The N operator is algebraic. Distinct orders need not be orthogonal. For p,q≥1 let C_pq have rows indexed by p-subsets and columns by q-subsets, with entry the cumulant of the union of the two lists, retaining any index on both sides twice. Use subset indexing throughout, without factorial weights. Write ∂_p f for the vector of all square-free mixed derivatives on p-subsets, evaluated at x. Then

    ⟨Nf,g⟩ = ∑_{p,q=1}^K p E[(∂_p f)ᵀ C_pq ∂_q g].

Indeed the Gram of W_S,W_T is the sum over partitions into blocks meeting both lists by §1551. Mark one slot in S, producing |S| copies. Its block chooses a p-subset of S and q-subset of T with p choices of marked slot. The remaining partitions sum to the Gram after removing that block, precisely the two differentiated Wick products. Extend by bilinearity. No repeated use of the same slot occurs.

The derivative arrays satisfy the simultaneous bound

    E ‖∂_p f‖² ≤ binom(K,p) u^(−p) D(f).

Expand f at μ in the conditional independent centered coordinates. Each nonempty interaction indexed by R contributes |∂_R f(μ)|² ∏_{i∈R} σ_i² to conditional variance. Differentiating in a p-subset of R removes its p variance factors, at cost at most u^(−p). Summing over subsets counts that interaction binom(|R|,p) times. Averaged conditional variance is bounded by D(f).

Put b_p=√(binom(K,p) u^(−p)) and

    L_K = ∑_{p,q=1}^K [(p+q)/2] b_p b_q ‖C_pq‖.

Thus ⟨Nf,f⟩≤L_K D(f). For pure order K this proves

    ‖f‖² ≤ (L_K/K) D(f).

In contrast to separately estimating every partition, this costs only **one** power of the largest connected operator norm at every fixed pure order. For example C_11 is the covariance itself. Disconnected amplification is paid by derivatives already charged to the defect.

For mixtures write G_jk=E[W^(j) W^(k)ᵀ] and R_jk=G_jj^(−1/2)G_jk G_kk^(−1/2), where W^(j) lists the chosen order-j polynomials. Inverses exist by conditional independence and the §1551 lower bound. Ignore empty orders. Define the symmetric scalar matrix H with zero diagonal and H_jk=(j+k)‖R_jk‖/(2√(jk)) otherwise. If h=‖H‖<1 then

    ‖f‖² ≤ [(1+h)/(1−h)] L_K D(f).

Indeed the off-diagonal part of ⟨Nf,f⟩ is bounded absolutely by h∑ j‖f_j‖² using the vector √j‖f_j‖. The off-diagonal part of ‖f‖² is bounded by h∑‖f_j‖² since the scalar weights in H are at least one. A less restrictive signed test uses the exact least generalized eigenvalue α of blocks ((j+k)G_jk/2) relative to G. If α>0, the bound is L_K/α. Neither positivity nor h<1 follows from invertibility of G alone.

When the tests fail, §1551 still gives the positive lower Gram bound. In particular a volume-uniform bound on all C_pq at fixed K always suffices for volume-uniform conditioning, albeit with products of norms. For that argument one may use the ordered tuple cumulants of §1551, or isometrically embed subset coordinates in symmetric tensors with slots distinct on each side. Within each block the restricted ordered tuple norm is √(p!q!) ‖C_pq‖, and the full restrictions cannot increase the product norm.

## §1564. A uniform connected bound in the small-β regime

Here is an independent sufficient regime. Fix 0<β≤β₀ with ρ=18 tanh β₀<1. For fixed K all the subset matrices C_pq through K have norms bounded by constants depending on K,β₀ alone. This also yields a volume-uniform mixed-order Gram bound by the last paragraph. The proof is included to identify exactly which summability input breaks down on the weak-coupling trajectory.

First take finite periodic spacetime with periods ≥6. The graph of links sharing a plaquette has degree at most 18. Changing one adjacent link alters the conditional log weight, up to a constant, by a function of oscillation ≤4β. Two laws with log density ratio of oscillation b have total variation ≤tanh(b/4), by maximizing mean absolute deviation of the density ratio at its endpoints with mean one. Thus a neighbor costs at most tanh β. For different fixed values on a pinned set V, couple the remaining Gibbs laws by random single-site maximal updates. Start from the correct marginals and any coupling. At site i the post-update disagreement is at most tanh β times the sum of neighboring disagreements. The profile ρ^dist(i,V) dominates the update. With n free links the maximum positive excess contracts per random step by at least the factor 1−(1−ρ)/n in the sense of an upper bound on the remaining excess. The marginals stay fixed. Taking the limit of the resulting union bounds, the law on a set U differs from its marginal after pinning V by total variation at most |U|ρ^dist(U,V), by averaging the second pinning.

For m=p+q readings take one anchor edge per plaquette and let R be their anchor diameter in the link graph metric. For R>0, connecting pairs at distances strictly below R/(m−1) leaves a disconnected graph by the triangle inequality. Split the slots accordingly. The supports of the two groups are separated by at least R/(m−1)−2. The joint law differs from their independent product by total variation at most 4m ρ^max(0,R/(m−1)−2), using the trivial bound for overlapping supports or R=0. All scaled centered readings are bounded by B=2(1+6β₀). In the cumulant partition formula the product law gives zero. Telescoping its block moments against the original law bounds the absolute cumulant by

    8m B^m [∑_{partitions π of m slots} |π|!] ρ^max(0,R/(m−1)−2).

For a fixed left subset all right anchors lie within R of its first anchor. A link graph step moves each base coordinate by at most one, so there are at most 4(2R+1)^4 possible anchors there, as the exposed grid uses distinct anchors. Row sums are bounded by summing the last cumulant bound over R≥0 with factor [4(2R+1)^4]^q. Column sums use exponent p instead. Both converge uniformly, hence so does the operator norm by the row and column sum test. Passing to stationary time at fixed spatial volume preserves the estimates. At small β this argument provides connected conditioning even when the order-angle test is inconclusive. It is not a proof of continuum contraction. The unsolved inputs at large β are connected summability or a replacement for it, cross-order control for the sharper linear estimate, and coverage beyond the exposed grid.

**A neighborhood with cross-order stability.** In fact h=O_K(tanh β) as β↓0 uniformly in volume. Repeat the proof with ρ replaced by 18 tanh β. For p≠q the two subset lists cannot consist entirely of one repeated anchor. The split at positive diameter keeps coincident anchors together, and distinct exposed-grid plaquettes share no links. Thus one can use exponent max(1,R/(m−1)−2) for these cumulants. Pulling one factor 18 tanh β outside the summable majorant gives ‖C_pq‖=O_K(tanh β) whenever p≠q. Every crossing partition for j≠k contains such an unbalanced block. The tensor compression above therefore gives ‖G_jk‖=O_K(tanh β) off the diagonal. Since G_jj≥u^j Id, the normalized off-diagonal blocks inherit this estimate. This proves the claim and verifies the linear mixed-order test for sufficiently small β at fixed K.


# §§1565–1566 | Almost orthogonality through nested Schur lifts

## 1565. A square sum of local leakage costs

Use the induced metric of §1560 at every step, for H=Id−A² or H=Id−A in the finite-volume stationary setting. Write g for the gap of H and Ω for its unit vacuum. Carry each current space back into the original Hilbert space via all previous minimizing extensions. This makes it an isometric subspace V_i in the ordinary norm, and

    V₀ ⊃ V₁ ⊃ ... ⊃ V_N ⊃ span Ω.

At stage i<N the orthogonal splitting of V_i into retained and discarded coordinates gives the energy matrix [B_i U_i; U_i* C_i]. Write Z_i for those discarded coordinates as a subspace of V_i. Suppose C_i ≥ d_i Id with d_i>0. Then V_(i+1) is the graph of −C_i⁻¹ U_i* and is H-orthogonal to Z_i. It contains Ω since the vacuum has zero energy. Let Z_N=V_N intersect Ω-perpendicular and d_N its positive energy floor, omitting a zero-dimensional block. Put D=max_i d_i⁻¹. For z_i in Z_i set e_i=⟨z_i,H z_i⟩. The total energy of the sum equals ∑ e_i exactly. Every vector is such a sum plus a vacuum multiple by successive graph splittings.

Let P_i project onto the centered part of V_i, P_(N+1)=0, W_i=P_i−P_(i+1). These differences are mutually orthogonal projections. For k_i=‖C_i⁻¹ U_i*‖ and a unit vector in the graph, its discarded component has norm ≤ k_i/√(1+k_i²) by normalization. Duality thus gives

    ‖P_(i+1) z_i‖² ≤ [k_i²/(1+k_i²)] e_i/d_i.

Separate each centered lift P₀ z_i into W_i z_i and P_(i+1) z_i. The first parts sum with squared norm ≤ D∑e_i. Apply Cauchy to the sum of the remaining norms. This proves

    g^(−1/2) ≤ √D + √(∑_{i<N} k_i²/[(1+k_i²)d_i]).

Take the minimum with the older bound √(∑ d_i⁻¹). Here all k_i are measured in the previous induced metric. They are the square roots of the norm increases of the metric above identity. The charge can be reduced by computing the centered graph projection norm directly, excluding a large extension in the vacuum direction.

## 1566. A dyadic criterion with a sharp summability threshold

For r≥1 set

    b_r = max_i sup_{z in Z_i, ⟨z,H z⟩=1} ‖P_(i+r) z‖,

interpreting projections beyond N as zero. For H=Id−A² the projection has exactly the same pairings with centered unit y in V_(i+r) as A z paired with A y, by H-orthogonality. Thus b_r is a supremum of connected correlations at lag two between a discarded reading and a later reconstructed one, with the first normalized by energy and the second by ordinary norm. Subtracting the mean of z is automatic since y is centered. For H=Id−A the lag is one. The correlations can be tested without knowing the global value of g, although the lifts themselves can be costly.

For r a power of two, collect all terms W_j z_i with r≤j−i<2r. Each j receives at most r inputs. Applying the squared finite-sum inequality in each W_j and summing orthogonally bounds the squared norm of this entire band by

    r ∑_i ∑_{r≤j−i<2r} ‖W_j z_i‖² ≤ r b_r² ∑_i e_i.

Together with the diagonal this gives

    g^(−1/2) ≤ √D + ∑_{m≥0} 2^(m/2) b_(2^m).

In particular b_r ≤ C√D r^(−1/2−δ) for any δ>0 yields g ≥ 1/[D(1+C/(1−2^(−δ)))²], independent of depth. This needs only square-summable decay with the displayed dyadic margin. It would allow physical-order pivots at every depth if the constants were uniform along the trajectory.

### Abstract obstruction at the endpoint

On an N+1 dimensional centered space with orthonormal basis e₀,...,e_N, take v_i=(N−i)^(−1/2) for i<N, v_N=0, and L=c(Id+e_N v*), c=1+‖v‖. Put H=(LL*)⁻¹ and add a decoupled zero-energy vacuum. Then 0≤H≤Id because ‖L⁻¹‖≤1. The transfer (Id−H)^(1/2) is a positive self-adjoint contraction in operator order. Its interpretation here is only abstract, with no Wilson or Markov realization asserted.

The columns of L are H-orthonormal. Discard their spans one by one in index order. The remaining tail columns and vacuum span the minimizing graph at each step since they are H-orthogonal to the discarded column. This tail is also the span of the corresponding coordinate tail and vacuum. Thus D=2c², b_r=c/√r for 1≤r≤N, yet 1/g=‖L‖²≥c²(1+‖v‖²), where ‖v‖² is the Nth harmonic sum. Decay exactly at the endpoint cannot give a universal depth-independent factor times D from these hypotheses alone.

C1572.lean checks the scalar graph and leakage inequalities and the finite real squared-sum bound. Operator geometry and Wilson correlation control remain paper arguments and open estimates respectively. No physical mass gap follows here.


# §§1567–1568 | Nested Schur elimination with a finite-range induced metric

## 1567. Flattening nested coordinates

Paper result. Take the gauge-invariant spin Gram matrix G of §1525 with spatial polynomial degree l in plaquette traces, temporal total degree m and vacuum eigenvalue λ>0. Use the vacuum-containing sector. Write H=Id−G/λ, so 0≤H≤Id, and let g be its second eigenvalue in ascending order. This analysis concerns the truncated matrix. The §1514 comparison error must be charged separately to return to the exact transfer.

Retain a coordinate set R of dimension at least two, with discarded complement Q. Write H in this order as [B U; U* C], and suppose C≥d Id for 0<d<1. The harmonic extension at fixed retained values is Lx=(x,−C⁻¹U*x). Let S=L*HL and M=L*L. Then

    S=B−UC⁻¹U*,    Id ≤ M ≤ d⁻¹ Id.

Indeed U*U≤C−C² from H²≤H. Conjugating by C⁻¹ gives the metric bound by taking norms of C⁻¹U*. For nested retained coordinate sets, minimizing the current Schur energy at fixed smaller coordinates and composing the extensions gives exactly the single extension from the final coordinates into the original space. This follows by iterated minimization of the same strictly convex discarded quadratic. Pulling back the metric at each step therefore gives exactly the final M. This statement uses fixed original coordinate restrictions, even if the coordinate axes at intermediate steps are not orthogonal in their induced metrics. If orthogonalization is used, the constraints must also be transported. Replacing coordinates adaptively changes the theorem.

Every earlier discarded compression has the same lower bound d by restriction. The assumption concerns the entire discarded union in the original matrix. Lower bounds on individual pivots in unrelated metrics do not suffice. One possible input is the union estimate of §1536, which gives d=1−b/λ if the omitted principal Gram block has norm ≤b<λ. Coercivity of the growing union in a physical spatial recursion is open.

## 1568. An energy approximation with quadratic error

Connect distinct spin coordinates whenever H has a nonzero entry between them. For k≥1 let T_k be the Chebyshev polynomial and set

    r_k(t)=T_k((1+d−2t)/(1−d))/T_k((1+d)/(1−d)),
    p(t)=(1−r_k(t))/t,   ρ=1/T_k((1+d)/(1−d)).

Here p is polynomial of degree k−1. On [d,1] we have |r_k|≤ρ<1 and ρ≤2 exp(−2k√d) by T_k(cosh u)=cosh(ku) and u=2 artanh √d. Put

    L_k x=(x,−p(C)U*x),   S_k=L_k*H L_k,   M_k=L_k*L_k.

Then L_k propagates at most k graph steps, M_k has range 2k and S_k has range 2k+1. The bounds

    S ≤ S_k ≤ S+ρ² Id,    (1−ρ)² M ≤ M_k ≤ (1+ρ)² M

are independent of the number of earlier reductions when evaluating this single flattened approximation. Indeed the discarded extension equals (Id−r_k(C)) times the exact discarded extension, proving the metric claim. The extension error is H-orthogonal to L by stationarity of the minimizer, so the energy error is at most ρ² UC⁻¹U*≤ρ² B≤ρ² Id. Keeping the full quadratic L_k*H L_k matters here. A direct linear substitution for C⁻¹ in S would generally lose the square.

Let s and s_k be second generalized eigenvalues of (S,M) and (S_k,M_k), counting all eigenvalues from the bottom. The approximate vacuum need not have eigenvalue zero. Min–max gives

    v=(1−ρ)² s_k−ρ² ≤ s ≤ (1+ρ)² s_k.

By §1560, for v>0 this yields v d/(v+d) ≤ g ≤ (1+ρ)² s_k. For instance if d≥c a at fixed c>0, choosing k of order log(1/a)/√a with a sufficiently large prefactor makes ρ≤a. Then a lower estimate s_k≥c' a would suffice for a physical-order gap when the transfer truncation error is o(a). This still requires an independent estimate on the retained pencil. The exact λ appears in H. Numerics would have to enclose it or propagate a shifted normalization error.

The range here measures spin-coordinate paths. Since one plaquette insertion changes at most four link labels by one each, a pair of label arrays at ℓ¹ distance greater than 4l(2k+1) cannot couple in S_k. This need not imply decay in physical distance. Even l=2 and m≥8 permit a direct coupling of two arbitrarily distant elementary plaquette characters on large tori. Their product paired with the quadratic Wilson density receives a positive term from inserting precisely those two plaquettes. Link parity requires this choice since their eight distinct links must all be covered by the two insertions, and the constant and linear terms vanish. Thus eliminating spin-coordinate tails still leaves distant couplings to control by vacuum subtraction or other estimates. The theorem makes no assertion of spatial decay, bounded graph degree, or stability under repeatedly approximating intermediate Schur matrices.

D1572.lean checks three scalar implications for energy error, metric bounds and the final certificate. The operator arguments and application to the spin basis require independent review.


# §§1569–1570 | Suppressing stationary obstructions by temporal momentum

Paper criterion for the periodic SU(2) Wilson model of §§1555–1556. Use fixed finite spatial volume, fixed β,a and the §1507 gauge-invariant rational dictionary. Fix 0<δ<1, E>0 and κ=δ²exp(2aE)/(4(1−δ)) with κ(1−exp(−2aE))≤1/2. All limits in the time period N are at these fixed parameters.

## §1569. A single nonzero frequency

Choose 0<ω<π and Fourier grid points ω_N=2πk_N/N tending to ω. Use the whole-period test

    F_N(f) = ∑_{t=0}^{N−1} exp(iω_N t) f(X_t).

This test annihilates constants. It is orthogonal to every time-translation-invariant spacetime function, including any nonlinear reading of the time-averaged fields. The positive single-link redraw generator L=∑(Id−P_i) commutes with time translation. Thus the entire zero-frequency subspace contributes exactly zero to every spectral overlap of F_N with L. No matching conclusion applies automatically to slow modes in the selected frequency.

Suppose for all dictionary f and all sufficiently large N along this sequence,

    ‖F_N(f)‖² ≤ C ∑_colors ‖(Id−P_color)F_N(f)‖².

Here b≤19 colors suffice. The single-link low-spectrum overlap condition in §1556 implies this with C=8(b+18²/θ)/(1−ρ) using only these modulated tests. Its proof works over complex scalars with real parts of pairings. One may equivalently use the two real quadratures together.

Write A for the normalized time transfer and take f centered in the stationary law. For D(f)=‖f‖²−‖Af‖² one gets

    ⟨f, (Id−A²)(Id−2 cos(ω) A+A²)⁻¹ f⟩ ≤ b C D(f).

Indeed the left side is the limit of ‖F_N(f)‖²/N. To justify the whole-period limit, write A=P+R, P the vacuum projection, R positive trace class with ‖R‖<1 by fixed-volume compactness and positivity. Trace class follows from the continuous positive kernel on a compact space or its positive polynomial expansion. With B multiplication by the bounded real f, the periodic correlation at separation j is tr(B A^j B A^(N−j))/tr(A^N). For 1≤j<N the two vacuum cross terms give the infinite-time correlations at j and N−j. The pure vacuum term vanishes. The remaining numerator is bounded by ‖B‖² tr(R) ‖R‖^(N−1), so its full sum vanishes. The j=0 term tends to ‖f‖². Summing the two geometric series gives the displayed resolvent. This proof requires no cutoff-uniform convergence rate. Given a color exterior, different time contributions depend on independent refreshed links. Their phases have unit modulus and each averaged conditional variance costs at most D(f) in the limit, using Af on the next slice after also freezing all refreshed links at other times.

Let λ be the largest centered physical eigenvalue. If λ≥exp(−aE), project its unit eigenvector v onto the centered dictionary, obtaining f. With d=1−λ² and m=‖f‖², §1507 gives 1−m≤κd and m≥1/2. Hence f=mv+h with h orthogonal to v, ‖h‖²=m(1−m) and D(f)≤m²d(1+2κ). The positive resolvent on the left contributes at least m²d/[(1−λ)²+4λ sin²(ω/2)]. Cancel m²d to obtain

    (1−λ)² ≥ 1/[b C(1+2κ)] − 4sin²(ω/2).

Otherwise 1−λ>1−exp(−aE) already. In particular for ω=ca, C≤C₀/a² and 1+2κ≤K₀, the sufficient strict margin is b C₀ K₀ c²<1. C₀ may depend on c, so choosing c small is justified only after tracking that dependence. A cost proportional to 1/ω² can make this criterion vacuous.

## §1570. Alternative reversible time-strip updates

Partition time into an even number of consecutive strips of length l with N divisible by 2l. For each parity refresh the spatial links in its strips while retaining the opposite strips and the temporal connectors. Given that exterior the strips are independent. Let K_j for j=0,1 be any positive self-adjoint Markov contractions fixing functions of the respective exterior pointwise as operators. Examples are exact heat baths and reversible conditional sweeps followed by their adjoints. Let L_strip=2Id−K₀−K₁. Suppose its spectral projector below θ captures at most ρ<1 of the squared norm of each modulated test. Then

    θ(1−ρ) ‖F_N‖² ≤ ⟨F_N,L_strip F_N⟩.

For either parity the quadratic cost is bounded above by the full conditional variance since K_j is positive and fixes the exterior subspace. For one strip, predict each f(X_t) by A^r f at the nearer exterior slice at distance r. Use reversibility for backward prediction. Its limiting squared error is ≤rD(f) by 1−x^(2r)≤r(1−x²) on [0,1]. Cauchy on the l errors bounds the strip cost by l D(f) ∑_{j=1}^l min(j,l+1−j). Conditional independence permits summing over strips. After both parities and division by N the total limiting cost is at most floor((l+1)²/4) D(f). Thus the same spectral conclusion holds with

    b C replaced by floor((l+1)²/4)/[θ(1−ρ)].

The sum of the two exact parity updates commutes with translation by l. Choose ω_N l nonzero modulo 2π to exclude invariant obstructions under that translation. At l of order 1/a a fixed positive θ(1−ρ) would suffice with a suitable frequency margin. This reduces the needed rate while moving the difficulty to the strip overlap. Neither that overlap nor the single-frequency Wilson variance bound is proved. The frequency test removes precisely invariant obstructions and leaves the low nonzero-frequency response as a concrete target.


# §§1571–1572 | Vacuum centering and response on a shared edge

## §1571. Extending the two-plaquette test to larger β

Use §1560's open spatial geometry with stationary time, SU(2), and the normalized plaquette traces u,v. R=E[uv]/E[u²] and C=Cov(u,v)/Var(u) are the raw and centered equal-time Gram entries under the stationary vacuum. The control consists of disconnected squares, where C=0 exactly. Increasing β moves toward weaker bare coupling. The following are full open-geometry enclosures conditional on the analytical reduction.

| β | Disconnected R | Adjacent R | Adjacent C |
|---|---|---|---|
| 3 | [0.807424574950, 0.807424574962] | [0.810349082526, 0.810349119791] | [0.003122475969, 0.003122513234] |
| 4 | [0.908456649083, 0.908456658256] | [0.910648749853, 0.910679058927] | [0.003580098087, 0.003610407161] |

At β=4 the adjacent raw two-direction Gram Schur reduction R² exceeds 0.829, while C² is below 0.00001304. Yet the centered correlation increases strictly from β=2 through 3 and 4. Centring remains useful, and these samples do not support extrapolating a vanishing residual to large β.

## §1572. An independently measured pressure response

Keep the temporal coupling fixed at β and replace the spatial coupling by s in all spatial plaquettes, without s-dependent normalization. Write Λ₂ and Λ₁ for the full top transfer eigenvalues of the shared pair and one square. Differentiate the symmetric transfer with each spatial half weight. At simple positive top eigenvalues the derivative of the log is the vacuum mean of the spatial trace sum. Therefore at s=β the difference

    ∂_s log(Λ₂ / Λ₁²) = 2(E_adjacent[u] − E_single[u])

lies in [0.003753364852, 0.003753365962] at β=3 and [0.004571172577, 0.004571684826] at β=4. This compares the two physical geometries and probes interaction sensitivity. It is neither the discarded-state seam response E_v of §1553 nor an estimate of the mass gap. No claim of monotonicity between samples is made.

### Reproduction

Check.py adapts §§1547 and 1560, with Taylor degrees 38 and 42 respectively, and twice-spin through 6 (7 states single, 106 adjacent). For fast exact Haar integration expand t^k=∑ c_kr U_r(t) by the binomial difference in §1525. In the theta graph, conditioning jointly on the two normalized traces gives the conditional mean of U_r(w) as U_r(u)U_r(v)/(r+1) by independent conjugation. Thus the weighted triple moment of u^i v^j w^k reduces to ∑ c_kr A_ir A_jr/(r+1), with A_ir the one-link Haar integral of u^i U_r(u) against the normalized spatial Taylor factor. Distinct characters are orthonormal. All calculations deciding the intervals are rational.

Use §1560's trace and residual argument, replacing the stronger preliminary condition τ<2 by q>τ−1, where τ is the finite trace, q is the trial Rayleigh quotient and the top is ≥1. This suffices because the remainder has trace at most τ−1. The full transfer error b includes omitted spins and Taylor tails. Each bounded moment receives error a=4(10⁻²⁴+b/(2q−τ−b)). The pressure comparison uses error 2(a_single+a_adjacent). The normalized overlaps use 6a/(V−3a) with V the trial variance. The lines marked full and pressure in Check.log are outward rounded in trillionths. Floats are diagnostic only. There is no extrapolation to larger spatial volumes or a Lean verification of the analytic reduction.



# Computational Information Geometry V0.13
## Intrinsic computational charts, quadratic-refinement defects, and exact interface accounting

Research programme of Matt Wyatt | 14 December 2026

### Scope and main result

The objective is to recover useful computational coordinate systems rather than guess a witness or enumerate coordinate changes. Motivated by cross-frame transport in 360-degree JEPA, we build a deterministic algebraic atlas on explicitly described quadratic maps over F2. The compiler recovers the finest simultaneous input/output direct-sum decomposition of the polar tensor from dense coefficients alone. It then measures the linear defects of the quadratic refinement, either glues the primitive components by their exact output syndromes or merges precisely the components required for an independent direct sum. Affine and radical preprocessing extend the method to general quadratic maps; a standard quadratic lift includes all 3-CNF instances. The cost of chart discovery is polynomial. The remaining exact decision cost is bounded by the largest primitive block dimension and the largest gluing width in a supplied or computed order. No universal logarithmic bound on those widths is asserted.

The centroid/idempotent construction is established computational algebra, not a claimed discovery of a new general decomposition algorithm. Our specific synthesis uses it together with the quadratic-refinement defect, finite output gluing, the previous CIG resource ledger, and exact cross-view verification. The novelty of this combination has not been independently assessed. This is a deterministic, supervised-label-free mathematical analogue of cross-frame alignment, not a trained JEPA model or a reproduction of its neural experiments.

## 1. A coordinate-covariant interaction tensor

Let V=F2^n, W=F2^m, and Q:V->W be given by its explicit degree-at-most-two Boolean ANF. Write q(x)=Q(x)+Q(0). Its polarization is

    B(u,v)=q(u+v)+q(u)+q(v).

B is alternating bilinear (and symmetric in characteristic two). The constant and linear terms of Q disappear. For invertible A:V->V, D:W->W and translations b,c, define Q'(x)=D Q(Ax+b)+c. Direct expansion gives

    B'(u,v)=D B(Au,Av),
    q'(x)=D[q(Ax)+B(Ax,b)].

This is a chart transport identity. The two input arguments of B transform covariantly and the output transforms by D. Unlike a coordinate-dependent list of variable occurrences, this captures intrinsic second-order interaction directions.

## 2. Exact transport price of affine charts

Fix a bipartition V=V_L+V_R, and let U_A denote the permutation tensor mapping a basis state x to Ax+b. Its operator Schmidt rank is the matrix rank of its reshuffling into row index (x_L,y_L), column index (x_R,y_R). Over ANY coefficient field this rank is exactly

    rank_Schmidt(U_A)=2^(rank_F2 A_LR+rank_F2 A_RL).

Proof: the matrix entry is the indicator of

    y_L+A_LL x_L+b_L=A_LR x_R,
    y_R+A_RR x_R+b_R=A_RL x_L.

Give each row its pair of labels (y_L+A_LL x_L+b_L,A_RL x_L), and each column its pair (A_LR x_R,y_R+A_RR x_R+b_R). The entry is one precisely when the two pairs agree. The nonempty row classes have disjoint nonempty column supports, and the attainable common labels are exactly im A_LR times im A_RL. Each label gives a rank-one all-ones rectangle. This proves the rank. QED.

Put rho(A)=rank A_LR+rank A_RL. The two-site spectral price at distance ell is ell*rho(A). The rank of A_RL is dim V_L-dim(A V_L intersect V_L). The intersection dimension for A^-1 is the same, by applying A to A^-1 V_L intersect V_L. Analogously for the other block, so rho(A^-1)=rho(A). Composition obeys rho(AB)<=rho(A)+rho(B) by block multiplication/rank subadditivity, also by operator-Schmidt rank submultiplicativity.

For a nonzero compatibility tensor F and its transformed tensor F_A, the operator Schmidt decomposition gives rank F_A<=2^rho(A) rank F and conversely. Thus |log2 rank F_A-log2 rank F|<=rho(A). This accounts for cross-interface transport, not running time: a dense binary invertible linear transformation may have rho(A) linear in n yet be evaluable by O(n^2) bit operations. The two costs must not be subtracted without a justified conversion. A large one-time coordinate transport can be worthwhile because subsequent operations can be performed locally and the same chart reused.

## 3. Discovering the polar chart without hidden groups

For now assume B is full (its values span W) and has trivial common radical (B(u,v)=0 for every v implies u=0). Section 6 removes these restrictions for decision problems by exact preprocessing. Define the centroid

    Z(B)={(E,F): B(Eu,v)=B(u,Ev)=F B(u,v) for all u,v}.

The equations are linear in the entries of E and F. A finite basis of Z is obtained by Gaussian elimination on n^2+m^2 unknowns and at most n^2*m equations; symmetry of B makes the second condition follow from the first applied to reversed arguments. Both projections of Z into End(V) and End(W) are faithful by fullness and trivial radical.

Z is a commutative unital algebra with componentwise composition. To see closure and commutativity, let (E,F),(E',F') be in Z. Then

    B(EE'u,v)=F F' B(u,v)=B(E'u,Ev)=F' F B(u,v).

Fullness gives FF'=F'F. Applying the same identity to E'E and using trivial radical gives EE'=E'E. The displayed relation, together with symmetry, also proves closure under multiplication.

An idempotent e=(E,F) yields V=im E + ker E and W=im F + ker F, with direct sums. Cross-polar terms vanish because B(Eu,(I-E)v)=F(I-F)B(u,v)=0. The images of the within-block terms lie in their respective output components and span them. Conversely any direct-sum decomposition of B on input AND output gives exactly such orthogonal idempotent projectors. This is stricter than arbitrary simultaneous block-diagonalization of individual scalar forms with shared outputs.

In characteristic two the map z->z^2+z is F2-linear on the commutative centroid. Compute its kernel by squaring the basis elements, subtracting them, and solving a second linear system. The kernel is the Boolean algebra of all idempotents. Starting with the identity, for each basis idempotent e split each current piece f into ef and (1-e)f, dropping zero pieces. After processing the basis, no idempotent can split a remaining piece: each basis idempotent acts by zero or identity on it and hence every idempotent does. This gives a complete set of primitive orthogonal idempotents e_i=(E_i,F_i). It is unique up to order: two complete primitive systems refine each other by their products, which, by primitivity, are zero or the original pieces. There are at most min(n,m) nonzero primitive pieces. The algorithm is polynomial in n,m and input description, including all splitting, matrix products and basis extraction. No exponential enumeration of idempotents or coordinate matrices occurs.

Set V_i=im E_i, W_i=im F_i. The unordered projector system is equivariant under chart transport:

    E'_i=A^-1 E_i A,   F'_i=D F_i D^-1.

Indeed conjugation maps the entire centroid isomorphically and therefore transports its primitive idempotents. Input translations and output constants leave B unaffected. A chosen ordered basis of each image is not canonical, but the unordered subspaces and projectors are.

## 4. Linear refinement defects and exact gluing

The quadratic map is not determined by B alone. Write x=sum_i x_i, x_i in V_i. Since cross-polar interactions vanish,

    q(x)=sum_i q(x_i).

Each within-block normalized quadratic contribution q_i(x_i)=F_i q(x_i) maps into W_i. For i!=j the map

    L_ji:V_i->W_j,   L_ji(v)=F_j q(v)

is linear because F_j B(V_i,V_i)=0. Define L:V->W by summing those off-diagonal maps. This produces the exact accounting identity

    q(x)=sum_i q_i(x_i)+L x.

The entire discrepancy between the polar chart and the full quadratic map is linear. It can be computed on a basis of each V_i. Under affine input translations, the additional term B(Ax,b) is block-local, so it does not change these cross-block maps apart from the corresponding coordinate transports.

Construct the undirected graph with an edge i--j if L_ji or L_ij is nonzero. Merge polar components along its connected components. The resulting decomposition is the finest simultaneous input/output direct-sum decomposition of the normalized quadratic map itself within this framework. Proof: every direct decomposition of q gives a direct decomposition of B by polarization, hence must group the primitive polar pieces. For a grouping to respect q, all off-diagonal maps crossing between groups must vanish (evaluate on the corresponding single component). Conversely, if these maps vanish then q separates by the groups. Thus the connected components are exactly the minimal groups. This theorem deals with actual functional quadratic maps over F2, not homogeneous polynomials in characteristic zero.

But merging is not mandatory. To decide q(x)=t, retain the primitive chart and set S_i={q(v):v in V_i}, storing one original v for each value. Then

    q(x)=t iff t belongs to S_1+...+S_k.

This equality uses additive sums in W; the decision computation itself uses existential set union rather than signed cancellations. Let U_i=span S_i, obtainable without enumeration by q(v_a) and B(v_a,v_b) on a basis of V_i, since q(v_a+v_b)+q(v_a)+q(v_b)=B(v_a,v_b). Since 0 belongs to S_i, there is no affine offset inside the local sets. In a chosen order let P_j=sum_{i<=j} U_i and R_j=sum_{i>j} U_i. At cut j a partial output p can be retained only if p in P_j intersect (t+R_j). When nonempty this affine intersection has exactly 2^w_j points, with

    w_j=dim P_j + dim R_j - dim(P_j+R_j).

This is the same exact gluing rank law as V0.8 applied to the attainable output spans: unrestricted compatibility between the two span coordinates has rank 2^w_j over any field, because each viable prefix value selects its unique complementary suffix value. It need not be the rank of the restricted local-state tensor.

Enumerate each local block of dimension d_i once, keeping one witness per distinct output contribution. At each cut retain one partial original witness per viable output p. Add each local output, merge identical output values, and discard those outside t+R_j. The final table contains t iff the original system is feasible, and its attached witness reconstructs x. The induction is exact: all future dependence on a partial assignment is through its partial output; replacing it by a representative of that same output cannot change any future feasibility decision. Charge at most

    poly(N) [1+sum_i 2^d_i + sum_j 2^w_(j-1) |S_j|]

bit work and polynomial overhead times max_j 2^w_j storage plus the local tables. In particular T<=poly(N)*2^(d_max+w_max), with d_max=max_i d_i, w_max=max_j w_j. This is a conditional resource bound, not a universal polynomial bound. The code discovers paths by the defect graph, using a deterministic traversal. It does not claim to optimize width on general graphs. If the graph is a path and every directed cross-term has rank at most h, then a cut between consecutive vertices has common span supported only on the at most two interface output images (one in each direction), of dimension <=2h; with one-way coupling it is <=h. More explicitly, the prefix output span and suffix output span can overlap only in the two blocks at the boundary, and their intersection projected onto those blocks lies in the incoming cross-interface images. No full-rank assumption on individual local attainable sets is needed for this upper bound. The measured one-way path has h=1 and observed width exactly one.

## 5. What the algebraic accounting actually establishes

The two comparison ledgers are independent. The coordinate change has a computable spectral transport price rho(A), and the discovery cost is polynomial from solving the centroid equations, even if rho(A) is large. After chart discovery, local enumeration and gluing have separate charged parameters d_max,w_max. A useful chart pays for itself by making subsequent operations cheap, not because its transport has zero price. There is no justified identity equating either geometric price or rank with total algorithm runtime. This is the rigorous restricted version of the Stepanov/Alpoge motivation of comparing structural gain with cost and gluing shared information across lifts. It is not an importation of an arithmetic proof into complexity theory.

## 6. Strict affine/radical descent for general quadratic maps

The centroid discovery assumed fullness and nondegeneracy. A uniform polynomial preprocessing stage handles arbitrary explicit quadratic maps, preserving existence and witness reconstruction.

(a) Let W0=span B(V,V). If W0 is a proper subspace of W, project Q(x)=y to W/W0. This projected map is affine-linear. Solve the projected linear equations. If inconsistent, return UNSAT. Otherwise write their solution set as a+U, with U the image of a basis map from a smaller or equal dimensional binary space. Restrict Q to that affine space and retain only W0 coordinates of the equation. The other coordinates are satisfied identically. At least one output coordinate is removed. Reconstruct x=a+U z.

(b) When B has common radical R!=0, choose V=U+R. Because B(U,R)=0 and q|R is linear, Q(u+r)=Q(u)+q(r). Let I=q(R), a linear subspace. The equation is feasible iff Q(u)=y modulo I for some u in U. Project onto W/I and restrict to U. The number of input coordinates strictly decreases, even if I=0. Once a feasible u is obtained, solve q(r)=y+Q(u) by linear algebra and return u+r.

Repeat (a) and (b) until neither applies, a contradiction occurs, or no outputs remain. Each step decreases n+m, all intermediate coefficients remain quadratic, and the transformations and reconstruction maps have polynomial total encoded size. Coefficients in each new chart are obtained by evaluations at 0, standard basis vectors, and pairwise sums. Therefore the normalization is polynomial for an explicitly specified quadratic map, and a terminal nontrivial residual satisfies the hypotheses of Section 3. This preprocessing need not preserve the canonical coordinate choices across different views of degenerate maps: complements and pivot selections are arbitrary. Exact equivariance refers to the normalized nondegenerate polar and quadratic direct-sum projectors, not every intermediate choice in this preprocessing. The back maps preserve feasibility and recover valid witnesses, not necessarily every original assignment.

Every 3-CNF reduces uniformly to a quadratic instance: use one auxiliary bit u per clause, write a,b,c for the affine indicators of its literals being false, and require u+ab=0 and uc=0. Then the equations are feasible exactly when the original clause is satisfied, with a unique auxiliary value for each original assignment. Repeat for all clauses. This is a standard gate-lift encoding. Thus the solver accepts arbitrary 3-SAT, but the general decision complexity is governed by the residual chart and interface widths, and the reference code returns a budget status rather than an unsupported answer when its caps are exceeded.

## 7. Counterexample: intrinsic interaction can remain irreducible

For even n>=4 use Q_i(x)=x_i+x_i x_(i+1), with indices cyclic, and choose the alternating target y_i=1 at even indices and 0 at odd indices (zero-based indexing). Every even-index equation pins x_i=1 and x_(i+1)=0, so there is exactly one solution; the odd equations then hold. The polar output coordinates are the alternating edge forms on the cycle, so B is full and its radical is zero.

Suppose (E,F) is in the centroid. Self-adjointness of E with respect to each edge form {i,j} forces rows i,j of E to be supported on {i,j}, and forces E_ii=E_jj. For a direct verification, for a column index k outside {i,j}, evaluate B_edge(E e_k,e_i)=B_edge(e_k,E e_i)=0 and similarly at e_j. The two resulting entries of E vanish. Evaluating at e_i,e_j gives equality of diagonals. Every vertex has two different neighbors, so the support intersection reduces to that vertex; E is diagonal. Connectedness forces E to be scalar and fullness forces F to be the same scalar. Thus the centroid has no nontrivial idempotent and d_max=n. The preprocessing of Section 6 does not remove anything, since B was already full and nondegenerate. Invertible affine mixing of either domain or range cannot alter this obstruction.

This family is elementary to solve using the original equations. The theorem excludes a universal small-block guarantee for this atlas, not a polynomial-time algorithm for the family or for SAT. Nonlinear or other proof-theoretic charts could still help. The remaining P versus NP step would need a charged construction producing a different tractable chart, or a certified net descent when this chart is intrinsically irreducible. Neither the existence of a small latent description nor the polynomial cost of this particular chart discovery supplies that universal guarantee.

## 8. Experiments and reproduction

Run `python atlas.py` and `python preprocess.py` from this directory, using Python 3.10+ and standard library only. JSON files are from the executed seeded runs. No original coordinate basis, grouping of constraints, witness, or paired view is supplied to the compiler. Independent cross-view tests use known transport maps ONLY for scoring. Input generation mixes both the input and output spaces with random invertible binary matrices and adds translations, then expands the resulting map in the ordinary quadratic ANF. Timings are local wall-clock measurements, not standardized performance benchmarks. The compiler enumerates all small local blocks in the gluing mode and only enough local assignments to find a witness in the independent mode.

- 20 small mixed systems, including non-satisfiable cases, compared against exhaustive search; both independent-merged and interface-glued solvers tested. All recovered unordered chart projectors agreed exactly under known cross-view transports.
- 16, 32, and 48 input dimensions, respectively 4,8,12 hidden 4-variable components with one nondegenerate scalar quadratic per component. All charts recovered; the first two additionally checked in a second independently scrambled view. At 48 inputs, 1127 nonzero cross coefficient vectors out of 1128 possible, 12 outputs, 12 components, 22 local assignments examined (upper bound 192), and approximately 0.87 seconds charged to chart compilation in the recorded run. The ambient cube contains 2^48 points; it is not searched. These are structured controls.
- 48-dimensional one-way linearly coupled chain: 12 intrinsic polar components, 11 nonzero cross-block links, a single 48-dimensional component if forced to use a completely independent chart, but an automatically discovered path ordering with gluing width one. The exact solver examined 192 local assignments, made 90 state transitions, retained at most two output states, and recovered a verified original witness. Approximately 0.27 seconds chart discovery and 0.008 seconds gluing in the recorded run. All times include the reference code's checks except where separately listed; not an end-to-end comparison against optimized solvers.
- 175 small explicit operator-Schmidt matrix rank checks against the transport formula.
- 192 random general quadratic systems checked against exhaustive search (86 unsatisfiable), with 225 logged preprocessing actions including contradiction exits (102 linear output quotients, 41 radical fiber quotients, 82 linear contradictions).
- 41 lifted 3-CNF comparisons, including a deliberately unsatisfiable eight-clause formula. These small tests are correctness checks, not a hard-SAT performance result.
- An explicit 12-variable irreducible singleton control verified exhaustively, and a degenerate raw-input control checking that the raw centroid compiler refuses an unsupported input rather than reporting UNSAT.

Implementation details: integer bitmasks encode vectors and matrices; all arithmetic is exact. Polynomial preprocessing/centroid setup does not impose a general wall-clock or memory cap; enumeration and state tables have explicit budgets. The reference implementation is not optimized or hardened for untrusted input. No Lean verification or independent priority review has been performed. No neural model is trained, no external solver is invoked, and no P versus NP resolution is claimed.

## References and connection to earlier work

- 360-degree JEPA, *Latent Prediction Is All You Need*, https://deepcybo-physai.github.io/360-JEPA/ . Motivates same-information transport across different coordinate frames; our exact transport is a mathematical construction, not an experimental claim from that paper.
- James B. Wilson, *Finding direct product decompositions in polynomial time*, https://arxiv.org/abs/1005.0548 . Established use of bilinear maps and commutative algebra to find direct decompositions.
- Lishan Fang, Hua-Lin Huang, Lili Liao, *Simultaneous direct sum decompositions of several multivariate polynomials*, Linear Algebra and its Applications 724 (2025), 320–335, https://arxiv.org/abs/2503.01205 . Related center/idempotent approach for polynomial decompositions; our setting and explicit input/output polar centroid should not be conflated with their characteristic-dependent homogeneous-polynomial center.
- OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, November 24, 2026, supplied manuscript, Section 2. Two-site price and monotonicity. No assumption that price is computation time.
- CIG V0.8: affine-local gluing width; V0.9: predictive response compression; V0.10: shared core and reconstruction; V0.11–0.12: multiplicity comparison and tree-jet gluing. The present atlas addresses coordinate discovery without a supplied factor partition.

### Next focused research question

When the polar centroid is irreducible, attempt a certified nonlinear lift that changes its presentation while retaining a small gluing width and strictly decreasing an independently charged residual measure. Do not assume that introducing redundant gate coordinates makes the underlying constraint system easier. The cyclic singleton is a necessary negative control for any proposed universal chart-decomposition claim. A universal guarantee on polynomial-cost descent remains open.

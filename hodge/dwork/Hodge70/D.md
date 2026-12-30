# D. Splitting a residue functional by two adjacent multiplication tables

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

**1. Input and output.** Work over the complex numbers with exact periods. Let X=(F=0) be a smooth degree d≥3 hypersurface in projective (2m+1)-space with m≥1. In the ambient polynomial ring S put N=(m+1)(d−2), t=⌊(N−1)/2⌋. Let L be the degree-N residue functional of a nonzero primitive rational middle Hodge class. Write K_j for the kernel of its jth pairing S_j × S_{N−j} → C, and Q=S/K. Above N take K_j=S_j. This is a graded ideal and Q_j pairs perfectly with Q_{N−j}. By the residue comparison L kills the gradient ideal.

For each linear form x let M_x be multiplication from Q_t to Q_{t+1}. Solve the linear system

    E = { (P,R) | R M_x = M_x P for all coordinate variables x }.

This finite-dimensional algebra is commutative. Its primitive idempotents give a canonical unordered splitting of L into complex functionals. The construction uses only L and the coordinate multiplications. Individual functionals need not be rational Betti classes. Below we prove exact blind recovery including unordered, mixed-degree supports in a range where the ordinary moment base can be empty.

**2. Why splitting works without a mixture hypothesis.** R is determined by P since the images of the multiplications span Q_{t+1}. Define L_e(pq)=L(P[p]·[q]) for p of degree t and q of degree N−t, e=(P,R). For a monomial argument this is independent of which t variables enter p. Exchanging one variable amounts to comparing P[au]·v and P[av]·u in Q_{t+1}, which both equal R[auv] for u,v linear and deg a=t−1. Such exchanges connect all choices. This proves descent by linear extension, including for t=0 where the splitting is trivial. Since d−1≤N−t, the entire gradient generator can be put inside q, so L_e kills the gradient ideal.

For degree-t factors p,q and any remaining factor b of degree N−2t we have

    L(P[p]·[q]·[b]) = L([p]·P[q]·[b]).

All products of two endomorphism pairs also satisfy this identity. Moving the composite from left to right in one step and in two steps reverses the order. Perfect pairing and S_t S_{N−2t}=S_{N−t} imply commutativity. The map e↦L_e is injective by perfect pairing and sends the identity to L. Standard finite-dimensional commutative algebra therefore splits L into linearly independent pieces by the idempotents of the local factors. Compute these by joint generalized eigenspaces, or use a generic element whose distinct eigenvalues separate the local factors and the Chinese remainder theorem. Nilpotents alone do not supply a split. A finite-dimensional splitting has at most dim Q_t summands.

**3. Mixed complete intersections.** Let Z_i be distinct smooth integral middle-dimensional complete intersections contained in X. Write I_i=(f_i0,…,f_im), with generator degrees b_ij ≤ a=⌊(d−1)/2⌋. The degrees can vary within and between supports. Choose F=Σ f_ij g_ij for each i. The ideal J_i=(f_ij,g_ij) is Artinian complete intersection by smoothness and has socle degree N. As in H69 D §3, the [ordinary complete-intersection formula](https://arxiv.org/abs/1812.03964) and the determinant comparison identify each period L_i with a nonzero scalar times the perfect top trace of A_i=S/J_i. In particular its full annihilator is J_i.

Suppose L=Σ w_i L_i with all weights nonzero and the restriction

    S_t → ⊕_i (A_i)_t

surjective. This is a sufficient interpolation hypothesis, with numerical bounds below. Then E is exactly a product of r copies of C, and the split pieces are precisely the w_i L_i up to ordering. The construction requires neither the number of components nor their equations in advance.

Indeed surjectivity persists in higher degrees since the rings are standard graded and multiplication of a lift supported on one component preserves that support. Both t and t+1 have complementary degree ≥t. The perfect pairings on A_i and surjectivity on each side identify Q_t and Q_{t+1} with the corresponding direct sums, intertwining all M_x. We now rule out unwanted intertwiners.

**4. Downward Koszul argument.** For any target B=A_j and 1≤s≤t, a list v_l in B_s satisfying x_k v_l=x_l v_k for all coordinates has the form v_l=x_l v for a unique v in B_{s−1}. The cochain complex here is the transpose under perfect pairing of the ordinary coordinate Koszul chain complex on B. Its degree-one obstruction is dual to first homology in internal degree N−s+1. Indeed dualizing the terms B_{s−1}, B_s, B_{s+1} gives B_{N−s+1}, B_{N−s}, B_{N−s−1}, with wedge degrees 0,1,2. This homology is Tor₁^S(B,C), equal to the minimal generator space of J_j, concentrated in degrees ≤d−1. But N−s+1≥N−t+1>d−1. Uniqueness follows because the only socle degree is N.

Apply this to a block of an intertwiner from A_i to A_j in degrees s,s+1, initially s=t. For each u in (A_i)_{s−1} set v_l=P_s(x_l u). The compatibilities in degree s+1 give the required equalities. The unique v depends linearly on u and defines the next lower intertwiner. Descend to degree zero. All maps must thus arise from a single scalar on 1, since monomials span. A nonzero scalar forces the generators of I_i to vanish modulo J_j since a≤t+1. In these degrees J_j is just I_j, so Z_j⊂Z_i and equality follows by integrality and dimension. This eliminates every off-diagonal block and gives precisely scalars on the diagonal, including the trivial t=0 case. This proves §3.

**5. Checkable ranges.** If for each i and every j≠i the quotient S/(J_i+I_j) vanishes from degree u_ij on, then t≥max_i Σ_{j≠i}u_ij suffices. In degree u_ij every element of A_i lifts through I_j. Products of one such element per j, padded to t, span (A_i)_t and vanish on all other components. For disjoint supports one may use

    u_ij=1+Σ_l(b_il−1)+Σ_l(b_jl−1)

by the regular sequence formed by the combined defining equations. In particular disjoint planes work through r≤t+1=⌊(N+1)/2⌋. For two disjoint supports in dimension m=2 and d=8, one plane and one of type (1,2,3) require u=4≤t=8. Such a mixed example exists. Take the plane disjoint from a general smooth such surface by dimension. General degree-eight forms through both have no base point elsewhere by products. On either surface the normal partials span the conormal fibre after twisting, since the other surface has some defining equation nonzero there and the product degrees are ≤8. Vanishing of all three normal partials over a two-dimensional locus is avoided by general choice. Bertini handles the exterior.

For intersecting supports use actual u_ij or the following bound. Set c equal to intersection codimension in Z_i and b_i,min=min_l b_il, b_j,max=max_l b_jl. Use c general forms of degree b_j,max from I_j, cutting Z_i in codimension c by the base dimension. Use m+1−c general forms of degree d−b_i,min from the g_il ideal to avoid the residual locus, since these have no common zero on Z_i. Together with the f_il this is a regular sequence. Hence a valid u_ij is

    1+Σ_l(b_il−1)+c(b_j,max−1)+(m+1−c)(d−b_i,min−1).

The required surjectivity can hold beyond these bounds. Intersection in codimension one can spoil it. This method and H69 D apply in different ranges.

**6. Recognition on raw input and transfer.** For each split piece compute its annihilator through degree a. In §3 this generates precisely I_i, recovering the actual support. Without a mixture hypothesis test the resulting ideal for a smooth integral complete intersection on X. Compute complementary forms and check that all f,g annihilate the split functional by linear equations. The top piece of S/(f,g) has dimension one, so a passing piece is a multiple of the actual cycle functional. If all pieces pass, the residue comparison puts the original primitive class in the complex span of these rational cycles, hence in their rational span by scalar extension. Definiteness on primitive real Hodge classes then gives a nonzero pairing. If some pieces fail, check the pairing of the original class against each recovered cycle. An individual split term need not by itself guarantee a nonzero total pairing. One can also compute the rational orthogonal projection onto the recovered primitive classes using a basis and their intersection matrix.

More generally, for a smooth projective source Y of dimension n and rational type (p,p) class α, an available algebraic correspondence Γ of codimension n−p+m on Y×X can send α to the middle degree here. Subtract the hyperplane projection on X first. If a primitive detector z pairs nontrivially, the transpose correspondence sends z to an algebraic class of codimension n−p pairing nontrivially on Y, by projection formula. No universal source of such correspondences is asserted.

**7. Example where every ordinary degree fails.** In three coordinate pairs take the smooth sextic

    F=Σ_{j=0}² ∏_{λ=1}⁶ (x_j−λ y_j).

Each binary form has simple roots, so the gradients vanish simultaneously only at the affine origin. The six planes x_j=λ y_j for constant λ are disjoint. Take a full nonzero mixture of their periods. Here N=12 and t=5. On each plane A_i=C[y₀,y₁,y₂]/(y₀⁵,y₁⁵,y₂⁵), since division by the three linear factors restricts complementary forms to nonzero multiples of the indicated fifth powers. For degrees k≤4, the pairing kernel equals the forms vanishing on all six planes by surjectivity on the complementary side. Restrictions to x=λy have degree at most k in λ, so vanishing on all six forces vanishing on the entire one-parameter family of graph planes, including infinity by closure. Even intersecting this larger locus with X retains the locus Σ y_j⁶=0 for all slopes. For degrees ≥5 the gradient generators and their multiples already leave empty projective base. Thus no single ordinary kernel base gives the sought union.

The adjacent method recovers all six planes. D.py verifies the finite arithmetic over the field of 101 elements by restriction and sparse elimination. The degree-five and -six quotient dimensions are 108 and 114. Of the 36 ordered block pairs, exactly six have intertwiner dimension one and the other thirty have dimension zero. For each diagonal block the recovered kernel on linear forms is exactly the graph equations. The calculation uses the known restriction basis for the example. The general proof shows why arbitrary input bases give the same decomposition. No timing or numerical-stability claim is made.

**8. Failure of splitting and the next operation.** On the same sextic use two planes with slopes (1,1,1) and (2,1,1). They share a line. After absorbing the socle normalizations into nonzero weights w₁,w₂, the binary degree-four functional on the first pair is w₁ ev₁+w₂ ev₂. Its annihilator is generated by (x−y)(x−2y) and w₂(x−2y)⁴−w₁(x−y)⁴. These are coprime and kill the trace. Their complete-intersection quotient has socle degree four, which proves equality by perfect pairing. Together with x_j−y_j and y_j⁵ for j=1,2 this defines the full annihilator, again by the top pairing. Its generator degrees are ≤5. The same downward Koszul argument gives E=C, even though two algebraic terms are present. Here H60 D's envelope operation still works. The degree-one kernel sets x₁=y₁ and x₂=y₂, and restriction of F to that carrier splits the first binary block into all six planes. The original mixture is in their span.

These are written results using H69 D's external period comparison, with a finite test in D.py. No Lean, priority or universal completeness assertion. Reapplying a different operation works for the displayed failure. It remains open whether any productive operation is available when the end algebra is local and all available carriers fail.

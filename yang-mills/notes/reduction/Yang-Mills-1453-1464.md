# Yang–Mills 1453–1464 | What the measurements can detect

The synthesis and six branch notes use stationary positive-coupling SU(2) Wilson theory on a finite spatial torus. The central new distinction is between a full-rank detector at one cutoff and a detector with a uniform lower bound. The latter remains unresolved.

## A vector-field construction using several noncommuting patches

The scalar test obstruction in Audit.md motivates general tangent fields. Let V be the real centered neutral bridge space retained at threshold θ as in §1452. Let d be its dimension, n the number of spatial vertices and I the two-sided Fisher matrix. Write F for the restricted Fisher form and B = 1+3β. All operators here act at one fixed cutoff. Consider k opposite plaquette pairs from Comm.md, one per chosen root. Require that each pair's designated edges occur in no other chosen pair and that no plaquette contains two designated edges. The following paper construction gives a finite vector-test matrix K with

    0 ≤ F−K ≤ θ⁻¹ (B²ε)^k Id_V       for 0 < ε < 1/B².

The loss estimate is uniform in the dimension d. The construction uses the retained basis and the inverse Fisher matrix. It does not bound their computational costs or prove that F itself is bounded below uniformly.

### Simultaneous failure probability

Take opposite squares in the xy-plane as in Comm.md, with root spacings three in x,z and four in y. Use coordinates 0,h,...,h(floor(L/h)−1) for spacing h on a cycle of length L ≥ 5. The boxes of radius one are disjoint. Designated links run in the x direction at transverse offsets one on opposite sides of the root. For differing x coordinates the parallel links cannot lie in the same plaquette, and differing z coordinates give sufficient separation. With equal x,z, differing y coordinates now give transverse separation at least two. Thus one may use up to floor(L_x/3) floor(L_y/4) floor(L_z/3) patches.

Let Q_j be the commutator defects. Conditional on the spacetime exterior of all designated links, the designated quaternions are independent and each patch uses only its own pair. Comm.md implies that the probability all Q_j ≤ ε is at most (B²ε)^k. This bound persists after conditioning down to the two-sided bridge data Y, since Y omits the current spatial links.

### From a patch to tangent tests

At a good root the three imaginary quaternions Im U, Im V and Im U × Im V form a basis with determinant Q_j/2. They transform by a common rotation under a gauge change at the root. Parallel transport in the adjoint representation along a fixed tree gives a basis at each link origin. Identify tangent vectors with the Lie algebra by right translation. A seam flip changes transport by a central sign, invisible in the adjoint action. On Q_j ≥ ε/2 the inverse basis norm is at most a numerical constant times 1/ε by cofactors. This is a shared coordinate frame; the coefficient functions can still depend on the entire field.

Choose smooth 0≤s_j≤1 zero for Q_j≤ε/2 and one for Q_j≥ε. Put χ=1−∏(1−s_j). Its expansion as ∑ s_j ∏_{i<j}(1−s_i) selects valid frames smoothly. For an orthonormal basis v_l of V take the d fields

    X_l = χ I⁻¹ ∇v_l.

These are smooth at fixed cutoff and can be written in the transported frames on the indicated supports. The coefficient vectors are invariant by equivariance. Use measurements −div_π X_l with cost Gram G_ij = ∫ X_iᵀ I X_j dπ. Remove linear dependencies, or use the Moore–Penrose inverse. With T_ij = ∫ X_i·∇v_j dπ the optimized detector is K=T*G⁺T.

### Proof of the error estimate

For v in V, maximizing 2∫X·∇v − ∫Xᵀ I X over the test span gives K[v]. Completing the square bounds it above by F[v]. The trial X=χ I⁻¹∇v belongs to that span. Its deficit is ∫(1−χ)² ∇vᵀ I⁻¹∇v dπ. The pointwise score estimate in §1440 bounds the integrand without its mask by E[g(Y)² | X₀], where v=C* g and g=C H⁻¹v has squared norm at most ‖v‖²/θ. Integrating first over the failure event given Y gives the stated bound. Frame1464 verifies the scalar deficit and budget implications only.

In particular ε=1/(2B²) gives additive error 2^(−k)/θ. A logarithmic number of separated patches therefore suffices to make the **masking error** smaller than a prescribed multiple of the lattice spacing, if enough patches fit. The small denominator in the frame, long transport paths and global coefficient functions still need cost control. Full vector fields without the mask can recover F exactly. The patch result quantifies what is lost by excluding degeneracy of the chosen non-Abelian coordinates. It does not independently improve F.

## Strategic conclusion

Use the adaptive updates in Greedy.md to test candidate families against a well-defined ceiling. The next crucial step is a lower bound for economical measurements independent of the unknown Fisher inverse on the full configuration space. Alternatively establish the finite-interval visibility condition of Physical.md for the remaining weak directions. Neither has been proved. The continuum mass gap remains open.

## Verification

Fifteen Lean declarations in five modules cover selected implications. The Wilson estimates, analytic continuation and joint frame construction are on paper. From the project root with the existing compiled imports run bash YM1464/Env.sh Audit1464 Cover1464 Frame1464 Greedy1464 Physical1464 and python3 YM1464/CommCheck.py and python3 YM1464/PatchCheck.py. Historical backfill remains incomplete. The upstream rebuild remains paused.


# §§1453–54 | Finite polynomial detection and a conditioning ceiling

Paper arguments at a fixed finite spatial SU(2) cutoff, β>0, with the all-links-free two-sided bridge C and H=C* C of §1452. Write V for the real centered neutral invariant space retained at threshold θ in (0,1). The following test family is specified independently of physical eigenvectors.

## Which directions are invisible?

Let D be a finite-dimensional family of real scalar tests modulo constants. Write E(v)=∫|∇v|²dπ and use the vector-field inner product weighted by the two-sided Fisher matrix I. For v in V let u=I⁻¹∇v. The squared detection strength from §1452 is exactly

    vᵀ T* G⁻¹ T v = ‖Proj_{∇D} u‖²_I
                    = F(v) − dist_I(u,∇D)².

Here v on the left denotes orthonormal coordinates. Take a basis modulo constants before forming G. Indeed the cross-pairings are ⟨∇h,u⟩_I=∫∇h·∇v dπ. Thus the kernel consists exactly of v whose weighted Laplacian −Lv is orthogonal to all of D. For a singular generating list use its span and the Gram pseudoinverse.

Even with every scalar test the limiting ceiling is the gradient projection, which equals F(v) only if I⁻¹∇v is in the gradient closure. This constraint can matter. For instance on a flat two-torus with constant I=diag(1,2) and v=cos(x+y), the field has nonzero curl. This is a model example, not a Wilson counterexample. One remedy uses smooth vector fields Z with readings −div_π Z and cost ∫ZᵀIZ dπ. Integration by parts gives the same projection identity with span of fields in place of gradients. At fixed cutoff polynomial ambient fields projected onto sphere tangents and averaged equivariantly over gauge and seam symmetry are dense among invariant fields, by coordinate polynomial approximation, compactness and averaging. Hence the limiting vector-field ceiling is F itself. No uniform degree follows from density alone.

## Explicit finite polynomial certificate

Let m be the number of spatial links, n=4m, λ=3 exp(−6βm), t=1/[16 n(1+β)], q=exp(−t/2), M=2 exp(7βm)/√θ. Choose a nonnegative integer p satisfying

    √n M [6/(1−q)³]^n exp(−tp/2) ≤ √λ/2.

Take D to contain all coordinate monomials of degree at most p in each ambient variable, restricted to the product of unit quaternions and then averaged over gauge and spatial seam symmetries and centered. Then for the §1452 detection matrix on V,

    λ_min(T*G⁻¹T) ≥ λ/(18 β² m).

The degree p may be taken of order n(1+β)[βm+n log(n(1+β))+log(1/θ)+1]. The resulting generating list can be exponentially large. This proves finite full rank and only a very small positive floor. It does not prove order-a conditioning.

### Uniform extension of retained modes

Every unit v in V has v=C* g with g=C H⁻¹v and ‖g‖₂≤1/√θ. From §1440/Rigid.md, conditional on x the adjacent data Y have reference measure ν independent of x, tilted by exp(β x·W(Y)). Here W is the sum of the two transported neighboring configurations, with each quaternion block of norm at most two. Write Z₂(x) for the normalizing integral. For complex z in the product of Bernstein ellipses of parameter exp(t), each real coordinate has magnitude at most cosh(t)<1.1. Each real block therefore has norm ≤2.2. The real tilt at Re z compared with any physical x′ has unnormalized log difference ≤6.4βm. The normalized density ratio is ≤exp(12.8βm). Integrating the denominator law over physical x′ gives the same domination by the actual marginal law of Y. Cauchy–Schwarz gives E_{Re z}|g| ≤ exp(6.4βm)/√θ. Meanwhile |β Im z·W| ≤ 2βn sinh(t) ≤ 1/4. Therefore |Z₂(z)| ≥ Z₂(Re z)/2. The ratio of the integrals defining C* g is holomorphic there and has modulus bounded by M. All integrations are justified at fixed volume by bounded tilts and equivalence of the finite measures.

### Truncation and singular value

The tensor Chebyshev coefficients indexed by α≥0 have magnitude at most 2^n M exp(−t|α|₁), by applying the Laurent coefficient formula to z_i=(w_i+w_i⁻¹)/2 on the circles |w_i|=exp(t). On the cube each Chebyshev factor has modulus at most one, and its derivative has modulus at most the squared index, from the sine formula. For the tail outside the coordinate degree-p box split the exponential into halves. One contributes exp(−tp/2), and the remaining sum including a derivative factor is bounded by the product of n copies of ∑_{k≥0}(1+k²)q^k ≤ 3/(1−q)³. Projecting ambient gradients onto the sphere tangents can only reduce their norm. Averaging and centering therefore gives h in D with √E(h−v) ≤ √λ/2.

The spatial density relative to Haar is proportional to exp(S)Z₂(x). The spatial plaquette action S oscillates by at most 2βm since there are m spatial plaquettes. The remaining log normalizer oscillates by at most 4βm. The product unit-sphere Haar Poincaré gap is 3 by spherical harmonics and tensorization. Comparing maximum and minimum densities yields E(v) ≥ λ Var_π(v). Thus √E(h−v) ≤ √E(v)/2. This implies ∫∇h·∇v ≥ E(v)/2 and E(h) ≤ 9E(v)/4. The covariance bound I ≤ 2β²m Id of §1440 now gives the claimed floor by testing h in the detection quotient. The approximation may depend on v, but the finite generating family does not.

Independent rows can be selected from this list for rank alone. Arbitrary row deletion need not preserve the displayed conditioning bound. No novelty or continuum conclusion is asserted.


# §§1455–56 | A conditional noncommuting patch

Paper estimates in the stationary finite-spatial SU(2) Wilson theory with normalized trace τ and spatial periods at least five. Let U,V be two edge-disjoint plaquette holonomies based at a common vertex with a designated edge on each such that no plaquette contains both designated edges. For instance take the two opposite squares in the xy-plane at zero extending toward (+x,+y) and (−x,−y). Designate their x edges at y=1 and y=−1. Write B=1+3β. Conditional on the full spacetime exterior of the two designated edges, U,V are independent Haar tilts on the quaternion sphere with field norms at most 6β. Multiplication and inversion are orthogonal on this sphere. Put

    Q = 1−τ(UVU⁻¹V⁻¹) = 2 |Im U × Im V|².

For every ε≥0 the conditional probability of Q≤ε is at most min(1,B²ε). This vanishing small-ball estimate distinguishes the non-Abelian setting from commuting holonomies, where Q is identically zero.

## A two-plane bound

For a unit quaternion u with Haar tilt exp(h·u), put k=|h|. Its squared length s in any fixed two-plane has density bounded by 1+k/2. Indeed, under Haar the squared length is uniform and the two circle angles are independent uniform given s. This follows by normalizing four independent standard Gaussians. With p,q the lengths of the projections of h on the plane and complement, integrating the two exponentials over the angles by Taylor series gives unnormalized density

    ∑_{i,j≥0} (p²/4)^i (q²/4)^j s^i (1−s)^j / (i! j!)².

Each term normalized to integrate to one is a beta density bounded by i+j+1, since division by this number gives a binomial probability. Grouped by n=i+j the unnormalized masses are (k²/4)^n/[n!(n+1)!]. Thus the mixing mean of n equals (k/2) times the logarithmic derivative of the spherical normalizer with respect to k, at most k/2 since the derivative averages a coordinate bounded by one. This includes k=0 by continuity.

For a=|Im V|², project onto the plane in imaginary three-space perpendicular to an auxiliary uniform random axis. Given V, this projected squared length is a(1−z²), z uniform on [−1,1]. The small-ball probability divided by t at threshold t tends to 1/(2a) as t decreases to zero. The plane bound and Fatou therefore give E[1/a]≤2B under each conditional tilt. Now conditional on V, let s be the projection of U onto the imaginary plane perpendicular to Im V. Q=2as, so the same plane bound gives the claimed probability after averaging B ε/(2a).

## Consequences for physical and Fisher tests

Let P project onto exterior readings. For a unit slice function f, D(f)=1−‖Af‖² with A the one-step transfer. The exterior includes the next slice, hence ‖f−Pf‖²≤D(f). Multiplying by the indicator of Q≤ε and using the triangle inequality gives

    ‖1_{Q≤ε} f‖ ≤ B√ε + √D(f).

For an adaptive choice among M fixed patches, summing squared bounds is valid, but may lose a factor M. A cleaner simultaneous statement for the fraction of bad patches follows by averaging the squared bounds. For a unit vector with ‖1_{Q≤ε} f‖≥r, its loss is at least (r−B√ε)₊². In particular this rules out normalized slow modes supported on such a patch at ε=1/(4B²). It leaves modes spread across noncommuting configurations open.

The squared gradient of Q along the designated U link is 16a²s(1−s) by spherical projection. Given V and exterior, s lies between 1/(4B) and 1−1/(4B) with probability ≥1/2. Also a≥1/(2B) with probability ≥1/2 by projection on any imaginary two-plane. Thus E|∇_U Q|² ≥ 3/(16B³). For a sum h of centered defects with coefficients c_i, choose one such U link per pair absent from all other pairs. These gradient coordinates alone give

    E(h) ≥ 3 ∑ c_i²/(16 B³),
    F(h) ≥ 3 ∑ c_i²/[16 B³ (2+18β+72 C₂(1+β))]

using §1452 Fisher.md with degree two and at most eight links per term. These are coefficient bounds. They do not supply an upper covariance bound for h or prove stable detection of arbitrary neutral retained directions. In particular Q is itself a polynomial in traces of U,V,UV by the quaternion identity. It cannot distinguish two fields already agreeing on those three traces, although it can enlarge a linear test space.

CommCheck.py checks 6,400 scaled quaternion pairs, 861 beta-mixture coefficients and the designated-edge geometry on six periodic grids. The analytical estimates are not Lean formalized.


# §§1457–58 | Finite progress for weakest-direction refinement

Fix a d-dimensional real neutral retained space V with d positive, orthonormal in the slice law. Let W be the span of any fixed finite candidate family of smooth tests modulo constants, with cost inner product from §1452,

    (h,k)_W = ∫ ∇hᵀ I ∇k dπ.

Use positive coupling and remove dependent tests. Define the linear detector D by ⟨Dh,x⟩ = ⟨−Lh,x⟩ for x in V. Adjoints use the cost metric on W. The full detection matrix is K_* = DD* = T*G⁻¹T. For a selected subspace U of W the matrix is K = D P_U D*. Here P_U is cost-orthogonal projection. A new test h has residual r = h−P_U h. If r is nonzero put z = r/‖r‖_W. The increment is exactly ΔK = (Dz)(Dz)* by the orthogonal direct sum. For a single x this corresponds to maximizing 2cv−gc², with v = ⟨Dr,x⟩ and g = ‖r‖², at c=v/g.

## A stopping theorem with a dimension-only budget

Suppose λ_* = λ_min(K_*) > 0. Fix 0 < α < 1 and 0 < η ≤ 1. While the least eigenvalue e of K is below αλ_*, choose a unit vector x attaining e. Ask for a normalized residual z with

    |⟨Dz,x⟩|² ≥ η ‖(I−P_U)D*x‖².

Then starting from zero the procedure reaches K ≥ αλ_* Id after at most floor[d/(η(1−α))] successful additions. The bound does not involve λ_max(K_*)/λ_*.

Indeed k = ⟨x,K_*x⟩ ≥ λ_*, and the squared residual on the right before multiplying by η equals k−e. Use the potential w = tr(K_*⁻¹ K), between zero and d because 0 ≤ K ≤ K_*. Its increment p = ‖K_*^(−1/2) Dz‖² satisfies

    p k ≥ |⟨Dz,x⟩|² ≥ η(k−e) ≥ η(1−α) k.

Summing gives the budget. Even a repeated minimum eigenvalue causes no difficulty. Adding one test can leave the minimum unchanged, but the normalized trace must grow. With a certified lower bound ℓ ≤ λ_* the same budget reaches αℓ, and stopping can be tested on the current K alone.

## What the oracle costs

Allowing arbitrary combinations of the candidates, take r = (I−P_U)D*x, which realizes η=1. Starting from zero each new test lies in range D*, a space of dimension d. Continuing until K=K_* takes exactly d additions if one switches to a direction of positive remaining signal when the minimum direction is already exhausted. Computing D*x in an original basis solves a Gram system Gc=Tx. A single added test can therefore depend on every candidate. The number of tests is not an arithmetic, storage, or locality bound.

For individual primitive candidates, suppose the normalized residuals z_i obey ∑ p_i |(z_i,u)_W|² ≥ η ‖u‖² for u in (I−P_U)range D*, where the p_i form a probability distribution. Taking a maximizer provides the required oracle. Such an η cannot exceed the reciprocal of the dimension of that residual signal subspace, by tracing the inequality there. The progress theorem alone gives no uniform primitive-test oracle.

A second usable oracle searches before projection. If a unit h satisfies |⟨Dh,x⟩| ≥ γ√k with γ > √α, then |⟨D P_U h,x⟩| ≤ √e ≤ √α √k. The normalized residual thus captures at least (γ−√α)² k, and the trace increment is at least (γ−√α)². In particular α=1/4 and η=1/2 in the original residual rule require at most floor(8d/3) successful additions.

## Limitation and verification

For K_* = diag(1,ε²), even exact greedy refinement cannot beat ε² in the weakest direction. Uniform conditioning of the complete Wilson family at order a and controlled generation of the tests remain separate mathematical obligations. The theorem is finite-dimensional linear algebra and does not assume or establish a physical gap.

Greedy1464.lean checks the scalar quadratic comparison, bound on the old contribution, normalized trace increment and accumulation over a finite schedule. The Hilbert-space update and trace argument above are on paper.


# §§1459–60 | Spatial vector tests with additive costs across links

Paper argument on the compact product of round unit quaternion spheres with smooth positive stationary Wilson density π and β>0 as in YM1452/Fisher.md. Let I be the two-sided Fisher matrix, F the inverse-metric energy, divπ V = div V + ⟨∇log π,V⟩. Enlarge the scalar measurement family to all smooth tangent fields V with reading −divπ V. The pairing against a smooth f is ∫⟨∇f,V⟩dπ. If gauge or center invariance is required, average V over those symmetries. Against an invariant f this leaves the pairing unchanged and weakly reduces the cost by convexity and isometry. One may also work with the unaveraged Gram bound and average only the final reading.

## Local cost replacing the dense Fisher matrix

For arbitrary smooth V, with covariant derivatives and all norms in L²(π), define

    J(V) = ‖∇V‖² + (2+18β) ‖V‖².

Then

    ∫ Vᵀ I V dπ + ‖divπ V‖² ≤ J(V).

Indeed integrate the weighted divergence by parts against divπ V. Commuting derivatives on the vector field gives

    ‖divπ V‖² = ∫ [∑ᵢⱼ ∇ᵢVʲ ∇ⱼVⁱ + (Ric − Hess log π)(V,V)] dπ.

The cross term is at most ‖∇V‖² after integration. Insert the intrinsic Wilson identity I = Hess log π − Hess S + 2β diag(E[x_e·U_e|x]) of §1452, with U_e the transported neighboring link, Ric = 2g and |Hess S| ≤ 16β. This gives the displayed bound. No assumption of spatial independence occurs.

The product connection preserves each output-link tangent subbundle. Consequently J(∑ V_e) = ∑ J(V_e) whenever V_e takes values in the tangent space of link e only, even if each V_e depends on every input link. The true Fisher Gram need not be diagonal. J is an upper bound with exact orthogonality across output links.

## Refinement and lower bound

For each output link choose nested finite spans of vector tests, for example left-invariant generators times polynomial functions of links in increasing balls and increasing degrees. Orthogonalize increments in the inner product defining J, removing zero directions. This uses only the test fields, geometry and stationary law. Pool all resulting unit fields V_j across links. For a smooth unit f define

    a_j = ⟨f,−divπ V_j⟩,    B = ∑ a_j²,    V = ∑ a_j V_j.

Then J(V) = ⟨f,−divπ V⟩ = B. Thus ‖divπ V‖² ≥ B². Fisher Cauchy–Schwarz gives

    B² ≤ F(f) ∫ Vᵀ I V dπ ≤ F(f) (B−B²).

Hence B<1 and F(f) ≥ B/(1−B), including B=0. Each new orthogonalized test adds its squared pairing exactly to B. There is no prefactor growing with the number of links or scales. The Gram orthogonalization can itself be expensive.

On a finite retained neutral space with orthonormal basis u_i, set M_ji = ⟨u_i,−divπ V_j⟩. For b = λ_min(M* M), the restricted Fisher constant is at least b/(1−b). An order-a lower bound on b would suffice. This does not establish such a lower bound.

## Fixed-cutoff completeness

For each smooth centered nonconstant f, the limit of B over these dictionaries is at least ‖∇f‖⁴/J(∇f), by testing with ∇f. Indeed the frame coefficient functions of ∇f are smooth on the compact product, and are approximable with first derivatives by polynomials via smooth extension to a cube and Bernstein approximation. At each fixed finite lattice the balls eventually cover all links. Riesz representation of the pairing in the J norm gives this bound by taking the supremum over the increasing spans. On a finite-dimensional smooth centered retained space the lower bound has positive minimum on the unit sphere by connectedness and compactness. Nested continuity and compactness then give a finite full-rank family. This gives no control of the required radius, degree or smallest singular value along a continuum sequence. The outstanding estimate is quantitative coverage of the gradients in this weaker dual norm.

Cover1464.lean checks three scalar implications, including the sharpened bound. The geometric identity, approximation and frame construction remain on paper.


# §§1461–62 | Visibility on a single positive-time interval suffices

This paper criterion does not require a lower bound on every neutral detection eigenvalue. Use the centered neutral finite-spatial stationary SU(2) space of §1452. Choose a fixed bridge threshold θ in (0,1), and let R be its finite retained projection. On R let K be any positive detection matrix dominated in quadratic form by the restricted two-sided Fisher energy. It may change with cutoff but is fixed for the orbit test at each cutoff. Choose a common c>0. Define P to be the orthogonal projector onto eigenvectors of K below ca, including its full kernel. Extend P by zero outside R. At spacing a small enough that ca ≤ (1−θ)/θ, the symmetric lift of Recur.md in §1452 yields

    D(f) ≥ 2ca ‖(I−P)Af‖².

This needs no commutation. For any calibrated centered word w with uniformly bounded squared norm and x_j = ‖A^j w‖², b_j = ‖P A^j w‖² this gives

    x_{j+1} ≤ q x_j + (1−q)b_{j+1},    q = 1/(1+2ca).

If the b_j through step n are at most e, then x_n ≤ q^n(x₀−e)+e. More generally the excess over q^n x₀ is at most 2ca times the sum of those b_j.

## A finite interval diagnostic

It suffices to establish, for each word, on any one fixed interval 0<s<t<∞,

    a ∑_{s ≤ ja ≤ t} b_j → 0.

The interval can depend on the word. Equivalently this asks for vanishing overlap trace of P with the positive empirical operator a ∑ |A^j w⟩⟨A^j w| on that interval. In particular the condition holds automatically if P=0. It can also hold while the dimension of P diverges.

To see sufficiency, form the vector-valued analytic function F_a(z)=P A^(z/a) w on Re z>0 using spectral calculus and setting the multiplier at zero to zero. It is uniformly bounded there by the word norm. The derivative has norm at most ‖w‖/(e Re z), by maximizing x exp(−x Re z) on x≥0. Thus vanishing mesh mean-square forces uniform convergence to zero on every closed subinterval of (s,t). This convergence propagates to every compact positive real interval. Indeed if it failed at a sequence of points in such a compact interval, pair each F_a with a unit vector detecting its value at the offending point, complexifying if necessary. These scalar functions are uniformly bounded on the half-plane. Take a locally uniformly convergent subsequence by Montel and a convergent subsequence of the points. The limit vanishes on (s,t) and hence everywhere by the identity theorem, a contradiction. This is qualitative and gives no stable finite-precision analytic continuation estimate.

For fixed T>0 take n=floor(T/a). In the error sum up to n, j a < δ contributes at most 2cδ sup‖w‖². The rest vanishes for fixed δ>0. Send δ to zero. With calibrated correlations this gives

    ∫ exp(−2TE) dν_w(E) ≤ exp(−2cT) sup ‖w‖².

Only arbitrarily large fixed T are needed for the last display. Any positive mass on [0,c−ε] contradicts it as T increases. A fixed positive initial smoothing can supply bounded norms if its calibrated limiting weight is multiplication by a strictly positive exponential at every finite energy. A common c on a dense physical family with the required identification would then give the desired spectral exclusion. Center-neutrality of contractible words follows as in §1452. Density and calibration remain hypotheses.

## Why the orbit matters

Take a two-dimensional centered model with A=diag(exp(−a²),exp(−a)), P projecting onto (1,1)/√2, and w=(1,−1)/√2. Here Pw=0 although w has half its squared mass on the slow coordinate. This example illustrates rotation under propagation only, and does not satisfy the required loss bound at fixed c. Even with that bound, zero overlap at a single time need not suffice. Replace exp(−a²) by exp(−0.8a), and exp(−a) by exp(−2a). For c=1 the bound holds because A^(−2)−I dominates 2a diag(0.8,2), which dominates 2a(I−P) by the positive determinant 0.20 of their normalized difference. Yet the word still sees energy 0.8. The word can be adjusted to make the overlap vanish at any chosen positive time.

Physical1464.lean checks three scalar propagation steps. The interval theorem is on paper. The missing Wilson input is an estimate of the projected empirical trace, or an equivalent visibility bound. The detector must not be changed separately at each lag in the analytic argument.


# §§1463–64 | What the detection update can and cannot recover

Use a real test Hilbert space of vector fields. Write z for the Fisher-normalized gradient I^(−1/2)∇f and T for the synthesis map sending the coefficients of a test h to I^(1/2)∇h. Thus the matrix called T in §1452 is the pairing against these synthesized fields, rather than the synthesis map itself. For a normal-equation solution a, T a is the orthogonal fit p of z. The detected quadratic form is ⟨z,p⟩. The exact deficit is ‖z−p‖². For an additional test field residual w orthogonal to the old range, skip w=0. Otherwise the fit becomes

    p + ⟨z,w⟩ w / ‖w‖².

Pairing with any other signal y adds the bilinear rank-one term ⟨z,w⟩⟨y,w⟩/‖w‖². This proves monotonicity without matrix inversion or uniqueness of coefficients. Audit1464.lean checks the exact deficit, the enlarged normal equations and the bilinear update. The identification with differential fields uses the paper assumptions.

## Full scalar test access can still miss most of the energy

Take uniform probability on the flat two-torus with spatial information matrix I=diag(1,L), L≥1. Normalize f=√2 sin(x+y). Its full Fisher energy is 1+1/L. Even allowing every smooth periodic scalar h, the best detected quadratic form is only 4/(1+L). Indeed h₀=2f/(1+L) satisfies

    ∫ ∇h₀ · I ∇h = ∫ ∇f · ∇h

for every h by integration by parts, since both weighted and unweighted divergences reduce to −2f. Taking h=h₀ gives the detected value. The relative recovery is 4L/(1+L)², tending to zero while the underlying Fisher energy stays bounded below. No further scalar refinement helps. The obstruction is that I⁻¹∇f has nonzero curl for L>1. This example tests the variational method, without asserting an embedding in Wilson theory.

The exact full-energy recovery criterion is that I^(−1/2)∇f be in the closed span of allowed test fields. An alternative family uses general smooth vector fields X with cost ∫ X · I X and reading −div_π X. Then X=I⁻¹∇f attains the full bound in the smooth elliptic case, though it presupposes access to f and the inverse metric. A productive independent question is whether local Wilson vector fields can approximate these optimizers with uniform relative error.

## Two update controls

A rank-one addition to λ times the identity in dimension at least two leaves the minimum eigenvalue unchanged. A rank-one update also ignores test cost if the new field is incorrectly counted before orthogonalization. In the Euclidean plane tests e₁ and e₁+εe₂ span the whole plane for ε nonzero, but perturbations of size |ε| can destroy that fact. Certified inversion thus requires control of Gram conditioning or explicit residual error bounds. Exact monotonicity alone yields neither a stable numerical certificate nor a cutoff-uniform rate.

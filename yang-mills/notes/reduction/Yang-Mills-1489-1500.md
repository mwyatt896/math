# Yang–Mills §§1489–1500 | Near alignment across interaction orders

## Main result of the combined analysis

This paper argument uses the uniform moment and conditional variance bounds of §1480. It combines A and D without multiplying losses across orders. It bounds the number of nearly aligned directions, allowing cancellations across every order in a chosen family. It does not bound the worst principal angle independently of volume.

Use the stationary finite-spatial SU(2) Wilson model, even spatial periods ≥6, β>0 and the exposed grid of §1480. Take any downward closed family of subsets of the grid, omitting the empty set when counting. Let r_j be its number of size-j sets and r their sum. Let P denote the span of the centered square-free products of z_i=(1+6β)(1−t_i) on this family. Constants are excluded. Write Q for the centered spectral projector of A on [exp(−aE),1], x=1−exp(−2aE), D(f)=‖f‖²−‖Af‖². Put u=1/8192, M_j an upper bound for E z_i^(2j) from §1480, enlarged to at least one. Define

    B = ∑_{j=1}^K r_j (4/u)^j M_j.

For any orthonormal family f_l in P,

    ∑_l 1/D(f_l) ≤ B.

Consequently for the principal angles φ_l between P and the range of Q (include right angles for zero singular values),

    ∑_l 1/[x+(1−x) sin² φ_l] ≤ B.
    # {l : sin² φ_l ≤ t} ≤ [x+(1−x)t] B,    0≤t≤1.

The dimension of P is r by conditional independence and strictly positive variances. At fixed K the fraction bound is linear in the total error x+(1−x)t, uniformly in β and volume, on the specified grid. The coefficients grow rapidly in K.

## Proof by a random change of origin

Condition on the spacetime exterior of all exposed links. Write μ_i for the conditional means of z_i and σ_i² for their conditional variances. These readings are conditionally independent and σ_i²≥u. For a polynomial f in P expand in the formal variables Z about μ,

    f(Z) = d_∅ + ∑_S d_S ∏_{i∈S}(Z_i−μ_i).

The nonempty indices stay inside the family. For the actual readings conditional orthogonality and the inclusion of both adjacent records in the exterior give

    D(f) ≥ E Var(f | exterior) ≥ E ∑_S u^|S| d_S².

Now freeze μ and evaluate the polynomial identity on an independent copy of the whole slice. Write ψ_S(μ) for the product of the shifted readings centered under this fresh slice law with μ held fixed. Centering the identity gives f=∑ d_S ψ_S(μ) in the original centered Hilbert space for every such shift. Thus for unit f, by weighted Cauchy and averaging,

    1 ≤ D(f) E ∑_S u^(−|S|) |⟨f,ψ_S(μ)⟩|².

Apply Bessel to the same shifted products for all f_l. For |S|=j, centering decreases squared norm. Hölder across the j factors and conditional Jensen for μ_i give

    E ‖ψ_S(μ)‖² ≤ ∏_{i∈S} (E |z'_i−μ_i|^(2j))^(1/j) ≤ 4^j M_j.

This proves the reciprocal bound. For principal vectors use D(f_l)≤1−(1−x)‖Qf_l‖². No independence between the different shifts is required. The fresh slice separates Hilbert-space evaluation from the random coefficients.

## A constructive exceptional space and growth limit

Form the positive operator R on P by averaging the sum of rank-one operators ψ_S ⊗ ψ_S weighted by u^(−|S|). Its trace is ≤B. For any f,g in P the same argument yields |⟨f,g⟩|² ≤ D(f)⟨g,Rg⟩. Thus if Π selects R eigenvalues above L>0,

    rank Π ≤ B/L,       ‖(Id−Π) f‖² ≤ L D(f).

Take g=(Id−Π)f to see the second claim. This selects the exceptional space using conditional and stationary moments alone. For unit f with sin² angle to the slow space ≤t put ε=x+(1−x)t. At L=ε^(−1/2) the residual norm is ≤ε^(1/4) and the rank fraction ≤(B/r)√ε. The estimate can be vacuous at attainable parameters. It applies to near-slow vectors in P. Approximating arbitrary slow vectors by P remains open.

Since M_j may be taken proportional to 12^(2j)(2j)!, log(B/r)≤2K log K+O(K). If K≤c log(1/ε)/log log(1/ε) for fixed c<1/2, the nearly aligned fraction tends to zero as ε→0 even for these growing orders. To make both rank fraction and residual vanish throughout this regime choose L=√(B/(r ε)). This conclusion concerns a fraction only. Even one surviving direction may matter for the mass gap.

## Status

The following six notes give the branch arguments. D offers a separate estimate on the individual orthogonal order components. Mixed1500 checks the reciprocal and counting steps, with analytic hypotheses supplied. See backfill.csv for full proof boundaries. The local upstream rebuild remains paused.


# §§1489–1490 | Principal angles and a reciprocal sum rule

## §1489. Uniform separation on regular coefficients

Use the even spatial tori, stationary time, exposed grid and paper estimates of §§1479–1480. Fix k≥1. Let T take r coefficient entries to the corresponding centered products of k distinct scaled plaquette defects. Put G=T* T, P the orthogonal projection onto ran T, and γ=8192^(−k). The input estimates are

    γ‖c‖² ≤ ⟨Tc,(Id−H)Tc⟩ ≤ D(Tc),     tr G ≤ r M_k,

where A is the positive contractive transfer, H≥A² the two-sided conditional operator, and D(f)=‖f‖²−‖Af‖². In particular G≥γ Id. Work throughout on centered invariant observables.

Take Q to be the spectral projector of A on [exp(−aE),1] for finite E≥0, a>0. Set x=1−exp(−2aE). By the spectral theorem

    D(f) ≤ ‖f‖² − (1−x)‖Qf‖².

Hence for P_L the orthogonal projector onto the image by T of Gram eigenvalues ≤L, with L≥γ,

    ‖Q P_L‖² ≤ (1−γ/L)/(1−x).

At L=2M_k this applies to at least half of all coefficient directions. For x≤γ/(2L) the bound is at most 1−γ/(2L), independent of β and volume. The constant may be extremely small. Applied to §1476's original pair image, the unscaled estimate in §1479 gives the same formula with γ/L replaced by w²/4, which depends on β.

## §1490. All principal angles at once

Let cos φ_j be the r singular values of Q restricted to ran T, padding by zeros. For d_j=x+(1−x)sin²φ_j one has

    ∑_j γ/d_j ≤ tr G ≤ r M_k.

Indeed U=T G^(−1/2) is isometric. Choose orthonormal coefficient vectors b_j diagonalizing U* Q U in descending order. For f_j=U b_j the lower and upper estimates yield

    γ ⟨b_j,G⁻¹ b_j⟩ ≤ D(f_j) ≤ d_j.

Every d_j is positive. Cauchy gives ⟨b_j,G b_j⟩⟨b_j,G⁻¹ b_j⟩≥1 and summing proves the claim. Consequently, for 0≤t≤1,

    #{j : sin²φ_j ≤ t}/r ≤ M_k [x+(1−x)t]/γ.

At a zero right side the set is empty. This controls near-alignment simultaneously across scales. It does not give a uniform bound below one for the largest singular value. At a fixed t>0 the bound need not decay with a.

For any unit f∈ran T with ‖(Id−Q)f‖²≤t, its regular component obeys

    ‖P_L f‖² ≤ (L/γ)[x+(1−x)t].

This follows by lower bounding G⁻¹ on the regular spectral subspace in coefficient coordinates. In particular a unit slow vector within distance η<1 of ran T lies within η+√((L/γ)[x+(1−x)η²]) of the exceptional image. To see this normalize its projection onto ran T. The resulting unit vector has slow overlap at least √(1−η²), and the unnormalized projection has no larger regular component. Choosing L=γ/√d with d=x+(1−x)η²>0 gives error ≤η+d^(1/4) and exceptional dimension ≤r M_k √d/γ. No approximation of all slow vectors by the product space is assumed.

### Stability after auxiliary retention

Let R be a spectral projector of H with ‖(Id−R)P‖≤ε<1, as in §1480. For the angles of ran(RT) redefine d_j by the same formula. Then

    ∑_j γ/[d_j+ε²/(1−ε²)] ≤ tr(T* R T) ≤ r M_k.

For a unit right principal direction in the image, write it as Rf=RTc. The commuting H decomposition bounds γ‖c‖² by D(Rf)+‖(Id−R)f‖² ≤ d_j+ε²/(1−ε²). Use the isometry RT(T* R T)^(−1/2) in the preceding argument. On regular coefficients the sharper normalized separation follows from

    (γ/L)‖f‖² ≤ D(Rf)+‖(Id−R)f‖²,

so if γ/L>ε², replace γ/L in §1489's bound by (γ/L−ε²)/(1−ε²). This uses ‖Rf‖²=‖f‖²−‖(Id−R)f‖².

A1500.lean checks four scalar implications only. The spectral, trace, conditional variance and moment inputs are paper arguments. There is no conclusion here about a uniform gap.


# §§1491–1492 | Momentum and dimensional reduction of exceptional Gram directions

Paper proof under the even-torus assumptions and scaled plaquette moment bound of §1480. Keep the grid with step two in both plaquette directions and step one transverse to them. Set u=1/8192. Write d=1−exp(−2aE) for E>0. Use unitary discrete Fourier transforms and complex coefficients. The original lower bound D(f)≥u^k‖c‖² holds by summing the real and imaginary parts. Thus it also holds after restricting to any subdictionary. All momenta below are phases per indicated translation.

## 1491. An operator inequality for parallel layers

Use first the dictionary of centered products of k distinct scaled plaquettes lying in a common transverse layer. Include all such layers and all shapes within each layer. Let G₀ denote the coefficient Gram matrix within one layer, and G(p) the full Gram matrix on layer momentum p. Then

    G(p) ≤ L G₀,    G(p) ≤ G₀ / |sin(p/2)|  for p≠0,

where L is the transverse period. Both are quadratic form inequalities, including for coherent sums of arbitrary internal shapes.

Indeed, first take finite periodic time. In the transverse direction the one-step transfer T is positive self-adjoint. The spatial half-weights on the two sides multiply a kernel exp(β∑ x_e·y_e) on layer links. Its power series gives positivity and Haar gauge averaging inserts the commuting orthogonal gauge projection. T is compact with a continuous kernel. For any layer reading F from a coefficient vector b, the lag-r correlation is

    C_r = Tr(F* T^r F T^(L−r))/Tr(T^L),

where F is multiplication. In an eigenbasis this is a nonnegative sum of weights |F_ij|² times geometric sequences λ_i^r λ_j^(L−r), divided by the partition factor. Each sequence is monotone on r=0,…,L with the convention 0⁰=1. Its total variation is at most the sum of the two endpoints. Summing gives variation ≤2 C₀ because C_L=C₀. The traces converge by boundedness of F, compactness of the configuration space and the Hilbert–Schmidt kernel. By periodic summation by parts,

    |1−exp(ip)| |∑_{r=0}^{L−1} exp(ipr) C_r| ≤ 2 C₀.

The trivial bound uses |C_r|≤C₀. These imply the claims and pass to stationary time by the fixed-volume limit.

Consequently every nonzero slow vector in the dictionary of pure layer momentum p≠0 requires

    b* G₀ b / ‖b‖² ≥ u^k |sin(p/2)| / d.

The slow projection commutes with layer translation, so the conclusion applies separately to each nonzero Fourier component of any dictionary vector entirely in the slow subspace. With G₀ restricted to eigenvalues ≤R, such a component must obey |sin(p/2)|≤dR/u^k. At larger momentum the coefficient amplification must already be present within a single layer. The dimension of the slow intersection in that momentum is at most d Tr(G₀)/(u^k |sin(p/2)|) by summing over an orthonormal coefficient basis. This bound alone need not improve the global trace count. Its content is the location and within-layer structure of survivors.

## 1492. Block extension and a single-plaquette momentum exclusion

Let the lattice be tiled in a spatial direction by N≥3 consecutive slabs of width h. Take a reading F in one closed slab translated at step h. Denote by K the h-step transfer with F inserted, allowing dependence on the interior and boundary links. For r=1,…,N−1 the correlation is

    Tr(K* T^((r−1)h) K T^((N−r−1)h))/Tr(T^(Nh))

when the first insertion is reflected as well as conjugated. For an unreflected correlation replace K* by J, the transfer with the conjugate reading inserted in the original orientation. The geometric weights then have coefficients J_ji K_ij, which can have either sign or phase. At each endpoint r=1,N−1, the sum with absolute coefficients is ≤C₀. Indeed weighted Cauchy splits into the two traces with |J_ji|² and |K_ij|², each a pairing of a slab reading with its reflected conjugate across a boundary. Each normalized trace is ≤C₀ by ordinary Cauchy and reflection invariance. The variation over 1,…,N−1 is therefore ≤2C₀, and closing the path through r=0 costs at most 4C₀. Hence the slab Gram satisfies the same inequalities with 3/|sin(p/2)| replacing 1/|sin(p/2)|. The kernel representation follows by integrating the intermediate layers with fixed boundary data. Reversing the slab and conjugating the insertion gives the adjoint by Wilson reflection symmetry.

For k=1 apply the transverse estimate first. The remaining single-layer reading at fixed in-plane momenta is a translate sum of a column of plaquettes over width-two slabs. Apply the slab inequality to that column and then to its remaining row direction, again with step two. Each reduction uses the original expectation restricted to the remaining dictionary. Thus with N=(L_x/2,L_y/2,L_z) and m_i(p)=min(N_i, c_i/|sin(p_i/2)|), c=(3,3,1), taking m_i=N_i at zero phase,

    G(p_x,p_y,p_z) ≤ M₁ ∏ᵢ m_i(p).

Any slow vector in this single-plaquette dictionary has Fourier support only where ∏ᵢ |sin(p_i/2)| ≤ 9 M₁ d/u. In particular at least one lattice momentum approaches a coordinate plane at rate O(d^(1/3)). In the large-period limit the fraction of admissible phases is O(ε(1+|log ε|²)) for ε=9M₁d/u<1 by bounding the three normalized distances to zero by independent uniform coordinates and integrating their product sublevel set. More precisely |sin(p/2)|≥dist(p,2πℤ)/π, and the discrete grid adds at most ∑ᵢ 1/N_i by monotone one-dimensional counting in each variable. This identifies a restricted momentum geometry, without confining all three components near zero.

For k>1 the slab estimate applies to products contained within each translated slab. Products crossing several slabs are outside that dictionary. The result controls exact slow intersections and Gram forms. It does not exclude substantial low-energy projection of other readings, nor prove a uniform physical mass bound.


# §§1493–1494 | Quantitative grade bound for physical slow vectors

Paper argument in the finite spatial model of §1484. Let n=3V be the number of spatial links, v a unit centered invariant vector in the A band [exp(−aE),1], and g=∇v in left orthonormal coordinates. Let G=‖g‖₂>0 in π and set

    b=1+β,   J=log(e + β √(n(exp(2aE)−1))/G).

Then for an absolute C the ordinary mean grade of §1484 satisfies

    ∑_j j ‖Δ_j g‖₂² / G² ≤ C (n b⁴ + n² b² J²).

This estimates complexity with a logarithmic penalty for small gradients. The estimate has volume dependence and supplies no uniform slow-window bound. The proof also works with exp(2aE)−1 replaced by ‖A⁻¹v‖²−1. The estimate concerns polynomial grade, which overcounts the number of distinct links.

## 1493. Relative angular derivative estimate

Write v=A f using the band inverse. In the one-sided conditional law from §1436, for every fixed link and unit axis let R_z rotate that input by complex angle z. The analytic map z↦g(R_z X) takes values in the complexified field L²(π) in the strip |Im z|≤c/b. To see this, at the real input X'=R_Re z X use the forward law there as reference. The complex tilt is exp(β(R_z X−X')·V) on the rotated link with transported neighboring quaternion V. It differs from one by at most 1/2 uniformly for small c. Each left derivative of the numerator or denominator multiplies its integrand by a factor bounded by Cβ. Subtract the real conditional mean of f at X' before differentiating the ratio, treating the subtracted number as constant. The quotient rule therefore bounds the field norm pointwise by

    Cβ√n Var(f(X₁)|X₀=X')^(1/2).

Integration gives a squared variance contribution ‖f‖²−1 before the change of measure. The density ratio for one real rotation by t is ≤exp(6β|t|), by conditioning on the exterior and using the six touching plaquettes. These estimates justify analytic integration on compact substrips. Multiply the field by exp(−b²z²). Its norm on the real axis is at most C G by the same change of measure. On both strip boundaries its norm is at most Cβ√(n(‖f‖²−1)). Apply the three-lines inequality on each half-strip to arbitrary unit dual functionals. On |z|≤c/(2bJ) the damped field has norm ≤C G. Removing the damping there and using Cauchy's estimate yields, for each individual rotation generator X_l,

    ‖X_l² g‖₂ ≤ C b² J² G.

Here X_l differentiates each scalar left-frame coefficient. There is no derivative of a transported output frame.

## 1494. Polynomial smoothing with bounded accumulation

For integer L≥2 choose m=⌈100 b²⌉. On each link use normalized radial convolution T with Haar kernel proportional to

    [(1+cos r)/2]^m [sin(Lr/2)/sin(r/2)]^8,

where r is round distance from the identity. The bracket to power eight is the fourth power of a Fejér polynomial up to normalization. Hence convolution has polynomial degree ≤m+4L in its output link by the quaternion dot product formula.

For L≥√m the kernel has E[r² exp(6βr)]≤C/L². Indeed the Haar radial weight is proportional to sin²r. Integration up to 1/L gives normalizer ≥c L⁵. The numerator is bounded by C times the integral of r⁴ min(L,1/r)^8 since cos(r/2)^(2m) exp(6βr) is uniformly bounded by completing a Gaussian square. This integral is O(L³).

For any real rotation direction the slice density p along its circle has |p''|≤C b² p by differentiating the mixture of one-link exponential tilts. Taylor averaging opposite directions therefore gives Tp≤(1+C b²/L²)p. By Jensen and Haar symmetry, ‖T‖ on L²(π) is ≤exp(C b²/L²). Taylor averaging g itself with integral remainder, using the real rotation norm bound exp(3βr) and §1493, gives

    ‖(Id−T)g‖₂ ≤ C b² J² G/L².

Telescoping the product over n links thus gives relative error ≤C n b² J²/L² for L≥max(√m,b√n). The product has grade ≤n(m+4L)². For L≥max(m,b√n J), this is at most 25 n L². Take successive doublings of L from that starting point rounded up. The squared relative errors decrease with upper bound C·16^(−i) at doubling i, while grade budgets grow by four. Summing squared projection tails over all integer budgets, using the trivial bound one before the first budget, proves the claimed mean grade inequality.

In particular choosing L≥max(√m,C b√n J) for a sufficiently large absolute C already retains at least half the gradient norm squared at grade N=n(m+4L)². Thus K_N/F(v)≥λ/(2M_N) with §1484 constants. The estimate cannot rule out highly delocalized coherent dependence. Its n² cost arises from separately smoothing n links and summing n errors. Replacing the latter sum by a bound on the joint action of the angular generators, with control in the correlated law π, remains open.


# §§1495–1496 | Cross-order stability by Schur complements

Paper proof using §1480. Work on its even spatial tori with M exposed plaquettes, z_i=(1+6β)(1−t_i), u=1/8192 and uniform moment constants M_j. Set B=Id−A² and D(f)=⟨f,Bf⟩. Thus 0≤B≤Id. Let F_j(c) synthesize a centered combination of distinct square-free products of j readings, with r_j=binom(M,j) coefficients. Let U_j be the span of all centered products of orders 1 through j and U_0=0. Fix K≤M.

## 1495. A stable decomposition across regular orders

Use the ordinary spatial L² projection P onto U_{j−1} to form G_j=(Id−P)F_j separately at each order. Its coefficient Gram matrix R_j=G_j*G_j is the Schur complement of lower orders in the ordinary product Gram matrix. For every h in U_{j−1},

    D(G_j c + h) ≥ u^j ‖c‖².

Indeed D dominates the expected variance conditional on the full exterior of the exposed links. In the expansion in products of conditionally centered readings, the degree j terms retain coefficients c, independent of the lower-order correction. Orthogonality and the conditional variance floors prove the bound. This proves injectivity at each step, justifying ordinary Gram inversion inductively. In particular

    u^j Id ≤ R_j,       tr R_j ≤ tr(F_j* F_j) ≤ r_j M_j.

For arbitrary T_j≥1 keep only the R_j eigenvalues ≤u^j T_j. Write g_j=G_j c_j for any retained combination. Then

    D(∑ g_j) ≥ (∏ T_j)⁻¹ ∑ ‖g_j‖² ≥ (∏ T_j)⁻¹ ∑ D(g_j).

To prove this, omit zero terms and normalize the remaining g_j to unit vectors e_j. These vectors are orthonormal in ordinary L² by construction. Compress B to this ordered basis, one vector per active order. Each successive Schur pivot is the minimum D(e_j+h) over h in the span of preceding basis vectors. The preceding inequality gives a lower bound 1/T_j, proving invertibility at each stage. Thus the compressed determinant is at least the product of inverse active thresholds. Every eigenvalue is ≤1, so even the smallest eigenvalue is at least the determinant. Apply this to the coordinates ‖g_j‖. Omitting inactive factors only strengthens the stated estimate.

This choice of decomposition absorbs correlations with lower orders before testing for exceptional directions. The regularity test depends on the residual Gram matrices R_j. Their eigenvectors need not coincide with the raw fixed-order Gram eigenvectors.

## 1496. Counting nearly slow directions across all orders

Let Q project onto the A-window [exp(−aE),1]. For 0≤ρ≤1 set ε=1−exp(−2aE)(1−ρ). Every f with ‖(Id−Q)f‖²≤ρ ‖f‖² has D(f)≤ε ‖f‖². If ε∏ T_j<1, the regular direct sum above contains no such nonzero vector. Its codimension in U_K is bounded by

    ∑_{j=1}^K r_j M_j/(u^j T_j).

By dimension counting this bounds the number of squared singular values ≥1−ρ of Q restricted to U_K, with multiplicities. Indeed their right singular vectors span a space satisfying the leakage condition on every combination. For 0<ε≤1/2 choose every T_j=(2ε)^(−1/K). Dividing by dim U_K gives the fraction bound

    min(1, (2ε)^(1/K) max_{1≤j≤K} M_j/u^j).

At ε=0 take arbitrarily large finite thresholds. Alternatively one can discard all lower orders outright, obtaining the separate count bound ∑_{j<K} r_j + ε r_K M_K/u^K by varying the top threshold up to 1/ε from below. The latter can be sharper at large volume.

For an individual nonzero nearly slow f use its unique orthogonal decomposition f=∑G_j c_j. In the determinant proof take T_j=‖G_j c_j‖²/(u^j ‖c_j‖²) at active orders. Their product must be ≥1/ε, so some order has ratio ≥ε^(−1/K). This singles out a necessary source of amplification after regression against lower orders. It does not force the exceptional component to have a fixed fraction of total norm.

The counting theorem controls near-unit singular values at fixed K. It permits exceptional directions and substantial intermediate overlaps. The constants deteriorate with K. Extending to general Wilson observables or proving contraction uniformly in the continuum requires further arguments.


# §§1497–1498 | Fixed physical width via reflected covariance

## §1497. A bounded spectral-edge test

Work first at integer lattice times in the stationary Wilson setting of §1486. Put the centered word w at times T and T+τ, with τ>0 fixed, and form their difference d. For real slab readings X,Y supported on the same positive-time interval define

    [X,Y]_T = E[(ΘX)Y],

where Θ reflects about time zero. This form is positive semidefinite by reflection positivity. Indeed conditioning at the reflection slice gives the ordinary inner product of the two conditional predictions. Write C(t)=E[w(0)w(t)], C=C(2T)>0 and

    D=[d,d]_T=C(2T)−2C(2T+τ)+C(2T+2τ).

For any trial X put G=[X,X]_T and t=[X,d]_T. Then

    2t−G ≤ t²/G ≤ D ≤ C

when G>0, with zero quotient when G=0. The first inequality is optimization over trial scale and the second is Cauchy. One also has D−2t+G=[d−X,d−X]_T. Equality in both is attained by d. All slab widths can remain fixed in physical units. The cost is measuring the reflected Gram form between widely separated copies, which may require high relative precision.

In the calibrated limit suppose C(t)=∫exp(−tE)dν(E) for a nonzero positive measure on [0,∞), finite after positive time smoothing. Write b=inf supp ν. At fixed τ the ratio D/C is the expectation of h(E)=(1−exp(−τ E))² under the probability measure proportional to exp(−2TE)dν. It decreases to h(b). Monotonicity follows by further tilting by a decreasing function, whose covariance with h is nonpositive by the independent-copy formula. The limit follows since every interval [b,b+ε/2] has positive mass, which dominates the tail above b+ε exponentially after smoothing.

Thus a common r in (0,1) with 2t−G ≥ r C for arbitrarily large T for each member of a dense centered family gives

    b ≥ −log(1−√r)/τ

throughout that family, hence a gap by spectral projection continuity. Trial choice and tested times may vary by word. The converse holds for d at that threshold. Only convergence at the fixed physical lags involved in each inequality, including rounded times, is used before T tends to infinity. A single finite-T bound gives tilted spectral mass below e at most (1−r)/(1−h(e)), by h≤1. It does not exclude small nonzero low-energy mass.

## §1498. Combining weak detector responses without inverting their Gram matrix

For a dictionary X_i set G_ij=[X_i,X_j]_T and t_i=[X_i,d]_T. Ignore zero diagonals by positivity. Normalize each X_i by √G_ii and denote the resulting Gram matrix and response by R and s. Suppose the absolute row sums of R are ≤L. Then

    ∑ s_i² / L ≤ D.

Indeed take X equal to the sum of the normalized readings weighted by s_i/L. Its response is ∑s_i²/L, and its reflected cost is at most that quantity by the row bound and 2|xy|≤x²+y². Thus ∑s_i² ≥ L r C suffices irrespective of dictionary size. One may also use any upper spectral bound on R. More generally a trial with reflected squared residual ≤ε C loses at most ε in the normalized linear score from D/C. This gives an explicit tolerance for approximating a collective slab detector. For a finite calibrated word space, testing the corresponding quadratic form for all linear combinations gives the slowest visible edge on that space.

This replaces the growing width and exponential threshold of §1486 with a fixed-width, constant-threshold test. The normalized ratio still contains the spectral question. In particular neither correlation positivity nor a small row bound supplies the required independent lower estimate on the responses. No Wilson mass gap or uniform finite-cutoff contraction has been derived. E1500.lean checks the scalar reflection conversion, trial estimate, tilted tail conversion and residual implication only.


# §§1499–1500 | Dependency audit and sharper grade certificate

## §1499. Checks of §§1479–1480 and §§1483–1484

I found no circular use of a physical spectral gap under the stated assumptions. These are paper checks. In particular the infinite-time limit for the plaquette moment uses simplicity of the largest transfer eigenvalue at each fixed finite spatial torus and coupling. Its convergence rate is never required to be uniform.

* For §1479 expose the same links as §1431, conditioning on the full spacetime exterior. It includes the adjacent record, so conditioning can only reduce the mean variance. Since R is a spectral projection of H, the lost quadratic form of Id−H is at most the squared norm discarded. The threshold bound works since w≤1/8192 and B≥1 imply 9w²≤B². Commutation of R with A would be unjustified and is unnecessary.
* For §1480 take even periodic time lengths ≥6 in the limit so the two transverse cuts form a matching. On a cut along a plaquette direction, each inserted plaquette belongs to one half with shared boundary tangential links held fixed. On a transverse cut the gauge change depends only on the independent crossing links under product Haar, with the remaining Haar factors preserved. The crossing kernel becomes a product of positive definite dot-product exponentials. These checks rely on reflection symmetry and the normalized real SU(2) trace. They do not transfer automatically to arbitrary boundary conditions.
* With N spacetime vertices, the tree fixes N−1 of 4N links. The open rectangle supplies 3N+1 minus the number of wrap links in independent fresh-link factors. Each of four transverse spanning trees contributes its wrap count minus one, giving 3N−3 total. Reverse integration therefore leaves exponent (3/2)·4=6 in the partition ratio. The Nth root removes this factor at fixed β. The conversion z/12=(1−t)/12+β(1−t)/2 costs at most exp(1/6). The uniform variance 1/8192 for z follows from §1431. The resulting Gram trace estimate concerns the specified centered product family. It provides no eigenvector localization in coefficient space. At E=0 formulate the coefficient inequality without division, so the only possible vector in this intersection is zero.
* For §1483, in tilted measure use q²≤exp(2z)≤4q². Differentiating qh and subtracting h∇q costs at most 8(d+m)(d+m+2)+2B² on a level d. The adjacent terms charge at most B(2d−1) at d≥1, zero at d=0. Thus C=8(1+m)(3+m)+2B²+2B suffices with m=⌈2B⌉+1 and B=6β. Conditional projection minimizes squared distance separately for each exterior. The global approximation restricts to an admissible conditional one, giving the required direction of inequality even when different grades correlate after freezing variables. The nine color sums and the factor two for the connection give 18C. The connection's squared contribution is 2 before doubling, and the remaining 2+18β comes from §1459, giving 6+18β in all. This provides a sufficient cost certificate. It does not itself bound the gradient grade of a slow vector.

## §1500. Sharper finite cutoff from the same mean

Write a_n=‖Δ_n∇v‖² including grade zero, G=∑ a_n>0, and M_n=b+c n, with b=6+18β, c=18C. Assume ∑ n a_n ≤ L G. Set t=b+cL. At any integer cutoff N≥⌊2L+b/c⌋ the stage contains every grade with M_n≤2t. Then

    K_N ≥ ∑_{M_n≤2t} a_n/M_n ≥ G/t,
    K_N/F(v) ≥ λ/t.

Indeed the reciprocal tangent inequality with its negative part discarded is

    t² 1_{m≤2t} a/m ≥ 2ta − ma

for a≥0 and m>0. Below the cutoff the difference is a(t−m)²/m. Above it the right side is nonpositive. Sum and use ∑ M_n a_n≤tG. For an infinite series take finite sums of the tangent inequality before passing to the limit, justified by the assumed finite first moment. The last step uses λ F(v)≤G. Equivalently a threshold t with t≥∑ M_n a_n/G suffices even without an explicit L. This improves the factor from the half-mass estimate in §1484 with a possible extra b/c in the cutoff. Neither a uniform mean bound nor a positive continuum fraction follows.

F1500.lean proves the pointwise inequality, its finite-sum extension and the finite mean-to-gain implication. All three compile using only propext, Classical.choice and Quot.sound. The identification with Wilson costs, the infinite series limit and the dependencies above remain paper arguments.



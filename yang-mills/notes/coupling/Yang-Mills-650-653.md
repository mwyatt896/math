# When spatial averaging runs out of room

**Yang–Mills • Periodic Wilson time XXX • Operators 650–653**  
18 December 2026 · Research draft for review

## Main result

For the fundamental SU(2) Wilson model with equal spatial and temporal couplings, the local condition (O5) of Volume XXIX fails for **every integer stride** throughout
$$7/20\le\beta_s=\beta_t=\beta\le6.$$
Even arbitrarily large averaging regions cannot help. The constant test function already contradicts the inequality in every conditional law. At weaker couplings, three auxiliary updates strictly extend the range of the exact pointwise test. A final comparison keeps signed cross terms on boxes.

These results concern sufficient tests for the auxiliary dynamics. They give no upper bound on the physical mass gap. The isotropic interval does not cover a general anisotropic time refinement or the approach to arbitrarily large coupling.

### Setup

Use Volume XXIX, pp. 36–39 and 61–62. Work on sufficiently large periodic cubic tori (periods at least seven suffice for the local arguments), with an arbitrarily long even ring of anchors. Use raw temporal gauge, unit quaternions, Haar reference measure, spatial weight per face exp(β_s Re U_p) and temporal weight per edge exp(β_t x·y). Center a=(i,e) refreshes link e strictly between times (i−1)n and (i+1)n. Write P_a for conditional expectation off that block, h_a=I−P_a, H=Σ h_a.

Let c_ab be the exact maximal correlation of the exclusive variables of updates a,b given the exterior of their union. Larger admissible bounds only worsen the obstruction. Put D_a=Σ_{b∼a} c_ab. The neighbors are the two consecutive centers of that link and the twelve links sharing a face at the same center and at shifts ±1. Empty overlaps across links cost zero. In (O5) one chooses nonneighbors J of a and asks, conditionally off their union, for
$$ E[(1-D_a)u^2]+\sum_{b\in J}\|h_bu\|^2\ge\epsilon\|u\|^2 $$
for all u, with uniform ε>0. In particular E[D_a] must be strictly below one in every such conditional law up to null sets.

## 650 · A transverse coordinate at stride one

A unit quaternion z in a field h has density proportional to exp(h·z). Put t=|h|. Its mean is v(t)h and each transverse variance is v(t), by differentiating the mean perpendicular to h. The following bound will be used throughout.
$$v(t)\ge V(t)=1/(2+\sqrt{4+t^2}).$$
Indeed the normalizer is Σ_{k≥0}(t²/4)^k/(k!(k+1)!), by integrating the first coordinate with density 2√(1−s²)/π on [−1,1]. Normalize the series terms to probabilities of K. Differentiating and shifting the index gives v=E[1/(4+2K)] and 2E K=t²v. Jensen gives v≥1/(4+t²v), proving the claim including t=0.

At n=1 any interacting pair, after rotating one variable, has conditional density proportional to
$$\exp(A\cdot x+B\cdot y+\beta x\cdot y).$$
All other incident terms are linear. Quaternion multiplication by unit elements and inversion act orthogonally. The full field on either site has norm at most 6β from four spatial faces and two temporal edges. Take a unit vector perpendicular to both A and B. The two corresponding scalar coordinates X,Y are centered by simultaneous reflection. Since E[X|y]=βv(|A+βy|)Y, the covariance is at least βV(6β) Var Y. Interchanging the sites gives the same bound with Var X. Hence
$$D_a\ge14\beta V(6\beta)\ge1\quad(\beta\ge7/20).$$
The last inequality follows by squaring 14β−2≥√(4+36β²). This bound holds separately at each exterior, so it needs no compatibility argument between extremizing configurations.

## 651 · A score on an entire path

For n≥2 all 36 cross-link pairs in a row have nonempty time overlap. Fix one pair and one common time. Call the full paths X,Y and the two selected quaternions x,y, rotating y so the shared face has exponent βx·y. Hold the exterior fixed throughout. The other times can have different face rotations.

Let P_x=I−xxᵀ. For the four ambient basis vectors e_j, take the divergence of the tangent field P_x e_j with respect to the joint probability density at x. The resulting vector is
$$S=-3x+P_x h,$$
where h is the full field on x, independent of x with all other variables fixed. The divergence term follows from the spherical Laplacian of a linear coordinate on the unit 3-sphere. Integration by parts gives E[S|Y]=0. Also
$$E|S|^2=9+E|P_xh|^2=9+3E[x\cdot h]\le9+18\beta.$$
For the middle equality, integrate the weighted divergence of P_x h at fixed other variables.

Set f(X)=E[S|X]. Only βy in h depends on the other path at this site. Hence S−f=βP_x(y−E[y|X]). Taking its scalar product with y and using E[S|Y]=0 gives
$$-E[f\cdot(y-Ey)]=\beta E\,\mathrm{tr}(P_x\,\mathrm{Cov}(y|X)).$$
Condition further on all of Y except y. Each such one-site covariance dominates V(6β) times the projection perpendicular to its field, using rotational symmetry and nonnegative radial variance. For zero field choose any three-plane. Two three-planes in four dimensions share at least two directions. The conditional variance decomposition therefore bounds the trace on the right below by 2V(6β) before multiplying by β.

Apply maximal correlation componentwise to f and y, then Cauchy–Schwarz over components. Since E|y−Ey|²≤1 and E|f|²≤9+18β,
$$c_{ab}\ge\frac{2\beta V(6\beta)}{\sqrt{9+18\beta}},\qquad
D_a\ge\frac{72\beta}{(2+\sqrt{4+36\beta^2})\sqrt{9+18\beta}}.$$
This uses only one shared site, even for long paths. The discarded same-link terms are nonnegative.

**Interval check.** The reciprocal of the last lower bound is log-convex in log β. This follows from log-sum-exp convexity for each positive sum of powers, preservation under positive powers and products, and division by a monomial. Its maximum on the interval occurs at an endpoint. At 7/20 the denominator is below 4.9×4 and the numerator is 25.2. At 6 the denominator is below 39×11 and the numerator is 432. Thus D_a>1 throughout. With u=1 all projection costs vanish. This closes the proposed growing-neighborhood route for these parameters.

The same calculation for unequal couplings gives 36 times the pair lower bound 2β_s V(T)/√(9+3T), T=4β_s+2β_t, when n≥2. At stride one the row bound becomes (12β_s+2β_t)V(T). Small lower bounds yield no decision.

## 652 · Where three updates do improve the test

Take n=1, equal positive couplings and exact correlations. Suppress the index a. Write d=min D, M=max D over the finite neighborhood. These extrema exist by compactness and continuity of the normalized conditional integral operators. We have d>0 by 650.

Choose a to be the first-direction link at the origin and b its parallel neighbor at +y, using y,z for the other spatial axes. At the same time choose three first-direction links at 2y, y+z and y−z, denoted p,q,r. These are pairwise nonadjacent and are nonneighbors of a. Their conditional law given the rest is a product with positive density. Write J={p,q,r}.

**Strict averaging.** We claim m=max_external E[D | outside J] < M. Varying p changes only c_ab among all terms of D. Indeed among a and its neighbors only b shares a face with p. The pair law after rotation has fields A and B=K+βRp, with R orthogonal. Neither A nor the rotation of the shared face depends on p,q,r. Varying q,r changes K by the sum of two independently rotated radius-β spheres, whose image contains an open ball.

For fixed A the exact pair correlation c(A,B) cannot equal a positive constant c₀ on an open ball of B. Here are details. For joint Haar density w with marginals w₁,w₂ the centered conditional kernel on fixed Haar spaces is
$$T=w/\sqrt{w_1w_2}-\sqrt{w_1w_2}.$$
Its operator norm is c. Along a line of fields it is real analytic in Hilbert–Schmidt norm by positivity and compactness on finite parameter intervals. As |B| grows, y concentrates at B/|B| along a ray. The conditional densities of x given y are uniformly bounded above and away from zero and continuous in y. Consequently the integral of their squared deviations from w₁, divided by w₁ and averaged over y, tends to zero. This is the squared Hilbert–Schmidt norm of T.

On a line from the ball to a point with norm below c₀, put L=T* T/c₀². On that compact segment choose a fixed finite-rank orthogonal projection P so that QLQ has norm below 1/2 for Q=I−P. Such a P follows by a finite norm net of compact operators and finite-rank approximation. Invertibility of I−L is equivalent by block elimination to invertibility of its finite Schur complement on P. Its determinant is real analytic and would vanish on the initial subinterval by norm attainment, yet be nonzero at the far endpoint. This is impossible.

If D were constant over J for a fixed exterior, varying p would force c(A,B) to be constant on each sphere of centers K in an open ball. Nearby spheres intersect, forcing a common value on an open set. The contradiction proves nonconstancy for every exterior. Full support and compactness of the finite exterior now give m<M.

**Paying for concentration.** Put B₀=M−d and
$$r_*=(B_0-1+\sqrt{(B_0-1)^2+4(m-d)})/2.$$
Then (O5) holds with ε=1−d−r_* whenever this is positive. Indeed Σ h_b over J dominates I−E_J by commuting product projections. For Z=D−d in [0,B₀], the secant bound for 1/(1+r_*−Z) gives conditional expectation at most one by the defining quadratic. Weighted Cauchy–Schwarz yields E[Zu²]≤r_*E[u²]+Var(u) on the fiber. Here m>d by nonconstancy and r_*<B₀ since m<M. Thus ε>1−M.

In particular the improved margin is positive at M=1. At β=0, M=0, and at β=1 it exceeds one by 650. By continuity, at the infimum of the open set M>1 we have M=1, and there are nearby couplings with M>1 and ε>0. This proves a strict extension on the actual Wilson model, without locating its numerical width. All neighborhoods used here have fixed size independent of volume.

## 653 · Keep the signs inside a box

The next change is to delay the pairwise bound. Index centers by their starting spatial vertex, anchor index and orientation. For each translated L×L×L×L box of these four integer coordinates include all three orientations. Let H_B be the sum of its residual projections with the original boundary conditioning. Suppose uniformly on all boxes
$$H_B^2\ge\lambda_L H_B.$$
This is a gap above the full local kernel, which can include exterior functions. Use periods greater than 2L+4. Then
$$H^2\ge(\lambda_L-\Delta_L)H,$$
where for n=1, Δ_L=14/L−2/L² and for n≥2, Δ_L=62/L−30/L²+4/L³.

**Proof.** Sum the box squares and divide by L⁴. Each diagonal occurs once after normalization. Each unordered anticommutator has coefficient w equal to the fraction of boxes through one center that also contain the other. Commuting pairs have nonnegative anticommutator. For a missing fraction of a neighboring pair use {h_a,h_b}≥−h_a−h_b from positivity of the squared sum. This costs at most Σ_b(1−w_ab) per center over neighbors.

For each transverse axis the two parallel neighbors have one displaced coordinate each. The four perpendicular links start at displacements 0, e_i, −e_j, e_i−e_j relative to a link in direction i. A displacement in k coordinates costs 1−(1−1/L)^k. Thus the same-time spatial deficit S is 12/L−2/L². The two temporal neighbors add 2/L. For n≥2 add twice [12/L+(1−1/L)S] for shifted spatial neighbors. This yields the stated constants.

A positive margin gives the input to the projection sweep of Volume XXIX p. 39, with cost at most 38. In particular the conditional target at β=1, n=1, L=32 is λ₃₂>223/512. A full-box estimate at that size is expensive. The unresolved task is to certify a local gap above the deficit, or reduce the deficit using the actual boundary terms. The scalar obstruction does not carry over automatically because interior anticommutators retain their signs.

### Status and checks

These are proposed analytical proofs. The accompanying exact-arithmetic checks cover the endpoint inequalities, spatial geometry and box counts. They do not verify the functional analysis or establish a Wilson box gap. No continuum construction or Millennium result is claimed.

Source for notation and the prior tests: Yang-Mills-DCXL-DCXLIX-Wilson-Influences.pdf, pp. 36–39, 54–55 and 61–66. The Hamming mismatch obstruction on p. 55 is distinct from the conditional L² obstruction proved here.

# Compatible Wilson fields and physical observations

**Yang–Mills · Operators 731–766 · 19 December 2026**  
Research draft for review · SU(2) in the fundamental representation

## Principal results

The six parallel calculations in 731–760 address different obstructions. Sections 761–765 use the local fields consistently across the spatial and temporal comparisons. Section 766 combines the physical gauge average with a finite transfer calculation.

| Coefficients and setting | Result | Limitation |
|---|---|---|
| $0\le\beta_s,\beta_t\le0.600$ | Raw heat-bath sum gap at least **0.012** for every finite pinned subdomain, and physical energy **above 0.2819** in lattice time units on full finite spatial tori | Fixed lattice spacing. See 761–765. |
| $\beta_s=\beta_t=1$ | Scalar local gaps fail simultaneously on one configuration. All shared additive imaginary-coordinate tests there have a positive comparison after conditional normalization. | The normalizations are separate. See 731–735. |
| Unit coefficients | The contribution of opposite fields of length at least 4.90 costs below 0.030 of the energy after charging commuting terms. | The estimate leaves the other configurations. See 736–740. |
| Unit coefficients | Three one-sided bounds of 0.42 would suffice for positive energy. | Those three inputs remain unproved. See 741–745. |
| Unit time coefficient | Gauge averaging saves a positive score covariance and yields a finite-volume physical energy bound. | The energy bound deteriorates with volume. See 746–750. |
| Unit coefficients, even spatial periods at least four | A finite physical matrix gives relative error below **0.15%** on the normalized transfer gap in exact arithmetic. | Exponential dimension. The separation of its two leading eigenvalues in large volume remains unknown. See 751–755 and 766. |
| Local spatial observations | A negative spectral moment controls the entire spatial covariance sum. | The required large-coefficient observation estimate remains open. See 756–760. |

### Common conventions

In raw temporal gauge, variables are unit quaternions on positively oriented spatial links at each time. The log density relative to product Haar is the sum of $\beta_s\operatorname{Re}U_p$ over spatial faces and $\beta_t x\cdot y$ over consecutive copies of the same link. The sum generator is $H=\sum_i h_i$, with $h_i=I-Q_i$ and $Q_i$ conditional expectation given all other variables. Each site has rate one. A pin fixes a variable at an arbitrary value. The cubic spatial and time periods are at least four unless strengthened below.

Physical energy Δ is measured using the normalized positive Wilson transfer restricted to the gauge-invariant space, in the stationary vacuum at fixed finite spatial volume. Gauge invariance of the positive vacuum follows from uniqueness. Temporal-gauge statements about physical observations refer to the vacuum limit as in 679 and 719. We never identify all raw and gauge-averaged finite time rings. The operator H, the auxiliary sweep spectrum and the physical transfer are distinct.

Numbers reused across sections are local. In particular b denotes a physical block radius in the eight-history argument, a boundary coefficient with subscript in 741–745, and an upper Wilson coefficient in 761–765. The degree of a representation is twice the spin. All claimed analytical arguments are drafts. The accompanying program checks finite inequalities and incidence counts, without machine-verifying the analytical proofs.

## 731 · One exterior frustrates every square

Use the raw unit-coupling model on even space and time tori of periods at least four. An isolated pair can contribute to failure even with large nonzero fields. A single configuration makes the scalar comparison fail everywhere.

For each positively oriented spatial link put
$$b_i(x,t)=(-1)^{t+\sum_{j<i}x_j}.$$
Every plaquette product and every temporal scalar product is −1. Indeed advancing the base of direction j along i<j reverses its sign, whereas the reverse shift leaves the i-link unchanged. All signs reverse in one time step.

In each conditional problem keep the background on the exterior and write the free links as $U_e=-b_e V_e$. Each of the five incident factors other than the selected interaction now contributes $\Re V_e$. For a face in directions i<j the interior density is proportional to
$$\exp\{5\sum_{e=1}^4 \Re V_e-\Re(V_1V_2V_3^{-1}V_4^{-1})\}.$$
For a temporal bond it is proportional to $\exp\{5(\Re V_1+\Re V_2)-V_1\cdot V_2\}$. This realizes the two kinds of conditional laws simultaneously, without assigning one independent exterior per face.

## 732 · The scalar comparison loses even with compatible fields

For a set C write $H_C$ for the sum of its single-site heat-bath residual projections in the conditional law, and $E_C(F)=\langle F,H_C F\rangle$. Let $g_C$ be the largest scalar with $\|H_C F\|^2\ge g_C E_C(F)$ for every F. This equals the ordinary sum gap by the spectral theorem. The face trial of 723 gives $g_p<0.795$ after inversion of the last two variables. The temporal pair has maximal correlation at least $v_4(6)>0.12$, using one imaginary coordinate and conditioning on the other link. Here $v_4(t)$ is mean resultant length divided by field length for a unit quaternion tilted by a linear field of length t. Indeed $E[\Im V_1\mid V_2]=-v_4(|5-V_2|)\Im V_2$, and $v_4$ decreases with $v_4(6)\ge1/(2+\sqrt{40})$. Thus $g_{\rm bond}<0.88$ by the two-projection formula.

In the full law each site belongs to four faces and two bonds. Each interacting pair occurs once. The sum of their operator squares minus five copies of H equals $H^2$ after adding the omitted noninteracting anticommutators, which are nonnegative. At every site the scalar row from these local gaps is bounded above by
$$4(0.795)+2(0.88)-5=-0.06.$$
The strict trial bounds persist on an open neighborhood of positive probability at each finite size. This defeats a pointwise positive row requirement. It says nothing about the integrated operator inequality until one accounts for the functions realizing the local tests.

## 733 · Keep one set of imaginary-coordinate coefficients

There is an explicit difference between simultaneous adverse fields and simultaneous adverse readings. Give every link a single vector $u_e\in\mathbb R^3$ and use $F_C=\sum_{e\in C}u_e\cdot\Im V_e$ for every face and bond containing it. Let $D_C$ be the expected single-site conditional variance of one imaginary coordinate in the C-law. It is independent of site and direction within each law by its symmetries. Then $E_C(F_C)=D_C\sum_{e\in C}|u_e|^2$.

Define the following comparison of these conditional tests, in which the normalization makes their diagonal energy weights agree:
$$\mathcal R(u)=\sum_{C\text{ face or bond}}\frac{\|H_C F_C\|^2}{D_C}-5\sum_e |u_e|^2.$$
Here and below the norm for each C is in its own law. We will show $\mathcal R(u)\ge0.016\sum_e|u_e|^2$ at the background of 731. This is a restricted quadratic comparison. The normalizations and the restriction to additive imaginary coordinates are part of its definition.

Let $K_C$ denote the covariance matrix of these coordinates. The vector of inner products of $H_C F_C$ with the coordinates is $D_C u_C$ since the residual at each site kills every other coordinate. Orthogonal projection onto their span therefore gives
$$\|H_C F_C\|^2/D_C\ge D_C u_C^T K_C^{-1}u_C.$$
All covariance matrices here are positive definite by full support. For a bond write v for the one-axis variance and $-c$ for the cross covariance. With $w=v_4(|5-V_2|)$ and $X$ the matching coordinate of $V_2$, one has $c=E[wX^2]$, $D_C=E[(1-w^2)X^2]$. Thus $D_C/(v+c)\ge1-v_4(4)>0.835$.

## 734 · Separate the oriented mode of the square

On the face the covariance matrix on the four sites for each axis is
$$K=(v-c)I+c ss^T,\qquad s=(1,1,-1,-1)^T.$$
The three axes decouple by common quaternion conjugation. The signs arise from inversion. Inverting the last two variables recovers the conditional character calculation of 723. To recall its numerical inputs, let
$$a_k(t)=\sum_{j\ge0}\frac{(t/2)^{k-1+2j}}{j!(j+k)!},\quad w_k=(-1)^{k-1}k^2 a_k(1)a_k(5)^4.$$
Write $Z=\sum w_k$, $L=\sum w_k[k-1+5a_{k+1}(5)/a_k(5)]$, and $Q=\sum w_k(k^2-1)/3$. Then $v=(L-Q)/(25Z)$ and $c=-Q/(25Z)$. Indeed an imaginary tilt $h_i$ along one axis changes the central coefficient at site i to $a_k(\sqrt{25+h_i^2})$ and inserts the normalized character $\sin(k\theta)/(k\sin\theta)$ with $\theta=\sum_i\arctan(h_i/5)$ in the product. Differentiating twice gives these moments. The enclosures in 723 are $7652<Z<7653$, $26699<L<26700$, $-2309<Q<-2308$.

Given the other three sites the remaining field is 5 minus a unit quaternion of real part z, up to conjugation or inversion. Its imaginary part has squared length $1-z^2$. By rotation invariance the squared norm of the predictor of one imaginary coordinate is at most
$$\max_{-1\le z\le1}(1-z^2)v_4(\sqrt{26-10z})^2/3<0.0069.$$
For reproducibility, the following rational instructions check this bound and the bond constant. The recurrence $1/v_d(t)=d+t^2v_{d+2}(t)$ with $v_{30}\ge0$ gives an upper bound after 13 inversions.

```python
from fractions import Fraction as F
def upper(s):
    x = F(0)
    for j in range(28, 3, -2):
        x = 1/(j + s*x)
    return x
assert upper(F(16)) < F(165,1000)
for i in range(-32,32):
    l,r = F(i,32),F(i+1,32)
    assert (1-min(l*l,r*r))*upper(26-10*r)**2/3 < F(69,10000)
v0,v1 = F(29007,25*7653),F(29009,25*7652)
c0,c1 = F(2308,25*7653),F(2309,25*7652)
D = v0-F(69,10000)
assert D/(v1+3*c1) > F(770,1000)
assert D/(v1-c0) > F(1036,1000)
```

Consequently $D_C\ge v-0.0069$. The projected comparison has coefficient at least 0.770 on the oriented component along s, and at least 1.036 on its orthogonal complement.

## 735 · What overlap recovers

Define $du$ on each spatial face by its signed sum of coefficients in the boundary orientation. At each time, Fourier transformation in the three spatial coordinates gives
$$\sum_p |(du)_p|^2\le12\sum_e|u_e|^2.$$
Indeed at frequency k the curl is exterior multiplication by the vector with entries $e^{ik_j}-1$. Its squared norm is bounded by the sum of their squared magnitudes, at most 12. This applies componentwise to the three imaginary directions. The bound is attained at the spatial alternating frequency with coefficient vector perpendicular to $(1,1,1)$.

Write $N=\sum_e|u_e|^2$. The total squared projection onto the oriented face components is $\sum_p |(du)_p|^2/4\le3N$, whereas total face weight is $4N$. At least a quarter of that weight must use the larger coefficient. The temporal bonds have total weight $2N$. We obtain
$$\mathcal R(u)\ge [3(0.770)+1.036+2(0.835)-5]N=0.016N.$$

Thus the very background defeating the scalar row has a strictly positive comparison for every shared linear tangent test with the stated weights. To pass to 722 or 730 requires control for general functions in one common Gibbs norm, including changes of field, radial coordinates and nonlinear conditional predictions. A collection of separate conditional minima cannot supply that conclusion.

## 736 · What the staggered field tests

Take unit coefficients, spatial and temporal periods at least five, raw temporal gauge and the full product of SU(2) links with the Wilson weight of 721. Use the inner product of this joint law. Write $h_i$ for the single-link conditional residual, $H=\sum_i h_i$, and $H_B=\sum_{i\in B}h_i$ on a spatial square or a temporal pair. Each site lies in four squares and two pairs. Given the exterior of $B$, write $d_B$ for one minus its conditional sum gap. One-coordinate readings show $d_B\ge0$. The pair comparison of 721 and a sum over the six pairs of a square give respectively $d_B\le1/4,3/4$. Indeed each pair costs at most $1/4$ times its two energies in the square of the sum.

On even periods take the central values $U_k(x,t)=(-1)^{t+\sum_{a<k}x_a}$. Every spatial square and temporal product is negative. Relative to the negative of each actual link, the five external contributions to every block field point to the identity. Thus all faces simultaneously realize the law in 723, and each time pair has density proportional to $\exp(5\operatorname{Re}U+5\operatorname{Re}V-\operatorname{Re}(UV))$ after orientation. For the pair, conditional expectation of the first imaginary coordinate of $U$ given $V$ equals $v_4(|5-\bar V|)$ times the corresponding coordinate of $V$. The variances agree. Hence the correlation is at least $v_4(6)>0.12$ by the spherical series in 724. Testing the sum of the two centered unit readings and predicting each linearly from the other gives $d_B\ge0.12$. In particular $\sum_{B\ni i}d_B>4(0.205)+2(0.12)=1.06$ at every site, with strict failure of the unit row test on an open neighborhood by continuity of trial bounds. The issue is whether one global reading can concentrate its residuals there at low cost.

## 737 · Keep the commuting terms

Call two distinct sites distant if no square or temporal pair contains them both. Then $h_i,h_j$ commute. Each interacting pair is in just one block. Expanding and applying the conditional block gaps gives, for every real square-integrable $f$,
$$
\|Hf\|^2\ge\langle f,Hf\rangle
 -\sum_i\sum_{B\ni i}\mathbb E[d_B |h_i f|^2]
 +\sum_i\sum_{j\text{ distant from }i}\|h_j h_i f\|^2 .
$$
The final sum is ordered. Each incidence $(i,B)$ will use a disjoint share of the inner sum for its own $i$.

Let $b$ be the opposite parallel link in a square or the other end of a temporal pair. Its exterior field $F_{b,B}$ is the sum of five unit quaternions, each from a spatial staple or a temporal neighbor. Set $A_{iB}=\{|F_{b,B}|\ge5-\delta\}$ for $0<\delta<1/2$. A high field at this one link suffices for the charge below. Requiring all fields of a block to be high would discard fewer incidences.

## 738 · Four independent updates per incidence

Translate and permute axes so $i$ is the positive $x$ link at the origin at time zero. Denote transverse directions by $u\in\{y,z,-y,-z\}$ and take $v$ immediately after $u$ in this cyclic order. For the square toward $u$, the opposite link is based at $u$. Select the following four $x$ links, listing base and time:
$$
(2u,0),\quad(u+v,0),\quad(u,1),\quad(u,-1).
$$
They supply one factor each in four distinct terms of $F_{b,B}$. For the time pair toward $s=\pm1$, select the $x$ link at $(0,2s)$, and at time $s$ the two $y$ edges leaving the origin in opposite directions together with the positive $z$ edge leaving the other endpoint of $i$. A negatively traversed edge denotes its underlying positive link. These supply the remaining temporal neighbor and three different spatial staples.

All 24 selected sites for fixed $i$ are distinct and distant from $i$. In each quadruple no pair interacts. For the spatial choices the two same-time transverse positions differ by $u-v$, and the two other links are separated by two time steps. For the temporal choices the collinear edges share no face, and the $z$ edge sits at a different $x$ coordinate from both $y$ edges. Independence between quadruples is unnecessary.

Condition on the complement of one quadruple $J$. Its law is a product of four spherical tilts of field length at most six. Each selected variable contributes to exactly one of the five terms, up to an orthogonal transformation fixed by that complement. This follows also directly from the listed positions. Thus $F_{b,B}=e+\sum_{k=1}^4 X_k$ for a fixed unit $e$ and independent unit vectors of density at most $e^6/Z_4(6)<20$ relative to normalized sphere measure (here the exponential denotes Euler's number). The density bound follows since $\exp(t)/Z_4(t)$ is increasing, $Z_4(6)>20.4$ from the first eight terms and $\exp(6)<404$.

## 739 · The volume of simultaneous alignment

On $A_{iB}$ each $|e+X_k|\ge2-\delta$, hence $e\cdot X_k\ge1-2\delta$. Project onto the perpendicular three-space, obtaining coordinates $z_k$ on the upper hemisphere. The sum of all pairwise squared distances among the five unit vectors is $25-|F_{b,B}|^2$. Projection can only decrease it, so
$$
5\sum_k |z_k|^2-\left|\sum_k z_k\right|^2
\le 10\delta-\delta^2.
$$
The matrix $5I_4-\mathbf1\mathbf1^T$ has eigenvalues $1,5,5,5$ in each of three directions. The twelve-dimensional ball of radius one has volume $\pi^6/720$. On the cap the Haar density in projected coordinates is at most $1/[2\pi^2(1-2\delta)]$. Consequently, uniformly over the complement of $J$,
$$
\Pr(A_{iB}\mid J^c)\le
p(\delta)=\frac{20^4\pi^6(10\delta-\delta^2)^6}
{720\cdot5^{9/2}[2\pi^2(1-2\delta)]^4}.
$$

## 740 · A uniform bound for actual global readings

For $g=h_i f$ let $P$ average the quadruple given its complement. Conditional independence gives $I-P\le\sum_{j\in J}h_j$ since the conditional projections commute and their product is $P$. For $A=A_{iB}$ and $0<c<1$,
$$
\|1_A g\|\le\sqrt{p(\delta)}\,\|g\|+\|(I-P)g\|,
\qquad
c\|1_A g\|^2\le\frac{c}{1-c}p(\delta)\|g\|^2+\sum_{j\in J}\|h_j g\|^2.
$$
The second inequality follows by completing the square. Take $c=3/4$ on faces and $1/4$ on pairs. Summing spends each ordered commuting term at most once. Define
$$
D_i^{\rm rem}=\sum_{B\ni i} d_B\,1_{\{|F_{b,B}|<5-\delta\}} .
$$
We obtain
$$
\boxed{\|Hf\|^2\ge [1-(38/3)p(\delta)]\langle f,Hf\rangle
 -\sum_i\mathbb E[D_i^{\rm rem}|h_i f|^2].}
$$
Thus the part removed costs less than $0.030$, $0.00030$ and $1.4\times10^{-8}$ times the total energy at thresholds $4.90,4.95,4.99$, respectively (use $\pi>3.14$, $\sqrt5>2.236$). The bound covers readings concentrated on the adverse configurations, since concentration itself incurs the commuting energy. The staggered example has zero remaining charge at its center configuration.

For an open strip with pinned endpoint slices, the same removal applies at sites at least two steps from either end of the free strip, keeping all original charges on the two outermost free layers at each end. Temporal pairs to pinned sites give no cross term. The estimate does not bound the remaining weighted sum below the available margin. In particular no unit gap or strip threshold follows without further control of the other fields.

## 741 · Which inverse reaches the ends?

Use the pinned open strip of §722 with 2m time slices and the entire finite spatial torus. Write a=β_t/4>0. Let V_j consist of readings of slices j through 2m+1−j, P_j their orthogonal projection, and K_j=P_j H P_j on V_j. Let B_j be the same compression of the sum on just the two current end slices. All inverses below act on centered functions. Finite volume and bounded positive product density give a strictly positive gap at each fixed size, without a uniform claim.

The best coefficient in ‖K_j f‖²≥b_j⟨f,B_j f⟩ is
$$b_j^{-1}=\|K_j^{-1} B_j^{1/2}\|^2.$$
Indeed substitute K_j f and take the adjoint. This is a second inverse moment. Replacing it with the cost of a prescribed reading from Draft 18, Appendix F.4, would discard one inverse factor. At j=1 a uniform b₁>a suffices for Δ≥log(b₁/a) by §722.

## 742 · Compress after removing a pair of end slices

For j<m split V_j into W=V_j⊖V_{j+1} and V_{j+1}. Write
$$K_j=\begin{pmatrix}B+C&D^*\\ D&T\end{pmatrix},\qquad
 B_j=\operatorname{diag}(B,0),\quad T=K_{j+1}.$$
The matrix left after subtracting B_j is positive. Suppose B≥σ_j I on W. For a source B_j^{1/2}z the solution is (x,−T⁻¹Dx), with
$$x=S^{-1}B^{1/2}z_W,\qquad S=B+C-D^*T^{-1}D\ge B.$$
Since S²≥σ_j S≥σ_j B, the squared norm of x is at most ‖z‖²/σ_j. The remaining cost depends only on ‖T⁻¹D‖, which can be much smaller than ‖T⁻¹‖‖D‖. In particular it is a mistake to perform the next step with a fresh strip having both initial exterior slices fixed again. T is the compression in the original pinned law.

## 743 · Charge the correction to the next two layers

For v in V_{j+1}, D*v is the W component of the sum of the interior residuals acting on v. That sum lies in V_j by nearest-neighbor locality. Only the two current inner layers next to the ends can give a W component. For a site i on a current end let k be its matching temporal neighbor inward. Then
$$ h_i D^*v=h_i h_k v,\qquad \|h_i h_k v\|\le a\|h_k v\|.$$
All other interior residuals commute with h_i and h_i v=0. The inequality follows on the conditional pair fiber from §677, since h_k v has zero component in the common residual range by h_i v=0. The two matching lists are disjoint, including when four slices remain. Thus
$$\sigma_j\|D^*v\|^2\le\langle D^*v,B_jD^*v\rangle\le a^2\langle v,B_{j+1}v\rangle.$$
Taking v=T⁻¹w and applying 741 bounds ‖T⁻¹D‖² by a²/(σ_j b_{j+1}). Consequently
$$\boxed{b_j^{-1}\le\sigma_j^{-1}+(a/\sigma_j)^2 b_{j+1}^{-1}.}$$
This calculation charges the interior extension once. The scalar ratio multiplying the previous cost is squared.

## 744 · A one-sided experiment, and its obstruction

To obtain σ_j, start with j consecutive slices between two fixed exterior slices. Read an arbitrary function f only of the last slice. Require
$$\sum_{i\text{ on last slice}}\|h_i f\|^2\ge\sigma_j\operatorname{Var}(f).$$
The residuals see the actual penultimate slice. The variance integrates that slice and every earlier one. Also use the reversed experiment. When j<m, conditioning on the retained middle separates the two ends with their removed histories. The two conditional variance bounds therefore tensorize on W, by the product variance inequality. At j=m the two ends touch. Write K_m=L+R for their two compressed sums. Given both retained slices the two removed histories are independent, so ⟨Lf,Rf⟩ equals the uncompressed cross inner product on the same f. The one-sided bounds give L²≥σ_m L and R²≥σ_m R by conditioning on the opposite retained slice. Hence §721 gives b_m≥σ_m−a.

The ordinary pinned one-slice gap s alone cannot simply be inserted as σ_j. Even at β_s=0 and β_t>0 a single isolated time column has one-site gap one, yet in two consecutive layers a last-site coordinate loses strictly less than its full variance on updating. Its conditional mean in the field β_t(x+y) varies with its preceding quaternion x at fixed final pin y, by strict positivity of the one-site covariance. As a fallback, if the maximal correlation between the last slice and its predecessor in the one-sided experiment is at most c_j, conditioning on the earlier history proves σ_j≥s(1−c_j²). This uses the Markov property and the conditional variance identity. The direct one-sided test keeps the actual cost of the reading and need not take these two worst cases separately.

## 745 · A six-layer return test at unit coefficient

For a common lower bound σ>a on the one-sided experiments through length m, the output is
$$b_1^{-1}\le \frac1\sigma\sum_{k=0}^{m-2}(a/\sigma)^{2k}
 +\frac{(a/\sigma)^{2m-2}}{\sigma-a}.$$
The right side tends to σ/(σ²−a²), strictly below 1/a when σ>(1+√5)a/2. At unit coefficient and m=3, σ=21/50 gives b₁⁻¹≤52409275/13224708<4. Hence the three one-sided inequalities with this constant, uniform in pins and spatial size, would imply
$$\Delta\ge\log(52898832/52409275)>0.0092$$
in lattice time units. This uses strips of width six, not a side-six spatial restriction. The new hypotheses have not been established at unit coefficient. Their numerical target 0.42 is below the 0.50 needed by the single-slice argument of §722, but the two longer experiments change the variance and require their own estimates. No stronger coupling range follows from the numerical comparison alone.

## 746 · Center the score after passing to gauge orbits

Fix a finite cubic spatial torus of even periods at least four. Write N for its number of spatial links (three times its number of vertices). The time coefficient is one. Each consecutive pair X,Y in the stationary raw Wilson vacuum has joint density with respect to product Haar proportional to
$$r(x)r(y)\exp\big(\sum_e x_e\cdot y_e\big).$$
Here r is the positive transfer ground state times the exponential of half the spatial action in the log density. Positivity, smoothness and gauge invariance follow from the positive smooth transfer kernel and uniqueness of its ground state. Denote the one-slice density by p and the normalized transition by T. On centered gauge-invariant readings the operator norm of T is exp(−Δ) by positivity of the physical transfer. The following estimates use finite spatial volume.

Let P_x project each ambient quaternion onto its tangent space at x. At fixed X=x put L=P_xY, and write [Y] for the spatial gauge orbit. Define
$$C(x)=\operatorname{Cov}(E[L\mid x,[Y]]\mid x),\qquad C_0(x)=\operatorname{Cov}(L\mid x).$$
For a physical reading f, differentiating the normalized conditional density gives
$$\nabla Tf(x)=\operatorname{Cov}(f(Y),E[L\mid x,[Y]]\mid x).$$
The first subtraction is the derivative of the normalizer, as in Appendix H, printed pp. 298–299. The orbit conditioning is an additional step, valid because f is constant on each orbit. For every tangent vector j,
$$|j\cdot\nabla Tf(x)|^2\le j^T C(x)j\,\operatorname{Var}(f(Y)\mid x).$$
No matrix inverse or assumption of full tangent rank is required.

## 747 · A strict subtraction at unit time coupling

Put m(t)=(log Z₄)′(t), using normalized spherical integrals as in 724. On the orbit of a fixed representative y, write the link as g_v y_e g_w⁻¹ for an edge from v to w. At fixed x the law on vertex rotations has product Haar reference tilted by the crossing exponential in 746. This follows by averaging over the compact gauge group before applying the tilt, also for orbits with a stabilizer. Each individual vertex has a linear conditional field of norm at most six. Its conditional mean has norm at most m(6), and its covariance dominates m′(6)I by the radial and transverse variance formulas and monotonicities in 714.

For fixed tangent coefficients j consider the scalar sum of j_e dotted with the rotated links. Given the odd vertices, the even vertices are independent. At each even vertex v the sum has a linear coefficient b_v in g_v, a sum of six contributions indexed by distinct odd neighbors. Each contribution is an orthogonal transform of the corresponding odd quaternion times |j_e|. Thus the variance given the odd vertices is at least m′(6) times the sum of |b_v|². In taking its expectation, now condition on the even vertices instead. The odd vertices are conditionally independent, so the mean squared norm of b_v is at least the sum of the traces of the six conditional covariances, at least (1−m(6)²) times the sum of |j_e|² incident to v. Every edge is counted once. Total variance gives
$$C(x)\preceq C_0(x)-\delta I,\qquad \delta=m'(6)(1-m(6)^2)>0.015.$$
The identity is on the tangent space. For example m(6)<0.76273 by the positive series of 714 through index 25 with the remaining geometric tail (successive ratios at most 9/(26·27)); use m′(6)=1−m(6)²−m(6)/2. Also the mean of each rotated link has norm at most m(6) by conditioning on its even endpoint. Hence C(x) has trace at most Nm(6)². Neither assertion bounds its operator norm by a volume-independent constant.

## 748 · A physical score criterion with a residual

For every smooth centered physical unit test h on one slice suppose there is a tangent field J with
$$\|h+p^{-1}\operatorname{div}(pJ)\|_{L^2(p)}\le\epsilon<1,\qquad
\int J^T C J\,p\le B^2.$$
Take smooth fields or use the weak integration-by-parts identity. Pair with Tf for a centered physical unit f. The residual contributes at most ε‖Tf‖, and 746 bounds the divergence term by B√(1−‖Tf‖²) by stationarity. Choose h=Tf/‖Tf‖ when nonzero, which is smooth and physical. Consequently
$$\Delta\ge\tfrac12\log\big(1+(1-\epsilon)^2/B^2\big).$$
When B=0 the centered norm vanishes. At finite volume the divergence equation with zero residual is solvable by taking pJ to be a gradient with Laplacian −ph on the compact connected product of spheres. A uniform price for these fields or for better choices is an additional obligation. Section 747 saves at least δ times the squared field norm in the integrated price relative to the unprojected score.

## 749 · An unconditional finite-volume estimate from the orbit integral

For physical readings one may average the crossing kernel over the gauge action on Y. Denote the resulting kernel by
$$K(x,y)=\int\exp\big(\sum_{e=(v,w)} x_e\cdot(g_v y_e g_w^{-1})\big)\prod_v dg_v.$$
Its row normalization against r(y)dy is unchanged. Under the Haar reference integrate the even vertices first. This leaves a product of N/6 factors Z₄(|S_v|), each argument the norm of the sum of six independent uniform quaternions after fixed orthogonal transformations of the odd vertices. Different factors may share odd variables.

Write U=|S_v|². Its first two moments are 6 and 51 by expanding the squared norm, using variance 1/4 for each of the fifteen pair dot products and zero cross covariances. Since v₄(t)≥1/(4+t²/6)≥1/4−t²/96 by 714, integration gives log Z₄(√U)≥U/8−U²/384. Jensen yields log K≥N(6/8−51/384)/6>0.10286N.

Each odd variable enters six factors. Applying the iterated Hölder inequality of 708 yields log K≤(N/36) log E[Z₄(√U)⁶]. For a reproducible enclosure let a_j be the coefficient of z^j in (Σ_{i≥0} z^i/[i!(i+1)!])⁶. Isotropy gives E Z₄(t√U)=Z₄(t)⁶ by integrating a common test direction, hence E U^j=j!(j+1)!a_j. Therefore
$$E Z_4(\sqrt U)^6=\sum_{j\ge0} a_j^2 j!(j+1)!/4^j<2062.$$
In detail the sum through j=49 is between 2061 and 2061.5 by rational multiplication (start with a unit constant and convolve six times with the displayed coefficients through degree 49). The tail is at most 324⁵⁰/[50!51!(1−324/(51·52))]<0.000009 using U≤36 in both copies of the moment. Thus log K<0.212N.

For two normalized rows the log likelihood ratio has oscillation at most 2·0.1092N. The total variation bound of 683 gives a contraction of oscillations by tanh(0.0546N). Apply it to each nonconstant physical transfer eigenfunction, continuous for nonzero eigenvalue. This yields
$$\Delta\ge-\log\tanh(0.0546N)>2e^{-0.1092N}.$$
This applies at unit spatial and time coefficients, and indeed for any finite spatial coefficient. The estimate deteriorates with volume. It concerns physical transfer rather than the pinned heat-bath sum.

## 750 · A collective direction the local score bounds cannot exclude

Here is a limitation of using only positivity, gauge symmetry, the crossing kernel and bounded one-link derivatives. It is a comparison model, not the Wilson spatial action. Choose k edge-disjoint spatial squares and let z_i be the real part of the ordered holonomy. In 746 replace r by
$$r(x)=\tfrac12\sum_{s=\pm1}\prod_{i=1}^k(1+s\eta z_i(x)),\qquad 0<\eta<1.$$
It is positive, smooth and invariant, with one-link log-gradient norm at most η/(1−η). It gives a positive reversible transfer. with R(x)=∫exp(Σ x_e·y_e)r(y)dy the normalized symmetric kernel has the two exterior multipliers √(r/R) and eigenvector √(rR). Positivity as a quadratic form follows from the exponential series. The hidden common sign makes the spatial weight nonlocal.

Put a=m(1)⁴. Under the crossing kernel acting on independent Haar links, normalized by Z₄(1)^N, each z_i has conditional mean a z_i(x) by quaternion multilinearity. Thus the conditional normalizer for sign s is proportional to ∏(1+sηa z_i(x)). At x with all z_i(x)=0 the two posterior signs have equal weight. The two conditional score means are ±ηa Σ∇z_i. Each gradient has squared norm four there, with disjoint supports. Because the mixture label is obtained from y with probabilities depending only on [y], the orbit-averaged score covariance dominates the between-label covariance. Its norm is therefore at least 4kη²a². The phenomenon persists on open neighborhoods by continuity.

The same family has a physical slow direction. Expand the two exterior weights using labels s,t. The joint label weights are proportional to (1+stη²a/4)^k by independence and the Haar second moment 1/4. Unequal labels have exponentially small probability. Conditional on s=t the disjoint square pairs are independent, and the mean of z_i(X) and of z_i(Y) equals sη(1+a)/[4(1+η²a/4)]. This follows by expanding the two factors and using vanishing odd Haar moments. For the gauge-invariant sign of Σ z_i, the conditional probability of a wrong sign tends to zero exponentially by bounded independent summands. Its unconditional mean is zero by simultaneously negating one corresponding link in X and Y on each square. Hence its adjacent correlation tends to one exponentially, forcing the physical gap to zero. A uniform Wilson argument must exploit more of the actual spatial law or the cost of accessing these directions. The pointwise subtraction in 747 alone cannot do so.

## 751 · Count the total degree on a physical slice

Work in the stationary Wilson vacuum at fixed finite spatial volume, with N spatial links, b as in 662, T=4β_s+2β_t and the positive one-slice density p relative to product Haar. Use centered gauge-invariant readings, the embedding U and the eight losses of 670. For h=√p f write P_D for the Haar orthogonal projection onto complete tensor products of SU(2) degrees ℓ_e≥0 with Σ_e ℓ_e≤D. Here ℓ is twice spin. Each summand is invariant under independent left and right translations, so the projection preserves the physical sector. Write d₈ for the infimum of r₈ on centered physical unit vectors. By Appendix I.2 and I.6, d₈≤p₈≤4d₈ for the squared history prices.

The cutoff in 682 allowed at most n on each link. Instead let an individual link use any part of a total budget. Before gauge reduction,
$$
\dim P_D\le z^{-D}\left[\frac{1+z}{(1-z)^3}\right]^N,\qquad 0<z<1,
$$
since Σ_{ℓ≥0}(ℓ+1)² z^ℓ=(1+z)/(1−z)³. A budget proportional to N thus has an exponential bound with fixed base. The tail estimate below is uniform in N.

## 752 · A derivative bound without a complex strip

Assign each spatial link to one covering color c. Put g_c=Π_c Uf and H_c=√p E[g_c | slice]. For one assigned link x, g_c is independent of x as a function. In the reference representation of 670 the dependence on x enters through exp V(x), with V linear in x and ambient coefficient norm at most T. Write E_x for the conditional average over off-slice variables at the given slice. Differentiating the numerator and square-root denominator of 670 on the round unit sphere gives
$$
\nabla_x H_c=\sqrt p\ E_x[g_c(Z-\tfrac12 E_x Z)],\qquad Z=\nabla_x V.
$$
The second moment of the vector in parentheses is E_x|Z|²−3|E_x Z|²/4≤T². Therefore
$$
\int|\nabla_x H_c|^2\,d\mathrm{Haar}\le T^2\|g_c\|^2.
$$
First take bounded functions. Approximation and the same estimate on differences give the weak derivative for arbitrary square-integrable readings. No derivative of the reading itself is required.

## 753 · A finite test for all eight losses

In the degree decomposition define L_c to multiply by the sum of ℓ_e(ℓ_e+2) over the links assigned to color c, and L=Σ_c L_c. These multipliers are the positive round sphere Laplacians summed on the indicated coordinates, since the degree-ℓ matrix coefficients are spherical harmonics on S³. On Σℓ_e>D, Cauchy–Schwarz gives L≥D(D+2N)/N. Define B_c=(I−P_D)(L_c/L)^{1/2}, zero on constants. Then Σ B_c²=I−P_D. Apply these operators to h−H_c and H_c separately, using 752 and ‖h−H_c‖≤‖(I−Π_c)Uf‖. For D>0,
$$
\boxed{\|(I-P_D)h\|\le\sqrt{r_8(f)}+\delta_D\|f\|,\qquad
\delta_D=\frac{TN}{\sqrt{D(D+2N)}}.}
$$
In particular at unit coefficients and D=12N every centered unit physical reading with P_D h=0 has r₈≥(1−6/√168)²>0.288, uniformly in volume.

As in 673 let a_D be the infimum of √r₈ over centered unit readings obtained by centering P_D h/√p in the physical sector. For a unit f the centered approximation costs at most √r₈(f)+δ_D in norm, since centering is contractive. The triangle inequality and ‖A‖≤√8 give
$$
\left[\frac{(a_D-(\sqrt8+a_D)\delta_D)_+}{1+\sqrt8+a_D}\right]^2
\le d_8\le a_D^2.
$$
At fixed couplings uniform positivity of d₈ is equivalent to the existence of a fixed a>0 and a fixed budget ratio D/N (rounded up) with a_D≥a and δ_D≤a/[2(√8+a)] throughout the volumes considered. The required lower bound on the retained space is open. This improves the dimension estimate of 673 without assuming that a fixed per-link cutoff works.

## 754 · Restrict only the slow transfer modes

For the energy objective there is a smaller test. Use β_s=β_t=1. On the physical Haar space write the unnormalized Wilson transfer, up to an irrelevant positive scalar, as
$$
\mathcal T=M K M,\qquad
M(X)=\exp(\tfrac12\sum_p\operatorname{Re}U_p).
$$
Here K is the product over spatial links of normalized convolution by exp(Re U)/Z₄(1). Temporal gauge integration projects onto the gauge-invariant sector and acts identically there. There are N spatial squares, so ‖M‖²≤e^N. The largest eigenvalue Λ₀ is at least one: test the constant unit vector, keep the constant component of M under the positive K, and use Haar Jensen on M. Write ψ=√p for the unit positive vacuum.

By the character coefficients in 723 the degree-ℓ eigenvalue of one convolution is α_{ℓ+1}(1)/α₁(1). Comparing terms at the same summation index gives an upper bound 2^{-ℓ}/(ℓ+1)!≤4^{-ℓ}. Thus for the finite-rank operator T_D=M P_D K P_D M,
$$
0\le\mathcal T-T_D\le\epsilon_D I,\qquad
\epsilon_D=e^N4^{-D-1}.
$$
Only operator positivity is used. The truncated kernel need not define a probability transition.

Let a'_D denote the restricted √r₈ infimum for centered readings obtained from M P_D h/ψ. For any nonvacuum unit physical eigenfunction f of the vacuum transition with eigenvalue s≥1/2, the vector T_D(ψ f)/(sΛ₀) approximates ψ f in norm to within 2ε_D. Hence
$$
\sqrt{r_8(f)}\ge [a'_D-2(\sqrt8+a'_D)\epsilon_D]_+ =:u_D.
$$
The endpoint estimate of 663 gives
$$
\Delta\ge\min\{\log 2,\ b^{-1}\operatorname{artanh}(u_D^2/8)\}.
$$
If there is no such eigenfunction the first term suffices. At D=N the error is (e/4)^N/4, and z=1/4 in 751 gives dimension at most (320/27)^N. This is a sufficient test for energy, not a lower bound for d₈ on arbitrary readings.

## 755 · Eliminate the unknown vacuum from a separate gap test

The last restricted loss still needs the true equilibrium law. Alternatively let λ₀(D)≥λ₁(D) denote the top two eigenvalues of T_D on the physical sector, including zeros if needed. Compute its nonzero spectrum on the retained space instead, using
$$
P_D K^{1/2}M^2K^{1/2}P_D.
$$
Indeed this and T_D are the two products of an operator and its adjoint in reverse orders. All matrix elements involve only the given action and Haar integration. For example M² is the exponential of a real sum bounded in absolute value by N. Its Taylor polynomial through order m incurs operator error at most e^N N^{m+1}/(m+1)! after compression since K is contractive. Polynomial Haar moments are finite spherical integrals. This describes a finite calculation with controlled error, not an efficient one.

By the min–max principle each of the top two exact eigenvalues differs upwards from its finite counterpart by at most ε_D. Since λ₀(D)≥1 by the same constant trial, the physical transfer ratio satisfies
$$
\frac{\lambda_1(D)}{\lambda_0(D)+\epsilon_D}
\le e^{-\Delta}\le
\frac{\lambda_1(D)+\epsilon_D}{\lambda_0(D)}.
$$
In particular at D=N a uniform separation of the finite ratios from one for all sufficiently large volumes is equivalent to a uniform physical gap there. No lower bound for that separation is claimed. The comparison needs neither an assumption that vacuum eigenvectors are stable under perturbation nor a transfer of a gap from unphysical sectors. All statements concern fixed lattice spacing.

## 756 · Predict from many distances with one sweep

Use the raw periodic SU(2) law on even tori as in 718. Let F_y be translates at one time of a centered real observable, with spatial support within sup distance r ≥ 1 of y, allowing a time window. Write v for spatial volume, L for the largest spatial period, S = v^{-1/2} Σ_y F_y and σ² = E F₀². The predictions below use exterior spatial columns at all times. Study 00.2, printed p. 14l, asks how to pay for the number of those columns.

Take the twelve-group sweep D of 718 and T = D*D. This is a positive self-adjoint contraction. A single group enlarges spatial support by at most one. Indeed the draws factor given the complement, irrelevant draws integrate out, and every field uses only nearest plaquettes and temporal edges. In particular T enlarges support by at most 24. Let μ_y be its spectral measure on F_y and μ their spatial average, of mass σ². Averaging avoids assuming the color order is translation invariant.

If G is supported at spatial distance greater than r+24k from y, then
$$
\langle T^k F_y,G\rangle=\langle F_y,G\rangle.
$$
At each group delete the updates outside the current support. The remaining projection fixes G, so that step preserves the inner product. Thus any polynomial of degree k taking value one at one preserves pairing with that exterior. In particular the squared norm of the conditional exterior prediction is bounded by the squared norm of the polynomial applied to F_y.

## 757 · Pay for two predictions

For n ≥ 1 let x=(1+cos θ)/2 and set
$$
p_n(x)=\left|n^{-1}\sum_{a=0}^{n-1} e^{ia\theta}\right|^2.
$$
This polynomial of degree n−1 has p_n(1)=1 and p_n(x)² ≤ min(1,n⁻⁴(1−x)⁻²) by the geometric sum. If dist(y,z)>2r+48(n−1), applying 756 to p_n² gives the exact identity
$$
E F_yF_z=\langle p_n(T)F_y,p_n(T)F_z\rangle .
$$
For a fixed displacement average over y and use Cauchy–Schwarz. Its absolute covariance is bounded by ∫ p_n² dμ. This pays a squared prediction cost without assuming independence of separated estimates.

Use dyadic n=r,2r,4r,… for integer r and shells 52n ≤ dist <104n. Each shell has at most 209³ n³ displacements, even after wrapping. The near region costs at most 105³r³σ². With δ=1−x this gives
$$
\boxed{\operatorname{Var} S\le 105^3r^3\sigma^2+
4\cdot209^3\int\min(L^3,\delta^{-3/2})\,d\mu(x).}
$$
Indeed the dyadic sum of n³ up to δ⁻¹ᐟ² costs at most (8/7)δ⁻³ᐟ² and the remaining sum of n⁻¹δ⁻² at most 2δ⁻³ᐟ². Truncating at n≤L gives the other bound, including δ=0. The same estimate controls the absolute covariance sum and every spatial Fourier variance.

## 758 · A regime where summability holds

At equal coefficient β≤0.556, 728 gives γ≥0.00088. By 718 all centered spectral mass satisfies δ≥δ₀=γ/(γ+C²), C=8.81·0.556/4. Thus δ₀>0.00058. More generally the conclusion applies whenever 718 has a uniform positive gap input. The shell estimate gives a volume-independent bound of order (r³+δ₀⁻³ᐟ²)σ², in particular O(r⁻⁵) for any such family with σ²=O(r⁻⁸). The norm hypothesis is separate. For instance multiplying a fixed centered bounded spatial plaquette reading by r⁻⁴ satisfies it, without identifying that reading with the large-β action residual.

For a fixed finite spatial torus, pass to the stationary vacuum by first increasing the even time period. For bounded continuous cylinder readings the pairings converge by 719. For the spectral terms each fixed polynomial pairing involves only finitely many additional layers and continuous local kernels. Polynomial approximation gives convergence against the continuous truncated weight in 757. At fixed parameters L² approximation extends the bound to square-integrable local readings in the vacuum. Physical local insertions use the temporal-gauge representation of 679. The argument makes no assertion that the full and raw periodic laws coincide.

## 759 · Replace the full gap by an observation test

For an observable whose σ²≤C₀r⁻⁸ it suffices that
$$
\mu\{1-x\le u\}\le C_1 r^{-8}(r^2u)^p,
\qquad L^{-2}\le u\le r^{-2},\qquad p>3/2 .
$$
For L≥r integrate the derivative of u⁻³ᐟ² from L⁻² to r⁻² and use the total mass for the remainder. The integral in 757 is at most [C₀+3C₁/(2p−3)]r⁻⁵. At p=3/2 this argument pays a logarithm. No estimate on eigenfunctions orthogonal to the chosen readings is required.

There is also a finite residual test. Choose arbitrary vectors g_y and form e_y=F_y−(I−T)g_y. An overbar denotes spatial averaging. For δ≤r⁻² the truncated weight times δ² is at most r⁻¹. On the other spectral interval use the original F_y. Hence
$$
\int\min(L^3,\delta^{-3/2})\,d\mu
\le r^3\sigma^2+2r^{-1}\overline{\|g_y\|^2}+2L^3\overline{\|e_y\|^2}.
$$
This allows a trial inverse costing O(r⁻⁴) in mean square and residual O(r⁻⁵/L³) in mean square. Existence of an exact inverse in each finite box gives no such size control.

## 760 · What this would change for the cell spectrum

For the actual W of Periodic Wilson Time XX, DXXXV.1 and DXLIII.7, take r above to be a fixed integer multiple of its local scale. That note supplies the local squared-norm input under its hypotheses. Either successful test in 759, uniformly in spatial size in the vacuum, would bound the entire residual Fourier covariance at every time lag by O(r⁻⁵) by stationarity and Cauchy–Schwarz. In (M4) on p. 64 the term r⁻⁸ J_r(q) could then be dropped with the existing O(r⁻⁵) remainder. In particular the extra condition b⁵J_r(q)/r⁸→0 in (M1) would be unnecessary even at q=0, since b=o(r).

The direct application of 758, even after extending it by 764 to β≤0.600 with the adjusted constants, is confined to bounded coefficients. Volume XX takes β≥r^{4+ζ} with fixed ζ>0. The unconditional bound of 758 therefore supplies no missing large-β estimate for W. The new target is the spectral mass or trial residual in 759 for that actual observation. The auxiliary sweep spectrum is distinct from the physical transfer spectrum. Controlling it on this one family would settle the spatial summation step under the other local hypotheses and would still leave continuum reconstruction and a physical mass gap open.

## 761 · Use both conditional equations inside the ball

We now combine the compatible fields of 731–740 with the approximate eigenvector method of 727. Let b=3/5 be an upper bound on **both** Wilson coefficients. All the estimates below apply to the actual model including arbitrary pins. Use the definitions of Z_d, v_d and m from 724. A key improvement is a bound for a pair with log density
$$
A\cdot x+B\cdot y+\xi x\cdot y,\qquad 0\le\xi\le H,\qquad
|A|+H,\ |B|+H\le 18/5.
$$
The letter H in this section denotes a scalar interaction ceiling only. Fixed orthogonal rotations of the pair are allowed. Write $W(l,H)$ for the following upper bound when a field length is at least l. For $l<H$ take $W=1/16$. For $l\ge H>0$ set
$$
\theta(l,H)=
\begin{cases}
5/32 & 3l<4H,\\
1/4-H/(12l)&3l\ge4H,
\end{cases}\qquad
W(l,H)=(1-\theta)v_4(l-H)^2+\theta v_4(l+H)^2.
$$
This is nonincreasing in l, including the transitions. For lower field bounds $l_A,l_B$ the pair maximal correlation is at most
$$
\boxed{\xi\, W(l_A,H)^{1/4} W(l_B,H)^{1/4}.}
$$
Zero interaction gives independence.

**Proof.** With a tilted unit sphere and a solid ball having the same field h, the flux identity in 676 and 724 and Cauchy–Schwarz give, for a smooth extension G to the ball,
$$
|\operatorname{Cov}_{\mathrm{sphere},h}(X,G)|\le
v_4(|h|)\big(E_{\mathrm{ball},h}|\nabla G|^2\big)^{1/2}.
$$
In 724 use T=18/5 in place of 7/2. The same lower and upper envelopes for the two sides of the flux comparison are respectively above 0.413 and below 0.409. This argument uses the mean square of the gradient of the chosen extension. The flux vector's mean square factor is at most one in every unit direction by that comparison.

For a tilted four-ball draw Y with field length at most T, $|EY|\le T v_6(T)<1/2$. Also $E|Y|^2\ge 2/3$ since the radial tilt after angular integration is increasing in the radius and the unweighted ball has second moment 2/3. Hence for $a=|A|\ge l\ge H$,
$$
E|A+\xi Y|^2\ge a^2-a\xi+2\xi^2/3.
$$
The function $s\mapsto v_4(\sqrt{s})^2$ is decreasing and convex by the positive rational combinations in 725, or by composition with the increasing convex square on nonnegative values. Use its upper chord between $(a-H)^2$ and $(a+H)^2$. The expected interpolation weight of the high endpoint is at least
$$
(2aH-H^2-a\xi+2\xi^2/3)/(4aH).
$$
Minimizing in ξ gives the bound θ above. For $1\le a/H\le4/3$ this follows by minimizing $(2-H/a-3a/(8H))/4$, and for $a/H\ge4/3$ the minimum is $1/4-H/(12a)$. Thus $E v_4(|A+\xi Y|)^2\le W(l,H)$. The trivial bound covers $l<H$.

At a positive top centered singular value c extend the two singular functions to the solid balls by $c f(z)=E_{B+\xi z}g$ and $c g(z)=E_{A+\xi z} f$ with sphere expectations. These agree with the original functions on the boundary. Let
$$
M_f=\sup_{|z|\le1}|\nabla f(z)|/v_4(|B+\xi z|)
$$
and define $M_g$ in the reversed direction. Both are finite and nonzero by smoothness and nonconstancy. Differentiate, use the flux bound, and substitute the bound on the other gradient inside the ball. This gives $c M_f\le\xi M_g\sqrt{W(l_A,H)}$, and the reversed inequality. Multiply and take square roots. This avoids taking the worst field separately at each point of the two extensions.

## 762 · Track which fields strengthen each pair

On a face with k free sites, k=2,3,4, let $a_i$ be the lengths of the fields excluding that face. All are at most B=5b. Pinning further sites leaves the other fields unchanged up to orthogonal rotations. Put $u=m(B)$ and $H_k=b u^{k-2}$. Let $R_2=0$, $R_3=E_b$ and $R_4=D_b+E_{bu}$ from 725. These scalar error envelopes are valid because B=3 and $B+bu<3.5$. For field intervals $[l_i,r_i]$ an upper bound on the correlation of sites i and j when the set L of other free sites is integrated is
$$
C_{ij}(L)=b W(l_i,H_k)^{1/4}W(l_j,H_k)^{1/4}
\prod_{\ell\in L}m(r_\ell)+R_k/2,\quad k=2+|L|.
$$
Indeed each secant integration multiplies the interaction ceiling by at most the integrated field's m. The remaining angular rotations do not change lengths. Now apply 761 to the retained interaction, and the log-ratio oscillation bound of 715 to the error. The script uses the same 400 subdivisions for the scalar error envelopes as 725. Rounding u and the ceilings upward preserves the bound, by using the larger allowed interval of interactions in the chord proof.

For a fixed k let $X_{ij}$ use all other sites in L, and let $P_{ij}=C_{ij}(\varnothing)$ use none. Write $W_{ij}$ for a bound on the explained variance fraction for a reading of i when every site except i,j is revealed. For k=3 and remaining index l use $X_{il}^2$. For k=4 and remaining indices l,h use the smaller of the two orders
$$
X_{il}^2+(1-X_{il}^2)C_{ih}(\{j\})^2 .
$$
Revealing j last therefore gives
$$
V_{ij}=W_{ij}+(1-W_{ij})P_{ij}^2,\qquad v_i=\min_{j\ne i} V_{ij}.
$$
These follow from conditional variance decomposition. The order may be chosen separately in each bound. The field lengths used throughout are the same.

## 763 · A matrix test for a slow face mode

Use the sum of single-site residuals H on this face. For k=3 use $g_-=1-\max_{i\ne j}P_{ij}$ as the pinned two-site lower bound. For k=4 use the certified uniform three-site lower bound. Take t≥0 and define a symmetric matrix
$$
\begin{aligned}
A_{ii}&=t^2+(1+2t)v_i+\sum_{j\ne i} P_{ij}(V_{ij}-v_i),\\
A_{ij}&=(t^2+2t+P_{ij}^2)X_{ij}
       +(1-P_{ij}^2)\sqrt{W_{ij}W_{ji}},\quad i\ne j.
\end{aligned}
$$
Provided $\sum_{j\ne i}P_{ij}\le1$ for each i, the following test proves a face gap at least g with $0<g<1$:
$$
(1-g+t)^2[k-(k-1)g/g_-]>\lambda_{\max}(A).
$$

**Proof.** For centered unit approximate eigenvectors f at the spectral bottom λ put $f_i=E[f|U_i]$, $w_i=\|f_i\|$, $X=\sum f_i$, $G=\sum Q_i f_i$, where $Q_i$ conditions off i. Write $d_i=\|Q_i f_i\|^2$ and $S=\sum w_i^2$. As in 727, freezing each site in turn gives $S\ge k-(k-1)\lambda/g_-+o(1)$, and $H f_i=f_i-Q_i f_i$ gives $\langle f,G+tX\rangle=(1-\lambda+t)S+o(1)$.

For a pair condition off both sites. The centered singular factors for the two predictions and for the original two readings are respectively $q^3$ and q. Use $|q^3-P_{ij}^2q|\le P_{ij}(P_{ij}^2-q^2)$. The integrated defect for i is bounded by $V_{ij}w_i^2-d_i$, because the mean retained by conditioning off both sites has squared norm at most $W_{ij}w_i^2$. Cauchy–Schwarz and twice-product bounds charge the signed defect to the two diagonals, assigning $P_{ij}(V_{ij}w_i^2-d_i)$ to i in the sum over ordered pairs. Restoring the conditional means costs at most $(1-P_{ij}^2)\sqrt{W_{ij}W_{ji}}w_iw_j$ per ordered pair. The remaining off-diagonal terms give the coefficient multiplying $X_{ij}$. Since the net coefficient of $d_i$ is $1+2t-\sum_{j\ne i}P_{ij}\ge0$, use $d_i\le v_i w_i^2$. This proves $\|G+tX\|^2\le w^T A w$. If λ≤g the strict test bounds S away from zero. Cauchy–Schwarz against f now contradicts that test.

**Certificate.** Use t=0.270 for triples and 0.385 for quadruples. Subdivide $[0,B]$ adaptively at dyadic points through denominator 512 and retain the intervals as an unordered list. A failed cell splits one widest interval into two. Sorting the list and merging duplicates is valid by permutation symmetry of the bounds. Each accepted cell uses the minimum of the lower endpoints in place of the minimum actual field length in the target below. An entrywise upper matrix with nonnegative entries has spectral radius at most $\max_i (Az)_i/z_i$ for any strictly positive vector z. The script chooses z by eight matrix multiplications starting with the diagonal, using integers. No convergence assumption enters.

| Free sites | Accepted terminal cells after symmetry | Smallest rounded test margin |
|---:|---:|---:|
| 3 | 491 | 0.000000616 |
| 4 | 653 | 0.000000822 |

The result for three sites is $g_3\ge0.832$. For four it is the following field-dependent inequality:
$$
\boxed{g_4\ge0.816+0.0006\left[25-\min_{i\in p}(a_i/b)^2\right].}
$$
For any particular incident free site the right side can use its own field in place of the minimum. For faces with fewer free sites this latter lower bound is automatic since its maximum is 0.831 and the three-, two- and one-site gaps are at least 0.832, 0.85 and 1. Replacing the four-site estimate by its minimum 0.816 throughout would give $4(0.816)-3-0.300=-0.036$ at the top coefficient. Its field dependence is essential.


## 764 · Share the six fields across space and time

Fix a free site i. In units of b, its total field is a sum h of six vectors of norm at most one. Write $t=|h|$, $z_p$ for the four spatial contributions and $z_\pm$ for the time contributions. Exterior values count in this sum even when pinned. The four incident face estimates use fields of lengths $b|h-z_p|$. The exact expansion gives
$$
\sum_p |h-z_p|^2
=2t^2+\sum_p|z_p|^2+2h\cdot(z_++z_-)
\le2t^2+4+4t .
$$
Accordingly the squared layer sum, after subtracting three copies of the diagonal as in 728, pays at least the following coefficient against $|h_i f|^2$, integrated in the joint law:
$$
S(t)=0.264+0.0006(96-2t^2-4t).
$$
Here $h_i$ still denotes a residual projection and h denotes the vector field. The gap of a face is applied conditionally before the sums are combined.

For a temporal pair remove both sites in the conditioning step. Each endpoint's five-term field length $A_i$ is fixed on that fiber. The angle estimate of 761 and the two-projection decomposition of 721 bound its cross inner product from below by minus the product of the two residual norms times $b W(A_i,b)^{1/4}W(A_j,b)^{1/4}$. Applying twice-product bounds on this fiber charges $b\sqrt{W(A_i,b)}$ to the i diagonal for the two ordered terms. **Only after this step** replace the resulting coefficient in the integral by the pointwise larger
$$
C(t)=b\sqrt{W(b(t-1)_+,b)}\le b/4,
$$
using $A_i\ge b(t-1)_+$. There are at most two such pairs per site. Noninteracting contributions are nonnegative. The exact scalar check gives
$$
S(t)-2C(t)\ge0.012,\qquad 0\le t\le6.
$$
For $t<2$ use $S(2)-b/2=0.012$. For $2\le t\le6$ the script takes intervals of length 1/200, evaluating S at the right endpoint and C at the left, and squares the positive comparison. This gives
$$
\boxed{H^2\ge0.012 H,\qquad \gamma_{\rm raw}\ge0.012\quad (0\le\beta_s,\beta_t\le0.600).}
$$
The common kernel consists of constants in any nonempty finite pinned domain by full support. Spatial and time periods of at least four avoid accidental identifications. Open chains with adjacent exterior slices fixed are included. The clipped mean in 711 is therefore exactly 0.010 in this coefficient range. No sweep hypothesis is needed here. The original question at both coefficients equal to one is still open.

## 765 · Transfer the combined estimate to physical time

The spatial coefficient S and time costs C were combined at a common site. Inserting an unrelated worst slice constant in 722 would lose the gain. Instead use an open time chain with its exterior slices fixed, and let $H_j$ be the full sum on time j. For weights $w_j=e^{2\kappa j}$ put $H_w=\sum_j w_jH_j$. The same calculation gives
$$
\langle H_w F,H F\rangle\ge
\left[0.012-\tfrac b2(\cosh\kappa-1)\right]\langle F,H_w F\rangle .
$$
Indeed the adjacent cross coefficient $w_j+w_{j+1}$ is $2\cosh\kappa\sqrt{w_jw_{j+1}}$. Apply the previous conditional twice-product inequality to the residuals multiplied by the square roots of their respective weights. Each temporal charge is enlarged by cosh κ, and the total unweighted charge per site is bounded by b/2. All nonadjacent terms are still nonnegative.

When the bracket η is positive, the semigroup $F_u=e^{-uH}F$ has weighted energy at most $e^{-2\eta u}\langle F,H_w F\rangle$ by differentiation. For centered readings F and G on slices 0 and d>0,
$$
|\langle F,G\rangle|
=\left|\int_0^\infty\langle H F_u,G\rangle\,du\right|
\le \eta^{-1}e^{-\kappa d}
\sqrt{\langle F,H_0F\rangle\langle G,H_dG\rangle}.
$$
Only layer d contributes against G. Convergence to the mean uses the finite pinned gap. Each endpoint energy is at most N times its variance for N spatial links. Center the readings in each bridge and send the pinned ends to infinity at fixed d and fixed spatial volume. For a normalized physical transfer eigenfunction with positive normalized eigenvalue $e^{-E}$ the limiting left side is $e^{-dE}$. The factor $N/\eta$ is independent of d, so sending d to infinity yields $E\ge\kappa$. Now take the supremum over permitted κ. As in 719 the raw vacuum restricts to the physical gauge-invariant sector. Thus
$$
\boxed{\Delta\ge\operatorname{arcosh}(1.04)>0.2819}
$$
in lattice time units, uniformly over finite spatial volumes in the range of 764. The time limit precedes the separation limit. This estimate does not itself construct a continuum theory.

## 766 · Relative accuracy at unit coefficient without the vacuum

There is a further consequence of combining 749 and 755. Return to **both coefficients equal to one**, with even spatial periods at least four, and N spatial links, so $N\ge192$. Put $s=e^{-\Delta}$ and let $g_{\rm tr}=1-s$ be the normalized transfer gap. From 749,
$$
g_{\rm tr}\ge 1-\tanh(0.0546N)\ge e^{-0.1092N}.
$$
A bound that vanishes in volume can still be used to calibrate an approximation that converges faster.

Set $D=\lceil0.82N\rceil$. Form the retained physical matrix in 755, replacing $M^2$ by the degree-4N Taylor polynomial of the spatial exponential. Write $\widehat s$ for the ratio of the second to first eigenvalue, with multiplicity. The retained Haar dimension is at most
$$
5^D(75/32)^N<5\cdot9^N,
$$
by 751 at z=1/5. Before the polynomial replacement, 755 gives an absolute ratio error at most $e^N4^{-D-1}\le e^{-0.027N}e^{-0.1092N}/4$, using $0.82\log 4>1.1362$. Taylor replacement changes either eigenvalue by at most
$$
\tau=e^N N^{4N+1}/(4N+1)!\le e^N(e/4)^{4N}< e^{-0.54N}.
$$
Here $m!\ge(m/e)^m$ follows by integrating log. The even Taylor polynomial is positive for real arguments by the signed remainder on the negative axis. Both eigenvalue ratios lie in [0,1]. The exact retained leading eigenvalue is at least one, so the additional ratio error is at most $2\tau$ by cross multiplication. All entries reduce to polynomial Haar integrals in finite representation spaces, with exact character constants or certified enclosures as in 723. It follows that
$$
\boxed{\frac{|(1-\widehat s)-g_{\rm tr}|}{g_{\rm tr}}
\le \tfrac14e^{-0.027N}+2e^{-0.4308N}<0.0015.}
$$
The guarantee concerns the deficit from one, not the logarithmic energy. It applies to the specified mathematical matrix with exact eigenvalues. A numerical implementation would also have to budget rounding and spectral-solver error. Although this removes the unknown vacuum and controls relative precision, the matrix size remains exponential and the estimate supplies no volume-independent separation. Establishing one for these matrices, or meeting a different sufficient criterion such as 745 or 748, remains open.


### Sources and reproducibility

The main internal dependencies are Draft 18 (Study 00.2, Appendix F.4, Appendix H.3–4 and Appendix I), Periodic Wilson Time XX pp. 63–64, and operators 654, 662–682, 708, 713–730. The script Wilson-731-766-Checks.py uses only Python 3 standard-library modules. Run it with assertions enabled. It verifies the numerical enclosures of the comparison, not actual large-volume eigenvalues or the assumptions in 745, 748 and 759.

The next unresolved unit-coefficient calculations are a bound on the remaining weighted term of 740, a one-sided estimate for the actual compressed laws of 744, or a uniform relative separation in 766. The volume-uniform fixed-mesh gap at unit coefficient, scaling to a physical continuum gap, and nontrivial continuum construction are distinct obligations.

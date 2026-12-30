# From a nonzero algebraic pullback to a rational surface

> **Work in progress** · [Research overview](../../../README.md) · [Verification scope](../../../CHECKS.md)

**Branch 4, Hodge 44, 20 December 2026.** Written proof conditional on the geometric comparison and evaluation inputs below. The finite Lean lemmas at the end check a subset of the implications. No local integration, topological link computation or numerical period enclosure is used. We use standard comparison over the complex numbers, Lefschetz theorems and algebraic cycle operations.

## 1. Scope and the short argument

Use the variables of the plan. In particular $g:Z\to X$ is the resolved section, $H=g^*h$, $B=\coprod B_i$ its exceptional quadrics, $M=\operatorname{Bl}_{\Sigma} Q$, and $D=6H-2E$ the strict divisor on $M$. Set $\chi=\chi(W^2)\in H^2(X,\Omega_X^2)$, defined using the two exterior conormal connecting maps. All cohomology with differential forms is coherent cohomology over $\mathbb C$. Cup products with cycle classes include the trace in top degree where appropriate. The comparison normalization can change a global nonzero scalar. We only use nonvanishing and identities with compatible cycle conventions.

The sufficient input from the other branches is

$$
 g^*\chi\ne0,\qquad (g^*\chi)\cdot H=0.
$$

The second condition follows from membership in the image of the second boundary map, as shown in §2. Alternatively, the image of the second exterior conormal connecting map on $X$ annihilates the image of $H^2(X,\Omega_{\mathbb P^5}^2|_X)$ by Serre duality, including $h^2$. Pushforward of $H$ from $Z$ is $2h^2$ by projection and the degree-two equation of the section.

We have $H^2(Z,\mathcal O_Z)=0$. Indeed the blowup of a smooth quadric at points has vanishing higher structure-sheaf cohomology. In the restriction sequence the relevant obstruction is $H^3(M,\mathcal O_M(-D))$, dual to $H^1(M,2H+E)$. Restriction to the exceptional divisors reduces the latter to $H^1(Q,\mathcal O_Q(2))=0$, since $\mathcal O_E(E)$ is $\mathcal O(-1)$ on each exceptional projective space. Hence $H^2(Z,\mathbb C)$ has only type $(1,1)$ by Hodge symmetry. The Lefschetz $(1,1)$ theorem and projectivity give a spanning set of integral divisor classes in $H^1(Z,\Omega_Z^1)$. Serre duality now supplies an integral divisor $A$ with $g^*\chi\cdot A\ne0$. This inference needs no rational structure on $\chi$.

Put $S=g_*A$, $d=h^2\cdot S=H^2\cdot A$. Then $d$ is an integer. The product-one group $G$ of diagonal sixth roots modulo scalars has order $n=6^4=1296$. The adjunction generator of $K_X$ is fixed since the determinant and the multiplier of the defining equation are both one. The class $\chi$ is invariant by functoriality and the invariance of $W^2$. Therefore, writing $\Pi_G$ for the average on cycles or cohomology,

$$
 \Gamma(A)=\Pi_G[S]-\frac{d}{6}h^2
 =\Pi_G g_*\!\left(A-\frac{d}{12}H\right),
 \qquad \chi\cdot\Gamma(A)=g^*\chi\cdot A\ne0.
$$

Here $H^3=12$, $h^4=6$ and $g_*H=2h^2$. In particular $h^2\cdot\Gamma(A)=0$, equivalent to primitivity by weak Lefschetz and duality. The formula only acts by $G$ after pushforward to $X$. The group need not act on the chosen resolution. The cycle $6\sum_{\sigma\in G}\sigma_*S-ndh^2$ is integral and represents $6n\Gamma(A)$. This does not establish the integral Hodge conjecture. For support in the union of the translated sections, use the displayed formula with $H$ before pushforward. The stabilizer of the quadric consists of even signs modulo common negation, of order 16. In fact preserving the quadratic equation up to a scalar forces all squared diagonal entries equal. Dividing by the first entry leaves an even sign vector. The orbit thus consists of 81 quadrics. Distinct quadrics in that orbit cut distinct divisors since the restriction of degree-two polynomials to the sextic is injective.

## 2. Local recovery by a conormal diagram

This gives a more specific criterion than the existence argument. Assume the global comparison
$g^*\chi=c\,\partial_2\partial_1(u)$, $c\ne0$, and the full-row concentration
$u\equiv96u_p e_p\pmod{\operatorname{im}(\mathrm{ev}_8)}$
at a torus node $p$, with $u_p\ne0$. The concentration follows by row rescaling from Hodge 43 §1.4. In the specified local frames $u_p=-5/63$. Let $A|_{B_p}$ have bidegree $(a_p,b_p)$. Then

$$
 g^*\chi\cdot A=k_p(a_p-b_p),\qquad k_p\in\mathbb C^* .
$$

Only one coordinate is used at a time. The scalar may depend on orientation of the rulings and the chosen fiber frame. There is no summation with unverified relative signs. The proof is as follows.

1. The sequence defining $\partial_2$ is the Serre dual bundle sequence to
$$
 0\longrightarrow\mathcal O_Z(-D)\to\Omega_M^1|_Z\to\Omega_Z^1\to0.
$$
Indeed $T_M|_Z\otimes K_Z=\Omega_M^3(D)|_Z$ by adjunction and $T_Z\otimes K_Z=\Omega_Z^2$. Let $\delta:H^1(\Omega_Z^1)\to H^2(\mathcal O_Z(-D))$ be the latter connecting map. It kills every restricted ambient divisor, in particular $H$. The transpose of $\partial_2$ equals $\delta$ up to the connecting-map sign.

2. The sequence of $\partial_1$ is
$$
 0\to K_Z(D)\to K_Z(D+B)\to K_B(D)\to0
$$
by adjunction, since $K_Z(D+B)=\mathcal O_Z(8H)$. Its transpose is restriction $H^2(\mathcal O_Z(-D))\to H^2(\mathcal O_B(-D))$. For example, take the resolution $[\mathcal O_Z(-D-B)\to\mathcal O_Z(-D)]$ of $\mathcal O_B(-D)$ and dualize into $K_Z$. The dual complex has unique cohomology $K_B(D)$ in degree one. The resulting connecting morphism is dual to restriction, with the Serre traces on the two dimensions. Equivalently, the cup product of a lifted class with the boundary is the boundary of its restricted cup product. The trace of the canonical adjunction boundary equals the trace on $B$. The fiber factor $\mathcal O(8H)|_{B_p}$ is a fixed line, not an absolute scalar without the chosen trivialization.

3. Write $E_p\subset M$ for the exceptional $\mathbb P^3$. The smooth quadric $B_p=E_p\cap Z$ is transverse, by the nondegenerate quadratic tangent cone. Restrict the conormal sequence in step 1 to $B_p$ and map it to the conormal sequence of $B_p\subset E_p$. The map on the left is the canonical isomorphism $\mathcal O_Z(-D)|_{B_p}\simeq\mathcal O_{B_p}(-2,-2)$. The two maps on differential forms are restriction. Naturality of the boundary shows that the component of $\delta(A)$ on $B_p$ equals the boundary of the restricted divisor class. Restriction of first Chern classes here can also be read by restricting the logarithmic differentials of transition units.

4. In
$$
 H^1(\Omega^1_{E_p}|_{B_p})\to H^1(\Omega^1_{B_p})
 \xrightarrow{\delta_p} H^2(\mathcal O_{B_p}(-2,-2))\to H^2(\Omega^1_{E_p}|_{B_p}),
$$
the outer terms are respectively $\mathbb C$ and 0 by the Euler sequence on $\mathbb P^3$ restricted to the quadric, using acyclicity of $\mathcal O(-1,-1)$. The left image contains the nonzero hyperplane class $(1,1)$. The middle spaces have dimensions 2 and 1. Thus $\delta_p$ is a nonzero multiple of bidegree difference. Serre duality on $B_p$ pairs its target perfectly with $H^0(K_{B_p}(D))$, which is one-dimensional. Evaluation against the nonzero vector $e_p$ gives exactly the asserted local formula.

The local argument proves independently that if $\partial_2\partial_1(e_p)\ne0$, some divisor has unequal bidegrees at $p$, even before invoking a pullback formula on $X$. The comparison identifies what that inequality detects after pushforward. Since concentration holds at *every* torus node, the criterion is independent of which such node is chosen. In fact the differences agree up to signs for all 96 nodes. They are proportional as functionals on divisors. Permutations and even sign changes preserve the resolution, permute those nodes transitively, and preserve the absolute generator of the nonzero subgroup of $\mathbb Z$ given by the possible differences. The ratios are therefore $\pm1$.

## 3. A class construction and an equation search with a stopping test

Choose $C_p$ to be the difference of the two ruling curve classes in $B_p$, ordered so $A\cdot C_p=a_p-b_p$. Its homology class in $Z$ is nonzero by §2 and divisor spanning. Choose a very ample $L=mH-B$ for sufficiently large $m$ by the relative ampleness of the negative exceptional divisor. Its restriction to each exceptional quadric is $\mathcal O(1,1)$. The following class is now specified entirely by the polarization and one ruling difference,
$$
 A_p=(L\cup-)^{-1}\mathrm{PD}(C_p)\in H^2(Z,\mathbb Q).
$$
Hard Lefschetz gives the inverse and Lefschetz $(1,1)$ gives a rational divisor. Since $L^2 A_p=L\cdot C_p=0$, Hodge–Riemann gives $A_p\cdot C_p=L A_p^2<0$. Thus $A_p$ detects. This use of inverse Lefschetz in degree two does not require an algebraic inverse correspondence.

Clear denominators and add a sufficiently high integral multiple of $L$. This preserves the nonzero bidegree difference. The new line bundle is very ample. A general member is a smooth irreducible surface on $Z$ by Bertini. It maps birationally onto an irreducible surface in $Y$, because the blowdown is an isomorphism away from the exceptional locus and that member is not exceptional. There is no claim that its image on $X$ is smooth.

This supplies an algebraic stopping test even if equations are needed. Work over $\overline{\mathbb Q}$ with the chosen node and rulings. The surface above can be chosen over that field by spreading its Cartier divisor and embedding to a finite-type base and shrinking to the open locus of smooth geometrically integral fibers where the restrictions are Cartier and both ruling intersection numbers remain fixed. A nonempty open of such a base over the algebraic closure has an algebraic point. Equivalently, enumerate projective equations with algebraic-number coefficients in a blowup embedding of $Z$ and test smooth irreducible divisorhood and unequal degrees on the two rulings. The equations may be enumerated by simultaneous bounds on degree, number, field descriptions and coefficient heights. One can test the two degrees using lines not contained in the divisor, or the Hilbert polynomial of the restricted line bundle. The existence argument guarantees termination in principle. It gives no useful search bound and this note supplies no explicit irreducible equations.

## 4. Dimension bound using the same exact sequences

Let $T=T_{\mathbb P^5}|_X$. The adjunction generator identifies the defining sequences of $\chi$ with
$$
 0\to T_X(6)\to T(6)\to\mathcal O_X(12)\to0,
 \qquad
 0\to\bigwedge^2 T_X\to\bigwedge^2 T\to T_X(6)\to0
$$
in the chosen determinant frame, equivariantly for $G$. The second quotient is the exterior-power sequence of the tangent normal extension. In particular, the composite lands in $H^2(\bigwedge^2T_X)=H^2(\Omega_X^2)$. From the hypersurface restriction sequence, $H^j(\mathcal O_X(k))=0$ for $0<j<4$ and all $k$. Also $H^4(\mathcal O_X)=\mathbb C$ and $H^4(\mathcal O_X(k))=0$ for $k>0$. Thus Euler gives
$$
 H^1(T(6))=0,\qquad H^2(\bigwedge^2T)\simeq H^3(T)\simeq H^4(\mathcal O_X)=\mathbb C,
$$
using $0\to T\to\mathcal O_X(2)^{15}\to\bigwedge^2T\to0$. Consequently the cokernel of the composite $\chi$ on all degree-12 inputs has dimension at most one.

Every invariant in its image has an invariant polynomial lift by averaging and the surjection from homogeneous degree-12 polynomials. Invariant exponents agree modulo 6 by the diagonal pair generators. Their sum is 12, so the possibilities are $W^2,Wx_i^6,x_i^6x_j^6$ with repetitions allowed. In the quotient by the first tangent map $x_i^6=tW$ after multiplication by any sextic, since $x_i\partial_iF=6(x_i^6-tW)$ and degree-seven polynomial vector fields are allowed. Thus the invariant part of the image has dimension at most one. Overall
$$
 \dim_{\mathbb C}H^2(\Omega_X^2)^G\le2.
$$
The ambient $h^2$ and any nonzero $\Gamma(A)$ are independent by their degrees. They therefore give a basis over $\mathbb Q$ of the invariant rational Hodge classes by extension of scalars. In particular, among primitive invariant classes the pairing with $\chi$ detects nonvanishing exactly, since it is nonzero on one generator. The bidegree criterion of §2 becomes an equivalence for every $A$.

## 5. Two intersection checks

For an integral divisor $A$ on $Z$, let $S=g_*A$ and $d=h^2\cdot S$. Set
$$
 \Delta(A)=6\sum_{\sigma\in G}(S\cdot\sigma_* S)-1296d^2.
$$
By idempotence and self-adjointness of the rational average,
$\Delta(A)=6n\Gamma(A)^2$. Hodge–Riemann for primitive $(2,2)$ classes shows that this integer is positive exactly when the projection is nonzero. This test itself is independent of the conormal comparison. A positive intersection certificate and the invariant dimension bound would supply an alternative proof. Use cycle products on smooth $X$, including self-intersection and excess terms. Counting isolated set-theoretic points of overlapping translates is invalid. For $A=mH$, one gets $S=2mh^2$, each product is $24m^2$, and the test is zero as required.

For the identity term there is a convenient local formula. Use the **other blowup** $\pi:\widetilde X=\operatorname{Bl}_{\Sigma}X\to X$ with exceptional divisors $E_i'$. The strict transform $j:Z\hookrightarrow\widetilde X$ is the same intrinsic blowup of $Y$ at its nodes. It has class $2H-2\sum E_i'$. In degree four the blowup formula gives
$$
 j_*A=\pi^*S+\sum_i (a_i+b_i)(E_i')^2.
$$
Indeed the new summands are one-dimensional per point and restricting to $E_i'$ gives the class of the divisor on the quadric of degree $a_i+b_i$ by transverse base change. The positive-degree pullback restricts to zero. We have $(E_i')^4=-1$. Squaring and using the divisor self-intersection formula on $Z$ yields
$$
 S^2-\sum_i(a_i+b_i)^2=2H A^2-4\sum_i a_i b_i,
 \qquad
 \boxed{S^2=2H A^2+\sum_i(a_i-b_i)^2.}
$$
For the exceptional divisor itself the two degrees are equal and both sides vanish. For a translate preserving the chosen section the bilinear version follows by polarization. This calculation does not determine all the cross-section terms for other translates. We did not evaluate $\Delta$ on a new explicit surface.

## 6. External reduction and scope of prior work

A. Chatzistamatiou, [First coniveau notch of the Dwork family and its mirror](https://arxiv.org/pdf/0804.2472), §§1.1, 2.1, Lemma 2.2 and Theorem 2.3, uses effective Chow motives with rational coefficients. His parameters are $n=5$ and $\lambda=-6t$ here. His projector is exactly the group average. The complement is isomorphic to an effective motive tensored with $\mathbb Q(-1)$. In degree four its rational Hodge classes therefore come from degree-two classes of type $(1,1)$ on a smooth projective representative via algebraic correspondences. Lefschetz $(1,1)$ gives algebraicity on that representative and the correspondence preserves algebraicity. Combining this with §4 resolves the rational Hodge assertion on this fourfold **if** the stated pullback inputs hold. Outside degree four weak Lefschetz and duality give the ambient powers.

The [Dwork discussion and its correction](https://rstation.ai/r/hodge_conjecture/posts/163) point out the same reduction. Theorem C of D. Zheng, [On the Kimura–O'Sullivan, Hodge and Voisin conjectures for Dwork hypersurfaces](https://hexagonmath.org/pdf/2612.04681v1#page=4), states a very-general-parameter result. That quantifier alone is insufficient at the prescribed $t^2=-80$. I checked for the special values $t^6=-512000$, $t^{-6}=-1/512000$ and the corresponding rescaled hypergeometric parameter in the available web and literature indexes. I found no verified earlier proof for the invariant class on this member. This search is incomplete and supports no claim of priority.

## 7. Verification boundary

Projection44.lean checks the implications from a supplied divisor span, linearity and diagonal kernel of the local trace, the local nonzero test, invariance of degree difference under a diagonal twist, finite sums with constant pairing, the cleared-denominator noncancellation implication, degree removal, intersection identities and the zero control. The geometric maps, their naturality, comparison, Hodge theorems, cycle existence and the motive result above are written mathematics. The algebraic pullback and octic membership proofs are independent inputs from the other branches.

# Hodge 44, branch 3. An algebraic Čech comparison on the resolved section

> **Work in progress** · [Research overview](../../../README.md) · [Verification scope](../../../CHECKS.md)

**Status.** This is a written proof for review, conditional on the specified geometric and arithmetic inputs and using standard cohomology theorems. The proof of the comparison uses no integration, choice of local link generators or rank computation. Its scalar identities have separate Lean checks. Neither the comparison theorem nor the fixed-fiber Hodge result is fully formalized.

## 1. Statement and conventions

Over $\mathbb C$, let $A=\mathbb P^5$, let $X=(F=0)$ be a smooth sextic and let $Q=(f=0)$ be a smooth quadric. Assume $Y=X\cap Q$ is a threefold with only ordinary double points, a finite reduced set $\Sigma$. On $X$ put $a=dF$, and on $Q$ put $b=df$. These are the normal maps from the ambient tangent bundle to the normal lines of degrees six and two. On $Y$ use both maps. At $p\in\Sigma$, write $b_p=\lambda_p a_p$ with $\lambda_p\in\mathcal O(-4)_p$.

Let $\pi:M=\operatorname{Bl}_\Sigma Q\to Q$, $E=\sum E_p$ its exceptional divisor, $Z$ the strict transform of $Y$, $B=Z\cap E$, and $g:Z\to X$ the induced map. Write $H$ for a pulled-back hyperplane, $L=6H$, $D=6H-2E$. The node hypothesis gives $Z$ smooth and $B_p=Z\cap E_p$ a smooth quadric in $E_p=\mathbb P^3$. Indeed in a point blowup chart the strict transform restricts to the nonsingular projective tangent cone on the exceptional divisor. Its differential along the exceptional divisor never vanishes there. Thus $B$ is reduced and has one connected component over each node. The canonical bundles are
$$
 K_M=-4H+3E,\quad K_Z=(2H+E)|_Z,\quad K_Z(D)=(8H-E)|_Z .
$$

Use the front exterior product for conormal injections. In local conormal frames the injection sends $\omega$ to $dF\wedge\widetilde\omega$ on $X$, and uses the local equation of $Z$ on $M$ in the same order. Use Čech differentials $\delta v_{ij}=v_j-v_i$, $\delta w_{ijk}=w_{jk}-w_{ik}+w_{ij}$. Choose a generator $\Omega$ of $K_A(6H)$. It determines the adjunction generators $\kappa_X$ of $K_X$ and $\kappa_Q$ of $K_Q(4H)$ by front products with $a,b$ respectively. Let $\kappa_Z$ be the generator of $K_Z(-2H-E)$ induced by $\kappa_Q$, the point blowup formula and adjunction for $Z$. The identifications are canonical once $\Omega,F,f$ and order have been chosen. Equivalently define the global identification $K_Z(D)=\mathcal O_Z(8H-E)$ using the unit generator of $K_M(4H-3E)$ obtained by dividing the pulled-back $\kappa_Q$ by the third power of the exceptional section. The Jacobian in a point blowup chart contributes exactly that third power.

For $P$ of degree twelve, let $\chi(P)$ be the double connecting image of $P\kappa_X$ from
$$
\begin{split}
0&\longrightarrow\Omega_X^3(L)\longrightarrow
 \Omega_A^4(2L)|_X\longrightarrow K_X(2L)\longrightarrow0,\\
0&\longrightarrow\Omega_X^2\longrightarrow
 \Omega_A^3(L)|_X\longrightarrow\Omega_X^3(L)\longrightarrow0 .
\end{split}
$$
On $Z$, use the connecting maps $\partial_1,\partial_2$ in
$$
\begin{split}
0&\longrightarrow K_Z(D)\longrightarrow
 \mathcal O_Z(8H)\longrightarrow \mathcal O_B(8H)\longrightarrow0,\\
0&\longrightarrow\Omega_Z^2\longrightarrow
 \Omega_M^3(D)|_Z\longrightarrow K_Z(D)\longrightarrow0 .
\end{split}
$$
The first inclusion is multiplication by the section of $B$ after the indicated identification. The comparison to prove is
$$
\boxed{\displaystyle
 g^*\chi(P)=\partial_2\partial_1((\lambda_pP(p))_p)
 \quad\text{in }H^2(Z,\Omega_Z^2).}
\tag{1}
$$
Here $g^*$ includes the differential on forms. Values on $B_p$ are constant in the pulled-back line fiber. Changing the convention for a connecting map or an adjunction generator may introduce a common sign.

## 2. Why no overlap at a node is lost

For every node $p$, take **one** affine open $U_p$ of $X$ containing $p$ and avoiding the other nodes. Complete this to an affine cover $\{U_i\}$ by opens avoiding all nodes. On each $U_i$ split the surjection $a:T_A(-L)|_X\to\mathcal O_X$ by a section $s_i$ satisfying $a(s_i)=1$. Such splittings exist by smoothness and affineness. On $Z$ choose an affine cover refining $g^{-1}U_i$, with every open labeled by its chosen parent. Use the same $s_i$ on every open with that label.

All finite intersections in either cover are affine by separatedness. The quasi-coherent sheaves in the sequences above therefore have cohomology computed by the alternating Čech complexes, and taking sections on each intersection preserves exactness. The cochain pullback from the first cover to the refinement computes the natural map on sheaf cohomology. One can see this from the naturality of the augmented Čech resolution with respect to refinements and pullback of sections, followed by the map on differentials. This does not require $g$ to be flat. Repeated labels mean a repeated index in an alternating cochain. If a double or higher intersection meets $B_p$, every label in it equals $p$. All alternating expressions of positive degree below then vanish on the **whole intersection**, including every point outside $B$ that it contains. This allows the following construction to use the ordinary tangent bundle of $Q$ on overlaps with distinct labels.

## 3. The upper class

On $X$, put $\Delta_{ij}=s_j-s_i$, a section of $T_X(-L)$. The local lifts of $P\kappa_X$ are $P\iota_{s_i}\Omega$. Their coboundary is $-a\wedge P\iota_{\Delta_{ij}}\kappa_X$, using any lift for the right hand form. Hence the first connecting image is represented by $-P\iota_{\Delta_{ij}}\kappa_X$. In the second sequence lift this by
$$
 \eta_{ij}=-P\iota_{s_j}\iota_{s_i}\Omega .
$$
Its restriction is correct because $\iota_{s_i}^2=0$. Bilinearity and alternation give
$$
 (\delta\eta)_{ijk}=-P\iota_{\Delta_{jk}}\iota_{\Delta_{ij}}\Omega.
$$
Both differences are tangent to $X$. Passing a front factor $a$ through two contractions gives no sign. Thus $\chi(P)$ is represented by
$$
 -P\iota_{\Delta_{jk}}\iota_{\Delta_{ij}}\kappa_X .\tag{2}
$$

On $Y\setminus\Sigma$, let $\beta_i=b(s_i)$ and set
$$
 V_{ijk}=(\beta_j-\beta_i)\Delta_{jk}-
          (\beta_k-\beta_j)\Delta_{ij}.
$$
This vector lies in $\ker a\cap\ker b$, with twist $-10H$. At a smooth point choose local normal vectors $n,m$ with $a(n)=b(m)=0$, $b(n)=a(m)=1$, in compatible frames. We have
$$
 \kappa_Z=\iota_m\iota_n\Omega|_{TY}=-\iota_n\kappa_X|_{TY}.
$$
Indeed the first contraction uses the normal of $Q$, and the second the normal of $Y$ in $Q$. On this open set $M=Q$ locally and the exceptional section is a unit giving the canonical trivialization of the exceptional factors. On $T_X$ write $\kappa_X=b\wedge\kappa_Y$ using a lift of $\kappa_Y=\iota_n\kappa_X|_{TY}=-\kappa_Z$. Restricting (2) kills terms still containing $b$. The resulting representative of $g^*\chi(P)$ is
$$
 P\iota_{V_{ijk}}\kappa_Z.\tag{3}
$$
The sign accounts for reversing the two normals. All computations are local identities of sheaf sections and so are independent of the chosen $n,m$.

## 4. The lower class

The functions $\beta_i=b(s_i)$ are regular sections of the degree $-4$ line on $U_i\cap Y$, including the nodes. Pull them to $Z$. Let $u=(\lambda_pP(p))_p$. The local octics $P\beta_i$ lift $u$, since $a(s_i)=1$ and $b_p=\lambda_p a_p$. Thus $\partial_1u$ is represented on overlaps away from $B$ by $P(\beta_j-\beta_i)\kappa_Z$, viewed in $K_Z(D)$ using the exceptional unit. On overlaps meeting $B$ the difference vanishes identically, so its unique preimage in $K_Z(D)$ is zero.

On any double overlap avoiding $B$ take the vector
$$
 R_{ij}=P(\beta_j s_i-\beta_i s_j).
$$
Here $b(R_{ij})=0$, so $R_{ij}$ is in $T_Q(2H)|_Y$. Its twist is $12-4-6=2$, and $a(R_{ij})=P(\beta_j-\beta_i)$ has degree eight. The lift to $\Omega_M^3(D)|_Z$ is $\iota_{R_{ij}}\kappa_Q$. In fact $\kappa_Q$ on $Q$ has twist $4H$, hence the resulting twist is $6H=D$ away from $B$. Its restriction to $Z$ is $a(R_{ij})\kappa_Z$. On a double overlap meeting $B$ define this lift to be zero. This agrees with the formula off $B$ because the labels agree. In particular no division by an exceptional equation is needed on such overlaps.

Now
$$
 R_{jk}-R_{ik}+R_{ij}=-P V_{ijk}.
$$
On a triple overlap away from $B$, use $\kappa_Q=a\wedge\widetilde\kappa_Z$ along $Y$ inside $Q$. As $V_{ijk}$ is tangent, contracting $\kappa_Q$ with $-PV_{ijk}$ gives $a\wedge P\iota_{V_{ijk}}\widetilde\kappa_Z$. Applying the inverse of the front-wedge injection yields precisely (3). On triple overlaps meeting $B$ both cocycles are identically zero. This proves (1) on the full affine cover.

The construction is stable under changes of splitting. Both cochains compute canonical connecting homomorphisms, and a different splitting still lifts exactly the same sections $P\kappa_X$ and $u$. If the chosen node neighborhoods change, compare the resulting cohomology classes on a common refinement. There is no need for the two covers' splittings to agree on the intersection of their node neighborhoods. The proof was carried out for each cover separately. Under frame changes with $a\mapsto l a$, $b\mapsto q b$, the local scalar of $P$ changes by $l^2$, $s_i$ by $l^{-1}$, $\beta_i$ by $ql^{-1}$, $P\beta_i$ by $ql$, and $R_{ij}$ by $q$. These are exactly the required twists. In homogeneous representatives a rescaling by $c$ multiplies $u_p$ by $c^8$. The dual evaluation functional must change by the reciprocal row factor.

## 5. The two kernel assertions

### 5.1. Cohomology of the blowup

For every locally free sheaf $V$ on $Q$ and $0\le k\le3$,
$$
 H^j(M,\pi^*V(kE))=H^j(Q,V).\tag{4}
$$
For $k=0$, $\pi_*\mathcal O_M=\mathcal O_Q$ and $R^i\pi_*\mathcal O_M=0$ for $i>0$. To see this locally, a smooth complex quadric has affine four-space charts about every point, by writing its equation as $x_0x_5+q(x_1,\ldots,x_4)=0$ with the point in $x_0\ne0$. About a given center remove all other centers. The blowup there is a restriction of the one-point blowup of affine four-space. After translation, that blowup is the total space of $\mathcal O_{\mathbb P^3}(-1)$. Its cohomology of the structure sheaf is the cohomology of the direct sum of $\mathcal O_{\mathbb P^3}(d)$ for $d\ge0$, by the affine line-bundle projection. The direct sum commutes with cohomology by the finite affine Čech cover. This gives the coordinate algebra in degree zero and zero in positive degrees. The target is affine, so the same calculation determines the direct image sheaves. Restriction to the required open and the projection formula prove the claim. For $1\le k\le3$, add $E$ successively. Each quotient on $E_p$ is $V_p\otimes\mathcal O_{\mathbb P^3}(-k)$, acyclic in all degrees. This proves (4).

Every line bundle $\mathcal O_Q(r)$ has vanishing cohomology in degrees one through three by the hypersurface sequence on $\mathbb P^5$. The same sequence gives surjectivity of restrictions of homogeneous polynomials in all nonnegative degrees.

### 5.2. Kernel of the first boundary

The kernel of $\partial_1$ is the image of $H^0(Z,\mathcal O_Z(8H))$ in $H^0(B,\mathcal O_B(8H))$. The source is covered by $H^0(M,\mathcal O_M(8H))$ because the obstruction lies in
$$
 H^1(M,\mathcal O_M(8H-D))=H^1(M,\mathcal O_M(2H+2E))
 =H^1(Q,\mathcal O_Q(2))=0
$$
by (4). Sections on $M$ of $8H$ are precisely pullbacks of sections on $Q$, hence are restrictions of octics on $A$. Since each $B_p$ is projective and connected with constant functions only, the target is $\bigoplus_{p\in\Sigma}\mathcal O(8)_p$. Consequently
$$
 \ker\partial_1=\operatorname{im}(\mathrm{ev}_8).\tag{5}
$$
Also $H^1(Z,\mathcal O_Z(8H))=0$ by the same sequence with the vanishings of $H^1(M,8H)$ and $H^2(M,2H+2E)$. Thus the whole first target is the octic cokernel, though only (5) is needed.

### 5.3. Injectivity of the second boundary

The tangent sheaf sequence on $M$ is
$$
 0\longrightarrow T_M\longrightarrow \pi^*T_Q
 \longrightarrow\bigoplus_p (i_p)_*\mathcal Q_p\longrightarrow0,
 \qquad
 0\longrightarrow\mathcal O_{E_p}(-1)\longrightarrow
 T_pQ\otimes\mathcal O_{E_p}\longrightarrow\mathcal Q_p\longrightarrow0,
$$
where $i_p:E_p\hookrightarrow M$. In blowup coordinates $(r,ru_2,ru_3,ru_4)$ the derivative has first column $(1,u_2,u_3,u_4)$ and remaining columns $r e_j$. This gives a sheaf injection (even though fiberwise rank drops), and the quotient is killed by $r$ and has exactly the indicated universal quotient on the exceptional divisor.

We prove both
$$
 H^1(M,T_M(K_M+D))=0,\qquad H^2(M,T_M(K_M))=0 .
$$
For the first twist $2H+E$ the exceptional quotient is a constant line times $\mathcal Q_p(-1)$, which is acyclic by the sequence with outer input terms $\mathcal O(-2)$ and $\mathcal O(-1)^4$. Equation (4) reduces the first vanishing to $H^1(Q,T_Q(2))=0$. The restricted Euler sequence gives $H^1(Q,T_A(2)|_Q)=0$. In the twisted normal sequence $T_A(2)|_Q\to\mathcal O_Q(4)$ is onto on sections, since the linear partials of the smooth quadric span all linear forms and every quartic is their linear combination with cubic coefficients. This proves the first vanishing.

For the twist $-4H+3E$, $H^1(E_p,\mathcal Q_p(-3))=0$ by the sequence with terms $\mathcal O(-4)$ and $\mathcal O(-3)^4$. No claim of acyclicity of $\mathcal Q_p(-3)$ is needed. Hence $H^2(M,T_M(K_M))$ injects into $H^2(Q,T_Q(-4))$ by (4). The latter vanishes since $H^1(Q,\mathcal O_Q(-2))=0$ and $H^2(Q,T_A(-4)|_Q)=0$ by the restricted Euler sequence with twists $-4,-3$.

Finally, identify $\Omega_M^3=T_M(K_M)$ by contraction. Restricting $\Omega_M^3(D)$ to $Z$ and using the two vanishings gives
$$
 H^1(Z,\Omega_M^3(D)|_Z)=0,\qquad \ker\partial_2=0.\tag{6}
$$
Equations (1), (5) and (6) together give an exact test valid for every $P$ in this setup,
$$
 \boxed{\quad g^*\chi(P)=0\quad\Longleftrightarrow\quad
          (\lambda_pP(p))_{p\in\Sigma}\in\operatorname{im}(\mathrm{ev}_8).\quad}
$$
A useful control is $P=\sum F_j A_j$ with $F_j=\partial_jF$ and $A_j$ of degree seven. Then $\lambda_pP(p)$ equals the evaluation of $\sum f_j A_j$, a global octic. This verifies compatibility with Jacobian relations and tests the single power of $\lambda$.

## 6. Internal check of the return to the fixed fiber

First, $H^2(Z,\mathcal O_Z)=0$, since the structure sequence has adjacent groups $H^2(M,\mathcal O_M)=0$ and $H^3(M,\mathcal O_M(-6H+2E))=0$, both by (4). The second connecting map has image orthogonal to the image of $H^1(Z,\Omega_M^1|_Z)\to H^1(Z,\Omega_Z^1)$. Indeed, the map following $\partial_2$ in its long exact sequence pairs by Serre duality with this restriction, up to the common exterior sign. This follows from the identification of the second short exact sequence with the dual of the conormal sequence tensored by $K_Z$. Thus $\partial_2\partial_1u$ pairs trivially with $H|_Z$, whose divisor bundle extends over $M$.

For the special Dwork sextic take the nodal computation and separating octic functional from branch 1 as inputs. The value $T_8((\lambda_pW(p)^2)_p)=-5/567$ forces nonzero $g^*\chi(W^2)$ by the exact test. By Serre duality this pairs nontrivially with a class in $H^1(Z,\Omega_Z^1)$. Over $\mathbb C$, the Hodge decomposition, symmetry and the vanishing of $H^2(\mathcal O_Z)$ imply $H^2(Z,\mathbb C)=H^{1,1}(Z)$. By the Lefschetz divisor theorem, rational divisor classes span that complex space. Hence one rational divisor class $A_1$ has nonzero pairing. Replace it by $A_0=A_1-(A_1\cdot H^2/12)H$, using $H^3|_Z=\deg Y=12$ and the orthogonality just proved. The pairing is unchanged and $g_*A_0$ has degree zero.

For the product-one diagonal sixth roots modulo scalars, both $W^2$ and the adjunction generator on $X$ are invariant, and the connecting maps are natural. Thus $\chi(W^2)$ is invariant. The projection formula and averaging preserve the nonzero pairing with the algebraic cycle $\Pi_Gg_*A_0$, which remains rational and has degree zero. By weak Lefschetz and duality $H^6(X,\mathbb Q)$ is spanned by $h^3$, so degree zero implies primitivity in degree four. This argument does not assume $\chi(W^2)$ rational or the chosen quadric $G$-stable.

For completeness the invariant upper bound can be checked without identifying $\chi$ with a rational integral. In tangent notation the upper sequences have middle terms $T_A(L)|_X$ and $\bigwedge^2 T_A|_X$, respectively. The Euler sequence and hypersurface line bundle sequence give $H^1(X,T_A(L)|_X)=0$ and
$$
 H^2(X,\bigwedge^2 T_A|_X)\simeq H^3(X,T_A|_X)
 \simeq H^4(X,\mathcal O_X)\simeq\mathbb C.
$$
Here the exterior Euler sequence has kernel $T_A|_X$ and middle term $\mathcal O_X(2)^{15}$. Therefore the image of $\chi$ has codimension at most one in $H^2(X,\Omega_X^2)$. The image factors through the degree-twelve Jacobian quotient by the first tangent sequence. Invariants are exact under averaging. In this degree every invariant monomial has all exponents congruent modulo six, hence is $W^2$, $Wx_i^6$ or $x_i^6x_j^6$, allowing $i=j$. The relations $x_i^6=tW$ in the Jacobian quotient leave at most one invariant dimension there. Thus $H^{2,2}(X)^G$ has dimension at most two including $h^2$. The nonzero primitive rational cycle supplies the other direction. The complementary rational Hodge classes are covered by the established Dwork motivic decomposition and the divisor theorem. The other cohomological degrees follow from weak Lefschetz and duality.

**Verdict.** I find no remaining local extension or degree mismatch in this written argument. Its critical external inputs are the actual nodal section and arithmetic functional, the standard cohomology and comparison theorems, and the Dwork motivic reduction. Independent checking of these identifications remains appropriate. The proof only addresses the specified fiber and its isomorphic copies. It gives neither explicit irreducible equations nor an integral generator. The comparison applies to any smooth sextic with such a quadric section, but gives no universal existence of an appropriate section.

## 7. Evidence and limits

- **Claim and witness.** The child input is a normalized class of node data modulo octic evaluations. The parent output is its nonzero restriction by (1), (5), (6). A nonzero functional on that element suffices. No total rank calculation is used.
- **Failure cases.** A singular auxiliary quadric can destroy the linear-partials surjection. A higher multiplicity center changes $D$, and a disconnected exceptional fiber changes the interpretation of the node data. Choosing inconsistent splittings over one node would require an additional extension argument. The labeled refinement avoids that case.
- **Work.** The calculation uses two double connecting maps with explicit cochains, the three exceptional twists in (4), and two tangent bundle vanishings. The full nodal search and separator verification belong to branch 1. No runtime bound is claimed. The earlier tube approach is independent.
- **Lean.** Cech44.lean compiles with Lean 4.33.0-rc1. Its twelve scalar theorems verify the local alternating formulas, coincident labels, frame covariance, the paired signs and related checks. Each printed dependency list is contained in $\{\mathtt{propext},\mathtt{Classical.choice},\mathtt{Quot.sound}\}$. The geometric hypotheses, existence of the covers, exact sequences, coherent cohomology, adjunction, comparison and class recovery are written mathematics.

### Standard references

- The Stacks Project, [Čech cohomology of quasi-coherent sheaves](https://stacks.math.columbia.edu/tag/01X8), especially Lemma 30.2.6, and [Cohomology of projective space](https://stacks.math.columbia.edu/tag/01XS), Lemma 30.8.1.
- The Stacks Project, [Blowing up](https://stacks.math.columbia.edu/tag/01OF), and [Poincaré duality](https://stacks.math.columbia.edu/tag/0FW3), including the Hodge cohomology pairing.
- A. Chatzistamatiou, [First coniveau notch of the Dwork family and its mirror](https://arxiv.org/abs/0804.2472), Theorem 2.3.

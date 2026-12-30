# Identifying the two actual section classes in §4

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

**Verdict.** The comparison in §4 of the parameter-10 draft works over $\mathbb C$ after the indicated open restrictions. Here is a proof with a separate nonvanishing argument on each fixed genus-one base. No assumption on a lattice splitting, Mordell–Weil rank, transverse variation of a section, or the subsequent product calculation enters the proof. The geometric inputs about the two points are their equations, extension as sections on smooth fibers, simultaneous sign change and generically nonzero completed ordinates.

## 1. Spaces and edge maps

Take $Z=s^3(10-s)^3$, $T=-2(s-2)^2(s^2+16s-44)$ and $P=(s-10)^3(s-2)^5$. On one side at a time use $(T_*,P_*,H)=(T,P,1)$ or $(ZT/P,Z^2/P,-s(s-2))$, with $U=u$ or $v$. Write

$$
 F=U^2-T_*U+P_*,\qquad w^2=HUF,\qquad
 E_U:\quad Y^2+UXY+U^2Y=X^3,\qquad V=H^1(E_U,\mathbb C).
$$

Restrict $s$ to a connected open $S$ of the affine line where all coefficients are defined, $HZP\ne0$, $Z\ne729$, and on each side the marks $0,27,\infty,f,g$ are distinct, with $f,g$ the two roots of $F$. Further finite deletions allow the rational formulas below to be used. The marks $f,g$ need only be labeled locally.

For fixed $s$, denote the compact double curve by $C_s$. It has genus one by its four simple branch points $0,f,g,\infty$. Write $C_s^\circ$ for the inverse image of the line minus $0,27,\infty$ and $C_s^*$ for the further deletion of the points over $f,g$. Denote the corresponding total spaces by $\mathcal C^\circ,\mathcal C^*$. The deck involution $\tau$ acts on the points of the base and by the identity on the copy of $V$ there. On the five-punctured line $L_s$, write $\mathcal V$ for the twist of $V$ by the sign of this cover. This convention uses the **whole** radical $HUF$ in the total family.

Finite étale transfer identifies $H^1(L_s,\mathcal V)$ with $H^1(C_s^*,V)^-$, and likewise for the total spaces. Restoring the two ramification points gives an isomorphism on anti-invariant degree one, both fiberwise and on the total space. Indeed restriction is injective by Gysin, and its cokernel embeds in degree zero of the ramification locus with the orientation twist. There $\tau$ fixes the locus, acts trivially on $V$, and preserves real normal orientation. Thus the cokernel has no minus part.

For the smooth proper elliptic family on $\mathcal C^\circ$, take the degree-zero divisor difference of a section $R$ and the origin $O$. Its cohomology class maps by Leray to a canonical $\kappa(R)\in H^1(\mathcal C^\circ,V)$. More precisely its fiber degree is zero, so it is in filtration one. Reduce modulo filtration two and use $E_\infty^{1,1}\subseteq E_2^{1,1}$, with no incoming differential. This is natural for restrictions. It is anti-invariant since $R\circ\tau=-R$, and fiber inversion acts by $-1$ on $V$. The same edge class results from locally bounding $R-O$ by an oriented path in each elliptic fiber. The differences on overlaps are closed one-cycles whose Poincaré duals give the first Čech obstruction to gluing those bounds, precisely the filtration-one class up to the sign convention.

The punctured lines vary locally trivially by disjoint local motions of the marks. The twists are local systems on their total space. On each line a loop around $f$ acts by $-I$, so $H^0(L_s,\mathcal V)=0$. The five-term exact sequence for the map to $S$ therefore gives

$$
 H^1(\mathcal C^\circ,V)^-
 \ \simeq\ H^0\big(S,\{H^1(L_s,\mathcal V)\}_{s\in S}\big).
$$

In particular the restrictions of the actual class are horizontal, and a difference invisible on every fiber is zero in absolute degree one. This assertion concerns the minus part with coefficients.

## 2. Frame and local invariants

Set $t=1/U$, $\ell=X/U^2$, $y=(2Y+UX+U^2)/U^3$, $D=4\ell^3+(\ell+t)^2=y^2$, and $e=d\ell/y$. There are two rational differential identities, with derivatives taken at fixed $\ell$,

$$
 \frac{1-27t}{27}\partial_t e
 =\left(\frac13+\frac{\ell}{9t}\right)e
 -d_\ell\left(\frac{t+(3-36t)\ell+12\ell^2}{54t\,y}\right),
$$
$$
 [\partial_t(t(1-27t)\partial_t)-6]e
 =d_\ell\left(\frac{(t-6t^2)\ell+(12t+1)\ell^2+16\ell^3+48\ell^4}{y^3}\right).
$$

These follow by clearing the powers of $y$ and are checked in Parabolic501.py. One may differentiate periods along loops avoiding the moving roots of $D$, using their fixed local projections to the $\ell$-line. The form $\ell e$ has only a double pole at the origin and has zero residue. It is independent of $e$ in cohomology, since a primitive of $\ell e-\lambda e$ would be a meromorphic function with a single simple pole on a genus-one curve. Thus $e,h_1=(1-27t)\nabla_t e/27$ give a basis on the entire smooth affine chart. The identities give, in column convention,

$$
 K=\begin{pmatrix}0&-2/(9U)\\-27/[U(U-27)]&1/U\end{pmatrix},
 \qquad \nabla=d+K\,dU.
$$

The alternating pairing of the basis vectors is $\text{const}\cdot U$ by $\operatorname{tr}K=1/U$, with nonzero constant. The twisted connection on the numerator of $R_0/w$ has matrix $K-\lambda I$ in the $U$ direction, where $\lambda=(1/U+F_U/F)/2$ and $F_U=\partial_U F$ here. Its residue eigenvalues are $\pm1/6$ at zero, $-1/2,-1/2$ at each of $f,g$, and $3/2,1/2$ at infinity. At $27$ the residue is $N=\left(\begin{smallmatrix}0&0\\-1&0\end{smallmatrix}\right)$. The invariant dimensions are zero at the first four points and one at $27$.

For a direct justification, a single-valued holomorphic solution of a regular singular system with meromorphic inhomogeneous term has at most polynomial growth. Integrate radially from a fixed small circle, bounding the matrix by $A/|z|$ and the source by $B/|z|^m$. The scalar integral inequality gives this bound uniformly in angle. Such a solution is meromorphic. For a horizontal section the lowest Laurent index $j$ must make $jI+\mathrm{Res}$ singular. At $27$ the initial value can be any element of $\ker N$ and all positive recurrences are invertible. The resulting series converge by the regular singular recursion, whose inverses are $O(1/j)$. This argument also applies **without twisting upstairs at zero**. The original residue has eigenvalues $1/3,2/3$, doubled to $2/3,4/3$ in a local coordinate on $C_s$. There are no invariant vectors.

## 3. Nonzero on the fixed double curve

Let $\pi:\mathcal E_s\to C_s$ be a smooth projective model of the elliptic surface, as detailed below. A section on $C_s^\circ$ extends over the curve by properness. The anti-section specializes at the smooth branch mark $f$ to a fixed point of inversion. Any torsion section has constant exact order on the connected smooth base, since $E[n]$ is finite étale there. Thus a torsion anti-section would have order dividing two. The generic point in either appendix formula is affine with nonzero completed ordinate, excluding that possibility. This holds after deleting any exceptional $s$ where the generic formula degenerates.

Suppose its edge class on $C_s^\circ$ were zero. The ordinary $H^2$ of the punctured base vanishes, and the divisor difference has degree zero, so Leray gives $[R-O]=0$ on the open elliptic surface. Over $\mathbb Q$ the kernel of restriction from the compact surface in degree two is spanned by the deleted vertical components. Indeed remove their finite singular and intersection set first, which does not change $H^2$ of the smooth surface, then use Gysin for disjoint smooth curves. Vanishing over $\mathbb C$ implies vanishing over $\mathbb Q$ for this rational class. Clearing denominators and integral torsion gives a line bundle

$$
 \mathcal O_{\mathcal E_s}\big(m(R-O)-D_{\mathrm{vert}}\big)
 \quad\text{with}\quad c_1=0\ \text{in integral cohomology},\quad m>0,
$$

where $D_{\mathrm{vert}}$ is supported over the deleted points.

The restriction of $H^1(\mathcal E_s,\mathbb C)$ to a smooth elliptic fiber lies in the monodromy invariants, which are zero by the loop over $U=0$ in §2. Functorial Hodge decomposition gives zero on $H^1(\mathcal O)$ as well. By the exponential sequence the displayed bundle restricts trivially to every smooth fiber over $C_s^\circ$. Hence $mR=O$ there, a contradiction. This proves nonvanishing of the **actual** class without presupposing an identification of a section lattice with parabolic cohomology.

## 4. The compact holomorphic two-form and orthogonality

On the smooth open take

$$
 \omega=\frac{dU}{w}\wedge U\,\frac{dX}{2Y+UX+U^2}.
$$

Its Leray coefficient is $\alpha=e\,dU/w$. The first factor extends regularly over $C_s$ as the holomorphic differential of the cubic double cover. At smooth branch marks there is no pole. The Weierstrass models glue after the usual weighted coordinate changes, equivalently by using local trivializations of the line bundle of the Weierstrass equation. Local uniformizers differing by units give isomorphic charts. The original discriminant is $U^8(U-27)$.

* Over $0$, take $U=r^2$, $X=r^2 X'$, $Y=r^3Y'$. The transformed equation is $Y'^2+r(X'+1)Y'=X'^3$. The differential multiplying $dU/w$ becomes $r\,dX'/(2Y'+r(X'+1))$ modulo base differentials. Near the singularity the coordinates $2Y'$ and $2Y'+2r(X'+1)$ have product $4X'^3$, giving the $A_2$ model.
* At infinity write $t=r^2$ and use $\ell,y$ as above. Let $c$ solve $6c^2+c+t=0$ near $c(0)=0$. Then
$$
  D=4c^3(1+9c)+(\ell-c)^2(1+12c+4(\ell-c)).
$$
  The second factor in parentheses is a unit at the critical point. The first term has order six in $r$. Factoring the difference of squares gives the $A_5$ model.
* At $27$ the same expansion uses $c(1/27)=-1/9$. The critical value has a simple zero and the quadratic term is a unit. The total space is smooth with an irreducible nodal cubic, since the cubic in $\ell$ has a double and a simple root. The cover is unramified here.

The differential on each smooth Weierstrass chart is a regular factor times the hypersurface residue, including at a smooth point of the total space on a singular fiber. The point at infinity of each cubic is smooth with the invariant differential regular there. For the models $ab=z^n$, $n=3,6$, blowing up the singular point in the ambient threefold gives discrepancy $2-2=0$ by adjunction. The two side charts are smooth, and the third chart has equation $a'b'=z^{n-2}$. Iteration gives a crepant resolution, so the displayed form extends. The charts may be formed algebraically using a uniformizer in place of $r$ and absorbing units analytically for these local checks.

Define parabolic $H^1$ as the image from compact support, equivalently the kernel of restriction to the ends. The twisted section class is parabolic. Only $27$ requires a check since $H^1$ of a punctured disk is the space of coinvariants. On each of the two disks over $27$ the section difference restricts to degree zero on the irreducible central fiber, hence gives zero in its $H^2$. Proper base change at the center means that the class vanishes over a sufficiently small disk. Restrict to the punctured disk and take the edge map. This proves the required local vanishing.

Delete also the smooth branch fibers and denote the remaining surface by $\mathcal E_s^*$. The compact class of $\omega$ restricts to zero on the union of the deleted fibers. In degree two it suffices to restrict to their component normalizations, which are curves. Thus the exact sequence of the pair gives a lift in $H_c^2(\mathcal E_s^*)$. One may take its minus projection. Cup it with the ordinary class $[R-O]$ there. By extension by zero the result integrates to $\int_{\mathcal E_s}\omega\smile[R-O]=0$, since the form pulls back to zero on each section.

Here are details identifying that zero with the parabolic pairing. The smooth fibration over $C_s^*$ is proper. For ordinary cohomology, degree zero on the fibers and $H^2(C_s^*)=0$ leave only bidegree $(1,1)$ in the section difference. For compact support $H_c^0$ of every local system on this punctured connected base vanishes. The lift has an edge in bidegree $(1,1)$ mapping to $\alpha$ under forgetting supports. A possible filtration-two term pairs to zero because the base has real dimension two. Both $(1,1)$ terms survive, with no incoming or outgoing differentials. The Leray product in $(2,2)$ is their base cup paired by integration over the elliptic fiber, up to the degree-one interchange sign. Equivalently one can filter the ordinary and compactly supported de Rham complexes by base degree. Properness ensures that forms over a compact part of the base have compact support upstairs when their supports are closed there. On the first graded terms wedge followed by fiber integration gives precisely the elliptic pairing. Changing the compactly supported lift does not change the value because the second class is also parabolic. Passing to the five-punctured line divides the integral by two via the unramified double cover. Hence $\kappa(R)$ pairs to zero with $\alpha$ in twisted parabolic cohomology.

## 5. Five classes and a covector

The five-punctured sphere has Euler characteristic $-3$. With rank two, no global invariants and no dual invariants, ordinary $H^1$ has dimension six and $H_c^2=0$. The restriction to the ends is surjective with one-dimensional target. This gives parabolic dimension five. Consider the column forms

$$
 p\,dU/w,\qquad p=(p_0+p_1U+p_2U^2,\ p_3+p_4U)^t.
$$

At $27$ the local primitive with zero constant is obtained by inverting $jI+N$ at positive indices. All other ends have zero local $H^1$. If the class vanishes, a single-valued primitive exists in the twisted bundle. In the numerator frame it is holomorphic since the source has type $(1,0)$, and rational by the growth argument of §2. Write it as $R_0/w$. The finite residues have no positive integral eigenvalues, so $R_0$ has no finite pole. The residue equations force both components to vanish at $0,f,g$ and the first also at $27$. For leading degree $n$ at infinity the matrix is $nI+M-3I/2$ with $M=\left(\begin{smallmatrix}0&-2/9\\0&1\end{smallmatrix}\right)$, invertible for all integral $n$. Thus degree is at most three. The second row forces the cubic coefficient of the second component to vanish. Counting zeros then gives $R_0=0$, proving independence.

For the pairing with $\alpha$, use cutoff local primitives $(a,b)^t/w$ of $\alpha$. The wedge of the holomorphic forms away from the cutoffs vanishes on a complex curve. Stokes on the annuli reduces the pairing, up to a common nonzero scalar, to residues of $(bp_e-ap_h)dU/F$. Here the factor $U$ in the elliptic pairing cancels the one in $w^2$. The omitted factor includes $1/H$. At finite points take the primitive with numerator vanishing there by the positive-index recurrences. This gives zero finite residues. At infinity solve

$$
 a'-\lambda a-2b/(9U)=1,\qquad b'+(1/U-\lambda)b-27a/[U(U-27)]=0.
$$

The terms needed are $a=-2U+2T_*/3-16+O(U^{-1})$ and $b=108+(1260-48T_*)/U+O(U^{-2})$. The coefficient of $U^{-1}$ gives

$$
 L_0=(0,108,60T_*+1260,2,4T_*/3+16).
$$

Multiplying this row by a nonzero function of $s$ gives the same successive common kernels by the triangular Leibniz rule.

## 6. Connection, independent rank witnesses and the absolute identification

Write $C=(U(U-27)(a_0+a_1U),U(b_0+b_1U))^t$. At each root $r=f,g$ require $C(r)=-r' p(r)$, now with prime denoting $s$ derivative of the root. This determines the four coefficients by linear interpolation and is equivalent to $C=p F_s/F_U\bmod F$. On the cover take $U=r(s)+z^2$ and $w=z$ times a unit. The coefficient of $ds$ in the numerator of $p\,dU+C\,ds$ is divisible by $z^2$, while the $dz$ coefficient is divisible by $z$. Thus this form divided by $w$ is regular even at the moving ramification locus.

Set
$$
 \mathcal Lp=\frac{H_s}{2H}p+\partial_U C-\frac C{2U}+KC+
        \frac{F_s p-F_U C}{2F}.
$$

All divisions cancel by construction. The degrees are at most two and one. The covariant exterior derivative of the proposed absolute lift is $(\partial_s p-\mathcal Lp)\,ds\wedge dU/w$. This computes the Gauss–Manin derivative in the five coordinates. Indeed contract the derivative with a lift of $\partial_s$ and restrict to the fiber. Changing the original lift by a multiple of $ds$ alters this by a relative exact form. This is also the derivative obtained by transporting compact cycles in the punctured line. The basis is independent in ordinary cohomology, so vanishing of this derivative in cohomology is equivalent to the displayed numerator vanishing identically.

For $L_{j+1}=\partial_s L_j+L_j\mathcal L$, every horizontal class orthogonal to $\alpha$ on the family is killed by each $L_j$. The following determinants use rows $0,1,2,3$ and columns $0,1,2,3$ of the five coordinates at $s=17$.

| Side | Using $s$ derivatives | Using $x$ derivatives at $s=1+x^2,\ x=4$ |
|---|---:|---:|
| $u$ | $-268520343/18386944000$ | $-2148162744/561125$ |
| $v$ | $2734856909631/1020368979968000$ | $43757710554096/62278380125$ |

The right column differs by $8^{0+1+2+3}$. These nonzero minors suffice for the lower bound. Parabolic501.py computes the right column by labeling the roots explicitly on the $x$-line, interpolating the two tangency values and performing exact polynomial divisions. It independently reconstructs the null column by the alternating maximal minors over $\mathbb Q(x)$, normalizes the last entry to the corresponding scalar in §4 of the draft and verifies the fifth row, horizontality, regularity at both simple branch points and descent under $x\mapsto-x$. The check of descent first divides the $dx$ coefficient by $2x$. The five covectors have rank four, and their common kernel has dimension **one**. A separate comparison matched these reconstructed coefficients identically with the literal $p,C,q,g$ in Verify491.py.

On either side the actual nonzero section class and the reconstructed horizontal class therefore span the same line pointwise on a connected open. Their ratio is a nonzero **constant** because both are horizontal. The isomorphism in §1 makes this equality an equality of absolute degree-one classes up to that constant, including the smooth branch locus.

Finally restrict the two one-sided comparisons to the common open by additionally deleting $u=Z/27$ on the first side and $v=Z/27$ on the second. With $v=Z/u$ the second radical is $w_v=\gamma w_u/u^2$ where $\gamma=s^5(s-10)^3/(s-2)^2$. The two covers are thereby identified even at the remaining branch points. The pulled back total forms include the $ds$ term in $dv=d(Z/u)$. Their exterior product represents the cup of the actual classes up to a nonzero constant. The conclusion here is the comparison only. Whether this product is nonzero requires a further calculation.

## Source checks and scope

* [Doran and Kostiuk, §§4.2–4.3, especially pp. 18–20](https://arxiv.org/pdf/1911.00402#page=18) discuss orthogonal projection and identify a parabolic lattice in Proposition 2. Their examples there have genus-zero base. That proposition alone would leave the identification with the particular open edge class and its pairing to be explained. The argument above uses neither integral degeneration nor a genus-zero hypothesis.
* [Dettweiler and Wewers, §2, equation (18) and Corollary 2.2](https://arxiv.org/pdf/math/0411119#page=9) give the compatibility of compact and ordinary lifts and the induced parabolic pairing.
* [Stacks Project, Lemma 20.18.1](https://stacks.math.columbia.edu/tag/09V5) gives the stalk form of proper base change in topology used at the nodal fiber. It suffices that the class vanish on some neighborhood after shrinking.
* [Demailly, Complex Analytic and Differential Geometry, Chapter VI, p. 314](https://people.math.harvard.edu/~demarco/Math274/Demailly_ComplexAnalyticDiffGeom.pdf#page=314) describes the exponential sequence and the Picard group for compact Kähler manifolds. Here only the functorial quotient by integral $H^1$ for line bundles with zero integral Chern class is needed.

The standalone program requires Python 3 and SymPy with assertions enabled. It checks algebraic identities. The topological comparisons and the nonvanishing argument in §3 are mathematical deductions.

## Additional application to the constant-sum-4 section

For SecondPoint.md take $U=v$ and $s=r=1+x^2$, with $H=1$, $f=(1-x)(3+x)^3$, $g=(1+x)(3-x)^3$. All the one-sided arguments above apply. The first four columns of $L_0,\ldots,L_3$ with $x$ derivatives have determinant $-267246/275$ at $x=4$. Write $d=r-1$ and $N_*=d(d-9)^2$. A horizontal generator is

$$
 N_*\begin{pmatrix} p_0\\p_1\\p_2\\p_3\\p_4\end{pmatrix}=
 \begin{pmatrix}
 (d-1)(d^4-31d^3+288d^2-2349d+2187)/54\\
 (4d^3+59d^2-357d+324)/54\\
 (d-3)/18\\
 (d-1)(2d^2+45d+81)\\
 2d+3
 \end{pmatrix}.
$$

In the absolute lift $(p\,dv+C\,dr)/w$ the coefficients of $C$ are

$$
 \begin{aligned}
 C_e&=-\frac{v(v-27)}{27d^2(d-9)^3}
       \big[(d^2-2d+9)(2d^2+63d-81)+v(2d^2-9d+27)\big],\\
 C_h&=-\frac{4v}{(d-9)^3}(v+d^2+36d+27).
 \end{aligned}
$$

The same script reconstructs and verifies these expressions. The proof above identifies this class with the new actual section up to a nonzero constant. A substitution $r=r(s)$ pulls back the entire expression, including $dr=r'(s)ds$. If a different radical is used its multiplier must also be included.

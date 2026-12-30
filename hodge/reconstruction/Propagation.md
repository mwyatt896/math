# A degree bound in one direction and a finite criterion for the other

> **Work in progress** · [Research overview](../README.md) · [Verification scope](../CHECKS.md)

**Synthesis of branches 1, 3, 5 and 6. These are written arguments for review.**

## 1. A sharp norm bound for effective cycles

Let $X_d\subset\mathbf P^{2n+1}$ be a smooth complex hypersurface of dimension $2n$, $n\ge1$, $d\ge2$. For an effective middle cycle $Z$ of degree $e$, write $z=[Z]-e h^n/d$. Then
$$
 \boxed{0\le(-1)^n z^2\le (d-1)^{n+1}e^2/d.} \tag{1}
$$
The constant is sharp on linear $n$-planes by the self-intersection formula. Arbitrary signs require controlling the degrees of the positive and negative parts separately. The net degree of a signed cycle gives no such control.

Here is a short moving argument. For a fresh general center $p$ outside $X$, project by $\pi_p:X\to\mathbf P^{2n}$, a finite flat map of degree $d$. For an effective middle cycle $Y$ let
$$
 R_p(Y)=\pi_p^*\pi_{p*}Y-Y .
$$
It is effective since the pull-push contains each component with at least its multiplicity. It has class $\deg(Y)h^n-[Y]$ and degree $(d-1)\deg(Y)$.

We check the position of each residual against the **original** $Z$. Off the diagonal, triples $x\in |Z|,y\in|Y|,\ p\in\overline{xy}$ have dimension at most $2n+1$. Thus for a general center the locus of such pairs is finite or empty. At a point with no distinct $y$ over the same image, a residual contribution can only occur if $x\in|Y|$ and $p\in T_x X$. Indeed at an unramified point projection is a local isomorphism. By properness no other germ of the support enters over a small enough neighborhood, and the pulled-back cycle cancels there. On each component of $|Z|\cap|Y|$, the polar condition $p\in T_xX$ drops dimension by at least one for general $p$, by the incidence dimension bound. So the intersection dimension after one move is at most the larger of zero and the preceding dimension minus one.

After $n$ choices the intersection is proper, and it stays proper for one further general choice. After $n+1$ moves the class is $(d-1)^{n+1}e h^n/d+(-1)^{n+1}z$. Its intersection number with $Z$ is nonnegative by effectivity and proper position on the smooth ambient variety. This gives (1), with the other inequality by Hodge–Riemann. The extra move matters for the sign. Compare the classical projection methods in [Friedlander–Lawson, Moving Algebraic Cycles of Bounded Degree](https://dornsife.usc.edu/ericmfriedlander/wp-content/uploads/sites/233/2023/06/14.pdf).

## 2. Uniform coverage and propagation with jumps

Work over the family of all smooth degree-$d$ hypersurfaces above or any algebraic subfamily of finite type. At each fiber put

* $V_B$ equal to the rational span of integral primitive Hodge classes with $0<(-1)^n u^2\le B$,
* $A_\delta$ equal to the rational span of primitive projections of irreducible middle cycles of degree at most $\delta$.

Then
$$
 A_\delta\subseteq V_{d(d-1)^{n+1}\delta^2} . \tag{2}
$$
Indeed $d[Z]-e h^n$ is integral. Weak Lefschetz and duality identify perpendicularity to $h^n$ with primitivity here. For sextic fourfolds the constant in (2) is 750.

In the **other direction**, rational algebraicity of the middle Hodge classes on every fiber of this family is equivalent to
$$
 \boxed{\forall B\in\mathbf N\ \exists\delta\in\mathbf N\
     \forall s\text{ in the base},\quad V_B(s)\subseteq A_\delta(s).} \tag{3}
$$
If all primitive projections are covered the statement for rational classes follows by clearing denominators and including the ambient power. Conversely assume rational algebraicity on every fiber. The bounded marked space of pairs $(s,u)$ is finite over the base by [Cattani–Deligne–Kaplan, Theorem 1.1](https://arxiv.org/abs/alg-geom/9402009). It is enough to work over the full smooth parameter space and pull back, or take an algebraic stratification of the base. For each fixed $\delta$, membership $u\in A_\delta(s)$ is closed on this marked space. To see this, allow at most $b_{2n}$ effective cycles of degrees $1,\ldots,\delta$ via products of relative Chow varieties, also allowing shorter lists. Fundamental classes of these cycles are locally constant in a local trivialization of the smooth ambient family. Equivalently one can use the universal cycle along a curve and compatibility of cycle class with specialization. For singular parameter spaces, test along paths on local branches, with the same specializing class at the common point. On the parameter space with a mark and a tuple, linear span membership is therefore locally constant. It is a union of connected components and hence algebraic. Project properly to the bounded marked space, then take the finite union over degree lists. This argument does not require a uniform bound on the rational coefficients.

On each irreducible marked component, the union over $\delta$ covers the component by hypothesis. A complex variety cannot be a countable union of proper closed subsets of an irreducible component. Thus some single $\delta$ suffices throughout each component. Take the maximum over the finite list. The same proof works if coverage is known on an analytic open of each component. Dense success at unbounded degrees alone would not justify it.

This gives two ways to exploit the reduction. It suffices to verify the inclusion on very general points of each of the **finitely many bounded marked components**, including any whose image is just one point. For a prescribed $\delta$, Zariski density on each component suffices. The second option uses the same fixed degree throughout. Neither option produces the missing witness at an isolated point. Additional marks that occur at a jump are tested in their own right.

**One actual divisor.** Independently of rational algebraicity, $A_\delta$ has a common detector of degree at most
$$
 r\left(\left\lfloor\left(\frac{(2n)!}{n!}\delta\right)^{1/n}\right\rfloor+1\right),
 \qquad r=\dim A_\delta>0.
$$
Choose $r$ independent projected cycles. For an integral $n$-fold of degree $e\le\delta$, successive general hyperplanes and the restriction sequences give $h^0(Z,\mathcal O_Z(m))\le e\binom{m+n}{n}$. Bertini gives integral sections down to curves, and the final zero-dimensional scheme has length $e$. On $X$ there are at least $\binom{m+2n}{2n}$ sections by finite projection. Their ratio exceeds $\delta$ for the degree $m$ in parentheses. Thus each cycle lies in a nonzero cut. Multiply the equations. The union detects every nonzero element in the marked span since the polarized form is definite there and restriction through the support tests the pairings. For $n=2$ the parenthesis is $\lfloor\sqrt{12\delta}\rfloor+1$.

More generally suppose $r$ independent flat marks are given over a marked component. On the bundle of degree-$m$ cuts, the rank of restriction on that span can only rise on specialization. Indeed a basis of the kernel at the point extends as flat combinations in a local frame. Their zero images as germs of the proper direct image sheaf all vanish on a common neighborhood. Thus every nearby kernel contains that basis. Constructibility makes rank at least $k$ a Zariski closed condition. Proper projection gives the closed locus of fibers admitting such a cut. Generic simultaneous injectivity at fixed degree therefore extends to the whole component for that same marked span. B5 gives ten explicit examples. This conclusion is stronger than verifying nonzero readings of individual basis vectors one at a time.

## 3. Dwork transfer to signed surfaces

Use B3's finite torsor and notation. Let $S$ be a degree-$\delta$ integral affine surface in coefficient space on which the sextic discriminant is generically nonzero and a square. Write $Y_S$ for the reduced projective closure of its inverse image in the ordered-root space $y_i$, over the pointed open used in B3. Put $e=\deg C_S^+=\deg C_S^-$; odd permutations exchange the layers. We claim
$$
 \deg Y_S\le120\delta,\qquad e\le2160\delta,\qquad
 C_S^2\le388800000\delta^2. \tag{4}
$$

**Degree of the ordered roots.** In the affine coordinate ring of $S$, let $H(r)$ count polynomial functions of ordinary degree at most $r$. The projective Hilbert polynomial gives $H(r)-H(r-1)=\delta r+O(1)$. In each monomial replace the true coefficient weights $2,3,4,5$ by $2,3,3,3$. This enlarges the allowed space. Let $L_k$ be this larger filtered space, $h(k)=\dim L_k$, $v=e_2$ and $r=\lfloor k/3\rfloor$. A monomial either has an $e_2$ factor or has ordinary degree at most $r$. Hence $L_k$ is the sum of $v L_{k-2}$ and the ordinary filtered space $H_{\le r}$. Their intersection contains $v H_{\le r-1}$. When $v\ne0$ multiplication is injective since the ring is a domain. Thus
$$
 h(k)\le h(k-2)+H(r)-H(r-1).
$$
Summing the recurrence in steps of two gives $h(k)\le \delta k^2/12+O(k)$. If $v=0$, use $h(k)\le H(r)$ directly.

The polynomial ring in six ordered roots is free of rank 720 over the elementary symmetric polynomials with a homogeneous basis. For the bound it suffices to generate by the 720 homogeneous monomials obtained by eliminating each successive root with its monic polynomial of degrees $6,5,\ldots,1$. The coefficients are homogeneous in total root degree, giving weight $j$ to $e_j$. Substituting $e_1=6t,\ e_6=1$ does not increase weight. Passing to the inverse image of $S$ and restricting to the open closure can only add relations. The leading coefficient of its affine filtered Hilbert function is thus at most $720\delta/12$, giving degree at most $120\delta$.

**Degree of the layers.** The projective map $X\to\mathbf P^6,\ [x]\mapsto[x_1^6:\cdots:x_6^6:W]$ is finite with pullback $\mathcal O(6)$. It has 1296 sheets over the open ordered-root space with $\sum y_i=6t,\prod y_i=1$. The projection formula gives $36(2e)=1296\deg Y_S$. The sign projection of $C_S^+$ is $C_S/2$. It is an orthogonal projection on the positive primitive $(2,2)$ space. Equation (1) now yields $C_S^2\le 4\cdot125e^2/6$. This proves (4).

In the other direction an integral surface of degree $a$ on $X$ with nonzero sign projection has coefficient image of degree at most $900a$. It meets the torsor by the boundary argument of B3. The rational map to coefficients is given by forms of degree 30 after clearing denominators. Two general target hyperplanes pull back on the open to a proper zero-dimensional intersection, bounded by $30^2a$ by Bézout even after discarding base components. Its projected surface must split by B3. Thus the two searches have comparable algebraic degree costs up to explicit constants.

Let $E_\delta$ consist of parameters with a successful signed surface of degree at most $\delta$ and positive square. By (4),
$$
 E_\delta\subset T_{388800000\delta^2}.
$$
These $E_\delta$ are finite by the earlier bounded-mark result. A successful surface gives an actual cut of degree $30k$ whenever $(k+3)(k+4)>12\delta$, by B3. The converse we still need is $\forall B\,\exists\delta,\ T_B\subseteq E_\delta$. The inequality in (4) runs in the other direction. It cannot supply that missing bound.

## 4. An independent limit on direct complete-intersection coverage

The reverse criterion and B5 give a class of explicitly recoverable cycles. How far can even **all** ambient complete-intersection surfaces take us on the Dwork pencil?

For an ordered type $a_1\le a_2\le a_3\le3$, vary the polynomial tuples in $F_t=\sum p_i q_i$, $\deg p_i=a_i,\deg q_i=6-a_i$. Swapping factors negates the primitive class, so this suffices for all types. A nonzero invariant projection requires that $W^2$ survive modulo $(p_i,q_i)$, by pairing with the invariant class and the socle functional of the given cycle. This implies $W$ survives in degree six. At such a point the map from tuples to equations has derivative image the degree-six ideal of the tuple, of codimension $r$ given by its Hilbert function. It has constant rank $462-r$ on the regular open set. Adding the variable $t$ to the incidence gives derivative rank $463-r$, since the extra vector is $-6W$. Locally the image manifold in polynomial space meets the parameter line in an isolated point by the tangent test. The incidence is locally a fiber of the constant rank tuple map, of codimension $463-r$. In particular $t$ is constant on every irreducible incidence component meeting the success locus.

The affine equations are quadrics or linear equations in the tuple coefficients and $t$. Components of codimension $c$ are bounded in number by $2^c$. Indeed choose $c$ generic linear combinations of the equations. Each of the specified components survives as a component, since the Jacobian has rank $c$ at its good point. The affine Bézout inequality bounds the sum of degrees of these expected-codimension components. Everything is defined over $\mathbf Q$, with the successful open detected by a nonvanishing minor. Thus the finite parameter set is Galois-stable and consists of algebraic numbers. This argument does not decide the eliminant for any particular type.

**The plane type is impossible for $t\ne0$.** Restrict the coordinates to a putative plane, obtaining six linear forms on a three-dimensional vector space spanning its dual. Group nonzero proportional forms and in each group add the sixth powers of their scalar coefficients. Call a distinct direction active if this sum is nonzero. If one coordinate is zero, at most five directions remain and their sixth powers are independent by interpolation. Each group must then have size at least two, insufficient to span three directions. Assume all six are nonzero. If no group is active, the sextic equation contradicts $t\ne0$.

Restrict the identity to the vanishing line of any direction $P$. The product disappears. The remaining binary sixth powers of distinct directions are independent after grouping proportional restrictions, by the Vandermonde determinant. Directions with proportional restrictions are exactly those collinear with $P$ in the dual plane. Thus any line from $P$ to an active point different from $P$ must contain at least two active points other than $P$. If the active set is collinear, use a point outside its line, which exists by spanning (for one active point just use another direction). This is impossible. Otherwise, every line joining two active points contains at least three active points. Choose such a line with $m\ge3$ active points and an outside active point. The $m$ joins need $m$ distinct further points off that line, requiring at least $2m+1\ge7$ active points. There are only six.

For the remaining nine types, $r=32,37,54,62,71,92,106,122,141$. So fewer than $2^{432}$ smooth nonzero parameters can support **any** successful ambient complete-intersection surface. This loose bound counts parameters before quotient by phase. Taking linear combinations of such cycle classes cannot overcome their joint vanishing at a parameter. This explains the need to study broader support families. It does not prove that the number of Hodge parameters exceeds the bound.

## 5. A local cost using the node lattice

In a nodal section of degree $a$ of a smooth fourfold hypersurface of degree $d$, use B1's integral differences $b_p$ and notation $S=g_*A$ for a divisor on the resolved section. The other blowup calculation of H44d §5 gives $S^2=a HA^2+\sum b_p^2$. The same proof works for every $a$ by replacing the strict section class by $aH-2\sum E_p$. Hodge index for $H$ on the threefold, obtained by taking a limit of ample classes, gives $(H^2A)^2\ge H^3 HA^2$ with $H^3=ad$. Consequently
$$
    0\le S_{\rm prim}^2\le\sum_p b_p^2 .
$$
This bounds the square by the cost of the integral ruling vector. For the special sextic, $2150/81\le246$ as expected for the primitive group projection, whose square cannot exceed the original primitive square. Finding small integral vectors in the correct kernel remains essential. A dimension count does not control their lengths.

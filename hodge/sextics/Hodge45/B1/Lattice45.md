# Primitive invariant lattice and marked identification

> **Work in progress** · [Research overview](../../../README.md) · [Verification scope](../../../CHECKS.md)

This is a cross-check of Hodge-Wyatt-Ledger H309 and part of H650. The fixed norm argument in §3 substitutes a geometric hypothesis for the earlier height estimate. It uses neither H649 nor a Frobenius computation.

## 1. The signed plane class at Fermat

Let $H=H^4(X_0,\mathbf Z)/\mathrm{torsion}$ with its unimodular form, $d=h^2,\ d^2=6$, and $L=d^\perp$. Identify homology by Poincaré duality. Write $\Gamma=\mu_6^6/\Delta$, $u_i$ for the single-coordinate rotations, $G=\ker(\prod:\Gamma\to\mu_6)$, and $\chi=(\prod)^3$, so $\chi(u_i)=-1$.

By the plane computations of Hodge-Universal-Detection §4 the signed 54-plane class $\beta$ is in $L$, transforms by $\chi$, and satisfies $\beta^2=486,\ (\beta,\Pi)=9$ with reference plane $\Pi$. [Looijenga, Proposition 2.1 and Corollary 2.2](https://arxiv.org/pdf/1005.1733#page=5) supply the Pham generator $\sigma$ of $L$ over $\mathbf Z[\Gamma]$ with intersection polynomial $\prod_{i=0}^5(1-u_i)$. The dimension-four sign is positive. For the orthogonal projector $P_\chi$, character evaluation gives
$$
(P_\chi\sigma)^2=(\sigma,P_\chi\sigma)=2^6/6^5=2/243.
$$
Cyclicity makes this character space a line, so $(\beta,\sigma)^2=486(2/243)=4$. Orient $\sigma$ to obtain $(\beta,\sigma)=2$. Thus $(\beta,\Pi-4\sigma)=1$, proving indivisibility even in the full lattice.

At Fermat the invariant primitive $(2,2)$ space has dimension one. In the degree-12 Jacobian ring its monomial exponents lie in $[0,4]$ and must all agree modulo 6, so only $(2,2,2,2,2,2)$ occurs. The integral invariant primitive Hodge classes there are exactly $\mathbf Z\beta$. Their least positive square is 486. This minimum concerns the invariant Hodge line at zero.

## 2. Saturation at all smooth parameters

Let $e_G$ be group averaging and $V=L_\mathbf Q^G$. The projected classes $p_j=e_G u_0^j\sigma$ generate $e_G L$ and sum to zero by the cyclic sum relation. Passage to $\Gamma/G$ sends the intersection polynomial to $(1-u)^6$ modulo $u^6=1$. The coefficient at $u^j$ equals $1296(p_0,p_j)$. Write $M$ for the leading five-row, five-column block of the circulant with row $(2,-6,15,-20,15,-6)$. Then $\det M=7776$, so $p_0,\ldots,p_4$ form a basis of $V$.

For $x\in V$, put $q_j=(x,p_j)$, $q_5=-\sum_{j<5}q_j$, and let $q$ denote the first five coordinates. In this note $A=2592M^{-1}$. The square $N(x)$ satisfies $2N(x)=q^TAq$. For integer $q$, this last integer has parity $q_0+q_2+q_4$ by the diagonal of $A$.

Integral $q$ tests all translates of $\sigma$ by invariance, so the functional on $L$ extends integrally to $H$ since $L$ is primitive. Unimodularity gives a representative $z\in H$. Thus $x=z-(r/6)d$ for $r=(z,d)$, and $N(x)=z^2-r^2/6$. An integral square forces $6\mid r^2$, hence $6\mid r$, so $x\in L$. In particular
$$
K=L^G=\{q\in\mathbf Z^5:q_0+q_2+q_4\equiv0\pmod2\}.
$$
Under the basis change $q=(2a-c-e,b,c,d',e)$, its Gram matrix $D$ is
$$
\begin{pmatrix}
1590&1248&96&-96&-1248\\
1248&1248&672&624&-672\\
96&672&1248&1344&624\\
-96&624&1344&1248&672\\
-1248&-672&624&672&1248
\end{pmatrix}.
$$
Its determinant is $2^{17}3^{15}$. The signature is $(3,2)$ by the five nonzero Fourier eigenvalues $1,-27,64,-27,1$ of the original circulant. The polarization and the $G$-action transport over the smooth family. A flat marking therefore gives the same lattice at each smooth parameter. The Hodge line need not be flat.

## 3. Conditional identification at the marked special fiber

Use H650's marking from $0$ along $t=is$ to $s=4\sqrt5$. **Assume the old real-line enclosure**, with $X_0=1$,
$$
2<N(X)<3,\qquad
\left\| X-q_*/280\right\|_\infty<10^{-40},\qquad
q_*=(280,-546,546,-280,60,-60).
$$
Here $X$ spans the marked real invariant primitive Hodge line. This step assumes the enclosure. The separate Marked.md and marked45.py reconstruct it with integer intervals.

**Assume also** that an integral invariant primitive Hodge class of square $174150$ is given in this fiber. Its six coordinates satisfy $q=q_0 X$, hence $2q_0^2<174150<3q_0^2$. Since $3\cdot240^2=172800$ and $2\cdot296^2=175232$, we have $241\le |q_0|\le295$. Consequently
$$
|280q_j-q_0 q_{*,j}| < 280\cdot295\cdot10^{-40}=82600\cdot10^{-40}<1.
$$
These integers all vanish. In fact any strict enclosure of radius $1/82600$ works with the same norm bounds. The combination $26\cdot280+13(-546)-3\cdot60=2$ gives $140\mid q_0$, forcing $q_0=\pm280$. Thus $q=\pm q_*$.

The first five coordinates of $q_*$ have gcd 2, and halving violates the parity in §2 because $(280+546+60)/2=443$. Equivalently its adapted coordinates $v_*=(443,-546,546,-280,60)$ have gcd 1. Therefore this class is indivisible in $K$ and in $H$, since $K$ is primitive in $H$. The existence hypothesis is essential. Closeness alone cannot establish that the line contains any nonzero integral point.

## 4. Projected integral classes

The adapted coordinates $v_\beta=(3,-2,2,-2,2)$ and $v_*$ have squares 486 and 174150 respectively. Multiplication gives
$$
Dv_\beta=(162,0,0,0,0),\qquad Dv_*=(27378,23328,18144,41472,41472).
$$
Each pairing vector has gcd 162. For $v$ equal to either vector, $K^\vee\cap\mathbf Qv=\mathbf Zv/162$. Indeed integral pairing against a basis is precisely the gcd test. All elements of $K^\vee$ arise from orthogonal projection of integral topological classes by primitivity and unimodularity. For an integral class $Z$, write $P(Z)=e_G Z-(Z,d)d/6$. If $P(Z)=nv/162$, then $(v,Z)=3n$ or $1075n$ respectively.

For the first adapted basis vector $w$, $w/2$ has integral raw coordinates $(1,0,0,0,0)$ and square $795/2$. In the extension argument of §2 this forces $r^2\equiv3\bmod6$, hence $r\equiv3\bmod6$. Therefore $w\equiv d\bmod2H$. Both displayed vectors equal $w$ modulo $2K$, giving $n\equiv(Z,d)\bmod2$. These conditions alone do not imply algebraic realization.

## Verification scope

Lattice45.lean checks the integer implications of the sign pairing, the inverse matrix identity, saturation arithmetic, change of basis, minimum on the sign line, the two norms, primitivity calculations and the scaled integer consequences of the enclosure. The accompanying lattice45.py recomputes determinants, gcds and thresholds. Geometric inputs, period enclosures, ambient cohomology and the existence hypothesis in §3 remain outside the formalization.

# Two possible transfers of the fixed first pencil over the rational base

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

**Scope.** Fix the first pair of H494. Allow any nonconstant $r\in\mathbb C(s)$, with $s$ the first triple sum. Set $Z=[s(c-s)]^3$ and
$$
 r=1+X^2,\qquad f=(X-1)^2(1+X)^3(3-X)^3,\qquad g=f(-X).
$$
The second pencil has moving branch values $Z/f,Z/g$ in the $v$ coordinate, besides $0,\infty$. Ask when there is a nontorsion elliptic section anti-invariant on that double curve. Allow scalar twists in the parameter and finite extension of the parameter field for the section. Do not further cover the elliptic base variable $v$.

**Result under review.** Necessarily $r$ is affine in $s$. The only possible $Z$ in that variable is
$$
 [r(10-r)]^3\quad\text{or}\quad [(2-r)(10-r)]^3 .
$$
Both work. They give $c^6=10^6$ and $c^6=-8^6$. This result concerns one first pencil, with no bound on the reparametrization degree. It leaves open a multivalued relation between $r,s$, other first pencils and other kinds of surfaces.

## 1. The test

Use the necessary part of H458 and H462. On the splitting curve write
$$
 x=27/v,\quad a=27f/Z,\quad b=27g/Z,\quad w_0^2=x(x-a)(x-b).
$$
Both normalized positions vary. In the nonsplit case a constant would force both constant by conjugation, contradicting variation of $f/g$. In the split case $X$ is rational in $s$, so $f(X),g(X)$ have degree $8\deg X$ while $Z$ has degree six. The positions are generically distinct and avoid $0,1,\infty$.

The anti-parabolic group has dimension five. Local invariant dimensions at $0,1,a,b,\infty$ are $0,1,0,0,0$. By the compact argument in Parabolic501.md §§1–4 the nontorsion anti-section gives a nonzero locally flat class annihilating the holomorphic two-form and all its derivatives. The same proof works with variable positions, after shrinking and passing to a parameter extension. In this coordinate the form has periods given up to nonzero scalar by $F(x)\,dx/w_0$ with $L F=0$, $L=D[A D]-2/9$, $A=x(1-x)$. Changing scalar or nonzero derivation preserves dependence of the first five columns by triangularity.

Put $B_a=1/(x-a)$ and similarly for $b$. Use multipliers $Y=(1,B_a,B_a^2,B_b,B_b^2)$ of $F\,dx/w_0$. They are parabolic since the local pairing with the invariant cycle at $1$ has zero residue. As in H458, an exact combination has multiplier $w_0 L(Q/w_0)$ for rational $Q$. Indeed a primitive with negative derivative can be written $CF+D_1 F'$ on the two-dimensional solution space. The Wronskian is a nonzero constant divided by $A$. The coefficients times $w_0$ are single-valued of moderate growth and hence rational, by regular singularity. Comparing coefficients gives $C=-A(D_1/A)'$, $Q=w_0D_1/A$. Conversely the Lagrange identity gives a primitive. At $a,b$ a pole of $Q$ of order $m>0$ gives order $m+2$, impossible. At ordinary points there can be no pole. The indicial factors at $0,1$ on order $n$ are $(n-1/2)^2,-n^2$, so $Q$ vanishes at zero and is regular at one. At infinity the factor on $x^d$ is $-(d-3/2)(d-1/2)-2/9$, nonzero for integral $d$. This forces $Q$ bounded there and hence zero.

Differentiating in $a,b$ gives matrices $K,L_b$. Reduce the cube $B_a^3$ by $w_0 L(xB_a/w_0)$ and exchange $a,b$ for the other cube. TransferFaces.py derives the matrices and compares the nontrivial column to Transfer501.py. Use
$$
 V_0=(1,0,0,0,0)^t,\qquad V_{j+1}=V_j'+(a'K+b'L_b)V_j
$$
in a parameter on the splitting curve. The necessary test is $\det(V_0,\ldots,V_4)=0$ identically. No converse is used.

## 2. Two local tests

Take $a$ as variable generically. Modulo the first three columns let the third derivative have coordinates $m,k$. If the projected connection on the last two coordinate vectors has columns $(A_3,B_3),(A_4,B_4)$, dependence is equivalent to
$$
 m^2 B_3+mk(B_4-A_3)-k^2 A_4+mk'-km'=0.
$$
Indeed the differentiated discarded combination projects to a multiple of $(m,k)$. The first three pivots are $1,1/2,3/4$. Multiply by $3456a^4b^4(a-1)^2(a-b)^4(b-1)^2$ to obtain a polynomial $N$ in $a,b,b',\ldots,b^{(4)}$. TransferFaces.py recomputes the following by exact expansion.

* For a gap $e=b-a$ of strictly smaller magnitude than the motion $u$ of $a$, write $e\sim C u^p$. At a pole take $u=a$. The leading coefficient of $N/(e^6 u^6)$ is $4(p-1)^2$. At an ordinary finite center $a_0\notin\{0,1\}$ use $u=a-a_0$. That of $N/(e^6u^{-6})$ is $-2592a_0^8(a_0-1)^4p^2$. Use $b'=1+eX_1$, $b^{(j)}=eX_j$ for $2\le j\le4$, and $u^j X_j$ tending to the falling factorial $(p)_j$. The discarded terms vanish by the checked powers of $u$ and $e/u$. Neither limit can vanish in the respective ranges $p<1$ and $p>1$.
* Suppose $a$ vanishes to order three with $b$ tending to a nonzero finite $B$. If $b-B$ has order $n=1$ or $2$, set $p=n/3$. Terms have weights $i+jp$ on factoring $a^i(b-B)^j$ and using the scaled derivatives $a^k b^{(k)}/(b-B)$. For $B\ne1$ the lower pairs are $(-3,3),(-2,1),(0,0)$ with coefficients $5184B^8p^7(B-1)^2,-648B^9p^3(B-1)^3(p-1),-243B^8(B-1)^4$. The first wins uniquely at $1/3$ and the second at $2/3$. For $B=1$ the pairs are $(-3,5),(-2,4)$ and the first wins with $324p^7$ in both cases. All four possibilities are excluded.

## 3. From arbitrary degree to two values

At any pole of $r$ the roots $f,g$ are both asymptotic to $-r^4$ with ratio tending to one. At a finite point of $s$, $Z$ has no pole, so $a,b$ would be coalescing poles, impossible by the first test. At infinity a polynomial $r$ of degree $d\ge2$ would give pole order $4d-6>0$ and the same contradiction. Orders can be multiplied by common ramification on the splitting curve. This proves the affine claim.

Write $Q(r)=s(c-s)$, now quadratic. At $X=0$, $f=27-72X^2+8X^3+O(X^4)$. A zero of $Q(1)$ is impossible by the pole test. Otherwise the center is $729/Q(1)^3$. If ordinary, a nonzero quadratic term in $a$ would give motion of order two and gap of order three, excluded. Thus
$$
 Q(1)^3=729\quad\text{or}\quad Q'(1)/Q(1)=-8/9 .
$$
At $X=3$, $r=10$. If $Q(10)\ne0$, then $a$ vanishes to order three and $b$ tends to a nonzero unit. By the second test $b-b(3)$ must have order at least three. Thus $Q$ agrees through order two with a constant times $g^{1/3}$ in the variable $r$.

The following are all resulting possibilities for $Z$. The first two correspond to $Q(10)=0$. The last uses the Taylor condition at 10. The free parameter $h$ in this table is called b in the program.

| $Z$ | Monic gcd |
|---|---|
| $[(10-r)(1+h(r-1))]^3$ | $(h-1)(h+1)$ |
| $h[(10-r)(1-7(r-1)/9)]^3$ | $h$ |
| $h[1+5(r-10)/36+7(r-10)^2/5184]^3$ | $h$ |

For each family Transfer501.py computes the determinant in $X$ by four Taylor derivatives over $\mathbb Q(h)$ at $X=4,5$. Each sample numerator is multiplied by the numerator of $Z(Z-27f)(Z-27g)$ there **before** taking the gcd. Thus values spoiling the specialization are retained. Both samples have $fg(f-g)\ne0$, and the connection has no other singular denominators. Only the Taylor coefficients through order four can affect the result. In the last two rows $h=0$ would give $Z\equiv0$. In the first row write $Q=\zeta(10-r)(1+h(r-1))$ with $\zeta^3=1$. Its vertex value is $c^2/4$, so $c^6=(1+9h)^6/h^3$. This gives the two stated values. The presence of both signs is certified by explicit points in the first draft and SecondPoint.md, with no inference from a zero determinant. Scaling a coordinate by a sixth root of unity relates the choices with the same $c^6$.

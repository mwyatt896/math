# An independent period and intersection check

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

**Working audit F, H501.** Let $F=\sum_{i=0}^5 x_i^6-cP$, $P=\prod_i x_i$, and $\Theta=\iota_E(dx_0\wedge\cdots\wedge dx_5)$ for the Euler vector field $E$. Use normal-first residue, so $\operatorname{Res}((dF/F)\wedge a)=a|_X$ and the oriented tube integral is divided by $2\pi i$. Set $\Omega=\operatorname{Res}(\Theta/F)$, $e_j=\nabla_c^j\Omega$ and $\xi=(e_0+84e_1+532e_2)|_{10}$. Write $\Pi\Sigma=[\Sigma]-(\deg\Sigma/6)h^2$.

The sign and integer in the hypothesis

$$
\Pi\Sigma=-576\,\xi/(2\pi i)^2
\tag{H}
$$

are supplied independently. This note does not infer (H) from the numerical value of the series. Sections 1–3 check the absolute cup pairing. Section 4 needs only (H), invariance of the cycle with integer multiplicities, and a free group action on the torus. Section 5 audits the older argument in case only proportionality is available.

## 1. A direct five-step reduction

For a monomial $A$ of degree $6(k-1)$ put $[A]_k=(k-1)!\operatorname{Res}(A\Theta/F^k)$. Then $\nabla_c[A]_k=[AP]_{k+1}$. Differentiation is valid on a locally fixed tube in the complement, or by the Gauss–Manin connection. For $\deg B=6k-5$, the projective form $(B/F^k)\iota_{\partial_i}\Theta$ has derivative $\partial_i(B/F^k)\Theta$ by homogeneity. Exactness gives

$$
[B F_i]_{k+1}=[\partial_i B]_k,\qquad F_i=\partial_i F.
$$

With $B=x_i A$ this gives
$6[x_i^6 A]_{k+1}=(c\nabla_c+1+\deg_{x_i} A)[A]_k$.
With $k=5$ and $B=(x_1\cdots x_5)^5$, the $i=0$ derivative of $B$ is zero, giving

$$
6 e_5=c[(x_1\cdots x_5)^6]_6.
$$

Apply the raising formula at five distinct indices $1,\ldots,5$, each with current exponent zero. This proves $6^6 e_5=c(c\nabla_c+1)^5\Omega$ directly, including $c=0$. It also checks that no constant of integration is missing from the earlier coefficient-variation derivation.

Let $\langle a,b\rangle=(2\pi i)^{-4}\int_{X_c} a\smile b$ and $Y=\langle e_2,e_2\rangle$. Filtration gives zero for $i+j<4$. Successive differentiation gives

$$
\langle e_1,e_3\rangle=-Y,\quad \langle e_0,e_4\rangle=Y,\quad
\langle e_2,e_3\rangle=Y'/2,\quad
\langle e_1,e_4\rangle=-3Y'/2,\quad
\langle e_0,e_5\rangle=5Y'/2 .
$$

The coefficient of $\nabla_c^4$ in $(c\nabla_c+1)^5$ is $15c^4$. Pairing with $e_0$ therefore gives $((c^6-6^6)Y)'=0$.

## 2. Signed compact trace at the Fermat point

This computation is independent of the normal tube through the Fermat plane. Use the ordered open cover $x_i\ne0$, equal at Fermat to $F_i\ne0$, on the ambient space and its restriction to $X_0$. Take total differential $D=\delta+(-1)^p d$ in Čech degree $p$, and total cup sign $(-1)^{q p'}$ for a form of degree $q$ followed by Čech degree $p'$.

### The projective trace and the boundary sign

On $\mathbb P^m$ the cocycle $L_{ij}=d\log(x_j/x_i)$ represents $2\pi i h$. For instance $A_i=\partial\log(|x_i|^2/\sum|x_j|^2)$ satisfies $\delta A=L$ and $dA_i=-2\pi i\omega_{\rm FS}$ with $\int_{\mathbb P^1}\omega_{\rm FS}=1$. Thus $[L]=[-dA]$. The ordered product of the successive log ratios is $\Theta_m/\prod x_i$, where $\Theta_m$ denotes the Euler contraction in $m+1$ variables. The total cup sign gives

$$
\int_{\mathbb P^m}\left[\frac{\Theta_m}{\prod_{i=0}^m x_i}\right]
=(-1)^{m(m-1)/2}(2\pi i)^m.
\tag{1}
$$

With this convention, total residue on logarithmic cochains is $\mathcal R=(-1)^p\operatorname{Res}$, so $\mathcal R D=-D\mathcal R$. Suppose $b$ is a logarithmic degree-nine lift of a degree-eight class $a=\mathcal R b$ on the fourfold, with $Db$ regular. Its compact pairing satisfies

$$
\int_{\mathbb P^5}[Db]=-2\pi i\int_{X_0}[a].
\tag{2}
$$

Indeed, use smooth coefficients to replace $Db$ by a global form $T=Db-DC$ with $C$ smooth. Then $D(b-C)=T$. A partition of unity removes the positive Čech degrees of $b-C$ successively by total coboundaries, giving a global smooth logarithmic form $B$ with $dB=T$ off $X_0$. Its residue represents $a$, since $\mathcal R C=0$ and $\mathcal R$ anticommutes with $D$. Stokes on the complement of a small tube gives (2), since the boundary is the negative of the normal-first tube. Locally only the term $dF/F$ contributes to the limiting circle integral. This argument compares the algebraic connecting cochain to ordinary compact integration and fixes the sign.

### Descent and cup square

Put $\omega=P^2\Theta$, $I_i=\iota_{\partial_i}/F_i$ and $\Theta_{ijk}=\iota_{\partial_k}\iota_{\partial_j}\iota_{\partial_i}\Theta$. Start with $2\omega/F^3$ in degree $(0,5)$ on the complement. Add $D$ of the cochains $I_i\omega/F^2$ and $I_jI_i\omega/F$ of degrees $(0,4)$ and $(1,3)$. These descend to projective forms by horizontality and weight. The cubic pole on a single chart cancels by $dF\wedge I_i\omega=\omega\bmod F$, using $dF\wedge\omega=6F P^2\,dx_0\wedge\cdots\wedge dx_5$. The double pole on an overlap cancels by $dF\wedge I_jI_i\omega=(I_i-I_j)\omega\bmod F$. Any remaining double pole on a single chart can be removed by adding the derivative of a simple pole primitive there, using the same contraction rule on the new top numerator. This changes only single and double overlaps. All poles are now at most simple, and total closedness forces each differential to have at most simple poles, hence the entries are logarithmic.

On triple overlaps the resulting residue is

$$
C_{ijk}=\frac{P^2\Theta_{ijk}}{F_i F_j F_k}\bigg|_{X_0}.
\tag{3}
$$

In fact $\delta(I_jI_i\omega)$ on a triple equals $dF\wedge I_k I_j I_i\omega\bmod F$. The total residue sign is positive in degree two. The other entries of the residue have form degrees three and four. Consequently only (3) contributes on a plane, and only its product with itself contributes to the square on $X_0$ by form degree.

For the increasing five indices $i,j,k,l,r$ omitting $m$, in the chart $x_m=1$ one has $\Theta=(-1)^m dx_i\wedge dx_j\wedge dx_k\wedge dx_l\wedge dx_r$. Thus $\Theta_{ijk}\wedge\Theta_{klr}=(-1)^m F_k\operatorname{Res}(\Theta/F)$ on this chart. Restoring homogeneity, the ordered cup on that overlap is

$$
(C\smile C)_{\widehat m}
=(-1)^m\frac{P^4 x_m}{\prod_{j\ne m}F_j}\operatorname{Res}(\Theta/F).
$$

This equality glues across $x_m=0$ by regularity on the overlap. The cup sign $(-1)^{2\cdot2}$ is positive. Lift by replacing the residue by $\Theta/F$ in this expression. Its Čech differential is

$$
\frac{P^4\Theta\sum_m x_m F_m}{F\prod_j F_j}
=\frac{6 P^4\Theta}{\prod_j F_j}
=\frac{1}{6^5}\frac{\Theta}{\prod_j x_j}.
$$

Formula (1) has positive sign for $m=5$. Formula (2) therefore gives $Y(0)=-6^{-5}$. Section 1 now gives

$$
Y(c)=\frac{6}{c^6-6^6},\qquad
\langle\xi,\xi\rangle=532^2\frac{6}{10^6-6^6}=\frac{57}{32}.
$$

The transport uses a path in the smooth complex parameter locus avoiding all six singular values. The displayed rational function has no path ambiguity.

## 3. Fermat plane and the earlier tube argument

For $\zeta=e^{\pi i/6}$ let $L$ be $x_{2j}=\zeta y_j$, $x_{2j+1}=y_j$. Pull (3) back to the charts $0,2,4$. The contraction $\Theta_{024}$ restricts to $\Theta_2(y)$ with positive sign. The factor $P^2$ contributes $\zeta^6\prod y_j^4$ and the three derivatives give $6^3\zeta^{15}\prod y_j^5$. Applying (1) with $m=2$ gives the signed period

$$
(2\pi i)^{-2}\int_L e_2=-\zeta^{-9}/6^3=\zeta^9/6^3.
$$

The normal tube in the earlier draft agrees. Set $x_{2j}=\zeta y_j+z\bar y_j^5$ and $x_{2j+1}=y_j$ with $|z|\|y\|^4$ small and constant. Replacing $y$ by $\lambda y$ replaces $z$ by $\lambda z/\bar\lambda^5$. The derivative of $F$ at $z=0$ is $6\zeta^5\sum|y_j|^{10}$, which never vanishes on the plane. On $y_2=1$, $\Theta=-dx_0\wedge\cdots\wedge dx_4$ pulls back to $-25z^2(\bar y_0\bar y_1)^4\,d\bar y_0\wedge dy_0\wedge d\bar y_1\wedge dy_1\wedge dz$. The fiber residue uses just the leading term, since the numerator starts at $z^2$ and the pole has order three. Dividing the two radial integrations by $(2\pi i)^2$ gives $4r_0^9r_1^9 dr_0dr_1=du_0du_1/25$ for $u_j=r_j^{10}$. The integral of $(1+u_0+u_1)^{-3}$ over the quadrant is $1/2$. The residue coefficient is $-50\zeta^{-9}/6^3$ before radial integration. The scaling law and compactness allow one small radius on the whole plane. The omitted line of the affine chart has measure zero.

The three shift exponents have even sum, since the sum of the coordinate exponents is zero mod six. Conversely for even sum one can choose the three odd-index exponents to solve the product condition. Thus there are $108$ planes. Exactly two shifts vanish in $3\cdot2=6$ cases. Exactly one vanishes in $3(2^2+3^2)=39$ cases. The other counts are one identical plane and 62 disjoint planes. Along a common point the two distinct tangent planes are transverse inside $X_0$. Along a common line the excess bundle has degree $-3-1=-4$, with $-3$ from $c_1(N_{L/X_0})$ and $1$ from the normal of the line in the other plane. Self-intersection is $c_2(N_{L/X_0})=21$ from $(1+h)^3/(1+6h)$. Therefore the primitive orbit average has square $(21-24+39)/108-1/6=1/6$. In the Fermat Jacobian ring invariance forces equal exponents, and character three in every slot selects just $P^2$ in degree twelve. The invariant primitive $(2,2)$ line hence gives the second check $Y(0)=(\zeta^9/6^3)^2/(1/6)=-6^{-5}$.

## 4. A short spacing proof from the free action

Take $x_5=1$ and orient the four-torus by increasing $\arg x_1,\ldots,\arg x_4$ in that order, each radius one. For $c$ near ten and $|x_0|=1$, the modulus of $cP$ exceeds the sum of the moduli of all other terms. Rouché gives a unique simple root in $|x_0|<1$ over each point. Its graph $\Gamma$ is a compact oriented integral cycle varying continuously, hence locally flat in homology. A root at zero causes no singularity of the graph.

Here $\Theta=-dx_0\wedge\cdots\wedge dx_4$. The negative sign cancels that of the expansion $1/F=-(cP)^{-1}\sum_{j\ge0}(\sum x_i^6/(cP))^j$. The $x_0$ integral is the positively oriented circle integral, with all other circles in their chosen order. Every constant term requires the six multinomial exponents to coincide. Thus

$$
\int_\Gamma\Omega=(2\pi i)^4\sum_{n\ge0}\frac{(6n)!}{(n!)^6 c^{6n+1}}.
$$

Uniform convergence near ten permits differentiation. For $W(n)=532n^2+126n+9$ the multiplier at ten is

$$
1-\frac{84(6n+1)}{10}+\frac{532(6n+1)(6n+2)}{100}=\frac9{25}W(n).
$$

Consequently, with $a_n=(6n)!W(n)/((n!)^6 10^{6n})$,

$$
\int_\Gamma\frac{\xi}{(2\pi i)^2}=-R,\qquad
R=\frac{18\pi^2}{125}\sum_{n\ge0}a_n>0.
\tag{4}
$$

The minus sign here comes from $(2\pi i)^2=-4\pi^2$.

**Divisibility.** The open $U=\{x_1x_2x_3x_4x_5\ne0\}\cap X$ contains $\Gamma$. Normalize the product-one diagonal sixth roots by $\lambda_5=1$. Then $\lambda_1,\ldots,\lambda_4$ are arbitrary and $\lambda_0$ is forced. The resulting $G$ of order $6^4=1296$ acts freely everywhere on $U$, even on $x_0=0$. The graph is invariant by uniqueness of the root, and the phase translations preserve orientation.

Write $f:U\to U/G$. The restriction of the invariant cycle with integer multiplicities $\Sigma$ is the pullback of an **integral** cycle $\bar\Sigma$ downstairs. Indeed the finite covering is locally in the analytic topology a disjoint union of isomorphisms, and invariance gives identical multiplicities on every lift. The ordinary integral cohomology class Poincaré dual to the locally finite cycle satisfies the same pullback identity. Since $f_*[\Gamma]=1296[\Gamma/G]$ and $h|_U=0$ by $x_5\ne0$,

$$
n=\Gamma\cdot\Sigma=\int_\Gamma\Pi\Sigma
=1296\int_{\Gamma/G}[\bar\Sigma]\in1296\mathbb Z.
\tag{5}
$$

This calculation requires neither proper intersection of the displayed representatives nor a choice of generic radii.

For any independent scale $\Pi\Sigma=\pm N\xi/(2\pi i)^2$ with $N>0$, (4)–(5) put $R$ in $(1296/N)\mathbb Z$. Under (H) the signed intersection is $n=576R$, so $R\in(9/4)\mathbb Z$. To locate it, observe that $a_0=9$, $a_1=720\cdot667/10^6<1/2$, and for $n\ge1$,

$$
4W(n)-W(n+1)=1596(n-1)^2+2506(n-1)+279>0,\qquad
\frac{a_{n+1}}{a_n}<4(6/10)^6<\frac15.
$$

The inscribed hexagon and circumscribed octagon give $3<\pi<8(\sqrt2-1)<10/3$. Hence

$$
\frac{45}{4}<\frac{18\cdot9\cdot9}{125}<R
<\frac{18(100/9)}{125}\left(9+\frac58\right)=\frac{77}{5}<\frac{63}{4}.
$$

The sole admissible value is $R=54/4=27/2$. This gives

$$
\Gamma\cdot\Sigma=7776,\qquad (\Gamma/G)\cdot\bar\Sigma=6,\qquad
\sum_{n\ge0}a_n=\frac{375}{4\pi^2}.
$$

From (H) and the separate compact pairing, $(\Pi\Sigma)^2=590976$ and $6\Sigma^2-(\deg\Sigma)^2=3545856$. These are consequences of the given scale. No use of either square or of a bound for the degree is needed in (4)–(5).

## 5. Audit of degree and of the earlier argument without (H)

Let $\mathcal W$ be the projective closure of the joint image in coordinates $[w_0:\cdots:w_5]$. The morphism $[x_i]\mapsto[x_i^6]$ pulls a hyperplane back to $6h$. Over the dense torus the sum normalization $\sum w_i=10$ recovers the affine coordinates. This morphism on the full cycle has generic degree $1296$, by the kernel of the product-one map. Thus $36\deg\Sigma=1296\deg\mathcal W$ by projection, or $\deg\Sigma=36\deg\mathcal W$. This gives divisibility without identifying the degree itself.

For a sharper version of the older isolated-point bound, define the height of a rational expression in $(s,u,\eta)$ as the larger total degree of a chosen numerator and denominator. Heights of sums, products and quotients are bounded by sums of heights. The following bounds need no cancellation.

* For the first point, the two cubics have degree at most 12. The Sylvester determinant for $H$ uses six rows of degree at most one in $(s,u)$ and four of degree at most five. Hence $\deg H\le26$. The other bounds are $\deg C\le8$, $\deg D,\deg L_0\le50$, $\deg J\le75$. Thus $\ell=-L_0/(uD)$ and $y=2iJ\eta/(u^2 C^2H^3)$ have heights at most 51 and 96.
* For the second point the bidegrees in $(s,t)$ of $W,d,C,J$ are bounded by $(7,2),(19,5),(21,6),(27,8)$. Substituting $t=u/Z$, multiplying a polynomial of bidegree $(a,b)$ by $Z^b$ gives total degree at most $a+6b$. Clear $Z^6$ in $C/d$ and $Z^8$ in $i\eta J/(32t^2s^9(s-10)^3W^3)$. The heights of $\ell,y$ are at most 57 and 81. The second denominator before substitution has bidegree at most $(33,8)$.
* On either side $U$ has height at most six. Thus $p=-1/(U\ell)$ has height at most 63, and $q=(1+p(Uy-1))/2$, $1-p-q=(1+p(-Uy-1))/2$ have height at most $63+6+96=165$. All three share a denominator within this bound. Multiplication by $s$ or $10-s$ gives height at most 166 for each $w_i$.

In particular the rational map from $\eta^2=uF_u$ in three variables to $\mathcal W$ has a common denominator giving projective coordinates of degree at most $332$. Here $F_u=u^2-Tu+P$ uses the cover notation of the draft, with $P=(s-10)^3(s-2)^5$. The inverse on a dense open recovers $s,u$ and the sheet from either completed ordinate. Two generic hyperplanes meet the image inside that open and give isolated preimages, so $\deg\mathcal W\le 9\cdot332^2$ by affine Bézout.

For the original intersection bound use the six equations in eight complex variables described in §7 of the draft. The radical equation has degree at most nine. The five remaining equations $x_i^6=w_i\prod_{j=0}^4x_j$ have degree at most 172 on clearing denominators. On the dense open where the cover is unbranched, coordinates nonzero and inverses regular, their differential has rank six by the radical derivative and the invertible logarithmic block $6I-\mathbf1\mathbf1^t$ of size five. The sixth torus equation follows from $\prod_i w_i=1$.

The omitted loci in each projective component have complex dimension at most one. Their images in squared-radius space in the affine chart have measure zero, by stratification and Sard. Choose radii near one avoiding those images and regular for the four squared radii on the dense smooth locus. The graph remains in the same homology class by strict dominance. The real intersections are transverse and finite, since they form a closed discrete subset of the compact graph. The twelve real equations from the six complex equations together with the four radius constraints have nonsingular real Jacobian there. Complexification in independent coordinate and conjugate variables is an invertible linear change of variables and equations over $\mathbb C$. Each such intersection therefore yields an isolated complex point, even if the cleared equations have other components. The isolated-point Bézout bound gives

$$
|n|\le B=2^4\cdot9^2\cdot172^{10}<10^{26}.
$$

The older $10^{50}$ bound is consequently safe. If only nonzero proportionality holds, set $k=6\Sigma^2-(\deg\Sigma)^2$. Hodge–Riemann gives $k>0$, and it is integral. The primitive square $k/6$ and the computed $57/32$ give $R^2=171n^2/(16k)$. Hence $k<171B^2/16$ since $R>1$. Any distinct value differs from $729/4$ by at least $1/(16k)$, by putting both over $16k$.

The companion script checks this fallback with a positive series for $\pi^2$ independent of the earlier arctangent method. The identity $\pi^2=18\sum_{m\ge1}1/(m^2\binom{2m}{m})$ follows from $(1-x^2)f''-xf'=2$ for $f=(\arcsin x)^2$, $f(0)=f'(0)=0$, evaluated at $x=1/2$. The term ratio is $m^2/(2(m+1)(2m+1))<1/4$. Both tails therefore have elementary geometric upper bounds. This fallback is independent of (H) but retains the original hypothesis of nonzero proportionality.

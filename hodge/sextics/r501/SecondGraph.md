# The second quartic via a Hessian and a 3-isogeny

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

Over $\mathbb C(v)$ let $t=1/v$ and
$$
 f=v^2+2(r^2+16r-44)v+(r-10)^3(r-2),\qquad w^2=vf.
$$
The quartic has invariants $I=16v(v+216)$, $J=128v(v^2-540v-5832)$ and discriminant $(4I^3-J^2)/27$. The double cover of the $r$-line is generically smooth of genus one with $j=v(v+216)^3/(v-27)^3$. This suggests the 3-isogenous companion of the triple curve. The following equations give an independent construction of an odd point, with the sign fixed by its derivative.

Differentiate at fixed $v$ and set
$$
 H=f_r^2-\tfrac43ff_{rr},\qquad X=H/f,\qquad
 x=-X/(64v),\qquad Y=i w X_r/(512v^2).
$$
The Hessian identity
$$
 (H_r f-H f_r)^2=H^3-\tfrac{16}3 I H f^2-\tfrac{64}{27}J f^3
$$
gives $Y^2=G(x)=x^3+A'x+B'$ with
$$
 A'=-(1+216t)/48,\qquad B'=(1-540t-5832t^2)/864.
$$
This map has degree four. Indeed $H=f_r^2$ at a simple root of $f$, so $X$ has degree four on the $r$-line. The source and the target each have degree two over their horizontal coordinate. In particular there is no choice of origin on the source quartic needed to write the map.

At $a=-1/4$ one has $G(a)=-(27t-1)^2/108$, and $3a^4+6A'a^2+12B'a-(A')^2=0$. The two points at this abscissa and infinity form an order-three subgroup. For its normalized Vélu map put
$$
 \nu(x)=x+\frac{2(3a^2+A')}{x-a}+\frac{4G(a)}{(x-a)^2}.
$$
This formula can also be obtained by adding the translates of $x$ by the two nonidentity points and subtracting $2a$. Rescale and translate to
$$
 \boxed{\ \ell=\nu(x)/9-1/12,\qquad y=2Y\nu'(x)/27\ }.
$$
The rational identity $(2\nu'/27)^2G(x)=4(\nu/9-1/12)^3+(\nu/9-1/12+t)^2$ directly proves $y^2=4\ell^3+(\ell+1/v)^2$. The second map has degree three by the degree of $\nu$. The joint formula has degree twelve on the transverse genus-one curves, takes $w\mapsto-w$ to elliptic negation, and satisfies
$$
 \frac{\partial_r\ell}{y}=\frac32\frac{\partial_r x}{Y}=\frac{12iv}{w}.
$$
For $X_e=v^2\ell$, $B_e=v^3y$ this reads $(\partial_r X_e)/B_e=12i/w$. All equalities hold in the function field and therefore give a morphism of the smooth completed transverse curves. The formulas use only coefficients in $\mathbb Q(i)$ and descend to the model with generator $iw$.

SecondGraph.py checks the identities directly in characteristic zero with SymPy. The proof of this point uses no quartic contact ansatz and makes no claim about a compact Hodge class for a new fourfold.

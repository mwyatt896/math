# The contact section for the constant sum 4

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

Consider the pencil
$$
 F=v^2+2(r^2+16r-44)v+(r-10)^3(r-2),\qquad
 w^2=vF,\qquad y^2=4\ell^3+(\ell+1/v)^2 .
$$

Set $W(z)=(3-z)(1+z)^3$ and $p=z^2-4z+5-r$. The roots of $F$ are the two values $W(2\pm\sqrt{r-1})$ by the resultant. Use the contact data

$$
 K=z^3+2z^2-(r+1)z-12,\qquad
 a=(r-1)((r-10)^2-3v),\qquad
 b=\frac{-v^2+3v(r^2-5r+22)+(r-10)^3}{2}.
$$

They satisfy $(1-z^2)a(W)-2b(W)=pK^2$. To see how to find them, start with $K=z^3+2z^2+kz+d$. The coefficient $2$ kills the term of degree seven. Subtract multiples of $W^2,(1-z^2)W,W,(1-z^2),1$ from $pK^2$ to cancel all even powers in descending order. Vanishing at degree five forces $d=2k+2r-10$. The remaining coefficients at degrees three and one are
$$
 -4(r-1)(k+r+1),\qquad -4(k+r+1)(kr-3k+4r-8).
$$
This gives $k=-r-1$ and $d=-12$. In this solution the two degrees in $v$ are different.

Use the resultant with its sign as written,
$$
 \begin{aligned}
 H&=\operatorname{Res}_z(W(z)-v,K(z))\\
  &=-v^3+(-2r^2-8r+91)v^2+(-r^4+8r^3-18r^2+664r-2840)v+3(r-10)^4.
 \end{aligned}
$$

Define
$$
 \begin{aligned}
 D&=(va^2+4b^2)^2+16va^3(b-a)+64ab^3,\\
 L&=(va^2+4b^2)^2+32va^3b,\\
 J&=a^6v^3-32a^6v^2-16a^5bv^2-20a^4b^2v^2-320a^3b^3v-80a^2b^4v+64b^6.
 \end{aligned}
$$

Direct expansion in $\mathbb Q[r,v]$ gives
$$
 D=FH^2,\qquad -4L^3+v(D-L)^2D=-4J^2,\qquad L_rD-LD_r=24HJ.
$$

Consequently the desired point and its fixed-$v$ differential are
$$
 \ell=-\frac{L}{vD},\qquad y=\frac{2iJw}{v^2 F^2H^3},
 \qquad \frac{\partial_r\ell}{y}=\frac{12iv}{w}.
$$

Indeed both $y^2$ and $4\ell^3+(\ell+1/v)^2$ equal $-4J^2/(v^3D^3)$. With $X=v^2\ell$ and $B=2Y+vX+v^2=v^3y$ this gives $\partial_r X/B=12i/w$. Changing the sign of $H$ changes the sign of the point and of the differential. After substituting $r=r(s)$, multiply the derivative by $r'(s)$ while keeping $v$ fixed.

The point is anti-invariant under $w\mapsto-w$. The degrees of $D,J$ in $v$ are $8,12$ with leading coefficients $1,-1$. Thus the generic point is finite with nonzero completed ordinate. At a generic fixed $r$ the two roots of $F$ are simple smooth branch marks away from $0,27,\infty$. The map from the smooth double curve extends at either mark to the proper elliptic family. Its value there is fixed by inversion, so its order divides two. A torsion section on the connected smooth base has constant exact order since the multiplication kernel is finite étale. The generic ordinate excludes orders dividing two. This proves nontorsion.

SecondPoint.py verifies the contact, the two resultants, the degrees and the three identities by exact arithmetic.

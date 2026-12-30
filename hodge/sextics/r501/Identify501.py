"""Compare the Hessian morphism to the contact morphism on the transverse quartic."""
import sympy as S
import SecondGraph as g
import SecondPoint as p
assert __debug__
from sympy.polys.fields import field
K,r,v=field('r,v',S.QQ)
f=K.from_expr(g.f)
assert f==K.from_expr(p.F.as_expr())
x=-K.from_expr(g.H)/(64*v*f)
q=K(-1)/4
A=-(1+216/v)/48
B=(1-540/v-5832/v**2)/864
nu=x+2*(3*q**2+A)/(x-q)+4*(q**3+A*q+B)/(x-q)**2
ell=nu/9-K.one/12
D,L,J,H=[K.from_expr(j.as_expr()) for j in (p.D,p.L,p.J,p.H)]
print('Degrees in r of Hessian and contact maps to the projective line:',
    [max(k.numer.degree(),k.denom.degree()) for k in (ell,-L/(v*D))])
same=ell==-L/(v*D)
print('Same abscissa:',same,flush=True)
assert same and ell.diff(r)==-24*J/(v*f**2*H**3)
assert max(ell.numer.degree(),ell.denom.degree())==12
print('Same ordinate follows from the identical transverse derivative')

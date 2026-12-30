"""A=4 contact section. All geometric identities checked over Q[r,v]."""
import sympy as S
from sympy.polys.rings import ring

assert __debug__, "Enable assertions"
r,v,z = S.symbols("r v z")
W = (3-z)*(1+z)**3
p = z**2-4*z+5-r
K = z**3+2*z**2-(r+1)*z-12
a = (r-1)*((r-10)**2-3*v)
b = (-v**2+3*v*(r**2-5*r+22)+(r-10)**3)/2
F = v**2+2*(r**2+16*r-44)*v+(r-10)**3*(r-2)
assert not S.expand((1-z**2)*a.subs(v,W)-2*b.subs(v,W)-p*K**2)
assert not S.expand(S.resultant(W-v,p,z)-F)
H = S.resultant(W-v,K,z)
assert not S.expand(H-(-v**3+(-2*r**2-8*r+91)*v**2
          +(-r**4+8*r**3-18*r**2+664*r-2840)*v+3*(r-10)**4))
print("Contact, moving positions and resultant verified")

R,r,v = ring("r,v",S.QQ)
a,b,F,H = map(R.from_expr,(a,b,F,H))
D = (v*a**2+4*b**2)**2+16*v*a**3*(b-a)+64*a*b**3
L = (v*a**2+4*b**2)**2+32*v*a**3*b
J = (a**6*v**3-32*a**6*v**2-16*a**5*b*v**2-20*a**4*b**2*v**2
     -320*a**3*b**3*v-80*a**2*b**4*v+64*b**6)
assert D == F*H**2 and D.degree(v)==8 and J.degree(v)==12
# X=-v*L/D, B=2Y+vX+v^2=2i*v*J*w/(F^2 H^3), w^2=vF.
assert -4*L**3 + v*(D-L)**2*D == -4*J**2
assert L.diff(r)*D-L*D.diff(r) == 24*H*J
print("A=4 anti-section, dX/B=12i dr/w and dℓ/y=12iv dr/w at fixed v")

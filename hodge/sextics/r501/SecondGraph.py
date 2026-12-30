"""Independent polynomial verification of the odd map via the Hessian and a 3-isogeny."""
import sympy as S
assert __debug__
r,v,x,t=S.symbols("r v x t")
f=v**2+2*(r**2+16*r-44)*v+(r-10)**3*(r-2)
H=S.expand(f.diff(r)**2-S.Rational(4,3)*f*f.diff(r,2))
D=S.expand(H.diff(r)*f-H*f.diff(r))
assert D and H and S.discriminant(f,r)!=0
I=16*v*(v+216)
J=128*v*(v*v-540*v-5832)
assert S.expand((4*I**3-J**2)-27*S.discriminant(f,r))==0
assert S.cancel(1728*4*I**3/(4*I**3-J**2)-v*(v+216)**3/(v-27)**3)==0
assert S.expand(D**2-H**3+S.Rational(16,3)*I*H*f**2+S.Rational(64,27)*J*f**3)==0
A1=-(1+216*t)/48
B1=(1-540*t-5832*t**2)/864
# Multiply Y^2=x^3+A1*x+B1 by (512^2 v^3 f^3), using w^2=v*f.
assert S.expand(-D**2+H**3+4096*v**2*A1.subs(t,1/v)*H*f**2-512**2*v**3*B1.subs(t,1/v)*f**3)==0
q=-S.Rational(1,4)
G=x**3+A1*x+B1
assert S.expand((3*x**4+6*A1*x**2+12*B1*x-A1**2).subs(x,q))==0
assert S.factor(G.subs(x,q))==-(27*t-1)**2/108
nu=x+2*(3*q**2+A1)/(x-q)+4*G.subs(x,q)/(x-q)**2
ell=nu/9-S.Rational(1,12)
m=2*nu.diff(x)/27
assert S.cancel(m*m*G-4*ell**3-(ell+t)**2)==0
assert S.cancel(ell.diff(x)/m*(-1/(64*v))*512*v**2/S.I)==12*S.I*v
print("Quartic Hessian, dual isogeny, target equation and d(ell)/y=12 i v dr/w verified")

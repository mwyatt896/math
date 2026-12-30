"""Preflight for the proposed H501 audit, Python 3 with SymPy.
The identities and arithmetic are exact. They do not verify the geometric
comparisons, the transfer of cycle classes, or the Hodge conclusion.
No input files required. Run without -O.
"""
import sympy as S
from fractions import Fraction as Q
from math import factorial
assert __debug__
s,U,l,t = S.symbols('s U ell t')
T=-2*(s-2)**2*(s**2+16*s-44)
P=(s-10)**3*(s-2)**5
Z=(s*(10-s))**3
Hu=U*(U**2-T*U+P)
Hv=S.cancel(-s*(s-2)**5*U*(U**2-Z*T*U/P+Z**2/P))
gamma=s**5*(s-10)**3/(s-2)**2
assert S.cancel(gamma**2+s*(s-2)*Z**3/P)==0
assert S.cancel((s-2)**2*gamma/Z+s**2)==0
assert S.cancel(Hv-((s-2)**2*gamma/(Z/U)**2)**2*Hu.subs({U:Z/U}))==0
# Degree and squarefreeness over Q(U), witnessed by good specialization.
for H,k in [(Hu,8),(Hv,10)]:
    assert S.degree(H,s)==k
    A=S.Poly(H.subs(U,2),s)
    assert A.degree()==k and A.gcd(A.diff()).degree()==0
# Second components of the ds numerators in Verify491.py.
cu=-8*U*(s**4+11*s**3-266*s**2+1476*s-2248)/((s-10)**3*(s-2)**2)-8*U**2*(s**2-13*s+46)/((s-10)**3*(s-2)**4)
cv=32*U*(s**4+17*s**3-152*s**2+636*s-880)/(s*(s-10)**3*(s-2))-8*U**2*(s-2)**2*(3*s**2-21*s+70)/(s**4*(s-10)**3)
Bu=2*(s-6)/(U*(s-10)**2*(s-2)**3)
Bv=-8/(U*s**4*(s-10)**2)
def derivative(H,B):
    # d(B sqrt(H)) expressed as a coefficient of ds/sqrt(H)
    return H*B.diff(s)+H.diff(s)*B/2
fu,fv=s-2,-s**2*(s-5)
for H,C,B,F,a in ((Hu,cu,Bu,fu,32),(Hv,(s-2)**2*cv,Bv,fv,-8)):
    assert S.cancel(C-derivative(H,B)-a*F)==0
    assert S.cancel(C-derivative(H,B)-(a+1)*F)!=0
    print("Transverse coefficient",a)
# Rational de Rham reduction, e=d ell/y, y^2=f, t=1/U.
f=4*l**3+(l+t)**2
p=(t-3*(12*t-1)*l+12*l**2)/(2*t*(27*t-1))
a,b=-9/(27*t-1),-3/(t*(27*t-1))
assert S.cancel((a+b*l)*f+p.diff(l)*f-p*f.diff(l)/2+(l+t))==0
assert S.cancel((1-27*t)*b/27-1/(9*t))==0
print("Second-kind coefficient U/9")
# Predictions IF all comparison and transfer steps hold.
A=abs(Q(-48*9,32))
B=abs(Q(12*9,-8))
deg=int((6*S.eye(5)-S.ones(5)).det())
scale=deg*2*A*B*Q(8,6561)
assert A==B==Q(27,2) and deg==1296 and scale==576
norm=scale**2*Q(57,32)
test=scale*Q(57,32*532)
assert norm==590976 and test==Q(27,14)
print("Conditional scale, primitive square, absolute period test",scale,norm,test)
# Independent rational enclosure to ask how many terms the new scale needs.
def atan_bounds(d):
    term=lambda j:Q((-1)**j,(2*j+1)*d**(2*j+1))
    lo=sum(term(j) for j in range(8))
    return lo,lo+term(8)
a,b=atan_bounds(5)
c,d=atan_bounds(239)
pl,ph=16*a-4*d,16*b-4*c
assert 3<pl<ph<4
def term(n):
    return Q((532*n*n+126*n+9)*factorial(6*n),factorial(n)**6*10**(6*n))
# For n>=1 the polynomial ratio is <=4 and the factorial ratio <=6^6.
assert 4*Q(6**6,10**6)<Q(1,5)
N=8
S0=sum(term(n) for n in range(N))
lo=scale*Q(18,125)*pl**2*S0
hi=scale*Q(18,125)*ph**2*(S0+Q(5,4)*term(N))
assert 7775<lo<7776<hi<7777
print("Only integer in the conditional exterior interval: 7776")

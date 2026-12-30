"""Finite identities for DLXXIII to DLXXVII. Run with assertions on."""
import sympy as s
from fractions import Fraction as F
from math import comb
from itertools import product
x,c,z,u=s.symbols('x c z u', real=True)
d=1-2*x*c+x**2
assert s.cancel(s.diff(2*(c-x)/d,c)-2*(1-x**2)/d**2)==0
assert s.cancel(s.diff(2*(2*c*c-1-x*c)/d,c,2)-8*(1-x*x)/d**3)==0
for L in (4,6,8,12,30):
    G=(c-x-x**(L-1)+x**L*c)/d
    assert s.cancel(s.diff(G,c)-(1-x**L)*(1-x**2)/d**2)==0
    assert s.cancel(s.diff(G.subs(c,1-z/2),z,3)+3*x**2*(1-x**L)*(1-x**2)/((1-x)**2+x*z)**4)==0
    coeff=[s.chebyshevt(i,c) for i in range(L+1)]
    # Exact for every cyclic grid angle (cos((L-1)w)=cos(w)).
    defect=s.Poly(s.expand(d*sum(x**(j-1)*coeff[j] for j in range(1,L))-(c-x-x**(L-1)+x**L*c)),x)
    assert s.expand(defect.as_expr()-x**(L-1)*(1-coeff[L])-x**L*(coeff[L-1]-c))==0
print("Signed finite trace ratios, third differences and diagonal convexity passed.")
for n in range(4,64,2):
    # Integrate cos(theta)^j sin(theta) sin(n theta) exactly via Fourier modes.
    mcos=lambda j,k: F(comb(j,(j-k)//2),2**j) if j>=k and (j-k)%2==0 else F(0)
    for j in range(n-1):
        assert mcos(j,n-1)-mcos(j,n+1)==0
    odd=lambda k:F((-1)**((k-1)//2),k)
    assert abs((odd(n-1)-odd(n+1))/8)==(F(1,n-1)+F(1,n+1))/8
print("Signed perturbations through frequency 62 passed.")
# Verify the bound on the signed test with exact polynomials at theta_0=pi/2.
for m in (2,3,4,6,8,12):
    coef={0:F(1)}
    for _ in range(12):
        tmp={}
        for j,v in coef.items():
            for k in range(m):
                idx=j+k
                tmp[idx]=tmp.get(idx,F(0))+v/m
        coef=tmp
    assert sum(coef.values())==1
    center=6*(m-1)
    K=s.Poly(0,z)
    for k,v in coef.items():
        j=abs(k-center)
        if j%2==0:
            K+=s.Poly(2*s.Rational(v)*(-1)**(j//2)*s.chebyshevt(j,2*z-1),z)
    P=K*s.Poly(1-m**2*(z-s.Rational(1,2))**2/16,z)
    assert 1<=P.eval(s.Rational(1,2))<=2
    assert P.degree()<=6*m and sum(map(abs,P.all_coeffs()))<=4*m*m*7**(6*m)
print("Localized signed tests, exact degree and coefficient checks passed.")
# For the interpolation step in (N1), bounded extreme nodes in units of z(a).
for t in [F(1,16),F(1,2),F(1,1)]:
    for v,w in product([F(3),F(9)],[F(15),F(25)]):
        coeff=[(t-v)*(t-w)/(v*w),t*(t-w)/(v*(v-w)),t*(t-v)/(w*(w-v))]
        assert coeff[2]<=0 and max(map(abs,coeff))<=2
        for j in (0,1,2):
            assert sum(a*b**j for a,b in zip(coeff,[F(0),v,w]))==t**j
print("Three-node spatial interpolation signs and reproduction passed.")

# Exact scalar rest specialization of the two examples in DLXXVII.5.
# Measure e^4 de, total-weight factors d/(64*pi^2) removed.
# Take alpha=t^(-3), u=t^(-2), r=alpha or alpha^2.
for t in (4,8,16,32,64,128):
    a,ut=F(1,t**3),F(1,t**2)
    assert ut**2==a/t and a**2<=F(1,t**2)
    assert a/ut==F(1,t)
    # Exact lost weight at zero momentum and below physical energy 1/2.
    assert (a**5-a**10)/5<=ut**5
    assert ((a/2)**5-a**10)/(5*a**5)==F(1,160)-a**5/5>0
    for n in (1,2,t//2,t,t+1,t**2,t**3,t**6):
        assert min(ut**5,F(1,n**5))<=F(1,n*t**4)
        assert min(1,n*a*a)/F(n**5)<=F(1,n**6)+F(1,n*t**4)
print("Opposite thresholds, rest weights and error majorants passed.")

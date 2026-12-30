"""Reduced words, shell recurrence, limiting law and the edge asymptote."""
import numpy as np
from math import sqrt,exp,expm1,pi,gamma
from scipy.integrate import quad
from collections import Counter
rho=sqrt(3)/2
r=exp(rho-1)
def phi(n): return (1+n/2)*3**(-n/2)
def gen(l):
    if l==0:
        yield ()
    else:
        for u in gen(l-1):
            for a in (1,-1,2,-2):
                if u and u[-1]==-a:continue
                yield u+(a,)
def red(u):
    z=[]
    for a in u:
        if z and z[-1]==-a:z.pop()
        else:z.append(a)
    return z
def w(x): return (1-x*x)*(x*x+5*sqrt(3)*x/9+25/12)/(2*(x*x-25/12)**2)
def root(f):
    def g(t):
        x=rho*np.cos(t)
        return f(x)*2/pi*rho**2*np.sin(t)**2/(1-x*x)
    return quad(g,0.,pi,epsabs=3e-13,epsrel=2e-13)[0]
def p(l,x):
    A,B=1,x
    for _ in range(l): A,B=B,(4*x*B-A)/3
    return A
np.testing.assert_allclose([root(lambda x:1),root(w),w(rho)],[1,.25,33/128],atol=2.e-13)
for l in range(1,10):
    counts=Counter(len(red((-1,)+z+(1,))) for z in gen(l))
    num=sum(counts.values())
    assert num==4*3**(l-1)
    assert 16*counts[l-2]*3**(l-1)==num*(3**(l-1)-2-(-1)**l)
    empirical=sum(phi(a)*ct for a,ct in counts.items())/num
    target=.75*phi(l)+(2-l)*(2+(-1)**l)/8*3**(-1.5*l)
    analytic=.75*p(l,rho)+root(lambda x:p(l,x)*w(x))
    np.testing.assert_allclose([empirical,analytic],target,atol=5.e-13,rtol=0.)
x=np.linspace(-rho,rho,201)
value=.25+sum((2-l)*(2+(-1)**l)/6*3**(-l/2)*p(l,x) for l in range(1,140))
np.testing.assert_allclose(w(x),value,rtol=3e-13,atol=3e-13)
print("T2: direct reduced words through 9, nine moments and 201 generating function tests passed.")
c=root(lambda x:x*exp(x-1))
const=(c/r)**2*w(rho)*8/pi*sqrt(2*rho)*gamma(3.5)
def asym(k):
    def f(z):
        y=z/(2*k)
        x=rho-y
        return exp(-z)*w(x)*2/pi*sqrt(z*max(2*rho-y,0.))/(1-x*x)*(2*k*expm1(-y))**2
    return (c/r)**2*quad(f,0,min(85,4*k*rho),epsabs=1e-12)[0]
for k in (1,3,7,10,25):
    v=root(lambda x: w(x)*exp(2*k*(x-rho))*expm1(x-rho)**2)
    np.testing.assert_allclose(asym(k),(c/r)**2*(2*k)**3.5*v,rtol=2e-10)
rat=[asym(k)/const for k in (100,1000,10000,100000)]
assert abs(rat[-1]-1)<.0002 and abs(rat[-1]-1)<abs(rat[0]-1)*.002
print("T3: independent integrals and rescaled asymptote passed. Constant for (2k)^(-7/2): %.10g"%const)
print("Ratios from k=100 to 100000:",*[round(v,7) for v in rat])


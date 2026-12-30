"""Exact upper sums for DCXLVIII. Floating-point work selects a legal integer only."""
from fractions import Fraction as Q
from math import tanh, exp
from functools import lru_cache

L = 1024
D = 10**12

def high(x):
    return -((-x * D) // 1)

@lru_cache(None)
def ex(x):
    # Round each term upward and downward in units of 1/D.
    assert 0 <= x <= 24
    a, b = x.numerator, x.denominator
    l = u = p = q = D
    for r in range(1,91):
        p = p*a//(b*r)
        q = (q*a + b*r-1)//(b*r)
        l += p
        u += q
    # The term ratios after degree 90 are < 1/2.
    return Q(l,D), Q(u+q,D)
def price(t,v,m):
    assert 0<=t<=v
    if not t:return Q(1)
    z=1/ex(Q(37,5)*t)[0]
    R=(1+z)/(1-z)**3-1
    if R>=1:return Q(1)
    A=ex(8*m*v)[1]*(1+R)/(1-R)
    return Q(high((A-1)/(A+1)),D)
def choose(x,m):
    def approx(k):
        t=x/k
        if not t:return 1.
        z=exp(-7.4*t)
        R=(1+z)/(1-z)**3-1
        if R>=1:return 1.
        u=tanh(4*m*t)
        return ((R+u)/(1+R*u))**k
    return min(range(1,7),key=approx)
def upper(i,j,m):
    k=choose((i+j)/L,float(m))
    assert 1<=k<=6
    return Q(high(price(Q(2*i,L*k),Q(2*j,L*k),m)**k),D)
def account(m,h):
    R=upper(L,L,m)
    z,Z=ex(2*h)
    assert R*Z<1
    total=0
    for i in range(L):
        p=ex(2*h*(i+1)/L)[1]
        q=1/ex(2*h*i/L)[0]
        total+=high(upper(i,i+1,m)*(p/(1-R*Z)+q/(1-R/z)))
    return Q(24*m*total,L*D)
for m,h,Qmax in [(Q(1,12),Q('.5'),Q('.99')),(Q(1,16),Q('1.5'),Q('.88')),(Q(1,24),Q('2.4'),Q('.80')),(Q(1,64),Q(1),Q('.16'))]:
    q=account(m,h)
    print(m,h,float(q),'<',Qmax)
    assert q < Qmax

# DCXLIX. Both star and midpoint bounds
for mode,m,h,t,qt,q0,p,C in [
    ('SU(2)',Q(1,64),Q(1),6,Q('.16'),Q('.16'),Q('.063'),Q('.80')),
    ('diameter',Q(1,512),Q('.45'),14,Q('.30'),Q('.09'),Q('.125'),Q('5.5'))]:
    if mode=='SU(2)':
        assert price(Q('.8'),Q('.8'),m)<p
        middle=1/ex(h*(t-2))[0]/(1-qt)
    else:
        assert Q(1,16)+4*m*8<=p
        Z=ex(1+8*m)[1]
        assert (Z-1)/(Z+1)<Q('.47')
        for rate,bound in [(0,q0),(h,qt)]:
            r=ex(rate)[1]
            assert Q(24)*m*r/(1-Q('.47')*r)<bound
        middle=1/ex(h*(t-1))[0]/(1-qt)
    assert (2*p+q0/3/(1-q0)) < C*(1-6*p-2*q0/(1-q0))
    assert middle*(1+6*C)<Q('.15')
    print(mode, 'orbit bridge rho < .15, m <=',m,'t/ell =',t)

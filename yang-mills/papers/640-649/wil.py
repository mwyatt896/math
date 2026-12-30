"""Exact upper sums for DCXLIII. Floating-point work selects a legal integer only."""
from fractions import Fraction as Q
from math import tanh
from functools import lru_cache

L = 2048
D = 10**12

def high(x):
    return -((-x * D) // 1)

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

for m,h,T,ceiling in [(Q(1,40),Q('.05'),48,Q('.9992')),
                      (Q(1,48),Q('.28'),9,Q('.986')),
                      (Q(1,64),Q('.43'),6,Q('.971'))]:
    @lru_cache(None)
    def segment(i,k):
        if i == 0:
            return Q(1)
        t = Q(6*i,L*k)
        x = 1/t + 8*m*t
        if x > 24:
            return Q(1)
        y = ex(x)[1]
        return Q(high(((y-1)/(y+1))**k),D)
    def candidate(i):
        if i == 0:
            return 1
        x = 6*i/L
        return min(range(1,11),key=lambda k:tanh(.5*k/x + 4*float(m)*x/k)**k)
    rho = segment(L,candidate(L))
    z, Z = ex(6*h)
    assert rho*Z < 1
    upper = 0
    for i in range(L):
        k = candidate(i)
        assert 1 <= k <= 10
        w = max(segment(i,k),segment(i+1,k))
        p = ex(6*h*(i+1)/L)[1]
        q = 1/ex(6*h*i/L)[0]
        upper += high(w*(p/(1-rho*Z) + q/(1-rho/z)))
    total = Q(72*m*upper,L*D)
    assert total < ceiling
    C = (Q(5,4)-h)/(12*m)
    assert C/ex(h*T)[0] < Q(3,8)
    print('m <=',m,'rate x ell =',h,'upper sum <',ceiling,
          'raw bridge gamma > 5/4 at t/ell =',T)

# Enclose log coth(y/2) by exponentiating proposed bounds.
y = Q('.55')
z,Z = ex(y)
l,u = Q('1.31575'),Q('1.31576')
assert ex(l)[1] < (Z+1)/(Z-1)
assert ex(u)[0] > (z+1)/(z-1)
assert y*u-y**2/3 < Q('.6229')
assert l - 2*y/(z-1/z) - 2*y/3 > Q('-.003')
assert u - 2*y/(Z-1/Z) - 2*y/3 < Q('.003')
m0,H = Q('.026'),Q('.6235')
assert Q('.6229') + 3*Q('.003')**2 < Q('.623') < H
assert 12*m0 < H < 24*m0
print('All partitions hit the row bound ceiling for m >=',m0)

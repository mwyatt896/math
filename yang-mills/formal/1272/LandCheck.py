"""Exact correlated signs test for fixed-record iteration."""
from fractions import Fraction as F
for s in (F(1), F(1,2), F(1,10), F(1,1000), F(0)):
    p = {(u,v):(1+s*u*v)/4 for u in (-1,1) for v in (-1,1)}
    assert sum(p.values()) == 1
    # Conditional projections restricted to centered signs
    t = sum(v*p[1,v] for v in (-1,1))*2
    q = sum(u*p[u,1] for u in (-1,1))*2
    assert t == q == s
    x = F(0)
    for n in range(101):
        e = (1-t*x)**2
        assert e == (1-s*s)**(2*n)
        for u in (F(-1), F(3), F(1)/s if s else F(0)):
            assert n*(e-(1-t*u)**2)+(x-u)**2 <= u**2
        if n == 100:
            print(f's={s}, n={n}, residual squared = {float(e):.10g}')
        x += q*(1-t*x)

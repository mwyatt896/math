"""Exact checks for the bounded interpolation filter of DLXIX."""
from fractions import Fraction as F
from math import prod
for n in range(1, 41):
    nodes = [i**8 for i in range(1, n+1)]
    w = [prod((F(x, x-y) for x in nodes if x != y),start=F(1)) for y in nodes]
    assert sum(w)==1
    assert 1<=w[0]<=2 and sum(map(abs,w[1:]))<=F(1,24)
    for d in range(1,n):
        assert sum(a*x**d for a,x in zip(w,nodes))==0
    assert w[0]/2-2*sum(map(abs,w[1:]))>=F(5,12)
print("DLXIX: exact interpolation, coefficient and frequency bounds, orders 1 through 40 passed")

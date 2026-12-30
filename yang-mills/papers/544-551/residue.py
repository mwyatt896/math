"""Exact tests of the signed Stieltjes redistribution. No physics simulation."""
from fractions import Fraction as Q
from itertools import product
from math import prod

cases=0
for b in [1,3,10,50,100,1000]:
    for columns in product([0,1,2,3,4], repeat=3):
        z=[Q(a*4+t,4*b*b) for a,t in zip((1,4,8),columns)]
        r=[-x/prod(y-x for y in z if x!=y) for x in z]
        assert r[0]<0<r[1] and r[2]<0
        assert sum(r)==0
        assert sum(a/x for a,x in zip(r,z))==0
        for x in [0, Q(1,b*b), Q(1,2),1,2,3]:
            assert sum(a/(x+t) for a,t in zip(r,z))==x/prod(x+t for t in z)
            cases+=1
print(cases,'exact rational Stieltjes tests')

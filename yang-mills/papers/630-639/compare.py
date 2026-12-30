"""DCXXXIV. Rational cut checks and a numerical sanity check on the Gaussian obstruction."""
from fractions import Fraction as F
from itertools import product
from math import acos

# Metastable two-community chains, symmetric stochastic A.
# Lazy positive matrix P=(I+A)/2. All cuts and their smoothed energies.
cuts=0
for m in (4,6,8):
    for b in (100, 200, 500):
        def entry(i,j):
            return F(i==j,2)+F((b-1 if i//(m//2)==j//(m//2) else 1),m*b)
        P=[[entry(i,j) for j in range(m)] for i in range(m)]
        assert all(sum(row)==1 for row in P)
        def step(f):
            return [sum(v*w for v,w in zip(row,f)) for row in P]
        def energy(f):
            return sum(x*(x-y) for x,y in zip(f,step(f)))/m
        rows=[]
        for f in product((0,1),repeat=m):
            if 0<sum(f)<=m//2:
                p=F(sum(f),m)
                h=energy(f)
                rows.append((p,h,energy(step(f))))
                cuts+=1
        phi=min(h/p for p,h,z in rows)
        assert 0<phi<F(1,16)
        for p,h,z in rows:
            if h<=p/16:
                assert 36*h*z>=phi**2*(p-8*h)**2
            if h==phi*p:
                assert z>h/144
print("Cut comparisons with exact rational arithmetic:",cuts)
cases=0
for m in range(2,33):
    r=2*(m-1)
    for i in range(1,256):
        u=F(i,256)
        a=u/(1+u-F(2,r*r))
        assert 1-a+a/(r*(m-1))>=F(1,2)+F(1,2*(r*r-1))
        cases+=1
print("Finite-alphabet interpolation estimates:",cases)
for i in range(1,1000):
    u=i/1000
    # Half-line event, ratio by angular measure.
    assert acos(2*u/(1+u))/acos(u)>=2/3
print("Gaussian half-line samples:",999)

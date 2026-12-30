"""DCXXXII. Check Hermite ratios and the rotation score by exact Wick pairings."""
from functools import lru_cache
from fractions import Fraction as Q
from itertools import combinations_with_replacement
from math import prod

cases = 0
for n in [3,5,11,47,149]:
    q = Q(n-1,n)
    c = (1+3*q)/(1+q)**3
    h = (1-q)/(1+q)
    assert c == (2+3*h-h**3)/4
    modes = [q,q*q,q**3,q**7]
    for m in range(2,11):
        for row in combinations_with_replacement(modes,m):
            r = (1-prod(2*z/(1+z) for z in row))/(1-prod(row))
            assert r >= c
            assert (r==c) == (row == (q,q))
            assert r <= 1/(1+prod(row))
            cases += 1
print('Gaussian exact Hermite tests:',cases)

def wick(q):
    # X[0:3] and Z[3:6]. Unit variances. Matching colors have covariance q.
    @lru_cache(None)
    def moment(term):
        if not term:
            return Q(1)
        a = term[0]
        return sum((1 if a == b else q)*moment(term[1:i]+term[i+1:])
                   for i,b in enumerate(term[1:],1) if a%3==b%3)
    def avg(*polys):
        p = [(Q(1),())]
        for f in polys:
            p = [(a*b,tuple(sorted(i+j))) for a,i in p for b,j in f]
        return sum(a*moment(i) for a,i in p)
    F = [(1,(i,i+3)) for i in range(3)]
    # The real skew generator in the 0,1 plane has squared norm two.
    h = [(1,(0,4)),(-1,(1,3))]
    dh = [(-1,(0,3)),(-1,(1,4))]
    X2 = [(1,(i,i)) for i in range(3)]
    Z2 = [(1,(i,i)) for i in range(3,6)]
    assert avg(h,h)==2*(1-q*q)
    def test(*f):
        return avg(*f,dh)+q/(1-q*q)*avg(*f,h,h)
    assert test(F)==-avg(h,h)
    for fs in [(),(X2,),(Z2,),(X2,Z2),(X2,X2,Z2)]:
        assert test(*fs)==0
for j in range(1,32):
    wick(Q(j,32))
print('Gaussian rotation score: 31 exact covariance settings, 186 integration identities.')

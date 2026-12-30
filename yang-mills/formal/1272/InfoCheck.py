"""Rational controls for the conditional chi-square and prediction bounds."""
from fractions import Fraction as F
from itertools import product, permutations
from math import log

def check(P, order):
    X = sorted(set(x for x,y in P))
    Y = sorted(set(y for x,y in P))
    assert sum(P.values()) == 1 and min(P.values()) > 0
    mx = {x:sum(P[x,y] for y in Y) for x in X}
    my = {y:sum(P[x,y] for x in X) for y in Y}
    h = {x:x-sum(v*mx[v] for v in X) for x in X}
    R = dict.fromkeys(P,F(1))
    W = dict.fromkeys(X,F(0))
    D = G = F(0)
    for i in order:
        group = {y:tuple(z for z in Y if all(z[j]==y[j] for j in order[:order.index(i)+1])) for y in Y}
        S = {(x,y):sum(P[x,z] for z in group[y])/mx[x]/sum(my[z] for z in group[y]) for x,y in P}
        for y in Y:
            t = {x:S[x,y]-R[x,y] for x in X}
            b = sum(mx[x]*t[x]**2/R[x,y] for x in X)
            D += my[y]*b
            G += my[y]*sum(mx[x]*h[x]*t[x] for x in X)**2
            for x in X:
                W[x] += my[y]*R[x,y]*b
        R=S
    assert D == sum(mx[x]*W[x] for x in X)
    assert G == sum(sum(h[x]*P[x,y] for x in X)**2/my[y] for y in Y)
    assert G <= sum(mx[x]*h[x]**2*W[x] for x in X)
    I = sum(P[k]*log(R[k]) for k in P)
    assert I <= float(D)+1e-12
    return D,G/sum(mx[x]*h[x]**2 for x in X),I

A = {(x,y):1+((x+2)*(3*y[0]+y[1]+7*y[2]+1))%13 for x in range(3) for y in product(range(2),repeat=3)}
for perm in permutations(range(3)):
    print(perm,*(float(z) for z in check({k:F(v,sum(A.values())) for k,v in A.items()},perm)))
for n in [10,1000,1000000]:
    p = F(1,n)
    m = [1-p,p]
    law = {(x,(y,)):m[x]*((1-p)*(x==y)+p*m[y]) for x,y in product(range(2),repeat=2)}
    D,G,I=check(law,(0,))
    assert D == G == (1-p)**2
    print("rare",n,float(D),float(G),I)

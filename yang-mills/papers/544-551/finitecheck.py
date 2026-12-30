"""Exact finite tests of the interpolation in DXLV. No Wilson simulation."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict
from math import prod

C = list(product((-1, 1), repeat=3))
X = (-2, 1)
pi = {-2: F(1, 3), 1: F(2, 3)}
def weight(x, c):
    a,b,d = c
    return (5+x*a+b)*(4+b*d)*(6-x*d)*(4+a*b)
q = {(x,c): F(weight(x,c), sum(weight(x,y) for y in C)) for x in X for c in C}
def replace(c,i,y):
    return c[:i]+(y,)+c[i+1:]
def test(p,t):
    h = 2*p*(1-p)
    def trans(a,b):
        return t*h if a!=b else 1-t*h
    Q, dQ, S = (defaultdict(F) for _ in range(3))
    diag = [F(0)]*3
    B02 = F(0)
    means = defaultdict(F)
    for x,c,y in product(X,C,C):
        trig = [trans(a,b) for a,b in zip(c,y)]
        w = pi[x]*q[x,c]*prod(trig)
        Q[x,y] += w
        dQ[x,y] += w*sum((h if a!=b else -h)/tt for a,b,tt in zip(c,y,trig))
        b = []
        for i in range(3):
            m = q[x,replace(c,i,y[i])]
            dm = h*(q[x,replace(c,i,-y[i])] - m)
            b.append(dm/(m+t*dm))
            means[x,i,replace(c,i,0),replace(y,i,0)] += w*b[-1]
            diag[i] += w*b[-1]**2
        S[x,y] += w*sum(b)
        B02 += w*b[0]*b[2]
    assert sum(Q.values())==1 and sum(dQ.values())==0
    assert dict(dQ)==dict(S) and B02==0 and not any(means.values())
    assert sum(dQ[u]**2/w for u,w in Q.items())<=3*sum(diag)
    # Derivative of E W^2 - sum_y (sum_x xQ_xy)^2 / sum_x Q_xy.
    riskprime = scoreprime = F(0)
    for y in C:
        z = sum(Q[x,y] for x in X)
        g = sum(x*Q[x,y] for x in X)
        dz = sum(dQ[x,y] for x in X)
        dg = sum(x*dQ[x,y] for x in X)
        riskprime -= (2*g*dg*z - g*g*dz)/(z*z)
        scoreprime += sum((x-g/z)**2*S[x,y] for x in X)
    assert scoreprime==riskprime
for a,b in product(range(1,6),range(1,10)):
    test(F(a,10),F(b,10))
print("DXLV: 45 exact three-edge tests passed (score, conditional centering, nonneighbor orthogonality, risk derivative).")

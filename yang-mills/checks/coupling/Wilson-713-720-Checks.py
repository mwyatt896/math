"""Rational enclosures and small graph checks. Run with Python 3."""
from math import factorial
from fractions import Fraction as F
from itertools import product,combinations
from collections import Counter
def zbound(t,d):
    # Normalized spherical partition function, ambient dimension d.
    t=F(t)
    term=lo=F(1)
    for j in range(1,26):
        term*=t*t/(2*j*(d+2*j-2))
        lo+=term
    r=t*t/(52*(d+50))
    assert r<1
    return lo,lo+term*r/(1-r)
def vupper(t,d):
    return zbound(t,d+2)[1]/(d*zbound(t,d)[0])
def face(bs,bt):
    b=3*bs+2*bt
    assert b*b*F(5,48)<1
    u=b*vupper(b,4)
    def e(x):
        t=max(F(0),b-x)
        return (x*b)**2*vupper(t,4)**2*vupper(t,6)/2
    assert 0<=u<=1
    c2=bs/4
    c3=bs*u/4+e(bs)
    c4=bs*u*u/4+e(bs)+e(bs*u)
    assert max(c2,c3,c4)<1
    g=(1-c2)*(1-c3)*(1-c4)
    return c2,c3,c4,g,4*g-3-bt/2
for i in [300,350,400,440,450,455,458,459]:
    a=F(i,1000)
    v=face(a,a)
    print(i,'/1000',*(round(float(c),10) for c in v))
    if i==455:assert v[-1]>F(8672,10**6)
    if i==458:assert v[-1]>F(256,10**6)
    if i==459:assert v[-1]<0
# Verify the 12-class ordered sweep, by an exact LDL test.
T=[[0 if j<=i else 4 if i//2==j//2 else 2 for j in range(6)] for i in range(6)]
U=[T[i]+[2*int(i==j) for j in range(6)] for i in range(6)]+[[0]*6+row for row in T]
A=[[int(i==j)*F(881,100)**2-sum(r[i]*r[j] for r in U) for j in range(12)] for i in range(12)]
for i in range(12):
    assert A[i][i]>0
    for j in range(i+1,12):
        s=A[j][i]/A[i][i]
        for k in range(i+1,12):A[j][k]-=s*A[i][k]
# Geometric majorant on the remaining positive sinh series
def sinh_upper(t):
    term=t
    total=term
    for i in range(1,8):
        term*=t*t/(2*i*(2*i+1))
        total+=term
    return total+term*t*t/(16*17-t*t)
for num,raw,energy,loss in [(455,8672,9279,358),(458,256,1586,10)]:
    g=F(raw,10**6)
    C=F(881,100)*F(num,4000)
    assert C*C*sinh_upper(F(energy,100000))**2<g
    d=F(loss,10**6)
    assert C*C*(1+6*d)**2<(C*C+g)*(1-6*d)**2
    print('beta',num,'/1000: physical lattice energy >',float(F(energy,100000)), 'd8 >',float(d))
for num in [250,270]:
    v=face(F(num,1000),F(1))
    print('anisotropic',num,'/1000, 1:',float(v[-1]))
    assert v[-1]>F({250:4581,270:574}[num],100000)
def exp_lower(a):return sum(a**i/factorial(i) for i in range(20))
assert zbound(6,4)[1]/zbound(5,4)[0]<exp_lower(F(742201,10**6))
assert exp_lower(F(693148,10**6))>2
assert 290222*742201+21*693148<215418*10**6
# Cubic incidence, face multiplicities and parity counts on a periodic 4^4 grid
def shift(v,j):
    return tuple((x+(j==k))%4 for k,x in enumerate(v))
def group(a):
    v,i=a
    return 6*(v[3]%2)+2*i+sum(v[j] for j in range(3) if j!=i)%2
sites=[(v,i) for v in product(range(4),repeat=4) for i in range(3)]
edges=Counter()
ns={a:Counter() for a in sites}
for v,i in sites:
    for j in range(i+1,3):
        links=[(v,i),(v,j),(shift(v,i),j),(shift(v,j),i)]
        for a,b in combinations(links,2):
            edges[tuple(sorted([a,b]))]+=1
            ns[a][group(b)]+=1;ns[b][group(a)]+=1
    a,b=(v,i),(shift(v,3),i)
    edges[tuple(sorted([a,b]))]+=1
    ns[a][group(b)]+=1;ns[b][group(a)]+=1
assert set(edges.values())=={1}
for a in sites:
    i=group(a)
    assert all(ns[a][j]==U[i][j]+U[j][i] for j in range(12))
print('sweep matrix, unit-coupling exponent and',len(edges),'distinct pairs passed')

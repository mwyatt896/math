"""Exact checks for the alternating equation at the Fermat conic. Python 3.9+."""
from itertools import permutations, combinations
from math import prod, factorial
from fractions import Fraction as Q
from collections import defaultdict

def mon(d,n):
    if n==1:
        yield (d,)
    else:
        for i in range(d+1):
            for low in mon(d-i,n-1):
                yield (i,)+low
def clean(h):
    return {m:v for m,v in h.items() if v}
def add(*P):
    acc=defaultdict(int)
    for p in P:
        for m,v in p.items():
            acc[m]+=v
    return clean(acc)
def scale(p,s):
    return clean({m:s*v for m,v in p.items()})
def mul(*P):
    if len(P)==1: return P[0]
    a=defaultdict(int)
    for m,x in mul(*P[:-1]).items():
        for n,y in P[-1].items():
            a[tuple(i+j for i,j in zip(m,n))]+=x*y
    return clean(a)
def rank(A):
    A=[[Q(x) for x in a] for a in A]
    size=0
    for i in range(len(A[0])):
        p=next((j for j in range(size,len(A)) if A[j][i]),None)
        if p is None: continue
        A[size],A[p]=A[p],A[size]
        for j in range(size+1,len(A)):
            f=A[j][i]/A[size][i]
            A[j]=[x-f*y for x,y in zip(A[j],A[size])]
        size+=1
    return size

V=[{m:1} for m in mon(1,3)]
Y=V+[scale(add(*V),-1)]
e=lambda j:add(*(mul(*v) for v in combinations(Y,j)))
p=lambda j:add(*(mul(*([y]*j)) for y in Y))
assert not e(1)
assert p(5)==scale(mul(e(2),e(3)),-5)
assert p(4)==add(scale(mul(e(2),e(2)),2),scale(e(4),-4))
print("Newton identities verified")
J=[mul(p(4),v) for v in V]+[mul(e(3),{m:1}) for m in mon(2,3) if m!=(2,0,0)]+[mul(e(2),{m:1}) for m in mon(3,3)]
assert len(J)==18 and rank([[f.get(m,0) for m in mon(5,3)] for f in J])==18
print("Derivative rank 18 in 21 dimensions")
def sign(s):
    return (-1)**sum(a>b for a,b in combinations(s,2))
D={s:sign(s) for s in permutations(range(4))}
actual=defaultdict(int)
for m in mon(6,4):
    val=factorial(6)//prod(factorial(i) for i in m)
    for s in D:
        actual[m+tuple(m[i] for i in s)]+=D[s]*val
expected={m+n:60*D[m]*D[n] for m in D for n in D}
assert clean(actual)==expected
print("Alternating sixth power equals 60 times the two Vandermondes, 576 terms")


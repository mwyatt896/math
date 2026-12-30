"""Finite matrix checks for the variational identity. No Wilson simulation."""
from fractions import Fraction as F
from itertools import product
def mul(a,b):
    return [[sum(x*y for x,y in zip(r,c)) for c in zip(*b)] for r in a]
def tr(a):return list(map(list,zip(*a)))
def add(a,b):return [[x+y for x,y in zip(r,s)] for r,s in zip(a,b)]
def solve(a,b):
    n=len(a)
    w=[list(map(F,r+s)) for r,s in zip(a,b)]
    for i in range(n):
        assert w[i][i]!=0
        w[i]=[v/w[i][i] for v in w[i]]
        for j in range(n):
            if i!=j:w[j]=[x-w[j][i]*y for x,y in zip(w[j],w[i])]
    return [r[n:] for r in w]
def dot(a,b):return mul(tr(a),b)[0][0]
D=[[1,-1,0],[0,1,-1],[-1,0,1]]
unit=[[int(i==j) for j in range(3)] for i in range(3)]
for i,j,k in product(range(1,6),repeat=3):
    C=[[i+1,-1,0],[-1,j+2,1],[0,1,k+1]]
    f=[[i],[j],[-i-j]]
    L=mul(D,solve(C,tr(D)))
    u=solve(add(unit,L),f)
    W=solve(add(C,mul(tr(D),D)),mul(tr(D),f))
    assert W==solve(C,mul(tr(D),u))
    g=mul(D,W)
    assert add(g,u)==f
    assert dot(g,f)==dot(g,g)+dot(W,mul(C,W))
    assert 0<dot(g,f)<dot(f,f)
    assert dot(u,f)==dot(u,u)+dot(W,mul(C,W))
# rational upper bound for exp(1/2) from its series
term=s=F(1)
for i in range(1,10):
    term/=2*i;s+=term
s+=term*F(1,20)/(1-F(1,22))
P=1+4*(s-1)/9
assert P<F(1289,1000) and 1+2*P<F(3578,1000) and 1+4*P<F(6156,1000)
print('125 variational checks passed. Cost upper bounds:',float(P),float(1+2*P),float(1+4*P))

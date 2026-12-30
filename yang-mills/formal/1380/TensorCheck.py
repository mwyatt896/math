"""Exact unit quaternions from the binary tetrahedral subgroup, scaled by 2."""
from itertools import product
one = (2,0,0,0)
i,j = (0,2,0,0),(0,0,2,0)
G = set(product((-1,1),repeat=4)) | {tuple(s*(k==l) for k in range(4)) for s in (-2,2) for l in range(4)}
def inv(q):
    return (q[0],-q[1],-q[2],-q[3])
def mul(p,q):
    a,b,c,d=p
    x,y,z,t=q
    r=(a*x-b*y-c*z-d*t,a*y+b*x+c*t-d*z,a*z-b*t+c*x+d*y,a*t+b*z-c*y+d*x)
    assert all(u%2==0 for u in r)
    return tuple(u//2 for u in r)
def word(*qs):
    v=one
    for q in qs:v=mul(v,q)
    return v
def traces(q):
    a,b,c=q
    return (a[0],b[0],c[0],mul(a,b)[0],mul(a,c)[0],mul(b,c)[0],word(a,b,c)[0])
assert all(mul(a,b) in G for a,b in product(G,repeat=2))
def forward(a,b,c):
    return mul(a,b),word(a,b,c),mul(b,c)
def backward(x,y,z):
    a=mul(y,inv(z))
    return a,mul(inv(a),x),mul(inv(x),y)
table={}; seen=set(); naive={}
for raw in product(sorted(G),repeat=3):
    out=forward(*raw)
    assert backward(*out)==raw
    seen.add(out)
    for d,p,q in [(0,raw,out),(1,out,raw)]:
        assert table.setdefault((d,traces(p)),traces(q))==traces(q)
    naive.setdefault(traces(out)[:3],set()).add(traces(raw)[:3])
assert len(seen)==24**3 and max(map(len,naive.values()))>1
print('exact triples',len(seen),'trace signatures each way',len(table)//2,'largest raw single-trace ambiguity',max(map(len,naive.values())))
assert traces((i,i,one))[:3]==traces((i,j,one))[:3]
assert backward(i,i,one)[1][0]==2 and backward(i,j,one)[1][0]==0
from fractions import Fraction as F
rho=F(1,32)
s=(1+rho)/(1-rho)**3-1
assert s<F(1,7)
eps=F(1,6)
assert eps**2/(1-eps)==F(1,30)
print('single-block Fourier error',s,'joint explained-variance bound',F(1,30))

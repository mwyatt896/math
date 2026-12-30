"""Exact rational test on a 1+1 periodic two-link Z2 Wilson strip."""
from itertools import product
from fractions import Fraction as Q
from collections import defaultdict
B=5
T=2*B
# Each temporal plaquette has weight 2+flux, with tanh beta=1/2.
# Four vertical assignments averaged out leave 4+holonomy*holonomy'.
sign=(-1,1)
for a,b,c,d in product(sign,repeat=4):
    assert sum((2+a*c*u*v)*(2+b*d*u*v) for u,v in product(sign,repeat=2))==4*(4+a*b*c*d)
x=list(product(sign,repeat=T))
w=[]
for row in x:
    v=1
    for i in range(T):v*=4+row[i]*row[i-1]
    w.append(v)
Z=sum(w)
def Eprod(f,g):
    return Q(sum(i*j*k for i,j,k in zip(f,g,w)),Z)
def P(f,*D):
    ids=[tuple(z[k] for k in D) for z in x]
    values=defaultdict(int); totals=defaultdict(int)
    for key,t,v in zip(ids,w,f):
        totals[key]+=t
        values[key]+=v*t
    p={k:Q(v,totals[k]) for k,v in values.items()}
    return [p[k] for k in ids]
def norm(v):return Eprod(v,v)
def minus(u,v):return [a-b for a,b in zip(u,v)]
a=1-Q(3,5)**2 # each site touches two edges
def check(coefs):
    t=max(i for i,c in coefs.items() if c)
    o=[sum(c*row[i] for i,c in coefs.items()) for row in x]
    F=P(o,0);L=P(o,0,B);Y=P(o,1,B+1)
    assert P(Y,0)==F
    assert norm(F)<=a*norm(Y)
    z=[norm(minus(P(o,0,i),F)) for i in range(t,B+1)]
    assert all(v<=a*u for u,v in zip(z,z[1:]))
    assert norm(L)==norm(F)+z[-1]
    assert norm(L)<=a*norm(Y)+a**(B-t)*norm(o)
    return norm(Y)-norm(L),norm(Y)
for t in (2,3,4):
    d,y=check({t:1})
    print('t',t,'C1-c',d,'C1',y)
    if t==3:assert d==0 and y>0
d=check({2:1})[0]
assert d>0 and check({4:1})[0]==-d and check({2:1,4:1})[0]==0
print('Gain matrix on times 2,4 is diag(d,-d) for d =',d)

"""CDXV and CDXXIII. Finite exact tests without spectral normalization."""
from fractions import Fraction as F
from itertools import product
from random import Random

if not __debug__: raise RuntimeError("Enable assertions")
rng=Random(415)
def law(rows,weights):
    Z=sum(weights)
    def mean(A):return sum(x*w for x,w in zip(A,weights))/Z
    def proj(A,cols):
        ids=[tuple(s[i] for i in cols) for s in rows]
        d={};e={}
        for t,x,w in zip(ids,A,weights):
            d[t]=d.get(t,0)+x*w
            e[t]=e.get(t,0)+w
        return [d[t]/e[t] for t in ids]
    return mean,proj
def add(a,b,t=1):return [i+t*j for i,j in zip(a,b)]
def sq(a):return [x*x for x in a]
def mul(a,b):return [x*y for x,y in zip(a,b)]
v=F(1)
for n in [8,9]:
    rows=list(product(range(2),repeat=n))
    weights=[v*7**sum(i==j for i,j in zip(x,x[1:]+x[:1]))*2**sum(x) for x in rows]
    E,P=law(rows,weights)
    inds={s:i for i,s in enumerate(rows)}
    def J(A):return [A[inds[(x[0],)+x[:0:-1]]] for x in rows]
    U=[F(x[1]-x[2]) for x in rows]
    z=F(9,11)
    H=P(U,[0,n-2]); G=P(U,[1,n-2]); C=P(U,[n-2])
    e=E(sq(H))-z*E(sq(G))-(1-z)*E(sq(C))
    for B in [(1,), (2,), (1,2), (1,2,3)]:
        V=P(U,[i for i in range(n) if i not in B])
        a=E(sq(V))-E(sq(add(V,J(V),-1)))/2
        assert a==E(mul(U,J(U)))
        for t in [-2,-1,0,1,2]:
            s=[F(t*x[1]) for x in rows]
            assert e<=a-z*(2*E(mul(U,s))-E(sq(s)))
print("40 finite reflected comparisons on even and odd rings passed")
rows=list(product(range(2),repeat=5))
# Conditional refresh operators on a dependent product. A=0,1 B=2,3,4
for j in range(80):
    E,P=law(rows,[F(rng.randint(1,300)) for s in rows])
    def anyvector():return [F(rng.randint(-9,9)) for s in rows]
    def ctr(a):return [x-E(a) for x in a]
    def Q(h,i):return add(h,P(h,[k for k in range(5) if k!=i]),-1)
    d=F(rng.randint(1,19),20); k=(1-d)/(1+d)
    g=ctr(P(anyvector(),[2,3,4])); f=P(g,[0,1])
    h=anyvector()
    a=add(Q(h,0),Q(h,1)); b=add(Q(h,2),add(Q(h,3),Q(h,4)))
    S=add(a,b); W=add(a,b,-1)
    R=add(add(f,g,d),S,-1); Rm=add(add(f,g,-d),W,-k)
    D=-E(mul(a,b))-d*(E(sq(a))+E(sq(b)))/2
    assert 2*d*(E(sq(f))-d*d*E(sq(g)))==(1-d)*E(sq(R))-(1+d)*E(sq(Rm))+4*k*D
print("80 exact signed identities on dependent laws passed")
for i in range(1,401):
    a=F(i,401); t=2*a*a/(1-a)
    assert (a+t)/(1+2*a+t)==a
    assert (a+t+1)/(1+2*a+t+1)>a
print("400 comparisons of the inverse residual passed")


"""Exact triangular lift controls. Binary positive laws, not Wilson simulations."""
from fractions import Fraction as Q
from itertools import product
def check(n,p):
    xs=list(product([0,1],repeat=n))
    def likelihood(x):return p**sum(x)*(1-p)**(len(x)-sum(x))
    w=[];f=[]
    for x in xs:
        a=likelihood(x); b=likelihood(tuple(1-i for i in x))
        w.append((a+b)/2);f.append((a-b)/(a+b))
    def projection(g,i):
        s={};m={}
        for x,y,v in zip(xs,w,g):
            k=x[:i];s[k]=s.get(k,0)+y*v;m[k]=m.get(k,0)+y
        return [s[x[:i]]/m[x[:i]] for x in xs]
    def add(a,b,c=1):return [x+c*y for x,y in zip(a,b)]
    def norm(g):return sum(m*v*v for m,v in zip(w,g))
    assert sum(w)==1 and not any(projection(f,0))
    factors=[]
    for i in range(n):
        m={}
        for x,y in zip(xs,w):
            m[x[:i]]=m.get(x[:i],0)+y
            m[x[:i+1]]=m.get(x[:i+1],0)+y
        factors.append([m[x[:i+1]]/m[x[:i]]*(y+w[j^(1<<(n-i-1))])/y for j,(x,y) in enumerate(zip(xs,w))])
    def lift(g):
        r=[0]*len(g)
        for i in range(n):
            d=add(projection(g,i+1),projection(g,i),-1)
            r=add(r,[u*v for u,v in zip(factors[i],d)])
        return r
    v=f; h=[0]*len(f)
    for i in range(n):
        h=add(h,v);v=add(v,lift(v),-1)
        assert not any(projection(v,i+1))
    assert lift(h)==f
    print(n,p,round(float(norm(h)/norm(f)),5))
for n in [2,4,6,8,10]:
    for p in [Q(2,3),Q(9,10)]:check(n,p)

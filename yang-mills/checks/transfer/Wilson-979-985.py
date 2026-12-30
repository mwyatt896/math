from fractions import Fraction as F
from itertools import product
from collections import defaultdict
from math import prod
for b in (2,3,4):
    L=4*b
    side=2*b-1
    for x in product(range(L),repeat=3):
        assert all(any(min((a-b*j)%L,(b*j-a)%L)<b for j in range(4)) for a in x)
    touched=set()
    for x in product(range(side),repeat=3):
        for i in range(3):
            for j in range(4):
                if j==i: continue
                y=x+(0,)
                pair=tuple(sorted((i,j)))
                touched.add((pair,y))
                touched.add((pair,tuple((a-(l==j))%L for l,a in enumerate(y))))
    assert len(touched)==9*side**3+6*side**2
    print('b, plaquettes',b,len(touched))
def energy(rows,values,record):
    groups=defaultdict(lambda:[0,0,0])
    for x,w in rows:
        z=values[x]
        t=groups[record(x)]
        t[0]+=w
        t[1]+=w*z
        t[2]+=w*z*z
    return sum(c-F(a*a,n) for n,a,c in groups.values())
count=0
for u,v in product(range(1,5),repeat=2):
    states=list(product((-1,1),repeat=6))
    def weight(x,t):
        a,b,h=x
        return 10+t*a*b+2*h*a+h*b
    rows=[(x,weight(x[:3],u)*weight(x[3:],v)) for x in states]
    K=max(F(13+t,7-t) for t in [u,v])
    for mask in range(1,16):
        def value(x):
            y=x[:2]+x[3:5]
            return prod(t for i,t in enumerate(y) if (mask>>i)&1)+sum(y)
        f={x:value(x) for x in states}
        var=energy(rows,f,lambda x:())
        terms=sum(energy(rows,f,lambda x:tuple(t for i,t in enumerate(x) if i%3!=c)) for c in (0,1))
        assert var<=K*terms
        count+=1
print(count,'synchronized comparisons')
for n in range(1,51):
    s=F(n,n+1)
    assert 1-2*s*s/(1+s*s)==(1-s*s)/(1+s*s)
    a=F(1,2)
    assert n*a*a/(1+(n-1)*a*a)==F(n,n+3)
print('50 regression and hidden-sign cases')

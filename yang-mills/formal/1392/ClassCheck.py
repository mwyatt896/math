"""Exact binary cycle-rank checks, no third-party packages."""
from itertools import product

def rank(rows):
    pivots={}
    for v in rows:
        while v:
            i=v.bit_length()-1
            if i not in pivots:
                pivots[i]=v
                break
            v^=pivots[i]
    return len(pivots)

def torus(L):
    V=list(product(range(L),repeat=3))
    index={(x,d):3*j+d for j,x in enumerate(V) for d in range(3)}
    def edge(x,d): return 1<<index[x,d]
    def step(x,d): return tuple((u+(d==i))%L for i,u in enumerate(x))
    P=[edge(x,d)^edge(step(x,d),e)^edge(step(x,e),d)^edge(x,e)
       for x in V for d in range(3) for e in range(d)]
    W=[sum(edge(tuple(i*(d==j) for j in range(3)),d) for i in range(L)) for d in range(3)]
    r=len(index)-len(V)+1
    assert rank(P)==r-3 and rank(P+W)==r
    def c(u):return 2 if L%2 and u==L-1 else u%2
    sizes=[]
    for d,b in product(range(3),repeat=2):
        S=sum(edge(x,d) for x in V if sum(c(u) for i,u in enumerate(x) if i!=d)%3==b)
        assert all(bin(p&S).count("1")<=1 for p in P)
        assert rank(p&S for p in P)==bin(S).count("1")
        sizes.append(bin(S).count("1"))
    assert sum(sizes)==len(index)
    print('torus',L,'edges',len(index),'plaquette rank',r-3,'with winding',r,'color ranks',sizes)
for L in (5,6,7,8):torus(L)

def exhaustive(name,V,E,lam):
    A=[sum(1<<i for i,e in enumerate(E) if v in e) for v in V]
    def cut(S):
        c=0
        for i,a in enumerate(A):
            if S>>i&1:c^=a
        return c
    assert min(bin(cut(s)).count("1") for s in range(1,(1<<len(V))-1))==lam
    full=(1<<len(E))-1
    for s in range(full+1):
        b=bin(s).count("1")
        c=len(V)-rank(a&(full^s) for a in A)
        h=b+1-c
        assert h==b if c==1 else lam*h>=(lam-2)*b+lam
    print(name,'cuts checked, deleted subsets',full+1)
exhaustive('K4',range(4),[(i,j) for i in range(4) for j in range(i)],3)
exhaustive('cube',range(8),[(i,j) for i in range(8) for j in range(i) if bin(i^j).count("1")==1],3)

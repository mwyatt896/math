"""All planes with at least six nodes on the Fermat quintic surface.
Gaussian integers are pairs of ordinary unbounded Python integers.
"""
from itertools import combinations,product
from collections import Counter
from math import gcd
M=((1,0),(0,1),(-1,0),(0,-1))
P=list(product(M,repeat=3))
def add(a,b):
    return (a[0]+b[0],a[1]+b[1])
def sub(a,b):
    return (a[0]-b[0],a[1]-b[1])
def mul(a,b):
    return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def dot(a,b):
    return add(add(mul(a[0],b[0]),mul(a[1],b[1])),mul(a[2],b[2]))
def cross(x,y):
    return tuple(sub(mul(x[(i+1)%3],y[(i+2)%3]),mul(x[(i+2)%3],y[(i+1)%3])) for i in range(3))
def diff(a,b):
    return tuple(sub(x,y) for x,y in zip(a,b))
def fourth(x):
    t=mul(x,x)
    return mul(t,t)
def normalize(a,b):
    conj=(b[0],-b[1])
    v=[mul(z,conj) for z in (*a,b)]
    h=gcd(*(c for z in v for c in z))
    return tuple((c//h,d//h) for c,d in v)
planes=set()
for p,q,r in combinations(P,3):
    v=cross(diff(q,p),diff(r,p))
    w=dot(v,p)
    if w!=(0,0) and (0,0) not in v:
        planes.add(normalize(v,w))
freq=Counter()
for h in planes:
    count=sum(dot(h[:3],p)==h[3] for p in P)
    freq[count]+=1
    if count>=6:
        l=tuple(fourth(z) for z in h)
        if len(set(l))==1:
            assert count==9
        else:
            assert count==6
            assert any(l.count(z)==2 and l.count(mul(z,(-4,0)))==2 for z in set(l))
assert freq=={3:5888,4:768,6:384,9:64}
print('Grid planes from independent triples, by size',sorted(freq.items()))
print('Six-point and nine-point fourth-power patterns verified')
# Each line fixes two fifth-root ratios. A line is stored as its two
# ordered pairs with a fifth-root exponent, z_i = -zeta^r z_j.
pairs=[((0,1),(2,3)),((0,2),(1,3)),((0,3),(1,2))]
lines=[(i,j,k) for i,j,k in product(range(3),range(5),range(5))]
def meets(u,v):
    if u[0]==v[0]:return u[1]==v[1] or u[2]==v[2]
    # The union of matchings is a four-cycle. The signs cancel upon traversal.
    values={0:0}
    for _ in range(4):
        for m in (u,v):
            for (p,q),a in zip(pairs[m[0]],m[1:]):
                if p in values:
                    values[q]=(values[p]-a)%5
                elif q in values:
                    values[p]=(values[q]+a)%5
    assert len(values)==4
    return all((values[p]-values[q]-a)%5==0 for m in (u,v) for (p,q),a in zip(pairs[m[0]],m[1:]))
counts=Counter(x[0]==y[0] for x,y in combinations(lines,2) if meets(x,y))
assert counts=={True:300,False:375}
print('Lines',len(lines),'same matching',counts[True],'different matchings',counts[False])
assert 5**3+sum(counts.values())==800
print('Smooth conics 125, reducible conics 675, total 800')

"""Exact integer and rational checks. Python 3."""
from fractions import Fraction as F
from itertools import product
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def norm(x): return dot(x,x)
def c(x): return F(dot(x,x[1:]),norm(x))
def rho(x): return F(sum(x)**2,len(x)*norm(x))
def test(L):
    n=L+1
    u=[k*(n-k) for k in range(1,n)]
    q=[a*(5*n*n-6*a) for a in u]
    r=[a*(25*n*n-42*a) for a in u]
    p=[a+b for a,b in zip(q,q[1:]+[0])]
    d=14-4*c(q)-2*c(r)-2*F(norm(p),norm(q))
    R=rho(q)**2*rho(p)*rho(r)
    assert d>0 and 0<R<=1
    if L<=6:
        def w(v,i):
            if any(x<0 or x>=L for x in v):return 0
            a=r[v[3]]
            for j in range(3):a*=(p if i==j else q)[v[j]]
            return a
        def shift(v,i,z):return tuple(x+z*(i==j) for j,x in enumerate(v))
        for i in range(3):
            S=Q=E=0
            for v in product(range(L),repeat=4):
                a=w(v,i)
                links={(shift(v,3,k),i) for k in (-1,1)}
                for j in range(3):
                    if i==j: continue
                    for b in (v,shift(v,j,-1)):
                        links.update([(b,i),(shift(b,j,1),i),(b,j),(shift(b,i,1),j)])
                links.remove((v,i))
                assert len(links)==14
                S+=a;Q+=a*a;E+=a*(14*a-sum(w(b,o) for b,o in links))
            assert d==F(E,Q) and R==F(S*S,L**4*Q)
    T=d/R
    lo,hi=0,10**9
    while lo+1<hi:
        m=(lo+hi)//2
        if 12*F(m,10**6)**2>T*T:hi=m
        else:lo=m
    assert 12*F(hi,10**6)**2>T*T>=12*F(lo,10**6)**2
    print(L,round(float(d),9),round(float(R),9),hi,'/ 1000000')
    return hi
for L in [2,3,4,5,6,8,12,16,24,32,48,64]:test(L)
# Periodic side eight. Check every spatial square, color and incident cube.
from collections import Counter
vertices=list(product(range(8),repeat=3))
centers=list(product(range(0,8,2),repeat=3))
def inc(x,i): return tuple((v+(k==i))%8 for k,v in enumerate(x))
def delta(x,c): return tuple((a-b)%8 for a,b in zip(x,c))
hit={x:{b for b in centers if all(k in (0,1,7) for k in delta(x,b))} for x in vertices}
assignment=Counter(tuple(2*(s//2) for s in x) for x in vertices for _ in range(3))
assert set(assignment.values())=={24}
counts=Counter()
for x in vertices:
    for i,j in [(0,1),(1,2),(2,0)]:
        y,z=inc(x,i),inc(x,j)
        touched=hit[x]|hit[y]|hit[z]
        assert len({tuple((s//2)%2 for s in b) for b in touched})==len(touched)
        cubes=[b for b in centers if all(max(delta(v,b))<=2 for v in (x,y,z,inc(y,j)))]
        assert len(cubes) in (1,2)
        if len(cubes)==1: counts[cubes[0]]+=1
assert len(counts)==64 and set(counts.values())=={12}
print('1536 plaquettes and 64 cubes passed')

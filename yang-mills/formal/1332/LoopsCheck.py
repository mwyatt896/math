"""Exact modular rank checks for open lattice boxes. Uses stereographic SU(2) links from ApproxCheck.py."""
one=(1,0,0,0)
from itertools import product, combinations
from math import isqrt
P=1000003
assert all(P%i for i in range(2,isqrt(P)+1))
def step(x,a,h=1):
    return tuple(v+h*(i==a) for i,v in enumerate(x))
def mul(q,r):
    a,b,c,d=q
    e,f,g,h=r
    return ((a*e-b*f-c*g-d*h)%P,(a*f+b*e+c*h-d*g)%P,(a*g-b*h+c*e+d*f)%P,(a*h+b*g-c*f+d*e)%P)
def conj(q):return (q[0],-q[1],-q[2],-q[3])
def draw():
    global state
    state=state*48271%2147483647
    return state%33-16
def quat():
    x,y,z=draw(),draw(),draw()
    s=x*x+y*y+z*z; assert 0<1+s<P
    return tuple((v*pow(1+s,-1,P))%P for v in (1-s,2*x,2*y,2*z))
def reading(path,var=None):
    v=one
    for e,s in path:
        q=U[e]
        if var and e==var[0]:
            q=mul(tuple(int(i==var[1]+1) for i in range(4)),q)
        v=mul(v,q if s==1 else conj(q))
    return v[0]
def gradient(path):
    assert len(set(e for e,s in path))==len(path)
    return {idx[e]+j:reading(path,(e,j)) for e,s in path if e in idx for j in range(3)}
basis={}
def append(row):
    while row:
        i=min(row)
        c=row[i]
        if c==0: del row[i]; continue
        if i not in basis:
            inv=pow(c,-1,P)
            basis[i]={j:(b*inv)%P for j,b in row.items() if b}
            return True
        for j,b in basis[i].items():
            row[j]=(row.get(j,0)-c*b)%P
    return False
def path(x,a,b,n,m):
    out=[]
    for axis,k,sign in ((a,n,1),(b,m,1),(a,n,-1),(b,m,-1)):
        for _ in range(k):
            if sign==1: out.append(((x,axis),1))
            x=step(x,axis,sign)
            if sign==-1: out.append(((x,axis),-1))
    return out
def box(D,L,seed):
    global U,idx,basis,state
    state=seed
    sites=list(product(range(L),repeat=D))
    edges=[(x,a) for x in sites for a in range(D) if x[a]+1<L]
    U={e:quat() for e in edges}
    assert all(mul(q,conj(q))==one for q in U.values())
    tree={(step(x,max(i for i,v in enumerate(x) if v),-1),max(i for i,v in enumerate(x) if v)) for x in sites if any(x)}
    assert tree<=set(edges) and len(tree)==len(sites)-1
    idx={e:3*i for i,e in enumerate(e for e in edges if e not in tree)}
    basis={}
    dim=3*(len(edges)-len(sites))
    count=0
    ranks=[]
    for stages in [[(1,1)],[(1,2),(2,1)],[(2,2)]]:
        for n,m in stages:
            for a,b in combinations(range(D),2):
                for x in sites:
                    if x[a]+n>=L or x[b]+m>=L:continue
                    append(gradient(path(x,a,b,n,m)))
                    count+=1
        ranks.append((count,len(basis)))
    print(D,L,'dim',dim,'counts/ranks',ranks,flush=True)
    return ranks
for P,seed in ((1000003,1729),(1000033,9371)):
    print('prime',P,'seed',seed)
    assert all(P%i for i in range(2,isqrt(P)+1))
    assert box(3,3,seed)==[(36,36),(72,72),(81,81)]
    assert box(3,4,seed)==[(108,108),(252,240),(300,240)]
    assert box(4,3,seed)==[(216,216),(432,405),(486,405)]
    # Parallel edges separated in two transverse coordinates, conjugate individually.
    i=(0,1,0,0)
    j=(0,0,1,0)
    for d in (3,4):
        origin=(0,)*d
        other=step(step(origin,1),2)
        a,b=(origin,0),(other,0)
        U={(x,k):one for x in product(range(3),repeat=d) for k in range(d) if x[k]<2}
        U[a]=i
        def checks(v):
            U[b]=v
            reads=[]
            for p,q in combinations(range(d),2):
                for n,m in product((1,2),repeat=2):
                    for x in product(range(3),repeat=d):
                        if x[p]+n<3 and x[q]+m<3:reads.append(reading(path(x,p,q,n,m)))
            bent=[(a,1),((step(origin,0),1),1),((step(step(origin,0),1),2),1),(b,-1),((step(origin,1),2),-1),((origin,1),-1)]
            return reads,reading(bent)
        x,u=checks(i)
        y,v=checks(j)
        assert x==y and (u,v)==(1,0)
        print('dimension',d,'equal rectangular readings',len(x),'bent hexagon',u,v)

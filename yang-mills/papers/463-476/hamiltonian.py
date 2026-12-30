"""Checks of the explicit cell perturbation bound, edge partitions and radial calculation."""
from itertools import product, combinations
from collections import Counter
from fractions import Fraction as F
import numpy as np
from scipy.linalg import eigh_tridiagonal
rng=np.random.default_rng(4466)
assert 4*F(5,3)*F(9,8)/128 < F(1,16)
assert 4*F(5,3)*(8*F(9,8)+2)/128 < 1
assert 8*F(5,3)/128 < F(1,8)
assert 12*F(2,2048)==F(3,2)/128
assert 12*F(1,1536)==F(1,128)
assert F(3,2)*F(7,8)/2==F(21,32)
# Direct product-basis test with exact excitation sectors.
checks=0
for n,d in ((4,2),(3,3),(5,2)):
    words=list(product(range(d),repeat=n))
    N=len(words)
    exc=np.array([[i!=0 for i in v] for v in words])
    sectors=[s for s in product([False,True],repeat=n) if any(s)]
    parts=[np.where((exc==s).all(1))[0] for s in sectors]
    operators=np.zeros((N,N,N))
    for r,a in enumerate(words):
        for j,c in enumerate(words):
            if not any(x*y for x,y in zip(a,c)):
                operators[r,words.index(tuple(x+y for x,y in zip(a,c))),j]=1
    def weight(x):
        return max(sum(sum(s)*np.linalg.norm(x[p]) for s,p in zip(sectors,parts) if s[i])
                   for i in range(n))
    for _ in range(6):
        h=rng.uniform(1.,9.,(n,d)); h[:,0]=0; h[0,1]=1.
        diag=np.array([sum(h[i,w] for i,w in enumerate(a)) for a in words])
        V=np.zeros((N,N)); budget=np.zeros(n)
        for r in range(6):
            subset=tuple(sorted(rng.choice(n,size=rng.integers(1,min(n,4)+1),replace=False)))
            X=rng.normal(size=(d**len(subset),)*2)
            X=(X+X.T)/2
            budget[list(subset)]+=np.linalg.norm(X,2)
            sub=[tuple(a[i] for i in subset) for a in words]
            label=[np.ravel_multi_index(a,(d,)*len(subset)) for a in sub]
            rest=np.array([[a[i] for i in range(n) if i not in subset] for a in words])
            V+=X[np.ix_(label,label)]*np.all(rest[:,None,:]==rest[None,:,:],axis=-1)
        V/=128*budget.max()
        a=np.zeros(N)
        for k in range(10):
            S=np.einsum("ijk,i->jk",operators,a)
            M=np.eye(N); E=M.copy(); R=M.copy()
            for j in range(1,n+1):
                M=M@S/j
                E+=M
                R+=M*(-1)**j
            vec=R@V@E[:,0]
            a[1:]=-vec[1:]/diag[1:]
            assert weight(a)<=1./16
        H=np.diag(diag)+V
        ev=np.linalg.eigvalsh(H)
        assert ev[1]-ev[0]>=7./8
        assert abs(vec[0]-ev[0])<1.e-10
        assert np.linalg.norm(H@E[:,0]-vec[0]*E[:,0])<1.e-10
        checks+=1
print(f"H1: rational margins and {checks} perturbed product Hamiltonians passed.")
# Cell curvature rank with root gauge fixed implicitly by nullity count.
for L in (2,3,4,5):
    vertices=list(product(range(L),repeat=3))
    def step(x,i):
        y=list(x); y[i]+=1; return tuple(y)
    links={(x,i):j for j,(x,i) in enumerate((x,i) for x in vertices for i in range(3) if x[i]+1<L)}
    faces=[]
    for x in vertices:
        for i,j in combinations(range(3),2):
            if max(x[i],x[j])+1>=L: continue
            f=np.zeros(len(links))
            for e,s in [((x,i),1),((step(x,i),j),1),((step(x,j),i),-1),((x,j),-1)]:
                f[links[e]]=s
            faces.append(f)
    assert np.linalg.matrix_rank(np.array(faces))==len(links)-len(vertices)+1
print("H2-H3: four open cube curl nullities passed.")
for L in (2,3,4,5):
    N=2*L
    def step(x,i):
        y=list(x);y[i]=(y[i]+1)%N;return tuple(y)
    def cell(x): return tuple(c//L for c in x)
    crossings=set(); a=Counter(); b=Counter(); u=Counter(); nint=nface=0
    for x in product(range(N),repeat=3):
        for i,j in combinations(range(3),2):
            edges=[(x,i),(step(x,i),j),(step(x,j),i),(x,j)]
            nface+=1
            internals={cell(y) for y,r in edges if cell(y)==cell(step(y,r))}
            if all(cell(y)==cell(x) for y,r in edges):
                nint+=1
            else:
                a.update(internals)
                single=frozenset((y,r) for y,r in edges if cell(y)!=cell(step(y,r)))
                assert len(single) in (2,4) and single not in crossings
                crossings.add(single)
            if (x[i]%2,x[j]%2)=={(0,1):(0,0),(0,2):(1,0),(1,2):(1,1)}[(i,j)]:
                b.update(edges)
            else: u.update(edges)
    assert nface*(L-1)**2==nint*L*L
    assert len(a)==8 and set(a.values())=={12*L*(L-1)}
    assert len(b)==len(u)==3*N**3 and set(b.values())=={1} and set(u.values())=={3}
print("H4-H6: four tori verified including every strong-square edge and cube interface.")
# The sine basis gives exact tridiagonal matrix entries for the Galerkin tests.
for u in (0,.001,.05,.2,1,3,25,100,3000,1.e5,1.e6):
    values=[]
    for n in [180,270]:
        e=eigh_tridiagonal(4.*(np.arange(1,n+1)**2-1)+u,
                            np.full(n-1,-u/2),select='i',select_range=(0,1),eigvals_only=True)
        assert e[1]-e[0]>=4.-1.e-8
        values.append(e)
    assert np.max(abs(values[0]-values[1]))<1.e-7
print("H5: eleven SU(2) radial potential comparisons at two basis sizes passed.")


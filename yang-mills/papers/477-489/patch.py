"""Finite checks of the sparse collar coordinates and coupling identities."""
from collections import Counter
from itertools import product
import numpy as np
rng=np.random.default_rng(479)

def test_paths(h):
    # Enumerate lifted local boxes including all seam types. Word steps
    # carry direction only. Their ordinal labels are implicit in prefixes.
    def path(x):
        return [j for j in range(3) for _ in range(x[j])]
    n=0
    inc=Counter()
    for H in product([h,2*h], repeat=3):
        for x in product(*(range(t) for t in H)):
            for i in range(4):
                u=path(x)+[i]
                y=list(x)
                b=[]
                if i==3: b=[3]
                else:
                    y[i]+=1
                    if y[i]==H[i]:
                        b=[i]*H[i]; y[i]=0
                v=b+path(y)
                assert sorted(u)==sorted(v)
                seen=set()
                for k,target in enumerate(v):
                    l=u.index(target,k)
                    while l>k:
                        face=(tuple(sorted(u[l-1:l+1])),
                              tuple(u[:l-1].count(t) for t in range(4)))
                        assert face not in seen
                        if i==3: assert 3 in face[0]
                        seen.add(face)
                        inc[H,face]+=1
                        u[l-1],u[l]=u[l],u[l-1]
                        l-=1
                assert u==v and len(seen)<=36*h*h
                n+=1
    assert max(inc.values())<=32*h**3
    return n
print("anchor fillings:",sum(test_paths(h) for h in (2,3,4)))

# SU(2) test of temporal and spatial changes, including wrapped edges.
def su():
    a,b,c,d=rng.normal(size=4)
    return np.array([[a+1j*b,c+1j*d],[-c+1j*d,a-1j*b]])/np.sqrt(a*a+b*b+c*c+d*d)
L=20; h=2
def box(x):
    return tuple((v//h)*h for v in x[:3])+(x[3],)
def step(x,i):
    y=list(x); y[i]=(y[i]+1)%L; return tuple(y)
U={}
def get(x,i):
    if (x,i) not in U: U[x,i]=su()
    return U[x,i]
def pi(x):
    y=box(x); p=np.eye(2)
    for i in range(3):
        while y[i]!=x[i]:
            p=p@get(y,i); y=step(y,i)
    return p
def A(x,i):
    return pi(x)@get(x,i)@pi(step(x,i)).conj().T
errs=[]
for _ in range(256):
    x=tuple(rng.integers(L,size=4))
    i,j=rng.choice(4,size=2,replace=False)
    for f in (A,get):
        face=f(x,i)@f(step(x,i),j)@f(step(x,j),i).conj().T@f(x,j).conj().T
        if f==A: F=face
        else: errs.append(np.linalg.norm(F-pi(x)@face@pi(x).conj().T))
    z=box(x)
    for i in range(3):
        q=step(z,i)
        errs.append(np.linalg.norm(A(z,i)-np.eye(2)))
        errs.append(np.linalg.norm(A(q,i)-get(z,i)@get(q,i)))
assert max(errs)<1e-12
print("SU(2) cap and forest identities:",len(errs))

# Exact Gaussian chain with positive and negative interactions, sharp
# mixed differences after integration and spatially varying weights.
for n in range(2,42):
    c=rng.uniform(-1,1,n+1)
    m=rng.uniform(.02,.20)
    M=np.diag(m+np.abs(c[1:])+np.abs(c[:-1]))+np.diag(c[1:-1],1)+np.diag(c[1:-1],-1)
    alpha=.4*np.sqrt(m)
    w=np.exp(alpha*np.arange(n))
    MW=M*w[:,None]/w[None,:]
    assert np.linalg.eigvalsh((MW+MW.T)/2).min()>m/2
    u=np.zeros(n); u[0]=c[0]
    v=np.zeros(n); v[-1]=c[-1]
    logZ=lambda g: .5*g@np.linalg.solve(M,g)
    cross=logZ(u+v)-logZ(u)-logZ(v)
    assert abs(cross-u@np.linalg.solve(M,v))<1e-12
    assert abs(cross)<=2/m*np.exp(-alpha*(n-1))
print("Gaussian weighted Hessians and integrated cap responses: 40")

# Direct vs expanded log acceptance ratio for a nonlinear convex potential.
V=lambda x: .5*x@x+.15*np.sin(x).sum()
grad=lambda x: x+.15*np.cos(x)
sq=lambda z:z@z
for _ in range(200):
    x=rng.normal(size=5); g=rng.normal(size=5); t=10**rng.uniform(-5,-.3)
    y=x-t*grad(x)+np.sqrt(2*t)*g
    a=V(x)-V(y)+(sq(y-x+t*grad(x))-sq(x-y+t*grad(y)))/(4*t)
    b=V(x)-V(y)+.5*(y-x)@(grad(x)+grad(y))+.25*t*(sq(grad(x))-sq(grad(y)))
    assert abs(a-b)<1e-11
print("Metropolis log ratio checks: 200")


"""Small finite tests for Q1-Q11 of the wall chapter, without continuum extrapolation."""
import itertools
import numpy as np
from scipy.special import xlogy
rng=np.random.default_rng(480)
# Opened collar wall, nonuniform shifted grids on each circle. Build the
# dyadic forest by processing ordinary edges when their endpoints first meet.
def check_wall(L,h,d):
    cut=[set((np.arange(0,L,h)+rng.integers(L))%L) for _ in range(3)]
    verts=list(itertools.product(range(L),range(L),range(L),range(d+1)))
    V={p for p in verts if any(p[j] in cut[j] for j in range(3))}
    origin=rng.integers(0,8*L,4)
    def cell(p,m):
        return tuple((p[j]-int(origin[j]))//m for j in range(4))
    links=[]
    for p in sorted(V):
        for j in range(4):
            if j==3 and p[3]==d: continue
            if not any(p[k] in cut[k] for k in range(3) if k!=j): continue
            v=list(p); v[j]+=1
            seam=j<3 and v[j]==L
            if seam: v[j]=0
            v=tuple(v); assert v in V
            m=1
            while not seam and m<4*L and cell(v,m)!=cell(p,m): m*=2
            if m>=4*L: m=8*L
            links.append((seam,m,p,v,j))
    parent={p:p for p in V}
    def find(p):
        while parent[p]!=p:
            parent[p]=parent[parent[p]]
            p=parent[p]
        return p
    T={p:[] for p in V}; others=[]
    for seam,m,p,v,j in sorted(links):
        if seam or find(p)==find(v): others.append((seam,m,p,v,j)); continue
        parent[find(p)]=find(v)
        step=np.eye(4,dtype=int)[j]
        T[p].append((v,step));T[v].append((p,-step))
    assert len(others)==len(links)-len(V)+1
    root=min(V); stack=[root]; path={root:[root]}
    lift={root:np.zeros(4,dtype=int)}
    while stack:
        p=stack.pop()
        for v,step in T[p]:
            if v in path: continue
            path[v]=path[p]+[v]; stack.append(v); lift[v]=lift[p]+step
    assert len(path)==len(V)
    seamrefs={}
    for seam,m,p,v,j in others:
        step=np.eye(4,dtype=int)[j]
        winding=lift[p]+step-lift[v]
        if seam:
            assert np.array_equal(winding,L*step)
            assert np.array_equal(seamrefs.setdefault(j,winding),winding)
        else:
            assert not np.any(winding)
            a,b=path[p],path[v]; l=0
            while l+1<min(len(a),len(b)) and a[l+1]==b[l+1]: l+=1
            nodes=a[l:]+b[l+1:]
            assert m==8*L or len({cell(z,m) for z in nodes})==1
    assert len(seamrefs)==3
    return len(others)
count=sum(check_wall(L,h,d) for L,h in [(6,3),(8,4),(9,3)] for d in (2,3))
print("Q3 dyadic forest and seam tests on six collars:",count,"chords")

# Wall x=(x1,x2), hidden variable y in a discrete periodic cosine model.
# Use the exact joint amplitude, its truncated frequencies and concentration.
N=17
t=np.arange(N)*2*np.pi/N
X1,X2=np.meshgrid(t,t)
x1=X1.reshape(-1,1); x2=X2.reshape(-1,1)
n=N*N
F=np.fft.fftfreq(N)*N
pairs=np.array([(i,j) for i in F for j in F if abs(i)+abs(j)<5.1])
U=np.exp(1j*(np.hstack([x1,x2])@pairs.T))/np.sqrt(n)
assert np.allclose(U.conj().T@U,np.eye(U.shape[1]))
for beta in (1.,4.,12.,32.):
    S=4-np.cos(x1)-np.cos(x2-x1)-np.cos(t-x1)-np.cos(t-x2)
    u=np.exp(-beta*S/2); u/=np.linalg.norm(u)
    p=u*u
    keep=(beta*(2-np.cos(x1)-np.cos(x2-x1))<5).ravel()
    B=U[keep].conj().T@U[keep]
    assert abs(np.trace(B)-U.shape[1]*np.mean(keep))<1e-10
    d,V=np.linalg.eigh(B); W=U@V[:,d>=.5]
    assert W.shape[1]<=2*np.trace(B).real+1e-10
    v=W@(W.conj().T@u)
    assert np.linalg.norm(v.imag)<1e-9
    pu=U@(U.conj().T@u)
    assert np.linalg.norm(pu-v)**2<=2*np.linalg.norm(pu[~keep])**2+1e-10
    q=v.real**2
    for _ in range(16):
        G=rng.uniform(-2,2,N)
        a=p.sum(1); b=q.sum(1)
        pred=(p@G)/a; approx=np.divide(q@G,b,out=np.zeros(n),where=b>0)
        assert a@abs(pred-approx)<=8*np.linalg.norm(u-v)+1e-10
    I=xlogy(p,p/(p.sum(0)[None,:]*p.sum(1)[:,None])).sum()
    prior=np.exp(-beta*(2-np.cos(x1)-np.cos(x2-x1))).ravel()
    prior/=prior.sum()
    kl=xlogy(p,p/(prior[:,None]*p.sum(0)[None,:])).sum()
    assert I<=kl+1e-10
print("Q4 and Q7: four joint laws, 64 ratio comparisons")

# Direct finite product binary observation channels and their normalized
# kernels in probability coordinates. Verify entropy, rank and projection.
for m in range(1,8):
    d=2**m
    for p in (.08,.2,.4):
        K=np.array([[1.]])
        for _ in range(m):
            K=np.kron(K,[[1-p,p],[p,1-p]])
        I=xlogy(K/d,K*d).sum()
        assert np.exp(I)<=np.sum(K*K)+1e-10
        V,_=np.linalg.qr(rng.normal(size=(d,d//2)))
        resid=K-V@(V.T@K)
        assert np.sum(K*K)<=d//2+np.sum(resid**2)+1e-10
        assert I>=m*2*((1-p)/2-.25)**2-1e-10
print("Q10-Q11 entropy and rank checks: 21 product channels")


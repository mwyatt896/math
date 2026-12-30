"""Finite Hilbert-space, transfer and Gram-path checks. No continuum inference."""
import numpy as np
from itertools import product
rng=np.random.default_rng(433)
def basis(M):
    return np.linalg.qr(M)[0]
def x(r,n=1):
    return (rng.standard_normal((r,n))+1j*rng.standard_normal((r,n)))/np.sqrt(2)
def dot(a,b):return np.vdot(a,b).real
def n2(a):return dot(a,a)
def close(a,b):assert abs(a-b)<1e-9*(1+abs(a)+abs(b)),(a,b)
for it in range(80):
    N=16
    EYE=np.eye(N)
    mat=basis(x(N,N));P=mat[:,:8]@mat[:,:8].conj().T
    G=x(N)
    raw=x(N,6)
    raw-=G@(G.conj().T@raw)/n2(G)
    B=basis(raw);Q=B@B.conj().T
    u=n2(Q@P@G)
    for m in (4,8):
        U=mat[:,:m]@mat[:,:m].conj().T
        W=mat[:,8:8+m]@mat[:,8:8+m].conj().T
        Z=B[:,:3*m//4]
        E=EYE-U-W
        M=np.eye(Z.shape[1])+Z.conj().T@E@Z/2
        lam=np.linalg.eigvalsh(M)
        assert min(lam)>=1-1e-12 and max(lam)<=1.5+1e-12
        b=Z.conj().T@(U+E/2)@G
        opt=np.linalg.solve(M,b)
        z=Z@opt;t=U@(G+z);c=W@(G-z)
        score=dot(t,G+z)-n2(t)/2-n2(G-z-c)/2-n2(z)
        close(u-score,n2(Q@P@G-z)+n2(P@(G+z)-t)/2+n2((EYE-P)@(G-z)-c)/2)
        close(score,dot(b,opt)-n2(E@G)/2)
        assert score<=n2(Z.conj().T@W@G)+1e-9
        if m==8:close(score,u)
        step=0*b
        for k in range(1,9):
            step+=2*(b-M@step)/3
            rem=dot(b,opt-step)
            assert -1e-11<=rem<=3**(-k)*n2(b)+1e-11
print('160 complex dual identities, 1280 iterative error bounds passed.')
# Nearest-neighbor Gram path. D has n+1 rows. G and z occupy opposite ends.
for n,h in product(range(2,21),(.12,.42,.8,1.)):
    D=np.eye(n+1,n)-h*np.eye(n+1,n,k=-1)
    V=D.T@D
    joined=D@np.linalg.solve(V,D.T)
    assert abs(joined[0,-1])>0
    v=np.sqrt(np.linalg.cond(V))
    assert abs(joined[0,-1])<=2*((v-1)/(v+1))**(n-1)+1e-13
    for k in range(n-1):assert (D@np.linalg.matrix_power(V,k)@D.T)[0,-1]==0
print('76 finite Gram propagation bounds passed.')
# Periodic triple-state chain, target at time zero. Test both inner and outer
# endpoint predictions. The variance complement integrates the annular band.
N=9
states=np.array(list(product(range(3),repeat=N)))
G=np.array([-1.,.25,1.3])[states[:,0]]
for b in (.1,.7,1.4):
    weights=np.exp(b*np.sum(states==np.roll(states,1,axis=1),axis=1))
    weights/=weights.sum()
    def proj(f,ids):
        key=states[:,ids]@3**np.arange(len(ids))
        return (np.bincount(key,weights*f)/np.bincount(key,weights))[key]
    def var(f):return np.dot(weights,f*f)
    def pred(j):return proj(G,[j,N-j])
    for j,s in ((2,1),(3,1),(3,2)):
        a,m,c=map(pred,(j-s,j,j+1))
        l=var(a)-var(m);r=var(m)-var(c)
        outside=[i for i in range(N) if not j-s<min(i,N-i)<=j]
        mid=proj(m,outside)
        close(var(m-mid),l*r/(l+r)-var(mid-(r*a+l*c)/(l+r)))
print('Nine finite periodic three-state band checks passed.')

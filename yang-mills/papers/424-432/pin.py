"""Check the pinned replacement estimates on a positive transfer ring.
A finite Markov control only. No gauge-theory simulation.
"""
import numpy as np
from itertools import product

rng=np.random.default_rng(435)
N=6
states=np.array(list(product([-1,1],repeat=2)))
path=np.array(list(product(range(4),repeat=N)))
def test(beta):
    # Symmetric positive definite bond matrix with an interacting diagonal weight.
    mass=np.exp(.11*states[:,0]*states[:,1]+.05*states[:,1])
    K=mass[:,None]*np.exp(beta*(states@states.T))*mass[None,:]
    assert min(np.linalg.eigvalsh(K))>0
    w=K[path,np.roll(path,-1,axis=1)].prod(axis=1)
    w=w/w.sum()
    def projector(key):
        weights=np.bincount(key,weights=w)
        def project(f):
            a=np.bincount(key,weights=w*f.real)+1j*np.bincount(key,weights=w*f.imag)
            return a[key]/weights[key]
        return project
    def norm2(x):return np.dot(w,abs(x)**2)
    def dot(x,y):return np.dot(w,x.conj()*y)
    def draw():
        return rng.uniform(-1,1,4)*np.exp(2j*np.pi*rng.random(4))
    def erase(t,j):
        # Erase component j of slice t, retaining every other variable.
        k=sum(4**u*(path[:,u] if u!=t else path[:,u] & (1<<j)) for u in range(N))
        return projector(k)
    out={(i,j):erase(i,j) for i in range(N) for j in range(2)}
    Q=projector(sum(4**(u-1)*path[:,u] for u in range(1,N)))
    neigh=projector(4*path[:,-1]+path[:,1])
    nlaw=(K@K)*np.linalg.matrix_power(K,N-2).T/np.trace(np.linalg.matrix_power(K,N))
    trials=0
    for h in (1,2):
        M=projector(path[:,-h]);A=projector(4*path[:,-h]+path[:,0])
        P=projector(4*path[:,-h]+path[:,1])
        past=projector(sum(4**j*path[:,u] for j,u in enumerate(range(-h,1))))
        for r in range(N-h-2):
            def pred(F):
                U=F[path[:,r+1]]-F[path[:,r+2]]
                return A(U)-M(U),P(U)-M(U)
            for rep in range(5):
                z=(rep+1)/6
                delta=z**.5
                kappa=(1-delta)/(1+delta)
                def excess(F):
                    f,g=pred(F)
                    return norm2(f)-z*norm2(g)
                F=draw()
                Hs=[F,draw(),draw(),np.zeros(4,complex)+.1j]
                epsTotal=0
                db=np.zeros(len(w),complex)
                for j,(F,H) in enumerate(zip(Hs,Hs[1:])):
                    residual=(F-H)[path]
                    d=[out[i,j%2](residual[:,i]) for i in range(N)]
                    eps=norm2(d[1])**.5
                    epsTotal+=eps
                    D=residual[:,1]-d[1]
                    f,g=pred(F-H)
                    assert norm2(f-(A(d[r+1]-d[r+2])-M(d[r+1]-d[r+2])))<1e-25
                    assert norm2(f)<=4*eps**2+1e-12
                    assert norm2(g-(r==0)*D)<=4*eps**2+1e-12
                    if r==0:
                        assert norm2(g-D-(d[1]-M(d[1])-P(d[2])+M(d[2])))<1e-25
                        db+=delta*D
                    shift=z*(r==0)*(norm2(F[path[:,1]])-norm2(H[path[:,1]]))
                    assert abs(excess(F)-excess(H)+shift)<=(8+10*z)*eps+1e-12
                    trials+=1
                F=Hs[0]
                B=F-Hs[-1]
                B0=B[path[:,0]]
                ratio=(K@np.diag(B)@K)/(K@K)
                assert norm2(neigh(B0)-ratio[path[:,-1],path[:,1]])<1e-24
                assert abs(norm2(neigh(B0))-np.sum(nlaw*abs(ratio)**2))<1e-12
                assert norm2(neigh(B0))<=norm2(Q(B0))+1e-12
                assert norm2(Q(B0))<=epsTotal**2+1e-12
                f,g=pred(F)
                assert norm2(A(db))<1e-25
                assert norm2(past(db))<1e-25
                eta=norm2(f+delta*g-db)
                assert eta<=4*(1+delta)**2*epsTotal**2+1e-12
                price=-delta*norm2(db)/2
                exact=(1-delta)*eta+4*kappa*price-(1+delta)*norm2(f-delta*g+kappa*db)
                assert abs(exact-2*delta*excess(F))<=1e-12
    return trials
print(sum(test(b) for b in (.01,.4,1.,3.)),'pinned replacement tests passed on six-slice two-spin rings')

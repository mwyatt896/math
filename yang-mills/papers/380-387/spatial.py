"""Independent checks for spatial counting, nested predictions and adjoints.
Python 3 and NumPy. All transfers here are finite controls.
"""
import numpy as np
from itertools import product
from numpy.linalg import eigh, eigvalsh, matrix_power as powm
from numpy.testing import assert_allclose

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

rng = np.random.default_rng(380387)
def close(a,b):
    assert_allclose(a,b,rtol=1.e-9,atol=2.e-12)

def conditional():
    # Direct enumeration of x, Y_1, Y_2, Y_4, Y_8 in a ring of size ten.
    n=3
    B=rng.uniform(.3,1.5,(n,n))
    K=B.T@B+np.eye(n)
    K/=eigvalsh(K)[-1]
    force=rng.normal(size=(n,n,4))
    prob=[]
    idx=np.array(list(product(range(n),repeat=5)))
    for a,b,c,d,e in idx:
        prob.append(K[a,b]*K[b,c]*powm(K,2)[c,d]*powm(K,4)[d,e]*powm(K,2)[e,a])
    p=np.array(prob)
    close(p.sum(),np.trace(powm(K,10)))
    p/=p.sum()
    def cond(f,*axes):
        k=idx[:,axes]
        _,inv=np.unique(k,axis=0,return_inverse=True)
        inv=inv.ravel()
        out=np.zeros((inv.max()+1,f.shape[1]))
        np.add.at(out,inv,p[:,None]*f)
        return out[inv]/np.bincount(inv,p)[inv,None]
    m1=force[idx[:,0],idx[:,1]]
    m2,m4,m8=[cond(m1,0,j) for j in (2,3,4)]
    def sq(z):
        return np.dot(p,(z*z).sum(axis=1))
    for a,b,c,i in [(m1,m2,m4,2),(m2,m4,m8,3)]:
        close(cond(a-c,0,i,i+1),b-c)
        close(sq(a-c),sq(a-b)+sq(b-c))
        norm=lambda r:cond((r*r).sum(axis=1)[:,None],0,i+1)
        eta=np.max(norm(b-c)/norm(a-c))
        assert sq(b-c)<=eta/(1-eta)*sq(a-b)+1e-12
    return sq(m4-m8)

def modes():
    for th,l in product((.007,.1,.5,1.1),(1,2,4,8)):
        n=2*l-1
        A=2*np.cosh(th)*np.eye(n)-np.eye(n,k=1)-np.eye(n,k=-1)
        V=np.linalg.inv(A)
        close(V[l-1,l-1],np.tanh(l*th)/(2*np.sinh(th)))
        w=lambda k:np.sinh(th)/np.sinh(2*k*th)
        close(V[0,l-1]**2/V[l-1,l-1],w(l))
        close(w(2*l)/w(l),.5/np.cosh(2*l*th))
    N=5
    print("Gaussian dispersion: b, b * W_b / N^3, same quantity with flat spectrum")
    for b in (1,2,4,8,16):
        a=1-np.cos(2*np.pi*np.arange(N*b)/(N*b))
        th=np.arccosh(1+.5/b**2+a[:,None,None]+a[None,:,None]+a[None,None,:])
        weights=np.sinh(th)/np.sinh(2*b*th)
        w=b*weights.sum()/N**3
        flat=b**4*weights[0,0,0]
        # The worst-frequency bound loses b^3. No asymptotic claim from samples.
        assert w<1 and (b==1 or flat>w)
        print(f"  {b:2d}  {w:.10f}  {flat:.10f}")

def spatial():
    # Noncommuting rotations on a cubic torus. Compare trace by diagonalization.
    count=0
    M=4
    n=M**3
    q=3
    I=np.eye(n*q)
    for rep in range(4):
        A=6*I
        for site in np.ndindex(M,M,M):
            i=np.ravel_multi_index(site,(M,)*3)
            for d in range(3):
                x=list(site)
                x[d]=(x[d]+1)%M
                j=np.ravel_multi_index(tuple(x),(M,)*3)
                U=np.linalg.qr(rng.normal(size=(q,q)))[0]
                sl=lambda k:slice(k*q,(k+1)*q)
                A[sl(i),sl(j)]-=U
                A[sl(j),sl(i)]-=U.T
        ev,R=eigh(A)
        free=np.array([sum(2-2*np.cos(2*np.pi*np.array(x)/M)) for x in np.ndindex(M,M,M)])
        for b,p in product((1,2,4),(1.6,2.)):
            w=(1+b*b*ev)**p
            limit=q*np.sum((1+b*b*free)**(-p))
            assert np.sum(1/w)<=limit+1e-10
            Z=rng.normal(size=(n*q,12))
            C=R.T@Z
            bound=eigvalsh(C.T@(w[:,None]*C))[-1]
            assert np.sum(Z*Z)<=bound*limit
            count+=1
    print(f"Covariant trace comparison: {count} cases")

def insertions():
    for _ in range(20):
        # Lift relative to J(v)=U conjugate(U* v) and j=conjugation.
        U=np.linalg.qr(rng.normal(size=(5,5))+1j*rng.normal(size=(5,5)))[0]
        J=lambda a: U@(U.conj().T@a).conj()
        R=U@np.vstack((np.eye(3),rng.normal(size=(2,3))+1j*rng.normal(size=(2,3))))
        sigma=(R+J(R))/2
        close(J(sigma),sigma)
        close(U.conj().T[:3]@sigma,np.eye(3))
        raw=rng.uniform(.25,2.,(5,5))
        lam,V=eigh(raw.T@raw)
        K=raw.T@raw/lam[-1]
        f=rng.normal(size=5)+1j*rng.normal(size=5)
        h=rng.normal(size=5)+1j*rng.normal(size=5)
        slab=lambda x,y:K@np.diag(x)@K@np.diag(y)@K
        B=slab(f,h)
        close(B.conj().T,slab(h.conj(),f.conj()))
        P=24
        Z=np.trace(powm(K,P))
        for j in (0,1,3):
            A=B.conj().T@powm(K,j)@B
            w=6+j
            m=np.trace(A@powm(K,P-w))/Z
            C=np.trace(A.conj().T@K@A@powm(K,P-2*w-1))/Z
            v=V[:,-1]@A@V[:,-1]
            assert abs(v-m)**2 <= (Z-1)*(C.real-abs(m)**2)+2.e-10
    print("20 equivariant lifts and reversed products, 60 four-word inequalities")

if __name__=="__main__":
    for _ in range(8):
        assert conditional()>0
    print("8 direct enumerations of nested predictions")
    modes()
    spatial()
    insertions()

"""Compare the two-step quotient and its finite predictor approximation on positive
finite transfers. All downstream losses keep the original bridge law."""
import numpy as np
from numpy.testing import assert_allclose
from itertools import product

if not __debug__:
    raise RuntimeError('Enable assertions')

def var(p):
    return np.diag(p)-np.outer(p,p)

def matrix(K,m,a,c):
    d=len(K)
    H=[np.linalg.matrix_power(K,j) for j in range(m+1)]
    T=K[:,None,:]*K[None,:,:]/H[2][:,:,None]
    px=H[1][a]*H[m-1][:,c]/H[m][a,c]
    py=H[2][a]*H[m-2][:,c]/H[m][a,c]
    # On a fixed first reading V(Y), E V^2, E g_3^2, E g_4^2.
    G2=np.diag(py)
    G3,G4=np.zeros_like(G2),np.zeros_like(G2)
    for x,z in product(range(d),repeat=2):
        prob=K[a,x]*H[2][x,z]*H[m-3][z,c]/H[m][a,c]
        G3+=prob*np.outer(T[x,z],T[x,z])
    for x,y,v in product(range(d),repeat=3):
        prob=K[a,x]*K[x,y]*H[2][y,v]*H[m-4][v,c]/H[m][a,c]
        pred=T[y,v]@T[x]
        G4+=prob*np.outer(pred,pred)
    assert_allclose(py@T[a],px)
    W=G2-G3+(G3-G4)/.55**2
    assert np.linalg.eigvalsh(W)[0]>=-1.e-12
    assert np.linalg.eigvalsh(G2/.55**2-W)[0]>-1.e-12
    return T[a],py,W

def price(T,py,W):
    px=py@T
    # Original form on all readings modulo constants.
    A=np.diag(px)-T.T@(py[:,None]*T)
    B=T.T@W@T
    inv=np.linalg.inv(np.linalg.cholesky(A[:-1,:-1]))
    full=np.linalg.eigvalsh(inv@B[:-1,:-1]@inv.T)[-1]
    # Compression onto the centered range of T*.
    adj=T.T*py/px[:,None]
    U,s,_=np.linalg.svd(np.sqrt(px[:,None])*(adj-py))
    rank=np.sum(s>1.e-10)
    R=U[:,:rank]/np.sqrt(px[:,None])
    L=np.linalg.inv(np.linalg.cholesky(R.T@A@R))
    compact=np.linalg.eigvalsh(L@R.T@B@R@L.T)[-1]
    assert_allclose(full,compact,atol=2.e-12,rtol=1.e-10)
    return np.sqrt(max(full,0)),rank

def main():
    rng=np.random.default_rng(400)
    count=0
    for d in [4,6,8]:
        X=rng.uniform(.1,1.,size=(d,2))
        K0=X@X.T
        Y=rng.uniform(-.5,.5,size=(d,d))
        for e in [.0001,.005,.02]:
            K=K0+e*(Y@Y.T)
            assert K.min()>0
            for a,c in product(range(d),repeat=2):
                T,py,W=matrix(K,7,a,c)
                B=K0*K[a,None,:]
                P=B/B.sum(1,keepdims=True)
                q,r=price(P,py,W)
                p,_=price(T,py,W)
                assert r==1
                low,high=np.min(K0/K),np.max(K0/K)
                eta=(high-low)**2/(4*low*high)
                assert p<=np.sqrt(high/low)*q+np.sqrt(eta)/.55+1.e-13
                assert q<=np.sqrt(high/low)*(p+np.sqrt(eta)/.55)+1.e-13
                count+=1
    print(count,'two-step comparisons and compressed versus full quadratic forms')

if __name__=='__main__':
    main()


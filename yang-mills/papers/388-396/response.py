"""Test the force split with redundant features and nonaligned Gaussian blocks."""
import numpy as np
from numpy.testing import assert_allclose

if not __debug__:
    raise RuntimeError('Keep assertions enabled.')

def response():
    rng=np.random.default_rng(396)
    y=np.arange(-4,5,dtype=float)/4
    features=np.column_stack((y,y*y,y+2*y*y,np.ones_like(y)))
    modes=np.column_stack((np.sin(y),y**3,np.exp(y)))
    maxima=[]
    for x in rng.normal(size=(40,3)):
        def law(u):
            w=np.exp(modes@u)
            return w/w.sum()
        def mean(u):
            return law(u)@features
        p=law(x)
        F=features-mean(x)
        S=modes-p@modes
        J=F.T@(p[:,None]*S)
        # Numerical differentiation is independent of regression.
        h=1.e-5
        Jnum=np.array([(mean(x+h*e)-mean(x-h*e))/(2*h) for e in np.eye(3)]).T
        assert_allclose(J,Jnum,atol=2.e-9)
        cov=lambda A: A.T@(p[:,None]*A)
        coeff=np.linalg.pinv(cov(F),rcond=1.e-11)@J
        residual=S-F@coeff
        assert_allclose(F.T@(p[:,None]*residual),0.,atol=1.e-12)
        assert_allclose(cov(S),J.T@coeff+cov(residual),atol=1.e-12)
        maxima.append(np.linalg.eigvalsh(cov(residual))[-1])
    print('40 nonlinear response checks with rank-deficient features, peak residual %.8g'%max(maxima))

def gaussian():
    rng=np.random.default_rng(396)
    for d in range(2,11):
        M=rng.normal(size=(2*d,2*d))
        P=M@M.T+np.eye(2*d)
        A,C,B=P[:d,:d],-P[:d,d:],P[d:,d:]
        def sqrtinv(A):
            v,W=np.linalg.eigh(A)
            return (W/np.sqrt(v))@W.T
        J=np.linalg.solve(B,C.T)
        assert_allclose(J.T@B@J,C@J,atol=1.e-12)
        U=sqrtinv(A)@C@sqrtinv(B)
        S=np.linalg.inv(P)
        X,Y,D=S[:d,:d],S[d:,d:],S[:d,d:]
        V=sqrtinv(X)@D@sqrtinv(Y)
        sv=lambda L: np.linalg.svd(L,compute_uv=False)
        assert_allclose(sv(U),sv(V),atol=1.e-12)
        assert_allclose(np.linalg.eigvalsh(sqrtinv(A)@C@J@sqrtinv(A)),sv(U)[::-1]**2,atol=1.e-12)
    for t in (.01,.3,.8,.999):
        for n in range(3,42):
            # Pin the two endpoints by taking the interior precision.
            a=np.arange(n+1)
            Q=np.linalg.inv(t**np.abs(a[:,None]-a[None,:]))[1:-1,1:-1]
            S=np.linalg.inv(Q)
            u=t*t/(1+t*t)*(1-t**(2*n-4))/(1-t**(2*n-2))
            assert_allclose(S[0,1]**2/(S[0,0]*S[1,1]),u,atol=1.e-11)
        u=t*t/(1+t*t)
        assert_allclose(-.5*np.log(u/(1-u)),-np.log(t),atol=1.e-14)
    print('9 rotated Gaussian precision checks, 156 pinned comparisons, 4 limiting rates')

if __name__=='__main__':
    response()
    gaussian()


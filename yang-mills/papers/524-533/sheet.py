"""Check identities used in the Wilson sheet comparison; no field simulation."""
import numpy as np
from fractions import Fraction as Q
rng = np.random.default_rng(52465)
close = np.testing.assert_allclose
for _ in range(120):
    p = int(rng.integers(1,5))
    X = rng.normal(size=(8,p))
    P = np.linalg.qr(X)[0]
    A = P@P.T
    L = np.diag(rng.uniform(1,2,8))
    I = np.eye(8)
    C = L@A+I-A
    f = rng.normal(size=8)
    g = np.linalg.solve(C,f)
    a = P.T@g
    close(a,np.linalg.solve(P.T@L@P,P.T@f), atol=1e-11)
    close(g@A@f,g@A@L@A@g,atol=1e-11)
    assert 0.5*(f@A@f)-1e-10<=g@A@f<=f@A@f+1e-10
print('Weighted source identities and ellipticity:',120)
for _ in range(50):
    d=rng.integers(3,13)
    Z=rng.normal(size=(d,d))
    T=Z@Z.T+10*np.ones((d,d))
    E=rng.normal(size=d)
    w,P=np.linalg.eigh(T)
    l=w[-1]; v=P[:,-1]
    a=(E-(v@(E*v)))*v
    b=P[:,:-1].T@a
    chi=b**2@((l+w[:-1])/(l-w[:-1]))
    u=5e-4
    def pressure(h):
        M=np.exp(-h*E/2)
        return np.log(np.linalg.eigvalsh(M[:,None]*T*M[None,:])[-1]/l)
    second=(-pressure(2*u)+16*pressure(u)+16*pressure(-u)-pressure(-2*u))/(12*u*u)
    close(second,chi,atol=1e-7,rtol=2e-7)
print('Finite susceptibility vs pressure curvature:',50)
for r in (Q(1),Q(2)):
    assert 4-2*r-7<=5-6*r
    assert 3+r-14<=5-6*r
    assert 6-8*r<=5-6*r
    assert Q(3,2)*r-7<=-2*r
    assert 1+r/2-7<=1-3*r
print('Sheet error powers:',10)

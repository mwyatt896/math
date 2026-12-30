"""Fourier and affinity checks for the fixed-spacing obstruction."""
from itertools import product,combinations
import numpy as np
from scipy.special import softmax
rng=np.random.default_rng(461)
# Fourier symbol for d on k-forms, explicit alternating insertion
def ext(k,v):
    f=list(combinations(range(4),k)); g=list(combinations(range(4),k+1))
    M=np.zeros((len(g),len(f)),complex)
    for i,row in enumerate(g):
        for a,j in enumerate(row):
            M[i,f.index(row[:a]+row[a+1:])]=(-1)**a*v[j]
    return M
for p in rng.uniform(-np.pi,np.pi,(200,4)):
    v=np.exp(1j*p)-1
    q=abs(v)**2
    d=ext(1,v); d2=ext(2,v)
    eq=np.testing.assert_allclose
    P=d@d.conj().T/q.sum()
    eq(d2@d,0,atol=1.e-12)
    eq(P@P,P,atol=1.e-12)
    eq(P+d2.conj().T@d2/q.sum(),np.eye(6),atol=1.e-12)
    eq(P[0,0],q[:2].sum()/q.sum(),atol=1.e-12)
print('U3: 200 Fourier Hodge projections passed.')
def qmesh(n):return 2-2*np.cos(2*np.pi*(np.arange(n)+.5)/n)
q=qmesh(36)
s=q[:,None,None]+q[None,:,None]
A=2+s+q[None,None,:]
z=2/(A+np.sqrt(A*A-4))
base=q[None,None,:]*s/np.sqrt(A*A-4)
v=np.array([(base*z**i).mean() for i in range(7)])
assert (np.diff(v)<0).all() and v[-1]>0
for i in range(6):
    p=2*np.pi*np.arange(512)/512
    for a in np.linspace(A.min(),A.max(),24):
        zz=2/(a+np.sqrt(a*a-4))
        eq((np.cos(i*p)/(a-2*np.cos(p))).mean(),zz**i/np.sqrt(a*a-4),atol=1e-11)
print('144 geometric kernel comparisons passed. 36^3 spatial quadrature C_0 to C_6:',v)
for _ in range(128):
    Q=softmax(rng.normal(size=6))
    L=softmax(rng.normal(size=(6,5)),axis=1)
    M=np.sqrt(L)@np.sqrt(L).T
    eta=(Q@np.sqrt(L))**2
    eq(Q@M@Q,eta.sum())
    eta/=eta.sum()
    eq(Q@np.sqrt(L)@np.sqrt(eta),np.sqrt(Q@M@Q))
    for m in [1,2,5,10]:
        decay=-np.log(Q@M@Q)/2
        # independent copies vs exact identity coupling
        assert m*(-Q@np.log(Q))>=m*decay-np.log(2)-1e-10
print('128 output optimizers and 512 product checks passed.')


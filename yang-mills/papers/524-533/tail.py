"""Finite checks for the momentum cutoff and local comparison model."""
import numpy as np
from math import comb
from itertools import product
rng=np.random.default_rng(524)
c=0
for n in (64,79,119,153,257,511):
    j=np.arange(n)
    d=np.minimum(j,n-j)
    for m in (1,2,3,4,6,8):
        for a in [4*m,5*m+0.65,7*m+1,11*m+0.5,22*m+0.3]:
            if a>=n/4:continue
            b=int(a/(4*m));chi=(d<=1.5*a).astype(float)
            for _ in range(m):
                chi=sum(np.roll(chi,k) for k in range(-b,b+1))/(2*b+1)
            assert np.allclose(chi[d<=a],1) and np.allclose(chi[d>2*a],0)
            for p in range(m+1):
                assert max(abs(chi)) <=(2/(2*b+1))**p+2e-12
                chi=np.roll(chi,-1)-chi
                c+=1
print("Cyclic cutoff bounds",c)
# Fourier series using the representative x^j of a spatial transfer pair.
c=0
for n in (13,20,37,128,769):
    j=np.arange(n)
    d=np.minimum(j,n-j)
    for x in (0.,.1,.7,.94,.999,1.):
        b=x**j
        for p in range(1,9):
            b=np.roll(b,-1)-b
            ii=(d>=2*p+4)
            assert np.all(abs(b[ii])<=(p/d[ii])**p+1e-12)
            c+=int(ii.sum())
print("Transfer difference samples",c)
# Gaussian mixtures and finite-torus conditional variances.
c=0
for n in (8,12,16,20):
    # one spatial plus one time direction suffice to check Green identities
    x=np.arange(n)
    R=(np.eye(n)[(x+1)%n]+np.eye(n)[(x-1)%n])/2
    P=(np.kron(R,np.eye(n))+np.kron(np.eye(n),R))/2
    G=np.linalg.inv(np.eye(n*n)-P/2)
    d=np.maximum.outer(np.minimum(x,n-x),np.minimum(x,n-x)).ravel()
    assert np.all(G[0]<=2*2.**(-d)+1e-12)
    for k in range(n//2-1):
        A=np.where(d<=k)[0]
        g=np.linalg.inv(np.eye(len(A))-P[np.ix_(A,A)]/2)[0,0]
        assert -2e-12<=G[0,0]-g<=2*2.**(-2*(k+1))+2e-12
        c+=1
print("Killed random walk variance bounds",c)
c=0
for n in (2,4,6):
    states=np.array(list(product((-1,1),repeat=n)))
    d=(states!=np.roll(states,-1,axis=1)).sum(axis=1)
    for beta in (3,5,7,10,15):
        t=np.exp(-beta)
        Q=t**((states[:,None]!=states[None,:]).sum(axis=2))
        M=np.exp(-beta*d/2)
        T=M[:,None]*Q*M[None,:]
        # Select spin-flip even Perron subspace before diagonalization.
        A=(np.eye(len(states))+np.eye(len(states))[::-1])[:len(states)//2].T/np.sqrt(2)
        vals,W=np.linalg.eigh(A.T@T@A)
        v=A@W[:,-1]
        assert np.sum(v[d>0]**2)<=4*t+1e-11
        assert v@(T-np.diag(np.diag(T)))@v/vals[-1]<=2*n*t+1e-11
        c+=1
print("Temporal row probability tests",c)

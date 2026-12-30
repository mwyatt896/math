"""Finite algebraic diagnostics for the local third action comparison.
No Wilson samples or estimates of infinite sums are used.
"""
from itertools import product,combinations
import numpy as np
from numpy.testing import assert_allclose as near
rng=np.random.default_rng(534009)
nodes,wts=np.polynomial.hermite_e.hermegauss(4)
wts=wts/np.sqrt(2*np.pi)
nt=0
for n in range(1,6):
    ids=np.array(list(product(range(4),repeat=n)))
    W=wts[ids].prod(axis=1)
    Y=nodes[ids]
    for _ in range(16):
        U=np.linalg.qr(rng.normal(size=(2*n+4,n)))[0]
        # Nontrivial compression of the covariance projection
        U=U[:-2]
        P=U@U.T
        E=.5*((Y@U.T)**2-P.diagonal())
        A,B,C=rng.normal(size=(3,len(P)))
        F,G,H=E@A,E@B,E@C
        near(W@(F*G),.5*(A@(P**2)@B),atol=1e-12)
        near(W@(F*G*H),np.trace((A[:,None]*P)@(B[:,None]*P)@(C[:,None]*P)),atol=1e-12)
        nt+=1
print('Mixed Gaussian covariance and triangle tests',nt)
# Actual finite curl projection. Frequency zero is removed.
cnt=0
for n in (3,4,5):
    k=np.indices((n,)*4).reshape(4,-1).T
    u=np.exp(2j*np.pi*k/n)-1
    den=(abs(u)**2).sum(axis=1);den[0]=1.
    d=np.zeros((len(k),6,4),complex)
    for p,(i,j) in enumerate(combinations(range(4),2)):
        d[:,p,j]=u[:,i];d[:,p,i]=-u[:,j]
    symbol=d@d.conj().transpose(0,2,1)/den[:,None,None]
    G=np.fft.ifftn(symbol.reshape((n,)*4+(6,6)),axes=range(4)).real
    def mat(X,Y):
        sep=(X[:,None,:]-Y[None,:,:])%n
        return G[tuple(sep.transpose(2,0,1))].transpose(0,2,1,3).reshape(6*len(X),6*len(Y))
    for h in range(1,min(n,4)):
        I=k.max(1)<h
        A=mat(k[I],k[I])
        C=mat(k[I],k[~I])
        L=np.linalg.eigvalsh(A)
        assert L.min()>-1e-10 and L.max()<1+1e-10
        near(L.sum(),3*h**4*(1-n**-4),atol=1e-10)
        near((L-L**2).sum(),(C*C).sum(),atol=1e-10)
        assert (L-L**3).sum()<2*(C*C).sum()+1e-10
        cnt+=1
print('Finite curl trace and boundary defects',cnt)
# The difference between varying a box alone and varying the full system
x=np.arange(4096)*2*np.pi/4096
for _ in range(48):
    p,q=rng.uniform(.1,2,size=2)
    b=p*(1-np.cos(x));other=q*(1-np.cos(2*x+.3))
    def obs(y,allsub):
        weight=np.exp(-np.exp(y)*b-(np.exp(y) if allsub else 1)*other)
        weight/=weight.sum()
        return np.exp(2*y)*(weight@((b-weight@b)**2))
    prob=np.exp(-b-other);prob/=prob.sum()
    t=b-prob@b;v=other-prob@other
    local=prob@(2*t*t-t**3)
    for flag in (0,1):
        h=1.e-4
        fn=lambda t:obs(t,flag)
        slope=(fn(-2*h)-8*fn(-h)+8*fn(h)-fn(2*h))/(12*h)
        near(slope,local-flag*(prob@(t**2*v)),atol=1e-9,rtol=1e-9)
print('Single-box and global derivative tests',96)

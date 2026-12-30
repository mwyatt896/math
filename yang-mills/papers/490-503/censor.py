"""Finite tests of the true event kernel and the censored spectral estimates."""
import numpy as np
from itertools import product
from numpy.linalg import norm,eigvalsh,matrix_power,solve

def eq(x,y):
    np.testing.assert_allclose(x,y,rtol=1.e-9,atol=1.e-11)

def sym(flow,p):
    return flow/np.sqrt(p[:,None]*p[None,:])

cases=levels=0
for eps in (.21,.007,1.e-5,1.e-9):
    # A joint density obtained by conditionally independent caps given Z=(i,j).
    # Q adds a noisy parity, so conditioning on Q can destroy this independence.
    A=(1-eps)*np.eye(3)+eps*np.ones((3,3))/3
    W=(1-eps)*np.diag([.2,.5,.3])+eps*np.ones((3,3))/9
    base=np.array([W[i,j]*np.outer(A[i],A[j]) for i,j in product(range(3),repeat=2)])
    flow=base.sum(axis=0)
    pi=flow.sum(axis=0)
    T=sym(flow,pi)
    lam=eigvalsh(T)[::-1]
    parity=(np.indices((3,3)).sum(axis=0)%2)
    for size in (.04,.14,.38):
        noisy=size*(.2+.8*parity)
        J=np.concatenate((base*(1-noisy),base*noisy))
        p=J.sum(axis=(1,2))
        N=len(p)
        L=J.sum(axis=2)/np.sqrt(p[:,None]*pi[None,:])
        R=J.sum(axis=1)/np.sqrt(p[:,None]*pi[None,:])
        F=slice(0,9)
        B=slice(9,None)
        PB=sym(J[B].sum(axis=0),pi)
        eta=norm(PB,2)
        assert norm(PB-L[B].T@R[B],2)>0
        assert norm(np.hstack((L[B],R[B])),2)**2<=1+eta+1.e-12
        for m in (1,5,50,300):
            M=R@matrix_power(T,m)@L.T
            S=(M+M.T)/2
            eq(S@np.sqrt(p),np.sqrt(p))
            assert norm(S[B,B],2)<=(1+eta)/2+1.e-12
            G=solve(np.eye(9)-S[B,B],S[B,F])
            E=np.vstack((np.eye(9),G))
            ret=S[F,F]+S[F,B]@G
            eq(ret@np.sqrt(p[F]),np.sqrt(p[F]))
            eq(np.eye(9)-ret,E.T@(np.eye(N)-S)@E)
            assert ret.min()>-1.e-14
            rho=np.maximum(0,eigvalsh(ret)[::-1])
            assert rho[3:].max()<1.e-11
            for x,a,y in zip(lam[1:]**m,1-lam[1:],rho[1:]):
                assert y<=x+1.e-11
                if 1-eta>2*a:
                    assert 1-y<=(1-x+3*a)/(1-eta-2*a)+1.e-11
                    levels+=1
            cases+=1

for n in range(2,19):
    T=np.diag(np.full(n-1,np.sqrt(3)/4),1)
    T+=T.T.copy()
    assert norm(T,2)<np.sqrt(3)/2
    assert matrix_power(T,n-2)[0,-1]==0
    assert matrix_power(T,n-1)[0,-1]>0
print("First-return operators:",cases,"deficit brackets:",levels,
      "biased paths:",17)


"""Trace edge tests. Exact rational converse, numerical PSD matrix examples."""
import numpy as np
from scipy.linalg import eigvalsh
from fractions import Fraction as Q
from math import ceil, comb
from itertools import combinations

rng=np.random.default_rng(490496)
def ray(m,n,tau=0.):
    i=np.arange(n+1)
    j=i[:,None]+i[None,:]+1
    w=3*(n+1)*tau*np.eye(n+1)
    return max(0.,eigvalsh(m[j+1]-w,m[j]+w)[-1])

cases=0
for size in (5,8,12,18):
    for _ in range(8):
        # Nonnegative transfer factors.
        H=rng.uniform(size=(size,size))/size+np.eye(size)*.8
        G=rng.uniform(size=(size,size))/size+np.eye(size)*.8
        S=H.T@G
        a=np.linalg.svd(S,compute_uv=False)**2
        D=(H@H.T)@(G@G.T)
        R=a.sum()/a[0]
        y=np.sqrt(a[1]/a[0])
        t=np.array([np.trace(np.linalg.matrix_power(D,i)) for i in range(21)])
        assert R<=t[1]**2/t[2]+1e-11 and t[1]**2/t[2]<=R**2+1e-11
        c=np.array([x*y1 for x,y1 in combinations(a,2)])
        t2=(t[:11]**2-t[::2])/2
        for j in range(1,11):
            np.testing.assert_allclose(t2[j],sum(c**j),rtol=1e-8)
        for q in (1,2,3,4,6):
            r=1-t[2*q]/t[q]**2
            assert .5*y**(2*q)<=r+1e-11 and r<=2*R*y**(2*q-2)+1e-11
            A=np.linalg.matrix_power(S@S.T,q//2)
            if q%2: A=A@S
            pair=A[:,None,:,None]*A[None,:,None,:]
            np.testing.assert_allclose(r,((pair-pair.swapaxes(2,3))**2).sum()/(2*t[q]**2),atol=1e-12)
        for n in (1,2,3):
            for m,x in [(t,a),(t2,c)]:
                v=ray(m,n)
                assert v<=x.max()+1e-8
                B=np.vander(x,n+1)*np.sqrt(x[:,None])
                U=np.linalg.qr(B)[0]
                np.testing.assert_allclose(v,eigvalsh(U.T@(x[:,None]*U))[-1],atol=1e-7)
                tau=1e-8
                noisy=m+rng.uniform(-tau,tau,len(m))
                assert ray(noisy,n,tau)<=v+1e-7
            cases+=1
        for x in (a,c):
            z=x/x.max()
            s=max(1,ceil(np.log(z.sum())/np.log(4.)))
            for N in (8,24,71,140):
                f=np.polynomial.chebyshev.chebval(2*z-1,np.ones(N//s+1)/(N//s+1))**s
                loss=((1-z)*z*f*f).sum()/(z*f*f).sum()
                assert loss<=8*s*s/N**2+1e-13
print("Trace filters:",cases,"Ritz pairs, 160 squared-minor tests, 256 leakage bounds.")

# T_n(Y) in powers of Y-1. Newton's identities compute power sums exactly.
def sums(P):
    n=len(P)-1
    t=[Q(n)]
    for j in range(1,n+1):
        t.append(-(sum(t[j-i]*P[n-i] for i in range(1,j))+j*P[n-j])/P[n])
    return t
def stochastic(vals):
    d=len(vals)
    S=np.zeros((d,d))
    for j,v in enumerate(vals):
        E=np.eye(d)
        E[j:,j:]=1./(d-j)
        S+=(v-(vals[j+1] if j+1<d else 0.))*E
    assert S.min()>0
    np.testing.assert_allclose(S.sum(0),1.)
    np.testing.assert_allclose(np.linalg.eigvalsh(S)[::-1],vals,atol=1e-12)
    return S
matches=0
realized=0
for n in range(1,17):
    P=[Q(1)]
    for j in range(1,n+1):
        P.append(P[-1]*(n*n-(j-1)**2)/((2*j-1)*j))
    for h in (Q(1,100),Q(1,8),Q(1,2)):
        m=ceil(sum(p*h**k for k,p in enumerate(P)))
        coeff=Q(1)
        B=P.copy()
        for k in range(1,n+1):
            coeff=coeff*(Q(1,m)-(k-1))*(-h)/k
            for j,p in enumerate(P[k:]):
                B[j]+=coeff*p
        # Exterior point a=1+h matches the modified spectrum plus 1.
        assert [m*p+h**j for j,p in enumerate(sums(P))]==[m*p+int(j==0) for j,p in enumerate(sums(B))]
        matches+=1
        if n*m<=72:
            mats=[]
            for poly,pt in ((P,h),(B,0)):
                roots=np.polynomial.polynomial.polyroots(np.array(poly,dtype=float))
                assert np.isreal(roots).all() and min(roots)>-2 and max(roots)<0
                vals=np.r_[1.,(np.r_[float(pt),np.repeat(roots[::-1],m)]+2)/(1.1*float(2+h))]
                mats.append(stochastic(vals))
            for j in range(1,n+1):
                np.testing.assert_allclose(*[np.linalg.matrix_power(A,j).trace() for A in mats],atol=1e-8)
            realized+=1
print("Chebyshev converse:",matches,"exact rational matches,",realized,"positive Markov pairs.")


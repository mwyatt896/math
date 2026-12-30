"""Deterministic checks of the segment recursion and critical exponent."""
from fractions import Fraction as F
import numpy as np
mpow = np.linalg.matrix_power
rng = np.random.default_rng(630)
def project(S,f):
    g=np.linalg.solve(np.eye(len(S))+S@S,S@f)
    return ((S*f[None,:])@S)/(S@S)-g[:,None]-g[None,:]
def G(x,i,m):
    a=abs(i)
    return (1+x*x)*x**a*sum(x**(2*k) for k in range(m-a))/(1+x**(2*m))
cnt=0
for m in (1,2,3,4,6,10):
    for k in (2,3,6):
        for _ in range(8):
            X=rng.random((k,k))
            W=X.T@X
            pi=W.sum(axis=1)
            S=W/pi[:,None]
            T=W/np.sqrt(pi[:,None]*pi[None,:])
            e,U=np.linalg.eigh(T)
            f=rng.normal(size=k)
            M=mpow(S,m)
            num=np.zeros((k,k))
            gi=[]
            for i in range(1-m,m):
                u=(U@(G(e,i,m)*(U.T@(f*np.sqrt(pi)))))/np.sqrt(pi)
                gi.append(u)
                num+=mpow(S,m+i-1)@((S@S)*project(S,u))@mpow(S,m-i-1)
            assert np.max(np.abs(num/(M@M)-project(M,f)))<1e-10
            cnt+=1
print("DCXXXI path recursion, direct conditional matrices:",cnt)
cnt=0
for m in range(1,17):
    for j in range(1,19):
        x=F(j,19)
        a=(1-x*x)/(1+x*x)
        b=(1-x**(2*m))/(1+x**(2*m))
        g=[G(x,i,m) for i in range(1-m,m)]
        v=sum(y*y for y in g)
        assert v*a**3<=b**3
        assert (v+sum(y*z for y,z in zip(g,g[1:])))*a*3<=(4*m*m-1)*b
        assert v/g[m-1]**2==g[m-1]+(g[m-1]-m)*4*x**(2*m)/(1-x**(2*m))**2
        cnt+=1
print("DCXXXI scalar coefficients, rational checks:",cnt)
cnt=0
for i in range(1,13):
    for j in range(1,16):
        p,s=F(i,13),F(j,16)
        q=1-p
        P=[[1-p*(1-s),p*(1-s)],[q*(1-s),1-q*(1-s)]]
        err=F(0)
        for a in range(2):
            for b in range(2):
                prob=sum(P[a][k]*P[k][b] for k in range(2))
                r=P[a][1]*P[1][b]/prob-p-s*(a+b-2*p)/(1+s*s)
                err+=r*r*prob*[q,p][a]/(p*q)
        assert err*(1+s*s)/(1-s*s)==(1-2*p)**2*s**4*(1-s)**2/((1+s)**2*(s*s+p*q*(1-s*s)**2))
        cnt+=1
print("DCXXXI two-state formula, rational checks:",cnt)

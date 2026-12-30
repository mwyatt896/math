"""Exact and numerical checks of the Gaussian comparison (DXX.9-10)."""
from fractions import Fraction as Q
from math import comb
import numpy as np
# d=4. In this case a_n=n+1. Compare determinant formula with the exact
# rational geometric-series tail after truncation at p, including u=1.
def det(a):
    if not a:
        return Q(1)
    return sum((-1)**j * a[0][j] * det([row[:j]+row[j+1:] for row in a[1:]])
               for j in range(len(a)))

num=0
for p in range(1,6):
    t=[Q(i+1,p+2) for i in range(p)]
    U=[[x**2*(1-x)**n for n in range(1,p+1)] for x in t]
    assert det(U)!=0
    for i,x in enumerate(t):
        for j,y in enumerate(t):
            for u in (Q(1),Q(1,2),Q(1,32),Q(1,243)):
                lam=1/x-1; mu=1/y-1
                direct=((1+lam)*(1+mu)-lam*mu*u**2)**-2-(x*y)**2
                z=(1-x)*(1-y)*u**2
                trunc=sum((k+1)*u**(2*k)*U[i][k-1]*U[j][k-1] for k in range(1,p+1))
                tail=(x*y)**2*z**(p+1)*((p+2)-(p+1)*z)/(1-z)**2
                assert direct==trunc+tail
                num+=1
print("Gaussian response: exact determinant/tail pairs",num,"invertible response matrices",5)

# Numerical generalized eigenvalues in the dual Vandermonde basis,
# scaled before solving to avoid losing the small directions.
cnt=0
for d in (3,4,8):
    for p in range(1,6):
        x=np.linspace(.15,.83,p)
        def vec(n):
            return x**(d/2)*(1-x)**n
        U=np.stack([vec(n) for n in range(1,p+1)],axis=1)
        Qmat=np.linalg.inv(U)
        B1=np.outer(x,x)**(d/2)*((1-np.outer(1-x,1-x))**(-d/2)-1)
        a=np.cumprod([(d/2+k-1)/k for k in range(1,41)])
        for h in (2,4,10):
            eta=float(h)**-5
            for j in range(1,p+1):
                N=float(h)**(10*j)
                D=N*a[:p]*eta**(2*np.arange(1,p+1))
                S=Qmat@B1@Qmat.T+(1-1/N)*np.diag(D)
                for n in range(p+1,41):
                    v=Qmat@vec(n)
                    S+=(N-1)*a[n-1]*eta**(2*n)*np.outer(v,v)
                R=1/np.sqrt(np.diag(S))
                L=np.linalg.cholesky(S*np.outer(R,R))
                T=np.linalg.solve(L,np.diag(R*np.sqrt(D)))
                vals=np.linalg.svd(T,compute_uv=False)**2
                assert vals[0] < 1+1e-8 and vals[j-1]>1e-11
                if j<p:
                    assert vals[j]<vals[j-1]
                cnt+=1
print("Gaussian response: finite generalized eigenvalue checks",cnt)

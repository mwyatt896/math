"""Resampling tests for DCXXXVIII and DCXXXIX."""
from fractions import Fraction as Q
from itertools import product
import numpy as np
for k in range(2,161):
    w=[i*(k+1-i) for i in range(1,k+1)]
    a=[sum(x*y for x,y in zip(w,w[d:])) for d in range(k)]
    assert a[0]-a[1]==sum(w)
    assert 5*a[1]==(k-1)*(k+3)*sum(w)
    assert all(x>=y for x,y in zip(a,a[1:]))
    v=np.sqrt(w)
    mat=np.diag(w)-.5*(np.diag(v[1:]*v[:-1],1)+np.diag(v[1:]*v[:-1],-1))
    assert np.max(abs(mat@v-v))<1e-8
print("159 weighted windows and critical Gaussian eigenvectors.")
p,s=Q(1,50),Q(3,20)
r=[0,1]
P=[[s*(i==j)+(1-s)*[1-p,p][j] for j in r] for i in r]
G=[[Q('1.738'),Q('1.479')],[Q('1.479'),Q('.963')]]
for x,z in product(r,repeat=2):
    a,b,c,d=[P[x][i]*P[i][j]*P[j][z] for i,j in product(r,repeat=2)]
    r2=(a*d-b*c)**2/((a+b)*(c+d)*(a+c)*(b+d))
    assert (1-(G[x][z]+(Q('.002') if x==z==1 else Q('.001')))/2)**2 < r2 <(1-G[x][z]/2)**2
worst=Q(0)
for x,y,v in product(r,repeat=3):
    w=[P[y][j]*P[j][v] for j in r]
    err=sum(w[j]/(G[x][j]+2-Q('1.08')) for j in r)/sum(w)
    worst=max(worst,err)
assert worst<Q('.493')
print("Two-state conditional inverse bound below .493, gamma(1,1) below .965.")
# Ring matrix test (K2). Work in square-root probability coordinates.
for M in (7,8):
    S=np.array(P,dtype=float)
    X=np.array(list(product(r,repeat=M)))
    w=np.prod(S[X,np.roll(X,-1,axis=1)],axis=1)
    D=len(w)
    I=np.eye(D)
    proj=[]
    idx=np.arange(D)
    for i in range(M):
        nbr=idx^(1<<(M-1-i))
        B=I.copy()
        B[idx,nbr]=1.
        B*=np.sqrt(w[:,None]*w[None,:])
        B/=(w+w[nbr])[:,None]
        proj.append(I-B)
    H=sum(proj)
    assert np.linalg.eigvalsh(H)[1]>.08
    for k in range(2,(M-3)//2+1):
        weights=[j*(k+1-j) for j in range(1,k+1)]
        A=[sum(u*v for u,v in zip(weights,weights[d:])) for d in range(M)]
        B2=np.zeros_like(H)
        for i in range(M):
            B=sum(wj*proj[(i+j)%M] for j,wj in enumerate(weights))
            B2+=B@B
        rem=np.zeros_like(H)
        for i,j in product(range(M),repeat=2):
            d=min(abs(i-j),M-abs(i-j))
            if d>=2: rem+=(A[1]-A[d])*(proj[i]@proj[j])
        assert np.max(abs(A[1]*H@H-B2+sum(weights)*H-rem))<1e-9
print("Ring expansions and inferred inequality verified numerically.")


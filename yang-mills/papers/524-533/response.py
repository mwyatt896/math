"""Algebraic tests for DXXIV and DXXVII, no Wilson sampling."""
from fractions import Fraction as Q
import math, numpy as np
from itertools import combinations, product
from numpy.testing import assert_allclose as near
rng=np.random.default_rng(524533)
# Exact two-plane extensions, solving in the rational field by row reduction.
cnt=0
for k,u in product((3,5,7,11,17,23),(Q(1,6),Q(1,2),Q(7,4),Q(5,2))):
    n=k-1
    mat = [[(u+j+a)**m for j in range(n)]+[a*(u+1)**m] for m in range(1,k,2) for a in (0,1)]
    for i in range(n):
        j=next(j for j in range(i,n) if mat[j][i])
        mat[i],mat[j]=mat[j],mat[i]
        mat[i]=[x/mat[i][i] for x in mat[i]]
        for j in range(n):
            if j==i:continue
            mat[j]=[x-mat[j][i]*y for x,y in zip(mat[j],mat[i])]
    w=[row[-1] for row in mat]
    for a,m in product((0,1),range(k)):
        assert sum((v if not a else (j==0)-v)*((u+j+a)**m-(-u-j-a)**m) for j,v in enumerate(w))==0
        cnt+=1
print('Exact reflected moments',cnt)
# Check powers in B6, B7, B8. Logarithmic factors are handled in text.
cnt=0
for alpha in (Q(1,2),Q(1),Q(3,2)):
    # s=t^x ; worst prefactor measured with sqrt(beta)=t^2.
    for x in (Q(i,100) for i in range(101)):
        L=x+Q(1,2); D=Q(1,2)-x; Dt=D+max(0,2*x-alpha)
        lhs=max(L-alpha,x-1,(D+max(D,Dt,x-Q(1,2)))/2)
        rhs=max(x+Q(1,2)-alpha,D,(1-alpha)/2,0)
        assert lhs<=rhs
        if x==1: assert rhs<=Q(3,2)-alpha
        if alpha<=1: assert rhs<=Q(3,2)-alpha
        cnt+=1
    L=max(1,2-alpha);D=max(-1,-alpha);Dt=max(-1,1-alpha)
    assert max(L-alpha,0,(D+max(D,Dt,Q(1,2)))/2)<=Q(3,2)-alpha
print('Strip exponent samples',cnt,'rectangle cases',3)
# A noncommuting matrix calculation on the tree, including decreasing later steps.
def link():
    x=rng.normal(size=4); x/=np.linalg.norm(x)
    a,b,c,d=x
    return np.array([[a+1j*b,c+1j*d],[-c+1j*d,a-1j*b]])
I=np.eye(2,dtype=complex)
def inv(A): return A.conj().T
def sh(x,i,a=1):
    y=list(x);y[i]+=a
    return tuple(y)
def make(x,i):
    if all(x[j]==0 for j in range(i+1,4)):return I
    if (x,i) not in edges:edges[x,i]=link()
    return edges[x,i]
def face(x,i,j):
    return make(x,i)@make(sh(x,i),j)@inv(make(sh(x,j),i))@inv(make(x,j))
edges={}
for _ in range(200):
    z=tuple(map(int,rng.integers(-6,7,size=4))); i=int(rng.integers(4))
    x=z[:i+1]+(0,)*(3-i); B=I
    for j in range(i+1,4):
        while x[j]!=z[j]:
            if x[j]<z[j]:
                B=inv(face(x,i,j))@B;x=sh(x,j)
            else:
                x=sh(x,j,-1); B=face(x,i,j)@B
    near(B,make(z,i),atol=1e-12)
print('Noncommuting strip products',200)
# P2 principal form as a Fourier projection on two-forms, zero frequency removed.
for n in (3,4,5,6,7):
    k=np.indices((n,)*4).reshape(4,-1).T
    u=np.exp(2j*np.pi*k/n)-1;den=(abs(u)**2).sum(axis=1);den[0]=1
    A=np.zeros((len(k),6,4),complex)
    for l,(i,j) in enumerate(combinations(range(4),2)):
        A[:,l,j]=u[:,i]; A[:,l,i]=-u[:,j]
    P=(A@A.conj().transpose(0,2,1))/den[:,None,None]
    near(P@P,P,atol=1e-12)
    G=np.fft.ifftn(P.reshape((n,)*4+(6,6)),axes=range(4))
    near((abs(G)**2).sum(axis=(0,1,2,3,5)),.5*(1-n**-4),atol=1e-12)
    near(.5*(abs(G)**2).sum(),1.5*(1-n**-4),atol=1e-12)
print('Four-dimensional curl modes with finite zero-mode correction',sum(n**4 for n in range(3,8)))
# P7. Axially positive sections with negative mixed spatial coefficients.
cnt=0
for N,h in product((15,16,22,27,34),(2,3,5,7)):
    u=np.zeros(N); u[:h]=np.sqrt(2/(h+1))*np.sin(np.pi*np.arange(1,h+1)/(h+1))
    kappa=np.fft.ifft(np.abs(np.fft.fft(u))**2).real
    c=np.cos(2*np.pi*np.arange(N)/N)
    X,Y,Z=np.meshgrid(c,c,c,indexing='ij')
    F=5+X+Y+Z-.35*(X*Y+X*Z+Y*Z)+.15*X*Y*Z
    assert F.min()>0 and np.fft.ifftn(F).real.min() < -.01
    for i in range(3):assert np.fft.ifft(F,axis=i).real.min()>=-1e-12
    chi=F[0,0,0]
    sm=np.fft.ifftn(np.fft.fftn(F)*np.einsum('i,j,k->ijk',kappa,kappa,kappa)).real
    up=sum(chi-sm[tuple(slice(None) if x else slice(0,1) for x in z)] for z in product((0,1),repeat=3))
    assert (up-(chi-F)).min()>=-1e-10
    cnt+=N**3
print("Three-axis deficit comparisons",cnt)
cnt=0
for r in (2,3,11,17,101,512):
    u=np.sqrt(2/(r+1))*np.sin(np.pi*np.arange(1,r+1)/(r+1))
    for n in range(1,r):
        assert 1-u[:-n]@u[n:]>=.25*(n/r)**2-1e-12
        cnt+=1
    for x in (0,.001,.05,.15,.5,.7,.85,.99,.99999):
        exact=sum(n*n*x**(n-1) for n in range(1,r))+r**2*x**(r-1)/(1-x)
        target=min(r*r,(1-x)**(-2))/(1-x)
        assert .25*target<=exact<=2.0001*target
print("Sine losses",cnt,"truncated inverse moments",6*9)
# P2: twice-integrated identity by independent integration of a smooth circle density.
x=np.linspace(0,2*np.pi,32768,endpoint=False)
for i in range(36):
    a,b,c=rng.uniform(-1,1,3)
    act=a*np.cos(x)+b*np.sin(2*x); M1=-a*np.sin(x)+2*b*np.cos(2*x);M2=-a*np.cos(x)-4*b*np.sin(2*x)
    z=np.sin(4*x)+c*np.cos(3*x); dz=4*np.cos(4*x)-3*c*np.sin(3*x);tau=z-M1
    f=np.cos(2*x)+c*np.sin(5*x);df=-2*np.sin(2*x)+5*c*np.cos(5*x);ddf=-4*np.cos(2*x)-25*c*np.sin(5*x)
    pi=np.exp(-act);pi/=pi.sum();f=f-pi@f
    near(pi@(z*z*f),pi@((tau*tau+2*dz-M2)*f+2*tau*df+ddf),atol=1e-12)
print("Second insertion on a periodic density",36)

"""Independent numerical identities and exact checks. No fitted Wilson parameters."""
from fractions import Fraction as F
from itertools import combinations
from math import pi, factorial
import numpy as np
from numpy.testing import assert_allclose as near
rng=np.random.default_rng(543)
# Construct the curl projection in Fourier coordinates, with harmonic level removed.
n=12
shape=(n,)*4
k=np.moveaxis(np.indices(shape),0,-1)
a=np.exp(2j*pi*k/n)-1
den=np.sum(abs(a)**2,axis=-1)
safe=np.where(den>0,den,1)
faces=list(combinations(range(4),2))
curl=np.zeros(shape+(6,4),complex)
for o,(i,j) in enumerate(faces):
    curl[...,o,j]=a[...,i]
    curl[...,o,i]=-a[...,j]
def proj(f):
    z=np.fft.fftn(f,axes=range(4))
    one=(curl.conj().swapaxes(-1,-2)@z[...,None])/safe[...,None,None]
    return np.fft.ifftn((curl@one)[...,0],axes=range(4)).real
def lap(f):
    return sum(2*f-np.roll(f,1,i)-np.roll(f,-1,i) for i in range(4))
edges=[]
for s in (0,6):
    for i in range(6):
        f=np.zeros(shape+(6,))
        f[s,0,0,0,i]=1
        g=np.zeros_like(f)
        for t in [-1,0,1]:
            g[s+t,0,0,0,:]=rng.normal(size=6)
        edges.append((f,f-lap(g)))
p0,p1=[np.stack([proj(pair[i]).ravel() for pair in edges]) for i in range(2)]
near(p0[:6]@p0[6:].T,p1[:6]@p1[6:].T,atol=1e-12,rtol=0)
assert np.max(abs(p0[:6]@p0[:6].T-p1[:6]@p1[:6].T))>1
print("A6 compact supports, all 36 cross entries. Self entries change.")
# Symmetric Hessian vs exterior square representation at generic directions.
for _ in range(64):
    z=rng.normal(size=4)
    z=z/np.linalg.norm(z)
    R=np.eye(4)-2*np.outer(z,z)
    h=(4*np.outer(z,z)-np.eye(4))/2 # pi^2 times Hessian at |z|=1
    P=np.array([[ -(j==l)*1.*h[i,k]+(j==k)*h[i,l]+(i==l)*h[j,k]-(i==k)*h[j,l]
                for k,l in faces] for i,j in faces])
    E=np.array([[R[i,k]*R[j,l]-R[i,l]*R[j,k] for k,l in faces] for i,j in faces])
    near(P,E,atol=3e-14)
    near(P.T@P,np.eye(6),atol=3e-14)
    near((P**2).sum(),6,atol=4e-14)
print("M5 exterior square, 64 directions and 36 entries per direction")
# Integrate in real space, then independently integrate the spectral density.
def quad(n,upper):
    z,w=np.polynomial.legendre.leggauss(n)
    return (z+1)*(upper/2),w*(upper/2)
y,A=quad(480,120.)
u,B=quad(120,70.)
err=[]
for s in (0.,.2,.9,2.,4.):
    for t in (.6,1.,1.9):
        p=s*t
        real=3/pi**4*4*pi*sum(A*y*y*np.sinc(y*p/pi)/(1+y*y)**4)/t**5
        spectral=np.exp(-p)/(64*pi*pi*t**5)*sum(B*np.exp(-u)*(u*(u+2*p))**2)
        err.append(abs(real/spectral-1))
        near(real,spectral,rtol=1e-8,atol=0)
print("M2 real and energy quadratures, 15 comparisons, max relative error < 1e-8")
assert F(1,36)*F(factorial(3)**2,factorial(8))==F(1,factorial(8))
assert F(1,64)*factorial(4)==F(3,8) and F(1,64*5)==F(1,320)
print("B2' and M3 radial constants, exact rational checks")
for b in (1,2,7,19,35):
    n=np.arange(1,20000)
    for level in (0.,.01,.2,.8,.97,.995):
        direct=2*b*b*((1-np.cos(n/b))@level**(n-1))
        exact=2*b*b*(1-np.cos(1/b))*(1+level)/((1-level)*((1-level)**2+2*level*(1-np.cos(1/b))))
        near(direct,exact,rtol=3e-12)
    n=np.arange(-2*b,2*b+1)
    kappa=2*np.maximum(0,1-abs(n)/(2*b))-np.maximum(0,1-abs(n)/b)
    near(kappa[abs(n)<=b],1.,atol=1e-13)
    assert min(kappa)>=0 and max(kappa)<=1+1e-14
    assert np.mean(abs(np.fft.fft(kappa,n=8192)))<=3+1e-14
print("F1 geometric series, 30 comparisons. F8 window, 5 sizes.")


"""CDLXIV. Finite checks of the frequency filter, Hodge residual and moving frame."""
import numpy as np
from itertools import product
from math import comb
rng=np.random.default_rng(2464)
eq=np.testing.assert_allclose
for j,m in product([1,2,5,9],[1,2,7,13]):
    p=rng.uniform(-np.pi,np.pi,(32,3))
    p[0,:]=0
    t=np.arange(-j+1,j)
    offsets=np.arange(m+1)
    weights=np.array([(-1)**k*comb(m,k)/2**m for k in offsets])
    shift=np.exp(-1j*p[:,2,None]*j*offsets)@weights
    tri=np.exp(-1j*p[:,:,None]*t)@(1-abs(t)/j)
    explicit=m**.25/j*shift*tri.prod(axis=1)
    ratio=(np.sinc(j*p/(2*np.pi))/np.sinc(p/(2*np.pi)))**2
    formula=j*j*m**.25*abs(np.sin(j*p[:,2]/2))**m*ratio.prod(axis=1)
    eq(abs(explicit),formula,atol=2.e-11)
    # Independently check the p4 resolvent integral by the circulant spectrum.
    A=2+np.sum(2-2*np.cos(p[1:]),axis=1)
    z=2/(A+np.sqrt(A*A-4))
    w=2*np.pi*np.arange(4096)/4096
    for d in (0,j):
        v=(np.cos(w*d)/(A[:,None]-2*np.cos(w))).mean(axis=1)
        eq(v,z**d/np.sqrt(A*A-4),atol=1.e-11)
    # Chebyshev scalar residual, including a densely sampled near-zero region.
    l=j**-2; N=j*m
    x=np.r_[np.linspace(0,l,101),np.linspace(l,16,1025)]
    u=(16+l-2*x)/(16-l)
    coef=np.r_[np.zeros(N),1]
    a=np.polynomial.chebyshev.chebval(u,coef)
    a/=a[0]
    assert abs(a).max()<=1+1.e-12
    assert abs(a[101:]).max()<=2*np.exp(-m/2)+1.e-12
    # Stable positive scalar value on the high-frequency packet.
    y=np.linspace(0,1,101)
    xi=np.stack([1+y,2-y,np.pi-y/np.sqrt(m)],axis=1)
    small=xi/j
    q=4*np.sin(small/2)**2
    sigma=(np.sinc(xi/(2*np.pi))/np.sinc(small/(2*np.pi)))**2
    assert (sigma.prod(axis=1)*np.sin(xi[:,2]/2)**m).min()>.08
    assert (j*q[:,:2].sum(axis=1)/np.sqrt(q.sum(axis=1)*(q.sum(axis=1)+4))).min()>.1
print('D2-D4: 512 Fourier weights, 992 time integrals and 16 residual/packet grids passed.')
# Check the exact discrete matrix Bianchi identity and derivatives with changing paths.
I=np.eye(2,dtype=complex)
J=1j*np.array([[[0,1],[1,0]],[[0,-1j],[1j,0]],[[1,0],[0,-1]]],complex)
def adj(a):
    return a.conj().T
def expm(v):
    n=np.linalg.norm(v)
    return np.cos(n)*I+np.sinc(n/np.pi)*np.einsum('i,ijk->jk',v,J)
def rand():
    return expm(rng.normal(size=3))
def pi(a):
    return np.real((J.conj()*a).sum(axis=(1,2)))/2
def comm(a,b):
    return a@b-b@a
for _ in range(128):
    # A cube with independent noncommuting edge matrices.
    U={(x,i):rand() for x in range(8) for i in range(3) if not x&(1<<i)}
    def B(x,i,j):
        return U[x,i]@U[x|(1<<i),j]-U[x,j]@U[x|(1<<j),i]
    mat=np.zeros((2,2),complex)
    for i,j,k in [(0,1,2),(1,2,0),(2,0,1)]:
        mat+=U[0,i]@B(1<<i,j,k)-B(0,j,k)@U[(1<<j)|(1<<k),i]
    eq(mat,0,atol=1.e-12)
    # Face traversal includes both orientations. The base frame also changes.
    a,b,c,d,U0=[rand() for _ in range(5)]
    V,W= [np.einsum('i,ijk->jk',rng.normal(size=3),J) for _ in range(2)]
    Z=a@b@adj(c)@adj(d)
    def Y(t):
        P=(np.cos(t*np.linalg.norm(pi(W)))*I+t*np.sinc(t*np.linalg.norm(pi(W))/np.pi)*W)@U0
        M=np.cos(t*np.linalg.norm(pi(V)))*I+t*np.sinc(t*np.linalg.norm(pi(V))/np.pi)*V
        return pi(P@a@b@adj(M@c)@adj(d)@adj(P))
    derivative=pi(comm(W,U0@Z@adj(U0))-U0@a@b@adj(c)@V@adj(d)@adj(U0))
    eq((Y(1.e-6)-Y(-1.e-6))/(2.e-6),derivative,atol=1.e-8)
print('D5: 128 noncommuting Bianchi identities and 128 moving-frame derivatives passed.')

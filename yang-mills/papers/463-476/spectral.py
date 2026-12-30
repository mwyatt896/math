"""CDLXIX finite-dimensional checks. No Wilson continuum extrapolation."""
import numpy as np
from math import factorial, pi
from numpy.testing import assert_allclose

# T3. Numerically remove the fourth frequency on the finite ring and compare
# with exact sums over thermal images of the infinite-line Green function.
rg = np.random.default_rng(463)
p = rg.uniform(-pi, pi, (500,3))
q = 2-2*np.cos(p)
a = q.sum(axis=1)
om = 2*np.arcsinh(np.sqrt(a)/2)
w = q[:,:2].sum(axis=1)/np.sqrt(a*(a+4))
P = 31
p4 = 2*pi*np.arange(P)/P
for j in (0,1,2,14):
    got = (q[:,0]+q[:,1]) * (np.cos(j*p4)/(a[:,None]+2-2*np.cos(p4))).mean(axis=1)
    expected = w*(np.exp(-j*om)+np.exp(-(P-j)*om))/(1-np.exp(-P*om))
    assert_allclose(got,expected,atol=1e-13)
# T7-T8. Discrete Fourier sums against direct convolutions by shifted indices.
n=7
k=np.arange(n)
x,y,z=np.meshgrid(k,k,k,indexing='ij')
xyz=np.stack((x,y,z),axis=-1)
q=2-2*np.cos(2*pi*xyz/n)
a=q.sum(axis=-1)
w=q[:,:, :,2]*(q[:,:,:,0]+q[:,:,:,1])/np.sqrt(np.where(a>0,a*(a+4),1))
w/=w.sum()
om=2*np.arcsinh(np.sqrt(a)/2)
for j in (0,1,4):
    b=w*np.exp(-j*om)
    u=np.fft.ifftn(b)*n**3
    direct=np.zeros_like(b)
    for ix in np.ndindex(b.shape):
        direct+=b[ix]*np.roll(b,ix,axis=(0,1,2))
    assert_allclose(np.fft.fftn(u**2)/n**3,direct,atol=1e-14)
    for D in (1,3,8):
        c=2.**(-D)
        total=0
        for l in range(1,36):
            c*=(D/2+l-1)/(4*l)
            total+=c*u**(2*l)
        assert_allclose((4-u*u)**(-D/2)-2.**(-D),total,atol=2e-15)
        assert_allclose(factorial(12)*D*2.**(-D)/8*(factorial(5)/30/pi**2)**2/factorial(12),D*2.**(1-D)/pi**4)
# T10-T11. Test exact slab identity, including the fourth difference.
X=rg.uniform(size=(8,8))
K=X@X.T
K/=np.linalg.eigvalsh(K).max()
lam,V=np.linalg.eigh(K)
Kpow=lambda n: np.linalg.matrix_power(K,n)
for L in (21,28):
    d=2
    J,Jp=[rg.uniform(-1,1,(8,8))*Kpow(d) for _ in range(2)]
    def raw(t):
        return np.trace(J@Kpow(t-d)@Jp@Kpow(L-t-d))
    a=lam[:,None]
    b=lam[None,:]
    c=(V.T@J@V)*(V.T@Jp@V).T
    assert (np.abs(c)*a**(L-2*d)).sum()<=np.sum(lam**L)+1e-13
    for t in range(d,L-d-4+1):
        delta=np.diff([raw(t+s) for s in range(5)],n=4)[0]
        value=(c*b**(t-d)*a**(L-t-d-4)*(b-a)**4).sum()
        assert_allclose(delta,value,atol=1e-13)
print("CDLXIX finite Green, convolution, constants and slab differences passed")

"""Checks for the bounded-price two-time inverse. No Wilson fields sampled."""
from math import comb
import numpy as np

def kernel(m):
    # Exact integer convolution of the Dirichlet window and 2m coin flips.
    weights = [comb(2*m,i) for i in range(2*m+1)]
    den = 1 << (2*m)
    num = [sum(weights[max(0, k-m):min(2*m+1,k+3*m+1)])
           for k in range(3*m+2)]
    assert all(t==den for t in num[:m+1])
    assert all(0<t<den for t in num[m+1:-1])
    assert num[-1]==0
    return np.array([t/den for t in num])

def split(r):
    def ratio(z,w,c):
        return np.divide(z,w,out=np.full_like(z,c),where=(z!=0))
    W=ratio(2*r,-np.expm1(-2*r),1.)
    p0=ratio(r,np.tanh(r),1.)+ratio(r,np.tanh(2*r),.5)
    p1=-ratio(r,np.sinh(2*r),.5)
    assert np.max(abs(p0+np.exp(-2*r)*p1-W))<2.e-14
    return W,p0,p1

rng=np.random.default_rng(610)
for centered in (False,True):
    v=rng.normal(size=(2048,3))
    v/=np.linalg.norm(v,axis=1,keepdims=True)
    v*=np.linspace(0,1.96 if centered else .98,len(v))[:,None]*np.pi
    r=np.linalg.norm(v,axis=1)
    W,p0,p1=split(r)
    S=np.prod(np.sinc(v/((2 if centered else 1)*np.pi)),axis=1)
    L=S/W
    assert max(abs(L*((p0/S)+np.exp(-2*r)*(p1/S))-1))<3.e-15
print('Centered and native inverse identities at 4096 momenta passed')

# One coordinate along an axial ray, native grid. The other coordinates
# are fixed to zero before filtering. This tests one-dimensional convolution,
# not a norm over the entire band or the optimal error.
n=32768
x=np.arange(n)*2*np.pi/n
x[x>=np.pi]-=2*np.pi
r=abs(x)
W,p0,p1=split(r)
a=1.25
test=(r<=a)
L=np.sinc(x/np.pi)/W
def bump(q):
    return np.exp(-1/np.maximum(q,1.e-9))
c=bump(2.95-r)/(bump(2.95-r)+bump(r-1.75))
s=np.where(r<3.,np.sinc(x/np.pi),1.)
coef=[np.fft.rfft(c*f/s) for f in (W,p0,p1)]
freq=np.arange(len(coef[0]))
print('Axial grid RMS of residual with one or two times, normalized r^4 weight')
print('m  max_frequency   one_time   two_times')
for m in (4,8,16,32,64,128):
    table=kernel(m)
    w=table[np.minimum(freq,len(table)-1)]
    xx=np.arange(1,400)*(.007)
    trig=1.+2*np.cos(np.outer(xx,np.arange(1,len(table))))@table[1:]
    exact=np.sin((2*m+.5)*xx)/np.sin(xx/2)*np.cos(xx/2)**(2*m)
    assert np.max(abs(trig-exact))<1.e-9
    P,P0,P1=[np.fft.irfft(w*f,n=n) for f in coef]
    def rms(R):
        return np.sqrt(np.average((1.-L[test]*R[test])**2,weights=r[test]**4))
    e1,e2=rms(P),rms(P0+np.exp(-2*r)*P1)
    print('%3d %10d %12.4g %12.4g'%(m,3*m,e1,e2))
assert e2<1.e-11 and e1>1.e-10
print('Kernel flat passband, support and pointwise product checks passed')

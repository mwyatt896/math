"""Dyadic scale bounds. Rational verification after a floating trial solve."""
from fractions import Fraction as F
from math import isqrt
import numpy as np

def symbol_bounds(sign):
    # For odd k only, 2^(5k/2) has irrational factor sqrt(2).
    prec=10**40
    s0=F(isqrt(2*prec**2),prec)
    s1=s0+F(1,prec)
    assert s0*s0<=2<=s1*s1
    lo=hi=F(1)
    N=34
    for k in range(1,N+1):
        r=F(64*sign**k*2**(5*k//2), (1+2**k)**5)
        a,b=(s0,s1) if k%2 else (1,1)
        lo+=min(a*r,b*r)
        hi+=max(a*r,b*r)
    err=F(64,2**(5*(N+1)//2))*F(4,3)
    return lo-err, hi+err

def enclose(lo,hi,a,b):
    assert F(a)<lo<=hi<F(b)
    print(a,"< result <",b)

m0,m1=symbol_bounds(-1); M0,M1=symbol_bounds(1)
print("Dyadic Gram bounds")
enclose(m0,m1,'0.0075018497070990','0.0075018497070991')
enclose(M0,M1,'3.3992701784981273','3.3992701784981274')
# Trial c, scaled d_i=2^(5i/2)c_i. Subsequent rational estimates use only d.
n=52
k=np.arange(n+1)
t=np.cosh((k[:,None]-k[None,:])*np.log(2)/2)**(-5)
c=np.r_[1.,np.linalg.solve(t[1:,1:],-t[1:,0])]
d=[F(float(w*(2.0**(2.5*j)))) for j,w in enumerate(c)]
assert d[0]==1
a=[sum(F(32,(2**i+2**j)**5)*v for j,v in enumerate(d)) for i in range(n+1)]
# Round outward after each row to keep rational denominators small.
q=10**50
def up(x):
    return F(-((-x*q)//1),q)
def down(x):
    return -up(-x)
u=sum(up(v*w) for v,w in zip(d,a))
l=sum(down(v*w) for v,w in zip(d,a))
err=sum(up(2**(5*i)*w*w) for i,w in enumerate(a) if i)
tail=F(32**2,31*2**(5*n))*sum(map(abs,d))**2
low=l-(err+tail)/F('0.0075')
print("Infinite-past dyadic squared norm error")
enclose(low,u,'0.2710788834220144','0.2710788834220146')
print("Norm error")
assert F("0.5206523633116576")**2 < low <= u < F("0.5206523633116580")**2
print("0.5206523633116576 < result < 0.5206523633116580")
# Independent quadrature, using the periodized continuous transform
# in place of the Toeplitz solve. This part is numerical.
theta=np.linspace(-np.pi,np.pi,8192,endpoint=False)
h=np.log(2.)
phi=np.zeros_like(theta)
for j in range(-8,9):
    x=(theta+2*np.pi*j)/h
    phi+=4*np.pi/(3*h)*(x*x+.25)*(x*x+2.25)/np.cosh(np.pi*x)
assert abs(float(u)-np.exp(np.log(phi).mean()))<1.e-13
assert np.max(np.abs(np.fft.rfft(phi).real[:20]/len(phi)-(-1.)**k[:20]*t[0,:20]))<1.e-13
print("Periodized Fourier transform and log integral agree to 1e-13")

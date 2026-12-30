"""Finite spatial series and numerical quadrature for the projection coefficient."""
import numpy as np
count=0
for N in (3,9,12,33,67):
    for x in (0., .05, .4, .9, .999, 1.):
        for w in range(1,N//2+1):
            u=np.abs(1-np.exp(2j*np.pi*np.arange(1,N)/N))
            a=np.zeros(N)
            a[w:N-w+1]=x**np.arange(N-2*w+1)
            assert np.all(np.abs(np.fft.fft(a)[1:])*u<=2+1e-10)
            count+=N-1
print("Spatial geometric tail samples",count)
# Positive octant, k=y/n, integrate through y=48 with 88 nodes on each axis.
z,w=np.polynomial.legendre.leggauss(88)
y=(1+z)*24; w=w*24
W=np.einsum('i,j,k->ijk',w,w,w)/np.pi**3
err=1.
for n in (32,64,128,256):
    v=4*np.sin(y/(2*n))**2
    a=v[:,None,None]+v[None,:,None]
    omega=2*np.arcsinh(np.sqrt(a+v[None,None,:])/2)
    value=n*np.sum(W*a*np.exp(-n*omega)/(2*np.sinh(omega)))
    assert abs(value*np.pi**2-1)<err
    err=abs(value*np.pi**2-1)
assert err<0.0002
print("Spatial projection coefficient quadratures",4,"final relative error < 0.0002")

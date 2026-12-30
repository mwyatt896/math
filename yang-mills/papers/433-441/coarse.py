"""Diagnostics for the width and conditional heat calculation in CDXXXVIII."""
from math import pi, cos, sin, sqrt, exp, isclose
from itertools import product
from random import Random
from scipy.integrate import quad
from scipy.special import ive

if not __debug__:
    raise RuntimeError('Enable assertions')
rng=Random(4338)

# Each plaquette containing selected longitudinal links touches only one level.
for n in (5,6,8):
    for step in (1,2):
        # dense and spaced transverse choices on a periodic lattice
        offsets=range(0,n-(step==2 and n%2),step)
        marked={p for p in product(range(n-1),offsets,offsets,offsets)}
        sq=[0]*(n-1)
        for p in product(range(n),repeat=4):
            for axis in (1,2,3):
                p1=tuple((p[k]+int(k==axis))%n for k in range(4))
                q=int(p in marked)+int(p1 in marked)
                if q:
                    if step==2: assert q==1
                    sq[p[0]]+=q*q
        assert all(v==(12 if step==1 else 6)*len(offsets)**3 for v in sq)
print('Six periodic width geometries checked, including adjacent links.')

# U(1) product conditional density on a cyclic grid, arbitrary staple phases.
# Circular convolution is a midpoint check of the continuous integral.
import numpy as np
count=0
for beta,widths in product((.3,1,4),((1,)*20,(1,2,3,4,5),(2,3,2),(1,2,1,2,1,2,1,2))):
    theta=np.arange(2048)*(2*pi/2048)
    r=sum(1/w for w in widths)
    z=1
    for w in widths:
        q=np.exp((rng.random()*.4+.6)*beta*w*6*(np.cos(theta+2*pi*rng.random())-1))
        z=z*np.fft.fft(q/q.sum())
    density=np.fft.ifft(z).real*len(theta)
    assert density.min()+1e-10>=density.max()*exp(-3*beta*pi*pi/r)
    count+=1
print(count,'Abelian endpoint density comparisons checked.')

def mult(beta,k):
    # Two independent aligned links. Integrate the relative Haar angle.
    # The tilt of the common direction given this angle is 12 beta cos(theta/2).
    def integrand(x):
        theta=x/sqrt(beta)
        s=12*beta*cos(theta/2)
        e=-24*beta*sin(theta/4)**2
        return 2/pi*sin(theta)**2*exp(e)*2*ive(k+1,s)/s/sqrt(beta)
    return quad(integrand,0,min(pi*sqrt(beta),14),epsabs=1e-25,epsrel=1e-10)[0]

for beta in (2,8,32,128,512):
    z=mult(beta,0)
    # Exact reparameterization against the product normalizer.
    assert isclose(z,(2*ive(1,6*beta)/(6*beta))**2,rel_tol=1e-9)
    for k in range(1,7):
        m=mult(beta,k)/z
        assert 0<m<=ive(k+1,12*beta)/ive(1,12*beta)+1e-10
        if beta==512:
            assert isclose(m**(2*beta),exp(-k*(k+2)/12),rel_tol=.002)
print('Five aligned SU(2) normalizations and 30 character checks passed.')
print('At beta 512, all six product multipliers approach heat time 1/12 within 0.2%.')

"""Independent Fourier checks for CDXLIV. NumPy only.
Finite-grid checks of the score, actual loss, Fourier expansion, and the threshold.
The stationary computations test the long-ring formulas, not uniformity of limits.
"""
from itertools import product
from math import exp, sqrt
import numpy as np


def stationary(b,m):
    delta=b**-3
    N=(2*b**3)**m
    grid=1 << (12*N+1).bit_length()
    n=np.fft.fftfreq(grid,1/grid)
    def heat(x):
        return np.exp(-x*x/b)
    q=(heat(n)+0.5*delta*(heat(n-N)+heat(n+N)))/(1+delta*exp(-N*N/b))
    assert abs(q[0]-1)<1.e-15 and np.all(q>=0) and max(q[1:])==q[1]
    assert abs(-b*np.log(q[1])-1)<1.e-11
    def fisher(d):
        den=np.fft.fft(q**d).real
        assert abs(np.mean(den)-1)<1.e-12 and np.min(den)>0
        deriv=np.fft.fft(1j*n*q**d).real
        value=np.mean(deriv**2/den)
        assert value >= N*N*q[N]**(2*d)*(1-1.e-11)
        return value
    s=b+1
    Is=fisher(s)
    bounds=[]
    for d in range(1,m+1):
        I=fisher(d)
        J=1+I+Is
        predicted=1/(1+J)
        num=np.fft.fft(np.roll(q,1)**d*q**s)
        den=np.fft.fft(q**(d+s)).real
        loss=1-np.mean(abs(num)**2/den)
        assert predicted<=loss+1.e-10 and loss<=1-q[1]**(2*d)+1.e-10
        if d<m:
            assert 1/J<1/b and I>=3.9*b**6
        bounds.append((predicted,loss))
    if b>=3:
        assert bounds[-1][0]>10*bounds[-2][0]
        assert bounds[-2][1]>100*bounds[-2][0]
    return bounds

for args in [(2,2),(2,3),(3,2),(4,2)]:
    stationary(*args)
print('9 stationary Fourier comparisons passed, including the pin Fisher and exact band losses.')

# Verify the conditional Gaussian expansion by its Fourier transform.
# Moderate tilt parameters also retain nonconstant terms in the expansion.
count=0
for b,N,delta in [(3,2,.3),(5,3,.6),(11,4,.15)]:
    for m in (2,3,4,5):
        for freq in (.0,.4,2,4):
            x=0.
            for alpha in product((-1,0,1),repeat=m):
                mean=sum(alpha)/m
                dev=sum((a-mean)**2 for a in alpha)
                x+=(delta/2)**sum(a!=0 for a in alpha)*exp(
                    -(N*N*dev+m*(freq+N*mean)**2)/b)
            y=(exp(-freq**2/b)+delta/2*(
                exp(-(freq-N)**2/b)+exp(-(freq+N)**2/b)))**m
            assert abs(x-y)<1.e-11
            count+=1
print(count,'conditional Gaussian harmonic identities passed.')

# Check the limiting weighted remainder in P6, including the resonant c=2 case.
for c in (.2,1.,2.,5.):
    for k in (1,2,4):
        b=8192
        j=np.arange(1,k*b)
        a=(1-exp(-1))**2/2
        p=b/(b+c)
        S=(1-p)*np.sum(p**(k*b-1-j)*a*np.exp(-2*j/b))
        integral=k*exp(-2*k) if c==2 else (exp(-2*k)-exp(-c*k))/(c-2)
        assert abs(S-c*a*integral)<1.e-4
print('12 weighted remainder checks passed.')

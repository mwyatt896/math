"""CDXVIII. Rational envelope and finite sign tests, then SU(2) quadratures.

The finite sign test uses proved bounds on the physical measures. The last
calculations compare two evaluations of the sparse base marginal for smaller b.
"""
from fractions import Fraction as Q
from math import exp, pi
import numpy as np
from scipy.special import ive

if not __debug__:
    raise RuntimeError("Keep assertions enabled")

def delta(d):
    t=Q(2,3)**d
    return (1+t)/(1-t)**3-1

z=Q(9,11)
# gamma-tilt first-multiplier upper bound
c=(Q(3,2)-Q(15,8*12))/3
assert c==Q(43,96) and 1+c+c*c/2>Q(3,2)
assert 1+delta(1)==45 and delta(15)<Q(1,100)
rho=1-Q(5,9)*((1-delta(15))/(1+delta(15)))**2
assert rho<Q(465,1000)<z
assert Q(45*101,100)*Q(4,31)*10<60  # pi > 3.1

# Uniform margins for every r in the reduced two-window test.
d0=Q(13,10000)
b0=Q(32,10000)
assert delta(20)<d0 and 6*d0**2 < b0**2
assert Q(2,3)**2*2<1
left=(1+d0)**2*(Q(4,9)+(b0/(1-d0))**2)
right=z*(1-(2+d0)*(2*b0+d0))
assert left<Q(447,1000)<Q(805,1000)<right

# Explicit finite parameters. Bound e^xi by 1/(1-xi).
b=2**18
N=36
xi=Q(12*N**4,b**4)
assert 0<xi<1
v=(1+delta(32))/(1-xi)/(1-delta(32))
d=Q(24,b*b)/(1-xi)
assert v<1+Q(19,10**6) and d<Q(4,10**10)
before=(1-z)/(6*v)-d*d
after=(Q(4,9)-z)/36+9*(v-1)+4*d
assert before>Q(30,1000) and after<-Q(10,1000)
assert 1-Q(5,9)*((1-delta(15))/(1+delta(15)))**2*(1-xi)**2 < Q(465,1000)
print('Distant-copy sign bounds at r=0, N=36, b=2^18: original >= %.8f, reflected <= %.8f' % (float(before), float(after)))

# Independent quadrature vs the tensor product rule chi_1 chi_j = chi_(j+1) + chi_(j-1).
# A truncated character kernel and a discrete Haar quadrature give the same
# finite moments. This does not integrate the discarded weak interactions.
L=23
theta=np.arange(1,2*L+1)*pi/(2*L+1)
w=2*np.sin(theta)**2/(2*L+1)
x=np.cos(theta)
chi=np.sin(np.outer(theta,np.arange(1,L+1)))/np.sin(theta)[:,None]
assert np.max(np.abs(chi.T@(w[:,None]*chi)-np.eye(L)))<3e-14
count=0
for b in (1,2,4,8,16):
    a=12*b*b
    p=ive(np.arange(1,L+1),a)/ive(1,a)
    lam=p**(4*b*b)
    assert .5<lam[1]<2/3 and abs(lam[1]-exp(-.5)) < .03/b**2
    assert np.all(lam<=lam[1]**np.arange(L)+1e-12)
    N=36
    Z=sum(lam**N)
    C=[]
    for j in range(8):
        kernel=(chi*(lam**j))@chi.T
        other=(chi*(lam**(N-j)))@chi.T
        moment=(w*x)@(kernel*other)@(w*x)/Z
        sym=(np.dot(lam[:-1]**j,lam[1:]**(N-j))+
             np.dot(lam[1:]**j,lam[:-1]**(N-j)))/(4*Z)
        assert abs(moment-sym)<2e-14
        C.append(moment)
        count+=1
    for r in [0,1]:
        s=lam[1]**r*(1-lam[1])
        excess=(C[2*r+2]-2*C[2*r+3]+C[2*r+4]
                -float(z)*(2*s*(C[r]-C[r+1])-s*s*C[0]))
        assert excess < 0
print('%d SU(2) base return comparisons passed' % count)

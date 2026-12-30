"""Finite consistency checks for the Wilson strand estimates. Python 3.10+ standard library."""
from fractions import Fraction as Q
from itertools import product
from math import pi,cos,sin,exp,fsum,factorial
from random import Random
if not __debug__:
    raise RuntimeError("Run with assertions enabled")

# Independent Fourier coefficient checks by angle quadrature and positive series.
def bessel(n,s):
    v=(s/2)**n/factorial(n); z=v
    for j in range(1,200):
        v*=s*s/(4*j*(n+j));z+=v
        if v<1e-18*z:break
    return z
theta=[pi*(j+.5)/4096 for j in range(4096)]
for s in (.25,.75,1.,3.,6.,19.,60.,120.):
    data=[exp(s*(cos(t)-1))*sin(t) for t in theta]
    Z=fsum(w*sin(t) for w,t in zip(data,theta))
    a=bessel(2,s)/bessel(1,s)
    prev=1.
    for k in range(1,21):
        ratio=bessel(k+1,s)/bessel(k,s)
        assert ratio<prev
        prev=ratio
        u=bessel(k+1,s)/bessel(1,s)
        quad=fsum(w*sin((k+1)*t) for w,t in zip(data,theta))/((k+1)*Z)
        assert abs(u-quad)<3e-13 and u<=a**k*(1+1e-13)
    for b in (1,3,8,32):
        x=a**(2*b)
        partial=fsum((k+1)**2*(bessel(k+1,s)/bessel(1,s))**(2*b) for k in range(1,45))
        # Stable rational form of (1+x)/(1-x)^3-1
        bound=x*(4-3*x+x*x)/(1-x)**3
        assert 4*x*(1-1e-12)<=partial<=bound*(1+1e-12)
print("SU(2) quadrature vs Bessel series: 160 multipliers, 32 trace bounds.")

# Correlated binary process with varying stagewise L2 costs. Joint density relative to
# independent fair signs. Its increments have chi-square s_j^2, contingent on the past.
rng=Random(424)
for j in range(1,10):
    costs=[Q(rng.randrange(1,10),10) for k in range(j)]
    bound=1
    for c in costs:bound*=1+c*c
    weighted=[]
    for seq in product((-1,1),repeat=j):
        r=1
        for k,v in enumerate(seq):
            sign=1 if k==0 or sum(seq[:k])>=0 else -1
            r*=1+v*sign*costs[k]
        weighted.append(r)
    assert sum(weighted)==2**j
    assert sum(x*x for x in weighted)==bound*2**j
print("Joint chi-square recursion: nine exact dependent laws.")

# Lower bound test for independent signs, using actual TV of binomial distributions.
from math import comb
for n in range(1,33):
    for u in (Q(1,50),Q(1,7),Q(3,7),Q(19,20)):
        tv=sum(comb(n,j)*abs((1+u)**j*(1-u)**(n-j)-1) for j in range(n+1))/2**(n+1)
        y=n*u*u
        assert tv>=y/(4+y)
print("TV lower bound: 128 binomial comparisons in rational arithmetic.")

# Integrate scalar trace overlap over the quaternion 2-design of signed axes.
def trace_product(u,v):
    return 2*(u[0]*v[0]-sum(x*y for x,y in zip(u[1:],v[1:])))
design=[tuple(s*int(i==j) for i in range(4)) for j in range(4) for s in (-1,1)]
for a,b in product(design,repeat=2):
    left=sum(trace_product(g,a)*trace_product(g,b) for g in design)
    assert Q(left,4*len(design))==Q(sum(x*y for x,y in zip(a,b)),4)
print("Shared strand projected product: 64 exact quaternion basis tests.")

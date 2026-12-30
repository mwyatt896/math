"""Finite checks for a conditional perimeter bound. Standard library only."""
from math import sin,cos,pi,exp,sqrt,fsum,log
from itertools import product
from random import Random
if not __debug__: raise RuntimeError("Run with assertions enabled")
# Square geometry incl. all 4 copies. Each action face contains at most one mark.
def marks(b,r):
    s=set()
    for t in [b*(r+1),b*(r+2),-b*(r+1),-b*(r+2)]:
        for c in (0,b):
            for i in range(b):s.add(((i,c,0,t),0))
            for j in range(1,b-1):s.add(((c,j,0,t),1))
    assert len(s)==4*(4*b-4)
    faces=set()
    for x,u in s:
        for v in range(4):
            if v==u:continue
            for a in [0,-1]:
                y=list(x)
                y[v]+=a
                k=tuple(y),tuple(sorted((u,v)))
                assert k not in faces
                faces.add(k)
for b in list(range(2,11))+[23,64]:
    for r in (0,1,4):marks(b,r)
print('33 square geometries and their reflected copies passed.')
# SU(2) unit sphere case. Fourier coefficient of dimension n = character/n mean.
# With c_n=n*n-1, c_2=3, Lambda=6. Check aligned staples, the
# worst endpoint in the curvature bound for the conditional law.
count=12000
ang=[pi*(j+.5)/count for j in range(count)]
ratios=[]
for beta in (.05,.1,.3,1,2,4,12,80,500,2000):
    q=6*beta
    w=[exp(q*(cos(x)-1))*sin(x) for x in ang]
    z=fsum(a*sin(x) for a,x in zip(w,ang))
    r=fsum(a*sin(x)*cos(x) for a,x in zip(w,ang))/z
    cov=fsum(a*sin(x)**3 for a,x in zip(w,ang))*q*q/(3*z)
    assert abs(cov-q*r)<1.e-6 and cov<=q
    for n in range(2,18):
        mean=fsum(a*sin(n*x) for a,x in zip(w,ang))/(n*z)
        assert mean**2<=q/(q+n*n-1)+1.e-11
    ratios.append((1-r*r)*(2*beta+1))
assert 1<=ratios[-1]<1.001
print('160 SU(2) Fourier energy tests and score covariance checks passed.')
print('Aligned beta 2000, actual loss divided by lower bound = %.8f'%ratios[-1])
# Conditional products against their actual mixture. The observations have
# a small uniform-density error per coordinate. Test arbitrary scalar readings.
rng=Random(424)
for n in range(1,10):
    data=list(product((-1,1),repeat=n))
    for eps in (.002,.015,.05,.120):
        laws=[]
        for j in range(6):
            law=[2**(-n)]*len(data)
            for i in range(n):
                delta=rng.uniform(-eps,eps)
                law=[p*(1+delta*x[i]) for x,p in zip(data,law)]
            laws.append(law)
        p=[fsum(v)/len(laws) for v in zip(*laws)]
        f=[rng.random() for x in data];f[0]+=100
        mu=fsum(a*b for a,b in zip(f,p))
        var=fsum((a-mu)**2*b for a,b in zip(f,p))
        cost=(1+4*eps**2/(1-eps))**n-1
        for v in laws:
            chi=fsum((a-b)**2/b for a,b in zip(v,p))
            diff=fsum((a-mu)*b for a,b in zip(f,v))
            assert diff*diff<=var*chi+1.e-10 and chi<=cost+1.e-12
print('216 conditional product/mixture and centered variance bounds passed.')

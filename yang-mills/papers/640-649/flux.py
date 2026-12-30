"""DCXLVIII. Exact torus geometry and separate finite matrix checks."""
from itertools import product
import numpy as np

def torus(L):
    sites=list(product(range(L),repeat=3))
    edges=[(x,i) for x in sites for i in range(3)]
    val={(x,i):sum(x[:i])%4 for x,i in edges}
    staples={e:[] for e in edges}
    def step(x,i):
        return tuple((a+(j==i))%L for j,a in enumerate(x))
    for x in sites:
        for i,j in [(0,1),(0,2),(1,2)]:
            q=[((x,i),1),((step(x,i),j),1),((step(x,j),i),-1),((x,j),-1)]
            assert sum(val[e]*s for e,s in q)%4==1
            for e,s in q:
                a={l:(-s*t) for l,t in q if l!=e}
                staples[e].append(a)
    def vector(path,source=None):
        power=sum(v*(val[k]+2*(k==source)) for k,v in path.items())%4
        return (1,1j,-1,-1j)[power]
    seen={e:set() for e in edges}
    for e,paths in staples.items():
        assert len(paths)==4 and sum(vector(p) for p in paths)==0
        cols=set(l for p in paths for l in p)
        assert len(cols)==12
        for l in cols:
            assert abs(sum(vector(p,l) for p in paths))==2
            seen[l].add(e)
    assert all(len(a)==12 for a in seen.values())
    return len(edges),sum(map(len,seen.values()))
print('Flux configurations (sources, simultaneous neighbors) on periods 4 and 8:',torus(4),torus(8))

# Finite angular check. Chebyshev quadrature of second kind for the Haar angle.
# The S^2 azimuthal projection given the first coordinate is uniform in [-1,1].
N=120
x=np.cos(np.arange(1,N+1)*np.pi/(N+1))
w=2*(1-x*x)/(N+1)
assert abs(sum(w)-1)<1e-14 and abs(w@abs(x)-4/(3*np.pi))<.0001
a=np.sqrt(1-x*x)
ct=0
for beta in (.15,1.,4.,10.):
    A=beta*np.outer(a,a)
    kernel=np.exp(beta*np.outer(x,x))*np.sinh(A)/A
    Z=w@np.exp(beta*x)
    P=kernel*w/Z
    r=w@(x*np.exp(beta*x))/Z
    assert np.max(abs(P.sum(axis=1)-1))<1e-12
    assert np.max(abs(P@x-r*x))<1e-12
    for b in (.05,.5,1.5,3.):
        d=np.sinh(b*x)/(w@np.cosh(b*x))
        first=w@abs(d)
        for k in range(13):
            assert w@(np.sign(x)*d)+1e-13>=first*r**k
            d=P@d
            ct+=1
print('S3 angular numerical checks:',ct)
# Finite window lower bound for S9 at beta_s=beta_t=1 via direct series.
from fractions import Fraction as Q
from math import factorial
def upperI(n):
    terms=[Q(1,2**(2*k+n)*factorial(k)*factorial(n+k)) for k in range(16)]
    return sum(terms)+terms[-1]
def lowerI(n):
    return sum(Q(1,2**(2*k+n)*factorial(k)*factorial(n+k)) for k in range(16))
r=lowerI(2)/upperI(1)
# d(2) >= r(2) >= r(1)
assert 6*r>1
print('Isotropic unit couplings satisfy (S9) by a rational lower bound.')

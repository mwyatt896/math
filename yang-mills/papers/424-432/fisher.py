"""Diagnostic, not a proof. Requires SciPy.
SU(2) round three-sphere, tilt density proportional to exp(s cos(t)).
Take the Casimir eigenvalue n(n+2), representation dimension n+1,
normalized Fourier mean I_{n+1}(s)/I_1(s). At any staple strength s <= 6 beta,
Fisher information is 3 s I_2(s)/I_1(s) <= 18 beta.
"""
from math import exp, log1p, pi, sqrt
from scipy.special import ive
if not __debug__: raise RuntimeError('Do not disable assertions')
tests=0
for s in [.02,.5,1.,3.,6.,60.,600.,6000.,60000.]:
    fisher=3*s*ive(2,s)/ive(1,s)
    assert 0 < fisher <=3*s
    partial=0.
    b=max(8,int(12*s)+1)
    for n in range(1,201):
        lam=n*(n+2)
        r=ive(n+1,s)/ive(1,s)
        assert lam*r*r <= fisher*(1-r*r)+2e-10
        assert r*r <= 1/(1+lam/(3*s))+1e-13
        partial+=(n+1)**2*r**(2*b)
        tests+=1
    # d=n+1, d^2(1+lam)^-2 = d^-2. For b>=4 max(1,3s) split the
    # b-exponent in two. Bernoulli and lambda_1=3 give the claimed tail.
    assert partial<=(pi*pi/6-1)*exp(-b*3/(2*(3*s+3)))+1e-14
print(tests,'SU(2) coefficient checks and 9 truncated Plancherel checks passed')
# Coordinate-level check of the coarse skeleton no-plaquette-sharing condition.
from itertools import product
for b in [3,4,6,8]:
    # Three cycles per axis at coarse resolution. Check all incident plaquettes
    # by recording their positive base, orientations and periodic wraps.
    count=0
    seen=set()
    for pt in product([0,b,2*b],repeat=4):
        for i in range(4):
            for u in range(1,b-1):
                x=list(pt)
                x[i]+=u
                for j in range(4):
                    if j==i: continue
                    for off in [-1,0]:
                        y=list(x);y[j]=(y[j]+off)%(3*b)
                        fac=(tuple(y),min(i,j),max(i,j))
                        assert fac not in seen
                        seen.add(fac)
                count+=1
    assert len(seen)==6*count
print('4D periodic coarse skeleton check passed for b=3,4,6,8')

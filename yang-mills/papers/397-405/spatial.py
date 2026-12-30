"""Independent checks of the overlap polynomial, spatial blocking and a calibrated
long temporal wall. Exact fractions where requested. Other checks use finite laws.
"""
from itertools import product
from fractions import Fraction as F
from math import ceil,log,acosh
import numpy as np
from numpy.testing import assert_allclose
from numpy.polynomial.chebyshev import chebval
from scipy.special import ive

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

def polynomial():
    for L in [200,400,800,1200,2000]:
        degree=L//100
        tau=15000/L**2
        if tau>.05:
            continue
        val=lambda x:chebval((1+tau-2*x)/(1-tau),[0]*degree+[1])
        points=np.linspace(tau,1,600)
        assert np.max(abs(val(points)/val(0)))<=2*np.exp(-2*degree*np.sqrt(tau))+1.e-12
        assert log(val(-1))<.018*L
        p=np.polynomial.Polynomial([1+tau,-2])/(1-tau)
        a,b=np.polynomial.Polynomial([1]),p
        for i in range(2,degree+1):
            a,b=b,2*p*b-a
        assert_allclose(sum(abs(b.coef[1:]))/val(0),val(-1)/val(0)-1,rtol=3.e-12)
    print('Chebyshev quotient, coefficient norm and error checks passed.')

def law(d,R,seed):
    rng=np.random.default_rng(seed)
    X=np.array(list(product([0,1],repeat=d)))
    H=rng.normal(size=(d,2))
    edges=1+(R-1)*rng.random(size=(d-1,2,2))
    p=np.exp(H[np.arange(d),X].sum(axis=1))*edges[np.arange(d-1),X[:,:-1],X[:,1:]].prod(axis=1)
    p/=p.sum()
    def projection(S):
        if len(S)==0:
            return np.ones((len(X),1))@p[None,:]
        a=X[:,S]@(2**np.arange(len(S)))
        Q=(a[:,None]==a[None,:])*p
        return Q/Q.sum(axis=1)[:,None]
    def norm(f): return np.sqrt(p@(f*f))
    pf=[projection(list(range(i))) for i in range(d+1)]
    data=rng.normal(size=(len(X),5))
    count=0
    for r in [1,2,4,7]:
        for h in range(1-r,d):
            start,stop=max(h,0),min(d,h+r)
            keep=list(range(start))+list(range(stop,d))
            block=projection(keep)
            nextsite=pf[min(d,stop+1)]
            for f in data.T:
                v=norm(pf[stop]@f-pf[start]@f)
                following=norm(nextsite@f-pf[start]@f)
                exterior=norm(f-block@f)
                assert v<=exterior+(1-1/R**2)*following+2.e-11
                count+=1
                assert_allclose(norm(f-pf[0]@f)**2,sum(norm((pf[j+1]-pf[j])@f)**2 for j in range(d)),rtol=1.e-12)
    return count

def wall():
    # Rigorous effective bound with any R_s <= 2. For example q_s=.04
    # gives max/min <= (1+d)/(1-d)<2 by the character bound.
    q=F(1,25)
    d=lambda z:(1+z)/(1-z)**3-1
    assert (1+d(q))/(1-d(q))<2
    z=F(1,100)
    Rt=(1+d(z))/(1-d(z))
    # r=4, delta=.75, sqrt(1.25)<1.119.
    C=4*4*Rt**2*2**8/(1-F(3,4)*F(1119,1000))**2
    q=F(1,10**6)
    a=2*q*(1+q)/(1-q)**5
    h=q*(1+9*q+9*q*q+q**3)/(1-q)**7
    price=C*(h/(1-d(q))+(a/(1-d(q)))**2)
    assert price<F(1,5)
    # With beta=2 the elementary Bessel ratio <= 1/2 gives q_t <= 2^-20
    # for b=5 temporal layers. Gamma=8/5, s=1 gives q_s <= .4^4.
    assert F(1,2)**20 < q and F(2,5)**4 < F(1,25)
    print("Row Poincare upper %.7f, temporal price upper %.8f"%(float(C),float(price)))
    for b in (5,10,15):
        actual=(ive(2,2)/ive(1,2))**(4*b)
        assert actual<=.5**(4*b)
        print('beta=2, b=%d, q_t=%.9g'%(b,actual))
if __name__=='__main__':
    polynomial()
    n=sum(law(d,R,137+i) for i,(d,R) in enumerate(product([2,4,6,8],[1.,1.1,2.,9.])))
    print(n, 'prefix comparisons with padded overlapping strings')
    wall()


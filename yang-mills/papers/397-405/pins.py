"""Rational checks for the two uniform threshold margins and floating checks
for changes of the two end laws. Uses compress.py for normalized forms."""
from fractions import Fraction as F
from math import exp, sinh
import numpy as np
from compress import matrix, price

if not __debug__:
    raise RuntimeError("Assertions are required")


def margins():
    e=F(1,1000)
    eta=F(38,100000)
    # exp(e) <= 1/(1-e), exp(-2e)>=1-2e, sinh(e)<=e/(1-e^2/6).
    startup=1-(1-2*e)*(1-F(448,1000))/(1+eta)
    s,t=F(616442,10**6),F(19494,10**6)
    assert s*s>=F(38,100) and t*t>=eta
    r=(F(50,49)*s+t/F(55,100))/(1-e)+e/(1-e*e/6)/F(55,100)
    assert startup<F(44932,100000)
    assert r*r<F(44483,100000)
    assert 1/F(97,100)<F(50,49)**2
    assert (F(3,100)**2/(4*F(97,100)))<eta
    print('Exact covering and compression upper bounds %.10f %.10f'%(float(startup),float(r*r)))


def pins():
    count=0
    rng=np.random.default_rng(398)
    for d in [3,4,5]:
        for scale in [1.e-4,.05,.5]:
            X=rng.uniform(.2,1.,(d,d))
            X[1]=X[0]+scale*X[1]
            K=X@X.T
            def test(a,c):
                P,py,W=matrix(K,7,a,c)
                r,_=price(P,py,W)
                J=np.sqrt(py[:,None])*P/np.sqrt((py@P)[None,:])
                U=np.linalg.svd(J,compute_uv=False)[1]**2
                return U,r
            for a in range(d):
                for c in range(d):
                    for b in range(2):
                        for t in range(2):
                            delta=(np.ptp(np.log(K[a]/K[b]))+np.ptp(np.log(K[c]/K[t])))/2
                            u,r=test(a,c)
                            v,s=test(b,t)
                            assert 1-u+1.e-11>=exp(-2*delta)*(1-v)
                            assert r<=exp(delta)*s+sinh(delta)/.55+1.e-11
                            count+=1
    print(count, 'two-ended comparisons passed')

if __name__=='__main__':
    margins()
    pins()


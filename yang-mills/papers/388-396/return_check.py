"""Analytic circle test of the conditional generator and a sign-mixture control.

Use conditional log density y*s*cos(t) in X given Y with a tunable Y prior.
Only deterministic quadrature and finite sums.  No inputs required.
"""
import numpy as np
from numpy.testing import assert_allclose
from math import comb,fsum

if not __debug__:
    raise RuntimeError("Keep assertions enabled")

def circle(s,p):
    t=2*np.pi*np.arange(768)/768
    y=np.array([[-1.],[1.]])
    c,r=np.cos(t),np.sin(t)
    law=np.exp(y*s*c)
    law/=law.sum(1)[:,None]
    law*=np.array([[1-p],[p]])
    nu=law.sum(0)
    eta=law/nu
    score=-y*s*r
    mu=(eta*score).sum(0)
    V=(eta*(score-mu)**2).sum(0)
    B=(eta*y*s*c).sum(0)
    # Positive w, with w(t) = exp(.23 cos t).
    ratio=-.23*c+(.23*r)**2-.23*r*mu
    E=lambda g: np.sum(nu*g)
    for k in (1,2,4,9,12):
        dh=k*np.cos(k*t)-.74*np.sin(2*t)
        d2h=-k*k*np.sin(k*t)-1.48*np.cos(2*t)
        z=d2h+score*dh
        v=np.sum(law*z*z)
        assert_allclose(np.sum(law*z,axis=1),0.,atol=2e-12)
        assert_allclose(v,E((d2h+mu*dh)**2+V*dh**2),rtol=2e-13)
        assert_allclose(v,E(d2h**2+B*dh**2),rtol=2e-13)
        assert v+1.e-11 >= E((B-ratio)*dh**2)
    # A valid additive defect bound using density comparison to the circle.
    d=nu.max()/nu.min()
    u=.16
    bound=E(np.maximum((1-u)*d*V-u,0))
    ybar=(eta*y).sum(0)
    excess=E((ybar-E(ybar))**2)-u*4*p*(1-p)
    assert excess<=bound+1.e-11

def binomial(d,p):
    return np.array([comb(d,i)*p**i*(1-p)**(d-i) for i in range(d+1)])

def compare(d,q=.3):
    m=2*q/(1+q*q)
    a,b=binomial(d,(1+m)/2),binomial(d,.5)
    joint=np.stack([a,b])/2
    assert_allclose(joint.sum(),1.)
    actual=fsum(.5*(a-b)**2/(a+b))
    assert 1.+1.e-12>=actual>=1-16/(d*m*m)-1.e-12
    print('d=%3d  true squared cap=%.9f   replacement squared angle=%.12f' %
          (d,q*q/(1+q*q),actual))

if __name__=='__main__':
    for s in (.15,.55,1.,3.):
        for p in (.1,.4,.5,.9):
            circle(s,p)
    print('80 generator, Bochner and weight comparisons, 16 bounded defects')
    for d in [1,4,16,64,128,256]:
        compare(d)


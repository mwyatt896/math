"""Finite checks for the anisotropic SU(2) Wilson stress test.

Checks the root determinant, bridge precision, and scalar and vector Gaussian
constants. No simulation of the four-dimensional continuum is performed.
Run with Python 3, NumPy, SciPy and assertions enabled.
"""
from math import erf, erfc, sqrt, exp, pi, factorial
from fractions import Fraction as F

import numpy as np
from scipy.integrate import quad
from scipy.optimize import brentq
from scipy.special import gammaln

if not __debug__:
    raise RuntimeError("Enable assertions.")

def root():
    rng = np.random.default_rng(407)
    for _ in range(500):
        q = rng.standard_normal((3,4))
        q /= np.linalg.norm(q,axis=1)[:,None]
        u,v,z = q[:,1:]
        t = u@u + v@v
        B = t*np.eye(3) - np.outer(u,u)-np.outer(v,v)
        np.testing.assert_allclose(np.linalg.det(B), t*np.linalg.norm(np.cross(u,v))**2, atol=3e-15)
        energy = 0
        for h in q[:2]:
            w = h[1:]
            diff = 2*np.cross(w, np.cross(w,z)+h[0]*z)
            energy += diff@diff
        assert abs(energy-4*z@B@z)<1e-14
    print("500 SU(2) adjoint-energy and determinant comparisons passed.")

def bridge():
    cnt=0
    for b in (1,2,3,5):
        for n in (3,4,11,20):
            for h in (1,4):
                L=b*(n+h)
                Q=np.diag(np.full(L-1,2.0))-np.diag(np.ones(L-2),1)-np.diag(np.ones(L-2),-1)
                idx=[b-1,2*b-1,n*b-1]
                J=np.linalg.inv(Q)[np.ix_(idx,idx)]
                assert abs(J[1,2]/J[2,2]-2/n)<1e-11
                C=J[:2,:2]-np.outer(J[:2,2],J[2,:2])/J[2,2]
                np.testing.assert_allclose(C, b*np.array([[1-1/n,1-2/n],[1-2/n,2-4/n]]),atol=1e-11)
                assert abs(C[0,1]**2/(C[0,0]*C[1,1])-float(F(n-2,2*(n-1))))<1e-11
                cnt+=1
    print(f"{cnt} conditioned ring inversions passed.")

def H(R):
    # Tail cost E(|Z|-R)_+^2 in shifted, rescaled coordinates
    val=quad(lambda u:u*u*exp(-u-.5*(u/R)**2),0,np.inf,epsabs=1e-12)[0]
    return sqrt(2/pi)*exp(-R*R/2)*val/(R**3)

def clipped(u=.45,lam=.5,R=3):
    p=erf(R/sqrt(2))
    lower=(lam*p*p-u)/(R*R)
    assert lower>.00525
    # Taylor lower bound through odd degree 25 on exp(-x^2/2).
    integral=sum(F((-1)**k*3**(2*k+1),2**k*factorial(k)*(2*k+1)) for k in range(26))
    # Machin formula and alternating series give the upper bound on pi.
    def atan_series(n,length):
        return sum(F((-1)**j,n**(2*j+1)*(2*j+1)) for j in range(length))
    pi_upper=16*atan_series(5,9)-4*atan_series(239,4)
    assert integral>0 and (integral**2/pi_upper-F(45,100))/9>F(525,100000)
    def density(x): return exp(-.5*x*x)/sqrt(2*pi)
    def cdf(x): return .5+.5*erf(x/sqrt(2))
    def predict(x):
        m=sqrt(lam)*x
        s=sqrt(1-lam)
        a=(-R-m)/s
        b=( R-m)/s
        return (m*(cdf(b)-cdf(a))+s*(density(a)-density(b)))/R+1-cdf(b)-cdf(a)
    v=quad(lambda x:density(x)*predict(x)**2,-10,10)[0]
    total=quad(lambda x:density(x)*(x/R)**2,-R,R)[0]+1-p
    assert v-u*total>=lower
    print(f"Clipped witness u=.45: analytical lower {lower:.9f}, quadrature {v-u*total:.9f}.")

def rounding():
    for q in (6*3**3,6*6**3,6*12**3):
        ratio=2*exp(2*(gammaln((q+1)/2)-gammaln(q/2)))/q
        assert 1-1/q < ratio < 1
    print("Scalar excess / [delta/(2 log(1/delta))] in ordered Gaussian limit")
    for m in (12,24,48,96,192):
        delta=exp(-m)
        R=sqrt(2*m)
        t=erfc(R/sqrt(2))
        lo=(delta-t+.5*t*t)/R**2
        r=brentq(lambda x:H(x)-delta/(.25-delta),.25,R)
        hi=delta/(r*r)
        assert 0<lo<delta/(2*m)<hi
        print(f"log(1/delta)={m:3}    [{lo*(2*m)/delta:.7f}, {hi*(2*m)/delta:.7f}]")
    print("All Gaussian limit checks passed.")

if __name__=="__main__":
    root()
    bridge()
    clipped()
    rounding()

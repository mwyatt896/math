"""Scalar Stein identity, parameter inequalities and a latent temperature test."""
from fractions import Fraction as F
from math import exp, tanh, sqrt
from itertools import product
from numpy.polynomial.hermite import hermgauss

def score():
    # Y=aX+wJ, independent standard normal X and fair sign J. D=d/dX.
    # T=wJ+cX has DT=c, testing the sign independently of e=Y-X.
    count=0
    err=0.
    for a,t,w,c in product((.84,1.,1.2),(.02,.4,.95),(.03,.21),(-.09,.14)):
        v=a*a*t+(1-t)
        m=sqrt(t)*w
        def pred(y):
            j=tanh(m*y/v)
            return w*j+c*sqrt(t)*a*(y-m*j)/v
        for j0 in range(-30,31):
            y=j0/7
            jmean=tanh(m*y/v)
            score_y=y-(y-m*jmean)/v
            exi=0.
            eTxi=0.
            for j in (-1.,1.):
                weight=(1+j*jmean)/2
                mx=sqrt(t)*a*(y-m*j)/v
                mz=sqrt(1-t)*(y-m*j)/v
                vx=(1-t)/v
                cxz=-sqrt(t*(1-t))*a/v
                xi=sqrt(t)*((a-1)*mx+w*j)+t*(a-1)*mz/sqrt(1-t)
                cov=c*(sqrt(t)*(a-1)*vx+t*(a-1)/sqrt(1-t)*cxz)
                exi+=weight*xi
                eTxi+=weight*((w*j+c*mx)*xi+cov)
            deriv=(pred(y+1e-5)-pred(y-1e-5))/(2e-5)
            left=deriv+.5*pred(y)*score_y
            right=eTxi+sqrt(t)*c-.5*pred(y)*exi
            err=max(err,abs(left-right),abs(score_y-exi))
            count+=1
    assert err<1e-9
    print("Score and product identities:",count,"error below 1e-9")
    x,weights=hermgauss(64)
    for w in (.2,.1,.05,.025):
        half=0
        for u,p in zip(x*sqrt(2),weights/weights.sum()):
            r=exp(-w*w/2)*(exp(w*u)+exp(-w*u))/2
            half+=p*(sqrt(r)-1)**2
        assert .11<half/w**4<.14
    print("Four symmetric Gaussian mixtures, H^2/shift^4 between .11 and .14")

def powers():
    tests=0
    for d,B,X in [(3,14,F(1,2)),(4,14,F(1,2)),(3,18,F(1))]:
        for x in (F(0),X):
            R=1+x
            H=x+F(3,2)
            gamma=H-2*R
            logn=d*x
            z=logn+2*gamma
            alpha=4*R-F(B+1,2)
            err=3*R-1-F(B,2)
            assert z<=0
            assert 4*R-F(B,2)<0
            assert H+R-F(B+1,2)<=2*gamma
            assert alpha<=gamma
            assert logn+2*alpha<=2*z
            assert 2*logn+2*err<2*z
            assert logn+4*R-B<=2*z
            assert logn+x/2-6<=2*z
            tests+=8
    print("Endpoint power checks:",tests)

def signal():
    for h in (4,16,64,256,1024):
        delta=1/h
        for j in (-1.,1.):
            v=1+delta*j
            for g in (1,3,8):
                hs=2-2*(2*sqrt(v)/(1+v))**(g/2)
                assert 0<hs<g*delta**2
                r=h*h
                bound=r*g*delta**2/(2*(1+delta**2)+r*g*delta**2)
                assert bound>.3
    print("Variance channel:",30,"distances and projection lower bounds")

if __name__ == "__main__":
    score()
    powers()
    signal()

"""Deterministic checks of the Maxwell band formula in DCI. No Wilson samples."""
import numpy as np
from math import pi

def cross(k):
    x,y,z=k
    return np.array([[0.,-z,y],[z,0.,-x],[-y,x,0.]])

def sinc(x):
    return np.sinc(x/pi)

def pairprod(x):
    return np.roll(x,1)*np.roll(x,2)

def profiles(theta,k):
    arg = theta*np.linalg.norm(k)
    a,c = sinc(theta*k/2),np.cos(theta*k/2)
    electric = (-np.expm1(-arg)/arg)*a*pairprod(c)
    magnetic = (1+np.exp(-arg))*.5*c*pairprod(a)
    return electric,magnetic

def amplitude(theta,k,p):
    r,w=np.linalg.norm(k),np.linalg.norm(p)
    e,m=profiles(theta,k)
    f,l=profiles(theta,p)
    return .5*(np.diag(e*l)@cross(p)/w - cross(k)@np.diag(f*m)/r)

def reduced(theta,k,p):
    r,w=np.linalg.norm(k),np.linalg.norm(p)
    D=sinc(theta*p)*pairprod(sinc(theta*k))
    A=-np.expm1(-theta*(r+w))/(theta*(r+w))
    return -(r+w)/(2*r*w)*A*cross(k)@np.diag(D)

def paircheck():
    rng=np.random.default_rng(30001)
    count=0
    for theta in [.25,.875,1.5]:
        for n in np.ndindex(5,5,5):
            n=np.array(n)-2
            xi=2*pi*n/theta
            k=rng.normal(size=3)
            cases=[k,np.array([0.,k[1],k[2]]),xi-np.array([0.,k[1],k[2]])]
            if n.any():
                cases.append(.237*xi)
            for k in cases:
                p=xi-k
                r,w=np.linalg.norm(k),np.linalg.norm(p)
                T=amplitude(theta,k,p)
                J=reduced(theta,k,p)
                assert np.max(abs((-1)**int(n.sum())*T-J))<5e-13
                assert np.max(abs(J-reduced(theta,p,k).T))<5e-13
                assert max(np.linalg.norm(k@J/r),np.linalg.norm(J@p/w))<5e-13
                assert np.max(abs(reduced(2*theta,k,p)-J*np.prod(np.cos(theta*k))
                                  *(1+np.exp(-theta*(r+w)))/2))<5e-13
                count+=1
    return count

def angularcheck():
    # Test angular integral for a single reciprocal vector, weight per color.
    # At the first threshold of theta=1 choose xi=2pi e_3.
    Q=2*pi
    x,w=np.polynomial.legendre.leggauss(96)
    r=.5*Q*(x+1)
    # At the threshold k=r e_3, p=(Q-r)e_3, transverse D_i=sinc(r).
    A=-np.expm1(-Q)/Q
    value=(Q**2*A*A/(8*Q*(2*pi)**3) *
           (Q/2)*np.dot(w,2*r*r*sinc(r)**2)*2*pi)
    assert abs(value-(1-np.exp(-Q))**2/(32*pi*pi))<1e-14
    # The point probe has norm^2 2 for every direction.
    r=.25*(x+1)
    mass=np.dot(w, r**4)*.25/(2*pi*pi)
    assert abs(mass-1/(320*pi*pi))<1e-15
    return mass,value

def thresholdcheck():
    # Right slope of the inner integral in (S5), with the 2pi factor removed.
    # theta=1, phi=2, Q=2pi.  Compare matrix quadrature with the
    # threshold derivative at the collinear configuration.
    Q=2*pi
    z,weights=np.polynomial.legendre.leggauss(80)
    c=(1+z)*Q/2
    f=np.sin(c)*np.sin(2*c)
    der=(2/Q)*np.dot(weights*Q/2,
           f*((Q-c)/c+c/(Q-c)-(5/3)*c*(Q-c)))/2
    assert der>0
    def value(u):
        c=(Q+u*z)/2
        rho=np.sqrt((u*u-Q*Q)*(1-z*z))/2
        result=np.zeros_like(z)
        for j in range(16):
            alpha=2*pi*j/16
            k=np.array([rho*np.cos(alpha),rho*np.sin(alpha),c])
            p=np.array([-k[0],-k[1],Q-k[2]])
            def DD(scale):
                v=sinc(scale*k)
                return sinc(scale*p)*np.roll(v,1,axis=0)*np.roll(v,2,axis=0)
            result+=np.sum((np.sum(k*k,axis=0)-k*k)*DD(1)*DD(2),axis=0)
        return np.dot(weights*Q/2,result)/16
    h=1e-5
    assert abs(value(Q))<1e-12
    approx=(4*value(Q+h)-value(Q+2*h)-3*value(Q))/(2*h)
    assert abs(approx-der)<1e-7
    # Origin shifts on the 2h grid implement the h-invariant projection.
    for n in np.ndindex(4,4,4):
        mask=sum((-1)**int(np.dot(a,n)) for a in np.ndindex(2,2,2))/8
        assert mask==int(all(j%2==0 for j in n))
    return der

if __name__=='__main__':
    print("DCI alias identities, cases:",paircheck())
    print("DCI rest mass to 1 and first threshold jump per color and vector: %.12g %.12g"%angularcheck())
    print("DCI normalized inner derivative at first common threshold: %.10g"%thresholdcheck())

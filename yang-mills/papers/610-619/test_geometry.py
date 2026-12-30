"""Spatial and transverse algebra diagnostics for periodic Wilson time XXVI."""
import numpy as np
from itertools import product
from math import pi
rng=np.random.default_rng(610)
def cross(v):
    x,y,z=v
    return np.array([[0,-z,y],[z,0,-x],[-y,x,0]])
def pol(v):
    return np.linalg.svd(v[None,:],full_matrices=True)[2][1:].T
def profile(v):
    r=np.linalg.norm(v)
    f=-np.expm1(-r)/r
    g=(1+np.exp(-r))/2
    s=np.sinc(v/(2*pi))
    return f*s,g*s.prod()/s, r*f/g
def cols(v,z):
    Av, Bv, hv=profile(v)
    Az, Bz, hz=profile(z)
    c1=np.diag(Av*Bz)@cross(z)/np.linalg.norm(z)
    c2=-cross(v)@np.diag(Az*Bv)/np.linalg.norm(v)
    A=pol(v).T@c1@pol(z)
    B=pol(v).T@c2@pol(z)
    return A,B,hv,hz
maxres=0; ranks=0
for n in product((-1,0,1),repeat=3):
    n=np.array(n)
    j=np.sum(abs(n))
    if j==0:continue
    for l in range(70):
        v=pi*n+rng.normal(0,.39,3)
        z=2*pi*n-v
        A,B,hv,hz=cols(v,z)
        if j==3:
            maxres=max(maxres, np.linalg.norm(A*hz+B*hv))
        else:
            assert np.linalg.matrix_rank(np.stack([A.ravel(),B.ravel()]),tol=1.e-11)==2
            ranks+=1
assert maxres<2.e-13
print("Generic two-column ranks",ranks,"triple cancellation max residual %.3g"%maxres)
W=np.array(list(product((0,1),repeat=3)))
for j,H in enumerate((W[:1],W[[0,-1]],W[W.sum(1)%2==0],W)):
    bad=[]
    for n in product(range(-2,3),repeat=3):
        if n==(0,0,0):continue
        if np.sum((-1)**((H@np.array(n))%2)):
            bad.append(np.dot(n,n))
    assert min(bad)==j+1
print("All four shortest surviving reciprocal lengths passed")
for j in (1,2,3):
    q=np.r_[np.ones(j),np.zeros(3-j)]
    a=pi*np.sqrt(j)
    e=q/np.sqrt(j)
    def inv(v):
        r=np.linalg.norm(v)
        return 2*r/(-np.expm1(-2*r)*np.prod(np.sinc(v/(2*pi))))
    grad=np.array([(inv(pi*q+axis*1.e-5)-inv(pi*q-axis*1.e-5))/2.e-5 for axis in np.eye(3)])
    assert np.dot(grad,e)>0 and np.linalg.norm(grad-e*np.dot(grad,e))<1.e-7
    for rho in (.002,.01,.1):
        w=rng.normal(size=3)
        w-=np.dot(e,w)*e
        w*=rho/np.linalg.norm(w)
        gap=a-np.sqrt(a*a-rho*rho)
        assert abs(np.linalg.norm((a-gap)*e+w)-a)<1.e-11
print("Contact geometry and radial derivatives at three thresholds passed")

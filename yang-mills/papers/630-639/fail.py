"""Finite checks for DCXXXIII. No estimates of the Wilson law."""
from fractions import Fraction as F
import numpy as np

# Kernel identity and positivity with rational z(t).
def product(p,q):
    r=[F(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            r[i+j]+=a*b
    return r
count=0
for m in range(2,13):
    c=F(2*m)
    z0=1-1/c
    p=[F(1)]
    for _ in range(m):
        p=product(p,[1-(c*z0)**2,2*c*c*z0,-c*c])
    assert sum(map(abs,p)) <= (1+16*m*m)**m
    for k in range(-10,11):
        z=z0+F(k,10)/c
        assert sum(v*z**i for i,v in enumerate(p))==(1-F(k,10)**2)**m>=0
        count+=1
print("DCXXXIII rational polynomial checks:",count)

u=np.array([1.,-1.,0.])*np.sqrt(1.5)
v=np.array([1.,1.,-2.])/np.sqrt(2.)
P=np.outer(v,v)/3
A=(np.outer(u,v)+np.outer(v,u))/3
I=np.eye(3)
L=I-np.ones((3,3))/3
def semigroup(Q,t):
    d,w=np.linalg.eigh(Q)
    return (w*np.exp(t*d))@w.T
def ratio(S):
    m=len(S)
    joint=S@S
    B=np.einsum('xy,yz->xzy',S,S)/joint[:,:,None]
    D=np.eye(m)-np.einsum('xzi,xzj,xz->ij',B,B,joint)
    d,w=np.linalg.eigh(np.eye(m)-joint)
    V=w[:,1:]/np.sqrt(d[1:])
    return np.linalg.eigvalsh(V.T@D@V)[0]
count=0
for l in np.arange(11)/10:
    for t in (1.,1.5,2.,4.):
        Q=-2*L-l*P
        assert ratio(semigroup(Q,t))>=1/(1+np.exp(-2*t))-1e-12
        # A full small chain with one probe and a spin
        D=np.diag([1.,-1.])
        R=np.array([[-.5,.5],[.5,-.5]])
        Q0=np.kron(np.eye(2),Q)+np.kron(R,I)
        assert abs(ratio(semigroup(Q0,t))-1/(1+np.exp(-2*t)))<1e-12
        delta=np.exp(-4.)
        Q1=Q0+delta*np.kron(D,A)
        assert abs(np.linalg.eigvalsh(Q1)[-2]+1)<1e-12
        assert np.linalg.norm(semigroup(Q1,t)-semigroup(Q0,t),ord=2)<delta
        # Compare (F3) with exact piecewise propagator at two sign changes
        T=I
        ans=0
        for a,b,s in ((-t,-.8*t,1),(-.8*t,.3*t,-1),(.3*t,t,1)):
            T=T@semigroup(Q+delta*s*A,b-a)
            ans+=s*((np.exp(-l*(t-b))-np.exp(-l*(t-a)))/l if l else b-a)
        corr=u@T@v/3
        assert abs(corr-delta*np.exp(-4*t)*ans)<=2*t*t*delta*delta
        count+=1
print("DCXXXIII semigroup, spin, and path tests:",count)

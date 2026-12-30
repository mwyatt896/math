"""Checks for the two-dimensional cylinder and the central-walk comparison.

The finite group identities use exact rational arithmetic. The class kernels
use spectral truncation and quadrature. They check finite formulas, separate
from the analytic limits in the accompanying text.
"""
from fractions import Fraction as Q
from itertools import permutations, product
from collections import defaultdict
import numpy as np
from scipy.special import ive

if not __debug__:
    raise RuntimeError("Enable assertions")

# A noncommutative test. Class masses are deliberately unequal.
S = tuple(permutations(range(3)))
def mul(a,b):
    return tuple(a[b[i]] for i in range(3))
def inv(a):
    return tuple(a.index(i) for i in range(3))
def total(path):
    r = S[0]
    for x in path:
        r = mul(r,x)
    return r
def mass(a):
    return (1+sum(i==x for i,x in enumerate(a)))**2
def f(a):
    return 3*a[0] - a[2]
for a,b in product(S, repeat=2):
    c=mul(mul(inv(b),a),b)
    assert mul(a,b)==mul(b,c) and mass(a)==mass(c)
for n in (2,3,4):
    w=defaultdict(int)
    joint=defaultdict(int)
    for path in product(S,repeat=n):
        z=total(path)
        p=1
        for x in path:
            p*=mass(x)
        w[z]+=p
        for i,x in enumerate(path):
            joint[z,i,x]+=p
    assert all(joint[z,0,x]==joint[z,i,x] for z in S for x in S for i in range(n))
    for rate in (1,2,5):
        tilt={z:rate if z[0]==0 else 1 for z in S}
        den=sum(w[z]*tilt[z] for z in S)
        ez={z:Q(sum(f(x)*joint[z,0,x] for x in S),w[z]) for z in S}
        mean=sum(ez[z]*w[z]*tilt[z]/den for z in S)
        pred=sum((ez[z]-mean)**2*w[z]*tilt[z]/den for z in S)
        var=sum((f(x)-mean)**2*joint[z,0,x]*tilt[z]/den for x,z in product(S,repeat=2))
        assert pred*n<=rate*var
print("36 group switches and 9 tilted central-walk variance checks passed exactly.")

def cylinder(m,d,b,beta,j,s):
    # Gauss-Chebyshev quadrature of the second kind for SU(2).
    angle=np.pi*np.arange(1,m+1)/(m+1)
    p=2*np.sin(angle)**2/(m+1)
    U=np.sin(np.outer(angle,np.arange(1,m+1)))/np.sin(angle)[:,None]
    assert np.max(abs((U.T*p)@U-np.eye(m)))<1.e-12
    eigen=(ive(np.arange(1,m+1),beta)/ive(1,beta))**d
    q=eigen[1]
    assert np.all(eigen<=q**np.arange(m)+1.e-13)
    def K(n):
        return (U*eigen**n)@U.T
    assert np.min(K(1))>0
    P=2*j+b+2+3  # keep a visible periodic return
    t=np.sum(eigen**P)
    c=np.cos(angle)
    T=K(b)*(c[:,None]-c[None,:])
    def forecast(r):
        left=K(r)*p
        h=left@T@left.T/K(b+2*r)
        w=np.outer(p,p)*K(b+2*r)*K(P-b-2*r)/t
        assert abs(w.sum()-1)<1.e-11
        return h,np.sum(w*h*h)
    H,V=forecast(j)
    _,V1=forecast(j+1)
    delta=V-V1
    n=s+1
    middle=K(b+2*j-2*s)
    return_law=K(P-b-2*j-2)
    A=K(1)[:,None,:]*K(s)[None,:,:]*p/K(n)[:,:,None]
    assert np.max(abs(A.sum(axis=2)-1))<1.e-7
    # Direct conditioning given both pin pairs.
    B=A.reshape(m*m,m)
    l=(np.outer(p,p)*K(n)).ravel()
    w=np.kron(return_law,middle)*np.outer(l,l)/t
    assert abs(w.sum()-1)<1.e-11
    h=B@H@B.T
    u=V-np.sum(w*h*h)
    # Re-evaluate full decrement as variance given outer pins alone.
    outer=(w*h).reshape(m,m,m,m).sum(axis=(1,3))
    outerp=w.reshape(m,m,m,m).sum(axis=(1,3))
    assert abs(np.sum(outer**2/outerp)-V1)<1.e-11
    D=middle.max()/middle.min()
    observed=u/delta
    assert max(0,1-D/n)-1.e-9<=observed<=1+1.e-9
    # Part 4 upper comparison by the fundamental character.
    e=np.outer(p,p)
    h0=c[:,None]-c[None,:]
    hpred=(K(1)*p)@H@(K(1)*p).T
    d0=np.sum(e*(H*H-hpred*hpred))
    fraction=(1-q*q)*np.sum(e*H*h0)**2/(d0*np.sum(e*h0*h0))
    Ubound=D*(return_law.max()/return_law.min())*(1-q**(2*n-2)*(1-q*q)/(1-q**(2*n))*fraction)
    assert observed<=Ubound+1.e-8
    return observed

checks=0
for d,b,beta in [(4,3,12.0),(6,5,25.0),(8,4,29.0)]:
    for j,s in [(3,1),(4,2),(5,3),(6,6),(8,1),(9,5)]:
        a=cylinder(18,d,b,beta,j,s)
        c=cylinder(24,d,b,beta,j,s)
        assert abs(a-c)<1.e-8
        checks+=1
print(checks,"SU(2) periodic cylinder band tests at each of two quadrature sizes passed.")
# Decay of the limiting error in the observed fraction, first eigenmode.
for b in (20,100,1000,10000):
    d=b
    beta=b*d
    q=(ive(2,beta)/ive(1,beta))**d
    assert abs(-b*np.log(q)-1.5)<2/b**2+6*np.finfo(float).eps*beta
    for s in (1,2,5,int(np.sqrt(b))):
        n=s+1
        explained=q**(2*n-2)*(1-q*q)/(1-q**(2*n))
        assert 0 < explained <=1/n+1.e-10
        assert 1/n-explained < 4/b
print("16 fixed and growing band asymptotic coefficient checks passed.")

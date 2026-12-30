"""Checks of finite identities in Wilson XVIII. Run python3 -B verify.py."""
from fractions import Fraction as Q
from itertools import product
from math import log,sqrt
import numpy as np
from numpy.testing import assert_allclose as close
rng=np.random.default_rng(514523)
count=0
for s in range(1,23):
    for j in range(5*s):
        b=Q(2*j+1,2)
        t=b/s
        for plane,c in ((0,((1+t)**2,-t*(1+t))),(-s,(1-(1+t)**2,t*(1+t)))):
            for p in range(3):
                def val(x):
                    return x**p-(2*plane-x)**p
                assert c[0]*val(b)+c[1]*val(b+s)==0
            count+=1
print("Reflected lines through degree two:", count)
# Exponents are affine in log_h r. Worst beta=h^14, radii endpoints suffice.
count=0
for r in (Q(1),Q(2)):
    b=Q(14); H=Q(3,2); M=5*r/3; g=H-2*r
    errors=[H+3*r/2-b/2,H+3*r+M-b,H+5*r-3*M-b/2,H+3*r-M-b/2,
            H+4*r-b,H+3*r-3*M,Q(5,2)-b/2]
    assert max(errors)<=g and M<Q(7,2)
    assert max(3-b,1+3*r-b,1-b)<=2*g
    for m in range(2,51):
        Y=(1-b)*(m-1)/2+(2-b/2 if m==2 else 0)
        assert Y<=(m+1)*g
        S=3-(b+1)*Q(m-1,2)+(r-b/2 if m==2 else 0)
        assert S<=(m+1)*g
        count+=2
print("Higher derivative power tests:",count)
count=0
for n in range(2,48):
    for x in [0,.11,.46,.83,.95,.9995,1.]:
        v=[0]+[(x**(j-1)+x**(n-j-1))/(1+x**(n-2)) for j in range(1,n)]
        z=np.fft.fft(v).real[:n//2+1]
        close(z[0],2*sum(x**k for k in range(n-1))/(1+x**(n-2)),atol=1e-11)
        assert np.max(np.diff(z))<1e-11
        count+=1
print("Spatial inverse moments and ordered spectra:",count)
# Bridge and one-bit bounds by direct summation on reversible chains.
count=0
for k in (3,5,9,17):
    for _ in range(12):
        W=rng.lognormal(0,2,(k,k))
        S=W@W.T
        p=S.sum(axis=1); K=S/p[:,None]; p=p/p.sum()
        f=rng.normal(size=k)*rng.lognormal(0,2,k)
        f=f-p@f; V=p@(f*f); w=f*np.abs(f)
        cost=np.abs(w[:,None]-w[None,:])/2
        star=p@cost@p
        for a in (1,2,4,7):
            P=np.linalg.matrix_power(K,a)
            J=p[:,None]*(P@P); C=f@J@f
            d=np.sum(J*cost); D=star-d
            eta=d/star
            assert eta**2/8-1e-10 <=1-C/V<=2*eta+1e-10
            if D>0:
                u=2+log(4*V/D)
                assert C<=D*(u+log(2*u))+1e-10*V
            else:
                assert C<1e-10*V
            g=np.linalg.solve(np.eye(k)+P@P,P@f)
            num=P.T@np.diag(p*f)@P
            optimal=((num*num)/J).sum()
            linear=np.sum(J*(g[:,None]+g[None,:])**2)
            close(linear,2*(p*g)@(P@f),rtol=1e-7,atol=1e-8*V)
            assert C-1e-9*V<=linear<=optimal+1e-9*V
            count+=1
print("Two-slice bridge and threshold laws:",count)
# Test distributed changes of partial products on SU(2) unit quaternions.
def mul(a,b):
    return np.r_[a[0]*b[0]-a[1:]@b[1:], a[0]*b[1:]+b[0]*a[1:]+np.cross(a[1:],b[1:])]
def inv(a):
    return a*np.array([1,-1,-1,-1])
def unit(n):
    x=rng.normal(size=n)
    return x/np.linalg.norm(x)
def rot(u,t):
    return np.r_[np.cos(t),u*np.sin(t)]
def word(v):
    a=np.array([1.,0,0,0])
    for b in v: a=mul(a,b)
    return a
for _ in range(128):
    u=unit(3); v=unit(3); n=int(rng.integers(2,18))
    U=[unit(4) for j in range(n)]
    g=[word([])]
    for a in U: g.append(mul(g[-1],a))
    t=rng.uniform(-4,4)
    steps=[mul(mul(inv(g[j]),rot(u,t/n)),g[j+1]) for j in range(n)]
    close(word(steps),mul(rot(u,t),g[n]),rtol=1e-11,atol=1e-11)
    # linear coefficient in the second variation is a real triple trace
    U0=np.r_[0,u]; V0=np.r_[0,v]
    for k in range(3):
        f=[U0,U0]
        f.insert(k,V0)
        assert abs(word(f)[0])<1e-13
print("SU(2) prefix rotations and same-color triples:",128,384)
# Density ratio and posterior reconstruction.
count=0
for n in (2,3,4):
    for eps in (.2,.05,.001):
        for _ in range(10):
            probs=rng.dirichlet(np.ones(5))
            y=rng.normal(size=5); y/=sqrt(probs@(y*y))
            a=rng.dirichlet(np.full(4,.4),size=(5,n))
            ap=a*(1+rng.uniform(-1,1,a.shape)*eps/(4*n))
            def joint(z):
                return np.stack([np.prod(z[:,np.arange(n),j],axis=1)
                                 for j in product(range(4),repeat=n)],axis=1)
            p,q=joint(a),joint(ap)
            assert np.max(abs(q/p-1))<=eps
            err=(probs*y)@q/(probs@q)-(probs*y)@p/(probs@p)
            assert (probs@p)@(err*err) <= (2*eps/(1-eps))**2
            count+=1
print("Product posterior reweighting tests:",count)

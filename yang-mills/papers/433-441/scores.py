"""Checks for CDXXXV. Numerical quadratures and exact slice incidence counts.
No claim of a continuum bound. Uses NumPy and SciPy.
"""
from itertools import product
import numpy as np
from scipy.special import ive
if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

def near(a,b,tol=3e-10):
    assert abs(a-b)<=tol*(1+abs(a)+abs(b)),(a,b)

# Condition all but two coplaquette U(1) links. Each has five private
# staples and the shared plaquette. Test an arbitrary earlier coordinate.
t=np.arange(160)*2*np.pi/160
x,y=t[:,None],t[None,:]
rng=np.random.default_rng(433)
for idx in range(36):
    p,q=rng.uniform(0,2*np.pi,(2,5))
    a=x-y+rng.uniform(0,2*np.pi)
    S=-np.cos(a)-sum(np.cos(x+j) for j in p)-sum(np.cos(y+j) for j in q)
    sx=np.sin(a)+sum(np.sin(x+j) for j in p)
    sy=-np.sin(a)+sum(np.sin(y+j) for j in q)
    sxx=np.cos(a)+sum(np.cos(x+j) for j in p)
    syy=np.cos(a)+sum(np.cos(y+j) for j in q)
    sxy=-np.cos(a)
    beta=[.05,.8,2.5,6][idx%4]
    law=np.exp(-beta*(S-S.min()));law/=law.sum()
    def E(v):return (v*law).sum()
    H=np.cos(x+2*y)+np.sin(2*x-y)
    dx=-np.sin(x+2*y)+2*np.cos(2*x-y)
    dy=-2*np.sin(x+2*y)-np.cos(2*x-y)
    for X,Y in ((.8,np.sin(x)+.3*np.cos(3*x)),
                (E(dx),((law*dy).sum(1)/law.sum(1))[:,None])):
        Z=beta*(X*sx+Y*sy)
        near(E(Z),0)
        near(E(H*Z),E(dx*X+dy*Y))
        near(E(Z*Z),beta*E(sxx*X*X+2*X*Y*sxy+syy*Y*Y))
        assert E(Z*Z)<=7*beta*E(X*X+Y*Y)+1e-10
    D=E(X*X+Y*Y)
    near(D,E(H*Z))
    assert D<=7*beta*E((H-E(H))**2)+1e-10
print('36 conditional two-link tests, 72 directional identities passed.')

# A cyclic choice can invalidate the score covariance formula even
# with no interaction. Each coefficient omits its own link.
law=np.exp(np.cos(x)+np.cos(y));law/=law.sum()
v=E(np.sin(x)**2)
Z=2*np.sin(x)*np.sin(y)
near(E(Z**2)-E(np.cos(x)*np.sin(y)**2+np.cos(y)*np.sin(x)**2),2*v*v)
assert v>0
print('Cyclic direction counterexample passed.')

for n in (4,5,6,7):
    # Each link of two separated temporal boundaries counts 18
    # contributions to the directional Hessian estimate.
    idxs={}; vol=list(product(range(n),repeat=4))
    def shift(g,i):return tuple((v+(i==j))%n for j,v in enumerate(g))
    for g in vol:
        for i in range(3):
            for j in range(i+1,4):
                face=[(g,i),(shift(g,i),j),(shift(g,j),i),(g,j)]
                F=[e for e in face if e[0][3] in (0,2) and e[1]!=3]
                for e in F:idxs[e]=idxs.get(e,0)+len(F)
    assert len(idxs)==6*n**3 and set(idxs.values())=={18}
print('Full 4D boundary incidence checks passed for periods 4,5,6,7.')

# U(1) central convolution on a circle. The interior insertion uses
# a finite inverse multiplier. K^3 below means kernel composition.
x1=t
k=np.exp(1.3*(np.cos(x-y)-1))
k3=k@k@k/(len(t)**2)
for n in range(2,8):
    h=np.cos(t)+n**(-1.5)*np.cos(n*t)
    a=np.cos(t)/ive(1,1.3)+n**(-1.5)*np.cos(n*t)/ive(n,1.3)
    b=np.full(t.shape,1/ive(0,1.3))
    G=a[:,None]*b[None,:]/k
    pred=(k@(k*G)@k)/(len(t)**2)/k3
    assert np.max(np.abs(pred-h[:,None]/k3))<1e-7
print('Six finite Fourier inverse insertion checks passed.')

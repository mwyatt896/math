"""Finite nonabelian check of the local exchange and centered test."""
from itertools import product, permutations
from random import Random
from math import exp, log
import numpy as np

S=tuple(permutations(range(3)))
idx={g:i for i,g in enumerate(S)}
def mul(g,h):
    return tuple(g[i] for i in h)
def inv(g):
    return tuple(g.index(i) for i in range(3))
def V(g,h):
    return 1-sum(i==j for i,j in zip(g,h))/3
def swap(x,y,z):
    return mul(mul(y,inv(x)),z)
for x,y,z in product(S,repeat=3):
    a=swap(x,y,z)
    assert swap(a,z,y)==x
    assert abs(V(a,y)+V(a,z)-V(x,y)-V(x,z))<1e-14

rng=Random(433)
def link(beta):
    y,z,*s=[rng.choice(S) for _ in range(6)]
    E=np.array([sum(V(x,k) for k in [y,z]+s) for x in S])
    mu=np.exp(-beta*E)
    mu/=sum(mu)
    moves=np.array([[idx[swap(x,u,v)] for x in S] for u,v in [(y,z),(z,y)]])
    prob=np.minimum(1,np.exp(beta*(E-E[moves])))
    assert np.all(prob>=np.exp(-16*beta*E)-1.e-15)
    R=sum(np.diag(a)@(np.eye(6)-np.eye(6)[i]) for i,a in zip(moves,prob))/2
    assert np.max(abs(mu@R))<1.e-12
    assert np.max(abs(mu[:,None]*R-R.T*mu[None,:]))<1.e-12
    return mu,moves,prob,R,E
for beta in (.05,.2,1.,5.):
    for turn in range(30):
        p,i,a,P,U=link(beta)
        q,j,b,Q,W=link(beta)
        h=np.array([rng.random()+1j*rng.random() for _ in range(36)]).reshape(6,6)
        h-=p@h@q
        z=P@h
        w=h@Q.T
        assert abs(p@(z+w)@q)<1.e-11
        D=acc=M=double=0
        weights=[]
        for ix,ax in zip(i,a):
            dh=abs(h[ix,:]-h)**2
            D+=p@dh@q/2
            acc+=(p*ax)@dh@q/2
            weights.append(dh)
        for jx,bx in zip(j,b):
            dh=abs(h[:,jx]-h)**2
            D+=p@dh@q/2
            acc+=p@dh@(q*bx)/2
            weights.append(dh)
            for ix,ax in zip(i,a):
                d2=abs(h[ix,:][:,jx]-h[:,jx]-h[ix,:]+h)**2
                M+=p@d2@q/2
                double+=(p*ax)@d2@(q*bx)/16
        assert abs(p@(z.conj()*w)@q-double)<1.e-11
        assert abs(p@(h.conj()*(z+w))@q-acc/2)<1.e-11
        assert p@(abs(h)**2)@q>=acc**2/(4*acc+M)-1.e-12
        density=2*np.asarray(weights)/D
        J=sum(p@(r*np.log(np.maximum(1.e-299,r)))@q for r in density)/4
        assert J>=-1.e-12
        # Use the actual moment for the conditional product. G1 is an
        # unconditional statement and is not assumed on a fixed exterior.
        t=.5
        mg=(p@np.exp(t*beta*U/2)+q@np.exp(t*beta*W/2))/2
        assert acc>=D*exp(-32*(J+log(mg))/t)-1.e-12
print('216 nonabelian switches, 120 paired conditional exchange tests passed.')

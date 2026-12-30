"""All states of small rings, all threshold intervals on small martingale trees."""
from itertools import product
from math import ceil,log,e
import numpy as np
from scipy.special import gammaincc
rng=np.random.default_rng(450)
eq=np.testing.assert_allclose
n,P,k=3,10,2
R=P//2-k
paths=np.array(list(product(range(n),repeat=P)),dtype=np.int16)
def pred(w,y,key):
    tot=np.bincount(key,weights=w)
    vals=np.bincount(key,weights=w*y.real)+1j*np.bincount(key,weights=w*y.imag)
    return (vals/tot)[key]
for _ in range(12):
    m=rng.uniform(.05,1,(n,n))
    K=m@m.T+.3*np.eye(n)
    p=np.prod(K[paths,np.roll(paths,-1,axis=1)],axis=1); p/=p.sum()
    F=rng.uniform(-1,1,(n,n))+1j*rng.uniform(-1,1,(n,n))
    F/=np.maximum(1,abs(F))
    G=F[paths[:,0],paths[:,1]]-F[paths[:,1],paths[:,2]]
    Gref=F[paths[:,-2*k],paths[:,-2*k-1]]-F[paths[:,-2*k-1],paths[:,-2*k-2]]
    H=pred(p,G,paths[:,R])
    d=(np.sum(p*G.conj()*Gref)-p@abs(H)**2).real
    eq(pred(p,Gref,paths[:,R]),H,atol=1e-12)
    v={}
    for i in range(1,2*k):
        h=pred(p,G,n*paths[:,R]+paths[:,-i])-H
        v[i]=p@abs(h)**2
        eq(p@(h.conj()*Gref),d,atol=5e-13)
        if i>=k:
            assert d*d<=v[i]*v[2*k-i]+1e-12 and v[i]<=d+1e-12
    eq(v[k],d,atol=1.e-12)
print('B1: 12 complete rings of 59049 paths passed with complex observations.')
hits=0
for trial in range(72):
    height=5; n=2**height
    prob=rng.random(n); prob/=prob.sum()
    group=np.arange(n)//(n//2)
    y=(2*group-1.)+rng.uniform(-.2,.2,n)*(1 if trial%2==0 else 1e-6)
    y-=prob@y
    v=prob@(y*y)
    hist=np.array([pred(prob,y,np.arange(n)//(2**j)).real for j in range(height)])
    end=hist[-1]; delta=(prob@(y-end)**2)/v
    err=1.e-6
    pert=hist+rng.uniform(-err,err,size=hist.shape)
    alpha=0.; changes=0.; tag=0.
    for sign in (-1,1):
        vals=np.unique(np.r_[0,np.maximum(0,sign*pert.ravel())])
        for lo,hi in zip(vals,vals[1:]):
            t=(lo+hi)/2
            labels=sign*pert>t
            a=labels[0]; pa=prob@a
            mass=pa*(1-pa)
            flip=prob@np.any(labels!=a,axis=0)
            alpha+=(hi**2-lo**2)*mass
            changes+=(hi**2-lo**2)*flip
            if flip<=.5*mass:
                tag=max(tag,np.min(abs(labels@(prob*y))))
            rule=np.array([pred(prob,a.astype(float),np.arange(n)//(2**j)).real>=.5 for j in range(height)])
            assert prob@np.any(rule!=a,axis=0)<=2*(prob@(rule[-1]!=a))+1.e-11
    assert alpha>=v/4-4*err and changes<=16*v*np.sqrt(delta)+8*err
    if delta<=(.5/1024)**2:
        assert tag>=v/512
        hits+=1
assert hits==36
print('B2-B3: 72 weighted trees, including 36 small-loss cases. All threshold intervals tested.')
for beta in (.001,.1,1,16,120):
    for n in (1,4,128):
        for b in (1,21,10000):
            L=ceil(2*(e-1)*beta+log(2*n*(b+1)))
            assert 1.-gammaincc(L+1,2*beta)**(2*n)<=1./(b+1)+1.e-12
            t=beta*(1+np.cos(rng.uniform(0,2*np.pi,(64,2*n))))
            weights=np.exp(t.sum(axis=1)-t.sum(axis=1).max())
            approx=weights*gammaincc(L+1,t).prod(axis=1)
            signal=rng.uniform(-2,2,len(weights))
            assert abs(weights@signal/weights.sum()-approx@signal/approx.sum())<=4./(b+1)+1.e-12
print('45 positive truncation tests passed.')


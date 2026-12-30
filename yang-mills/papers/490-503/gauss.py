"""Gaussian Maxwell calculations for (G1)-(G9), finite checks only."""
import numpy as np
from itertools import product

rng = np.random.default_rng(490495)
def equal(a,b):
    np.testing.assert_allclose(a,b,rtol=1.e-9,atol=1.e-11)

def rate(k):
    return 2*np.arcsinh(np.linalg.norm(np.expm1(1j*k),axis=-1)/2)

checks = 0
for h in (2,3,4,5,7,8):
    m=np.array(list(product(range(h),repeat=3)))
    for kap in [*rng.uniform(-np.pi,np.pi,(8,3)),np.array([.01,0,0])]:
        k=(kap+2*np.pi*m)/h
        q=np.expm1(1j*k)
        qc=np.expm1(1j*kap)
        line=np.exp(1j*k[:,:,None]*np.arange(h)).sum(axis=2)
        equal(line*q,np.broadcast_to(qc,q.shape))
        proj=np.eye(3)-np.outer(qc,qc.conj())/(qc.conj()@qc)
        transverse=np.eye(3)-q[:,:,None]*q[:,None,:].conj()/(abs(q)**2).sum(axis=1)[:,None,None]
        reduced=(proj*line[0])@transverse[0]
        singular=np.linalg.svd(reduced,compute_uv=False)
        assert singular[1]>=2*h/np.pi-1.e-12 and singular[2]<1.e-11
        inv=np.linalg.pinv(reduced,rcond=1.e-12)
        equal(inv@reduced,transverse[0])
        w=rate(k)
        tau=1/(2*np.sinh(w))
        equal(2*np.cosh(w),2+(abs(q)**2).sum(axis=1))
        equal(tau*(2*np.cosh(w)-2*np.exp(-w)),np.ones_like(w))
        # Direct recovery from one low component and aggregate alias covariance.
        lin=(inv@proj)[None,:,:]*line[:,None,:]
        block=lin@transverse@lin.conj().transpose(0,2,1)
        equal(block[0],transverse[0])
        for u in (0,1,2):
            cov=np.einsum("i,ijk->jk",tau[1:]*np.exp(-u*h*w[1:]),block[1:])
            assert np.linalg.norm(cov,2)<3*h*h*np.exp(-u)
        checks+=1

def corr(ws,ts):
    return np.exp(-np.abs(ts[:,None]-ts[None,:])[...,None]*ws)
count=0
for h in (2,3,4,6,8,12,16):
    for ratio in (30,100):
        N=ratio*h*h
        k=np.array([(2*np.pi/N+2*np.pi*a/h,0,2*np.pi*b/h)
                    for a,b in product(range(h), repeat=2)])
        w=rate(k)
        tau=1/(2*np.sinh(w))
        for r in (1,2,5,9):
            t=np.arange(r)*h
            cov=corr(w,t)@tau
            noise=corr(w[1:],t)@tau[1:]
            assert np.linalg.eigvalsh(noise)[0]>.02*h*h
            # Regression using every observed time. Compare to both lower bounds.
            vec=tau[0]*np.exp(-w[0]*t)
            wt=np.linalg.solve(cov,vec)
            err=tau[0]-wt@vec
            assert err>1/(1/tau[0]+r/(.02*h*h))-1.e-11
            angle=(np.arange(8192)+.5)*2*np.pi/8192
            a=np.exp(-h*w[0])
            Q=tau[0]*(1-a*a)/((1-a)**2+4*a*np.sin(angle/2)**2)
            assert err>=np.mean(Q*.02*h*h/(Q+.02*h*h))-1.e-10
            assert .01<err/max(h**1.5,h*h/r)<2
            b=max(int(np.ceil(h**1.5)),int(np.ceil(h*h/r)),int(t[-1])+1)
            cross=np.exp(-np.abs(b+t[None,:]-t[:,None])[...,None]*w)@tau
            rho=wt@cross@wt/(tau[0]-err)
            assert 0<rho<1 and 1-rho<=10*b/N
            assert np.arccos(rho)/np.pi<=2*np.sqrt(b/N)
            count+=1

angles=tensors=0
for _ in range(50):
    w=np.exp(rng.uniform(-9,2,3))
    s,b=np.exp(rng.uniform(-3,6,2))
    if s<b: s,b=b,s
    theta=np.arccos(np.exp(-s*w))
    n=np.ceil(2*np.sqrt(s/b))
    assert np.min(np.cos(theta/n)-np.exp(-b*w))>=-2.e-14
    angles+=1
    U=np.linalg.qr(rng.normal(size=(3,3)))[0]
    root=np.diag(np.sqrt(np.minimum(.9,s*w)))
    M=np.eye(3)-root@U@np.diag(rng.random(3))@U.T@root
    X=Y=np.eye(1)
    for degree in range(1,4):
        X=np.kron(X,M)
        Y=np.kron(Y,np.diag(np.exp(-s*w)))
        assert np.linalg.eigvalsh(4*(np.eye(len(X))-Y)-(np.eye(len(X))-X))[0]>-1.e-10
        tensors+=1
print("Maxwell alias checks:",checks,"transverse smoothing cases:",count)
print("Angular subdivisions:",angles,"tensor comparisons:",tensors)


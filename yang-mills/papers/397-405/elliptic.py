"""Check the elliptic obstruction and a triangular density correction.

All integrals on the circle use normalized periodic quadrature. Sign models
are exact finite laws up to floating point rounding. Requires Python and NumPy.
"""
import os
for name in ('OPENBLAS_NUM_THREADS','MKL_NUM_THREADS','OMP_NUM_THREADS'):
    os.environ[name]='1'
from itertools import product
import numpy as np
from numpy.testing import assert_allclose as close

if not __debug__:
    raise RuntimeError('Enable assertions for the checks.')


def circle(p,k):
    x=np.arange(4096)*(2*np.pi/4096)
    z=np.sin(k*x)
    # Integral over y by a second quadrature on a single period.
    y=np.sin(np.arange(96)*(2*np.pi/96))
    joint=1.+p*z[:,None]*y
    score=(p*k*np.cos(k*x))[:,None]*y/joint
    close((joint*score).mean(axis=1),0.,atol=3.e-13)
    V=(joint*score**2).mean(axis=1)
    price=np.mean(V*np.cos(x)**2)
    test=price/(price+.5)
    lb=(p*k)**2/(4+(p*k)**2)
    assert lb<=test+1.e-12
    direct=((1./joint).mean(axis=1)-1).max()
    close(direct,1./np.sqrt(1-p*p)-1.,atol=1.e-12)
    # The rank-one term has norm p/2. Check directly on a small unaliased grid.
    h=np.sin(np.arange(97)*(2*np.pi*k/97))
    M=1.+p*np.outer(h,h)
    close(np.linalg.eigvalsh(M/97)[-2]**2,p*p/4,atol=1.e-12)
    print(f'k={k:3d}  true={p*p/4:.7f}  elliptic test={test:.7f}  density cap={direct/(1+direct):.7f}')


def sign_chain(p,t,d):
    signs=np.array(list(product((-1.,1.),repeat=d)))
    m=2**d
    prior=np.prod(1+t*signs[:,1:]*signs[:,:-1],axis=1)/m
    P=prior[None,:]*np.prod(1+p*signs[:,None,:]*signs[None,:,:],axis=-1)/m
    close(P.sum(),1.)
    px=P.sum(axis=1)
    rho2=np.linalg.svd(P/np.sqrt(np.outer(px,prior)),compute_uv=False)[1]**2
    beta=p*p/(1-p*p)
    kappa=2*p*p*abs(t)/((1-p)**2*(1-abs(t)))
    cap=(beta+kappa)/(1+beta)
    # Prefix posteriors, each repeated on all full configurations extending it.
    post=[]
    for i in range(d+1):
        J=P.reshape(2**i,-1,m).sum(axis=1)
        post.append(np.repeat(J/J.sum(axis=1,keepdims=True),2**(d-i),axis=0))
    # Basis for the martingale subspaces in L^2(px).
    basis=[]
    predicted=[]
    indexes=[]
    innovations=[]
    for i in range(d):
        r=post[i+1]/post[i]
        mu=post[i]@signs[:,i]
        close(r,(1+p*np.outer(signs[:,i],signs[:,i]))/(1+p*signs[:,i]*mu)[:,None],atol=2.e-13)
        close((post[i+1]*(1/r-1)**2).sum(axis=1),beta*(1-mu**2),atol=2.e-13)
        for j in range(i+1,d):
            shift=((post[j+1]-post[j])/r).sum(axis=1)
            xi=signs[:,i]
            xj=signs[:,j]
            cov=post[j]@(xi*xj)-(post[j]@xi)*(post[j]@xj)
            close(shift,-beta*xi*xj*(1+p*xi*mu)*cov/(1+p*xj*(post[j]@xj)),atol=2.e-13)
            assert np.max(abs(cov))<=abs(t)**(j-i)+2.e-13
            assert np.max(abs(shift))<=p*p*abs(t)**(j-i)/(1-p)**2+2.e-13
        for h in range(2**i):
            mask=np.arange(m)//(2**(d-i))==h
            f=mask*(signs[:,i]-px[mask]@signs[mask,i]/px[mask].sum())
            f/=np.sqrt(px@(f*f))
            coeff=np.sqrt(px@(mask*(signs[:,i]-p*mu)**2))
            H=(mask*p/coeff)[:,None]*(signs[None,:,i]-mu[:,None])
            # Test the local conditional projection on each prefix fibre.
            inn=P*(f[:,None]-H)
            close(inn.reshape(2**i,-1,m).sum(axis=1),0.,atol=1.e-13)
            predicted.append(H)
            indexes.append(i)
            z=f[:,None]/r
            close((P*z).sum(axis=0),0.,atol=1.e-13)
            basis.append(f)
            innovations.append(z)
    U=np.array(basis).T
    R=np.array(innovations)
    close(U.T@(px[:,None]*U),np.eye(m-1),atol=1.e-13)
    gram=(R.reshape(m-1,-1)*P.ravel())@R.reshape(m-1,-1).T
    close(gram,np.diag(gram.diagonal()),atol=1.e-13)
    assert gram.diagonal().max()<=1+beta+1.e-13
    A=U.T@(P*R).sum(axis=2).T-np.eye(m-1)
    close(np.triu(A),0.,atol=1.e-13)
    assert np.linalg.eigvalsh(A+A.T)[0]>=-kappa-1.e-13
    T=np.eye(m-1)+A
    cost=(T.T@T)/np.sqrt(np.outer(gram.diagonal(),gram.diagonal()))
    certificate=1-np.linalg.eigvalsh(cost)[0]
    assert rho2<=certificate+2.e-13 and certificate<=cap+2.e-13
    # Local prediction without reciprocal weights. Within one level the
    # chosen basis has disjoint prefixes. Across levels test block angles.
    pred=np.array(predicted).reshape(m-1,-1)
    gram2=(pred*P.ravel())@pred.T
    level=np.array(indexes)
    sd=np.sqrt(gram2.diagonal())
    assert sd.max()<=p+2.e-13
    corr=gram2/np.outer(sd,sd)
    for i in range(d):
        for j in range(i+1,d):
            block=corr[np.ix_(level==i,level==j)]
            assert np.linalg.svd(block,compute_uv=False)[0]<=abs(t)**(j-i)+2.e-13
    posterior=np.linalg.eigvalsh(gram2)[-1]
    pcap=p*p*(1+abs(t))/(1-abs(t))
    assert rho2<=posterior+2.e-13 and posterior<=pcap+2.e-13
    if d==6:
        print(f'posterior Gram={posterior:.7f}  dimension-free cap={pcap:.7f}')
        print(f'p={p:.2f} t={t:.2f} d={d} true={rho2:.7f} triangular={certificate:.7f} uniform={cap:.7f}')


if __name__=='__main__':
    for k in [2,8,32,128]:
        circle(.25,k)
    for t in [0.,.5,-.5]:
        for d in range(1,7):
            sign_chain(.25,t,d)
    print('All 4 circle and 18 prefix-posterior checks passed.')

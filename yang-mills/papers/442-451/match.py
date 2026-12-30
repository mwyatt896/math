"""Check C1, C2 with common far pins, asymmetric labels and exact finite mixtures."""
import numpy as np
from scipy.special import softmax
rng=np.random.default_rng(1812442)
def div(p,q):
    return np.sum(p*np.log(p/q))
for testcase in range(120):
    beta=rng.uniform(.1,3)
    nr,n,ny,nh=4,6,5,3
    mass=softmax(rng.normal(size=nr))
    accum=np.zeros(8)
    for mr in mass:
        mu=softmax(rng.normal(size=n))
        label=np.arange(n)<rng.integers(1,n)
        p=mu[label].sum()
        # Action on output and hidden links, with a common terminal tilt.
        x=rng.uniform(-1,1,(n,3))
        W=rng.uniform(-1,1,(ny,nh,3))
        S=rng.normal(size=(ny,nh))[None,:,:]-np.einsum("ik,uvk->iuv",x,W)
        prob=softmax(-beta*S,axis=(1,2))
        m=np.einsum('iuv,uvk->ik',prob,W)
        P=prob.sum(axis=2)
        w=label*mu/p
        v=(1-label)*mu/(1-p)
        q1=w@P
        q0=v@P
        h=np.sqrt(q1*q0).sum()
        risk=np.minimum(p*q1,(1-p)*q0).sum()
        sq=p*(1-p)*np.sum(q1*q0/(p*q1+(1-p)*q0))
        assert risk+1.e-11>=sq and sq+1.e-11>=p*(1-p)*h*h
        a=bound=mean=0.
        for i,j in zip(*np.where(w[:,None]*v[None,:]>0)):
            t=w[i]*v[j]
            assert abs(beta*(x[i]-x[j])@(m[i]-m[j])-div(prob[i],prob[j])-div(prob[j],prob[i]))<1.e-10
            # Haar-preserving bijection on the hidden fiber fixing the output.
            perm=np.array([rng.permutation(nh) for _ in range(ny)])
            pull=lambda mat: np.take_along_axis(mat,perm,axis=1)
            pi,pj=prob[i],pull(prob[j])
            cost=beta*np.sum((pi-pj)*(pull(S[j])-S[i]))
            assert abs(cost-div(pi,pj)-div(pj,pi))<1.e-10
            affinity=np.sqrt(P[i]*P[j]).sum()
            assert affinity+1.e-11>=np.exp(-cost/4)
            a+=t*affinity
            bound+=t*np.exp(-cost/4)
            mean+=t*cost
        ar=p*(1-p)
        accum+=mr*np.array([ar,risk,sq,ar*h*h,ar*h,ar*a,ar*bound,ar*mean])
    _,risk,sq,h2,h,a,bound,mean=accum/accum[0]
    assert np.all(np.diff([risk,sq,h2,h*h,a*a,bound**2,np.exp(-mean/2)])<=1.e-10)
print("C1-C2: 120 four-pin mixtures, identity costs and output-preserving permutations passed.")


# C3. Conditional likelihood is relative to the reference probability dz.
def flow(mu,dz,L,A,rounds,m=0):
    eq=np.testing.assert_allclose
    eq(L@dz,np.ones(len(mu)),atol=1.e-12)
    a=L*A
    b=L*(1-A)
    H=L.max()
    psi=dz@np.minimum(mu@a,mu@b)
    aa,bb=a.copy(),b.copy()
    matched=0.
    for i in range(rounds):
        err=dz@np.minimum(mu@a,mu@b)
        eq(psi-matched,err,atol=3.e-12)
        if m:
            eq(err,.5*(1-1/(2*m))**i,atol=3.e-12)
        x=min(1/(2*H),1/(i+1))
        assert err<=H/(i+2*H)+1.e-12 and err<=H*x*(1-x)**i+1.e-12
        if m and i<=2*m-1:
            eq(err,H*x*(1-x)**i,atol=1.e-12)
        r=mu@aa
        s=mu@bb
        assert dz@np.minimum(r,s)<=.5**(i+1)+1.e-12
        den=np.where((r+s)>0,r+s,1.)
        aa*=r/den
        bb*=s/den
        J=np.minimum(a[:,None,:],b[None,:,:])
        loss_a=np.einsum('ijk,j->ik',J,mu)
        loss_b=np.einsum('ijk,i->jk',J,mu)
        loss=mu@loss_a@dz
        assert loss+1.e-12>=err*err/H
        matched+=loss
        a-=loss_a
        b-=loss_b
        assert min(a.min(),b.min())>=-1.e-12
        a=np.maximum(0,a)
        b=np.maximum(0,b)
for _ in range(64):
    mu=softmax(rng.normal(size=8))
    dz=softmax(rng.normal(size=5))
    L=softmax(2*rng.normal(size=(8,5)),axis=1)/dz
    flow(mu,dz,L,rng.integers(2,size=L.shape),45)
for m in [2,3,5,9]:
    L=np.zeros((2*m,m*m))
    for i in range(m):
        L[i,m*i:m*(i+1)]=m
        L[m+i,i::m]=m
    flow(np.ones(2*m)/(2*m),np.ones(m*m)/(m*m),L,(np.arange(2*m)<m)[:,None],70,m)
print('C3: 64 random likelihood tables and four exact row/column recursions passed.')


"""Finite identities for XIV's wall reduction continued in XV, CDLXXVIII.

These tests do not establish Wilson mixing or uniform estimates by sampling.
"""
from itertools import product
import numpy as np

rng=np.random.default_rng(477478)

def kl(p,q,axis=None):
    return (p*np.log(p/q)).sum(axis=axis)

def crossed_replicas():
    # Five-site three-state ring, arbitrary positive edge weights.
    n=5
    A=np.array(list(product(range(3),repeat=n)))
    def vals(M,j):
        return M[A[:,j],A[:,(j+1)%n]]
    for _ in range(10):
        M=np.exp(rng.normal(0,.7,(n,3,3)))
        weights=np.prod([vals(M[j],j) for j in range(n)],axis=0)
        p=weights/weights.sum()
        P=np.zeros((3,3))
        np.add.at(P,(A[:,0],A[:,2]),p)
        pp=np.outer(P.sum(1),P.sum(0))
        J=kl(P,pp)+kl(pp,P)
        prod=P[:,:,None,None]*P[None,None,:,:]
        assert abs(kl(prod,prod.transpose(0,3,2,1))-2*J)<1e-12
        # Order nodes by actual assignment instead of lexicographic sort.
        # Endpoint correlation can change sign, rho*atanh(rho) cannot.
        bond=[]
        for i,m in enumerate(M):
            t=vals(m,i)
            cross=m[A[:,i,None],A[None,:,(i+1)%n]]
            bond.append(np.tanh(.5*np.log(np.outer(t,t)/(cross*cross.T))))
        rho=np.tanh(np.arctanh(bond[0]*bond[1])
                    +np.arctanh(bond[2]*bond[3]*bond[4]))
        price=(np.outer(p,p)*rho*np.arctanh(rho)).sum()
        assert J<=price+1e-11
    return len(A)**2*10

def geometric_pivots():
    # Geometric test for the one defining face per surviving link argument.
    checked=0
    for grid in product(range(2,5),range(2,5),range(2,5),range(4,6)):
        def shift(x,i,s=1):
            y=list(x)
            y[i]+=s
            return tuple(y)
        def wall(x):
            return any(x[j] in (0,grid[j]) for j in range(3))
        private=set()
        vertices=product(*(range(n+1) for n in grid))
        for x in vertices:
            for i in range(4):
                if x[i]==grid[i]:
                    continue
                y=shift(x,i)
                if wall(x) and wall(y):
                    continue
                if i==0 and not wall(y):
                    continue # fixed incoming x forest
                private.add((x,i))
        ordered=sorted(private,key=lambda e:(e[1]!=0,-e[0][1 if e[1]==0 else 0]))
        seen=set()
        pivot_faces=set()
        for x,i in ordered:
            j=1 if i==0 else 0
            v=shift(x,j,-1)
            face=(v,min(i,j),max(i,j))
            assert face not in pivot_faces
            pivot_faces.add(face)
            boundary={(v,i),(v,j),(x,i),(shift(v,i),j)}
            assert v[j]>=0 and (x,i) in boundary
            # Earlier pivots never enter faces used later.
            assert not boundary.intersection(seen)
            seen.add((x,i))
        assert seen==private and len(seen)==len(pivot_faces)
        checked+=len(seen)
    return checked

def lifted_ring():
    # A periodic binary wall W_t and a private hidden chain, all wall
    # records. Transfer kernels have half endpoint fields. Each anchor law
    # is computed with free caps, adding the two missing half-fields.
    d,q=2,3
    gaps=[6,5,5]
    T=sum(gaps)
    idx=np.arange(2**T,dtype=np.int64)
    W=2*((idx[:,None]>>np.arange(T))&1)-1
    W=W.astype(float)
    X=np.array([-1.,1.])
    sites=[0,6,11]
    conf=np.array(list(product(range(2),repeat=q)))
    a,b,c,h=.68,.25,.34,.37
    def end(t): return np.exp(.5*h*W[:,t%T,None]*X)
    def step(t):
        j=a+b*W[:,t%T]*W[:,(t+1)%T]
        return (end(t)[:,:,None]*end(t+1)[:,None,:]
              * np.exp(j[:,None,None]*np.outer(X,X)))
    def segment(t,n):
        K=step(t)
        for i in range(1,n):
            K=K@step(t+i)
        return K
    def free(t):
        L=np.einsum("ni,nij->nj",end(t-d),segment(t-d,d))
        R=np.einsum("nij,nj->ni",segment(t,d),end(t+d))
        return L*R/(L*R).sum(1,keepdims=True)
    Ks=[segment(i,g) for i,g in zip(sites,gaps)]
    mus=[free(i) for i in sites]
    F=np.ones((len(idx),len(conf)))
    mu=F.copy()
    A=np.zeros(len(idx))
    for i in range(q):
        j=(i+1)%q
        F*=Ks[i][:,conf[:,i],conf[:,j]]
        mu*=mus[i][:,conf[:,i]]
        term=np.einsum("ni,nij,nj->n",mus[i],np.log(Ks[i]),mus[j])
        term-=(mus[i]*np.log(mus[i])).sum(1)
        allowed={(sites[i]+k)%T for k in range(-d,gaps[i]+d+1)}
        for l in set(range(T))-allowed:
            assert np.max(abs(term[idx^(1<<l)]-term))<1e-11
        A+=term
    Z=F.sum(1)
    assert np.allclose(Z,np.trace(segment(0,T),axis1=1,axis2=2))
    nu=F/Z[:,None]
    costs=kl(mu,nu,axis=1)
    plus=kl(nu,mu,axis=1)
    assert np.max(np.abs(np.log(Z)-A-costs))<1e-11
    assert np.min(costs)>-1e-12
    action=c*(W*np.roll(W,1,axis=1)).sum(1)
    wp=np.exp(action)*Z
    wp/=wp.sum()
    wq=np.exp(action+A)
    wq/=wq.sum()
    P=wp[:,None]*nu
    Q=wq[:,None]*mu
    alpha=wp@np.exp(-costs)
    assert abs(kl(Q,P)+np.log(alpha))<1e-11
    assert abs(kl(P,Q)+kl(Q,P)-wp@(plus+costs))<1e-11
    assert kl(wp,wq)+kl(wq,wp)<=kl(P,Q)+kl(Q,P)+1e-11
    # A single wall bit in the middle of gap 0 touches only this
    # enlarged gap. Select anchors 0,1 and compose the other two gaps.
    U=3
    flip=idx^(1<<U)
    pair=mus[0][:,:,None]*mus[1][:,None,:]
    merged=Ks[0]*(Ks[1]@Ks[2]).transpose(0,2,1)
    local=(pair*np.log(merged/pair)).sum((1,2))
    deficit=np.log(Z)-local
    assert np.max(abs((local-A)-(local-A)[flip]))<1e-11
    assert np.min(deficit)>-1e-12
    p=wp/(wp+wp[flip])
    q_reg=wq/(wq+wq[flip])
    hybrid=np.exp(action+local)
    assert np.allclose(q_reg,hybrid/(hybrid+hybrid[flip]))
    conditional_j=(wp@(np.log(p/q_reg))
                  + ((wp+wp[flip])*q_reg)@np.log(q_reg/p))
    assert -1e-11<=conditional_j<=wp@deficit+1e-11
    # A uniform mixture of conditionals, with the geometric wall density.
    tr=np.arange(T)
    codes=np.stack([np.roll(1<<tr,k) for k in range(T)])
    lift_mu=0.
    avgcost=0.
    for t in range(T):
        j=(((W+1)/2)@codes[t]).astype(int)
        true=nu[j]
        app=mu[j]
        # Tag the grid explicitly. Instead of mixing private variables of
        # different grids, compare conditional entropies including tags.
        assert np.max(abs(wp[j]-wp))<1e-13
        avgcost+=costs[j]/T
        lift_mu+=kl(app,true,axis=1)/T
    sym=wp*np.exp(-avgcost)
    sym/=sym.sum()
    assert np.max(abs(lift_mu-avgcost))<1e-10
    assert kl(sym,wp)+sym@lift_mu<=wp@costs+1e-12
    assert kl(sym,wp)+kl(wp,sym)<=wp@costs+1e-12
    return len(idx),kl(wp,wq)+kl(wq,wp),kl(P,Q)+kl(Q,P)

if __name__=="__main__":
    print("replica pair states:",crossed_replicas())
    print("free-cylinder face pivots:",geometric_pivots())
    n,a,b=lifted_ring()
    print("wall records:",n,"Jeffreys wall %.6g, lifted %.6g"%(a,b))


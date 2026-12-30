"""Finite analogue of the nested positive expansion and duplicated letter.
Two interior 2-bit states, two free outer states, three local factors.
No physical Wilson estimates are assumed in the enumeration.
"""
from itertools import product
from collections import defaultdict
import numpy as np
from numpy.linalg import norm,eigvalsh,matrix_power,svd

def eq(x,y):
    np.testing.assert_allclose(x,y,atol=4.e-12,rtol=4.e-10)

def trial(scale):
    N=4
    x=np.linspace(-1.,1.,N)
    T=np.exp(scale*x[:,None]*x[None,:])
    open_slab=matrix_power(T,3)
    # W empty. The interior interaction disappears upon deactivation.
    # If proposed, both inner values are selected for digit revelation.
    t=scale+.005
    proposal=2*t
    D=defaultdict(lambda: np.zeros((1+N,N,N)))
    D[(0,)][0]=(1-proposal)*open_slab
    powers=(0,1,2)
    def ancestors(i,j):
        size=4>>j
        first=(i//size)*size
        return np.arange(first,first+size)
    def split(a):
        lower=np.array(a)
        lower[0]*=.956
        lower[1]*=.982
        r=np.diff(lower,axis=0,prepend=np.zeros_like(lower[:1]))
        assert np.min(r)>0
        return r
    for u,v in product(range(N),repeat=2):
        au, av=[[ancestors(i,j) for j in powers] for i in (u,v)]
        l=split([T[:,aa].min(axis=1) for aa in au])
        r=split([T[aa,:].min(axis=0) for aa in av])
        c=split([T[np.ix_(a,b)].min() for a,b in zip(au,av)])
        prob=1-np.exp(-t)/T[u,v]
        assert 0<prob<proposal<1
        for i,j,k in product(powers,repeat=3):
            q=(1,i,j,k,u>>(2-max(i,j)),v>>(2-max(j,k)))
            weight=c[j]*np.outer(l[i],r[k])
            D[q][0]+=(proposal-prob)*weight
            D[q][1+u]+=prob*weight
    law=np.stack(list(D.values()))
    eq(law.sum((0,1)),open_slab)
    z=law.sum(0)
    mu=z.sum((1,2))
    eq(z,z.sum(2)[:,:,None]*z.sum(1)[:,None,:]/mu[:,None,None])
    q=law.sum(1)
    mass=q.sum((1,2))
    joint=law.sum((2,3))
    eq(law,joint[:,:,None,None]*q[:,None,:,:]/mass[:,None,None,None])
    l=q.sum(2)/mass[:,None]
    r=q.sum(1)/mass[:,None]
    # Incorrect single-copy rule is measurably wrong.
    wrong=(l.T*mass)@r
    assert norm(wrong-open_slab)>1.e-9
    cond=joint/mu
    eq((l.T@cond*mu)@cond.T@r,open_slab)
    lam=eigvalsh(T)[::-1]
    K=T/lam[0]
    for cut in (0,1,2,3,4,5,6):
        keep=np.array([sum(a[1:4])<=cut for a in D])
        A=(cond[keep]*mu)@cond[keep].T
        S=l[keep].T@A@r[keep]
        assert np.all(S<=open_slab+1.e-11)
        lost=law[~keep].sum(0)
        delta=max(np.max(lost.sum(axis=i)/z.sum(axis=i)) for i in (1,2))
        assert np.all(open_slab-S<=2*delta*open_slab+1.e-11)
        M=r[keep].T@A.T@(l[keep]@l[keep].T)@A@r[keep]
        eq(M,S.T@S)
        values=eigvalsh(M)[::-1]
        eq(values,svd(S,compute_uv=False)**2)
        tau=norm(open_slab-S,2)/lam[0]**3
        B=S/norm(S,2)
        for j in (1,2,9,57):
            assert norm(matrix_power(K,6*j)-matrix_power(B@B.T,j),2)<=4*j*tau+1.e-11
            assert max(abs((values/values[0])**j-(lam/lam[0])**(6*j)))<=4*j*tau+1.e-11
    return len(D)

sizes=[trial(scale) for scale in [.025,.07,.12,.25,.44]]
print('Nested letters:',sizes,'35 deletion comparisons, 140 power tests, 5 single-copy failures')


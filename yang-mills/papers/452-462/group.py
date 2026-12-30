"""CDLVII. Cylinder oscillations, incidence counts and exact finite square checks."""
from itertools import product,combinations
from math import ceil,pi,log,tanh
import numpy as np
from scipy.special import ive

# For SU(2), f_b(I) and f_b(-I) by character convolution.
# A1 holds for all pairs, so we need not assume these are extremizers.
def kernel(beta,b,n):
    j=np.arange(1,n+1)
    coeff=j*j*(ive(j,beta)/ive(1,beta))**b
    return np.array([coeff.sum(),(coeff*(-1.)**(j-1)).sum()])
nc=0
for beta,r in product([.4,1.,2.,8.,32.,144.],[1.,2.,4.,8.]):
    b=ceil(beta*r)
    val=kernel(beta,b,80)
    np.testing.assert_allclose(val,kernel(beta,b,140),rtol=1.e-12)
    assert np.min(val)>0 and abs(log(val[0]/val[1]))<=pi*pi*beta/(2*b)+1.e-11
    nc+=1
print('A1: %d SU(2) central endpoint comparisons passed.'%nc)

# Count factors over the full cubic torus, checking open and twisted models.
def incidence(twisted):
    from collections import defaultdict
    counts=defaultdict(lambda:np.zeros(2,dtype=int))
    def register(loc,typ):
        for key in loc:
            counts[key][typ]+=len(loc)-1
    def shift(x,i):
        return tuple((v+(j==i))%4 for j,v in enumerate(x))
    def anchor(x,i,t):
        if twisted and t==0: return set()
        if twisted and t==3: return {('g',x),('g',shift(x,i))}
        return {('x',x,i,t)}
    for t,x in product(range(3),product(range(4),repeat=3)):
        for i in range(3):
            register(anchor(x,i,t)|anchor(x,i,t+1),0)
        for i,j in combinations(range(3),2):
            E=[(x,i),(shift(x,i),j),(shift(x,j),i),(x,j)]
            loc={('u',y,k,t) for y,k in E}
            for y,k in E:
                loc.update(anchor(y,k,t)|anchor(y,k,t+1))
            register(loc,1)
    for key,count in counts.items():
        limit={'x':[3 if twisted else 2,88],'u':[0,44],'g':[12,132]}[key[0]]
        assert np.all(count<=limit)
    if twisted:
        assert (counts[('g',(0,0,0))]==[12,132]).all()
    return len(counts)
print('A2: %d open and %d twisted site counts on a cubic torus passed.'%(incidence(False),incidence(True)))

# Discrete group Z/2 on the four links of a single nonlinear spatial square.
# Use its actual kinetic oscillation, not the connected-group geodesic bound.
sq=np.array(list(product([-1,1],repeat=4)))
hol=sq.prod(axis=1)
Proj=(hol[:,None]==hol[None,:]).astype(float)/8
I=np.ones(16)
def rho(mat):
    # Second singular value of joint density normalized by marginals.
    mat=mat/np.sqrt(mat.sum(axis=0)[None,:]*mat.sum(axis=1)[:,None])
    return np.linalg.svd(mat,compute_uv=False)[1]
nopen=ntwist=0
for beta in [.2,.55,.9,1.2]:
    b=ceil(log(.05)/log(tanh(beta)))
    b=max(b,2)
    d=log((1+tanh(beta)**b)/(1-tanh(beta)**b))
    for eps in [.0003,.001,.002]:
        qt=6*d+132*eps
        q0=2*tanh(d/2)+88*tanh(eps)
        assert 0<q0<qt<1
        f=np.array([[np.exp(beta*(u*v-1)) for v in [-1,1]] for u in [-1,1]])
        f/=f.sum(axis=1)[:,None]
        P=f
        for _ in range(3): P=np.kron(P,f)
        half=np.exp(.5*eps/b*(hol-1))
        K=half[:,None]*P*half[None,:]
        U=np.linalg.matrix_power(K,b)
        np.testing.assert_allclose(U@Proj,Proj@U,atol=1.e-13)
        eig=np.linalg.eigvalsh(U)
        assert eig[-2]/eig[-1]<=q0
        for m in [1,2,3]:
            Xm=np.linalg.matrix_power(U,m)
            wt=U@I
            assert rho(wt[:,None]*Xm*wt[None,:])<=q0**m+1.e-12
            nopen+=1
            for r in [0,1]:
                # Temporal gauge with terminal twist and R fixed.
                joint=U[r,:,None]*Xm*(U@Proj)[:,r][None,:]
                # Independent gauge projection at the observed slices.
                physical=Proj@joint@Proj
                Q=Proj@U
                direct=Q[r,:,None]*np.linalg.matrix_power(Q,m)*Q[:,r][None,:]
                np.testing.assert_allclose(physical,direct,atol=1.e-13)
                assert rho(joint)<=qt**m+1.e-12
                assert rho(physical)<=qt**m+1.e-12
                # All nonconstant invariant binary events are complements.
                A=hol>0
                law=physical/physical.sum()
                err=np.minimum(law[A].sum(axis=0),law[~A].sum(axis=0)).sum()
                p=law[A].sum()
                assert err+1.e-12>=(1-qt**(2*m))*p*(1-p)
                ntwist+=1
print('A3: %d open and %d twisted joint laws on the two-element square passed.'%(nopen,ntwist))

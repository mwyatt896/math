"""Finite consistency checks on the exchange argument, not 4-D simulations."""
import numpy as np
from itertools import product
from math import exp,log,ceil,e
rng=np.random.default_rng(45254)
close=lambda a,b: np.testing.assert_allclose(a,b,rtol=3e-11,atol=1e-12)

# Conditional-expectation loss and component sign projection in a generic factor law.
F=[(0,1),(1,2,3)]
states=np.array(list(product(range(2),repeat=4)))
x=np.arange(16)
x,y=np.repeat(x,len(x)),np.tile(x,len(x))
def index(bits):return bits@(1<<np.arange(bits.shape[-1]-1,-1,-1))
cost=[index(states[:,f]) for f in F]
swap=[]
for s in range(16):
    bits=states[s]
    swap.append((index(np.where(bits,states[y],states[x])),index(np.where(bits,states[x],states[y]))))
for _ in range(24):
    W=[np.exp(rng.uniform(-2,2,2**len(f)))[j] for j,f in zip(cost,F)]
    Z=np.prod(W,axis=0).sum()
    p=np.prod(W,axis=0)/Z
    A=rng.normal(size=4)[index(states[:,:2])]>0
    A=A.astype(float)
    Y=states[:,3]
    B=(np.bincount(Y,p*A)/np.bincount(Y,p))[Y]
    d=A[x]-A[y];loss=p@((A-B)**2)
    joint=np.array([w[x]*w[y] for w in W])
    base=np.array([np.minimum.reduce([w[i]*w[j] for i,j in swap]) for w in W])
    recovered=np.zeros_like(d);res=0.
    for opened in product(range(2),repeat=2):
        mass=np.prod(np.where(np.array(opened)[:,None],joint-base,base),axis=0)/Z**2
        recovered+=mass
        means=[]
        for pattern,(i,j) in enumerate(swap):
            bits=states[pattern]
            if bits[3] or any(flag and len(set(bits[list(f)]))>1 for flag,f in zip(opened,F)):continue
            assert np.allclose(mass,mass[16*i+j])
            means.append(A[i]-A[j])
        res+=mass@((d-np.mean(means,axis=0))**2)
    close(recovered,p[x]*p[y])
    assert -1e-12<=res<=2*loss+1e-12
print('E1: 24 full pair and component expansions with exact finite marginals passed.')

# Enumerate grid cuts. Check that the number of minimal cuts at each length
# is below the bound used in the dual argument, and color classes are matchings.
tot=0
for m,b in [(1,1),(1,2),(1,3),(2,2),(2,3)]:
    v=[(i,j) for j in range(b+1) for i in range(-m,m+1)]
    edges=[]
    for i,j in v:
        for d,n in enumerate([(i+1,j),(i,j+1)]):
            if n in v: edges.append((v.index((i,j)),v.index(n),2*d+((i,j)[d]%2)))
    for color in range(4):
        ends=[e for i,j,c in edges if c==color for e in (i,j)]
        assert len(ends)==len(set(ends))
    cand=set()
    for s in range(1<<((2*m+1)*b)):
        if not (s>>m)&1:continue
        cand.add(frozenset(k for k,(i,j,c) in enumerate(edges) if (s>>i ^ s>>j)&1))
    minimal=[]
    for cut in sorted(cand,key=len):
        if not any(t<=cut for t in minimal):minimal.append(cut)
    for r in set(map(len,minimal)):
        assert r>=3 and sum(len(c)==r for c in minimal)<=(1+b/m)*r*3**(r-1)
    tot+=len(minimal)
print(f'E1 geometry: {tot} minimal cuts in five complete grid enumerations passed.')

# Two independent SU(2) one-link patches in a forest gauge. A unit quaternion
# has V=1-real. Conditional G1 is NOT assumed for these synthetic patches.
def unit(q):return q/np.linalg.norm(q,axis=-1,keepdims=True)
for scale in [.1,1.,10.]:
    x=unit(rng.normal(size=(2,80,4))+np.array([scale,0,0,0]))
    centers=unit(rng.normal(size=(2,80,6,4))+np.array([scale,0,0,0]))
    centers[:,:,0]=[1,0,0,0]
    before=1-np.sum(x[:,:,None,:]*centers,axis=-1)
    after=1-np.sum(x[::-1,:,None,:]*centers,axis=-1)
    assert np.all(np.sqrt(after)<=np.sqrt(before)+np.sqrt(before[:,:,0]).sum(axis=0)[None,:,None]+1e-10)
    assert np.all(after.sum(axis=(0,2))<=(1+2*np.sqrt(6))**2*before.sum(axis=(0,2)))
print('E3: 240 SU(2) incident-face exchange cost tests passed.')

# Disjoint exchanges on arbitrary positive two-state path weights.
gamma=log(2)/(2*(1+1/e))
bits=np.array(list(product(range(2),repeat=7)))
for trial in range(54):
    W=np.exp(rng.normal(size=(6,2,2))*.7)
    p=W[np.arange(6),bits[:,:-1],bits[:,1:]].prod(axis=1)
    p/=p.sum()
    preferred=rng.integers(0,2,size=7)
    i=index(preferred);j=127-i
    z=2*p[i]*p[j]
    for J in [[1,3,5],[2,4,6]]:
        idx=2**(6-np.array(J))
        w=p[i^idx]*p[j^idx]/(p[i]*p[j])
        mass=z*np.prod(1+w)
        total=0.
        for flips in product(range(2),repeat=len(J)):
            off=idx@flips
            total+=2*p[i^off]*p[j^off]
        close(total,mass)
        assert mass<=1+1e-12
    # General deterministic form of the entropy step. Set the subset excess
    # below log(1/z), so that the hypothesis of the tangent argument holds.
    lam=rng.uniform(0,2,size=25);d=1+rng.random(25)
    excess=rng.random(25); excess/=excess.sum()
    y=d-excess+.7*excess*log(1/z)
    L=max(log(1/z),sum(np.log1p(np.exp(-lam*y))))
    assert (1+1/e)*L>=sum(np.log1p(np.exp(-lam*d)))-1.e-12
print('E4: 108 path orbit sums and 54 variable-cost tangent tests passed.')

# E6 on binary trajectories. Conditional probabilities at each offset
# depend on the two nearest neighbors, or the previous one at the end.
import itertools
import numpy as np
gen=np.random.default_rng(460)
for length in [4,5,8,9]:
    states=np.array(list(itertools.product(range(2),repeat=length)))
    for _ in range(15):
        K=gen.uniform(.005,1,(length-1,2,2))
        mass=np.prod(K[np.arange(length-1),states[:,:-1],states[:,1:]],axis=1)
        mass/=mass.sum()
        Z=np.zeros(len(states))
        for i in range(1,length):
            alt=mass[np.arange(len(mass))^(1<<(length-1-i))]
            Z+=np.minimum(mass,alt)/(mass+alt)
        keep=np.all(states==states[:,[0]],axis=1)
        z=2*mass[0]*mass[-1]
        assert 2*mass[0]*mass[-1]*np.exp((Z[0]+Z[-1])/2)<=1+1e-12
        assert Z[0]+Z[-1]<=2*np.log(1/z)+1e-12
print('E6: 60 exhaustive small conditional paths passed.')


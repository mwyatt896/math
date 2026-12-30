"""Wilson amplitude identities and scalar inequalities. Numerical tests only."""
import numpy as np
from scipy.special import ive
from scipy.integrate import quad

# Verify the sharp cap moments and pointwise bounds via quadrature,
# including the asymptotic gamma limits and the covariance floor.
for s in [0,0.125,1,3,6,30,100,800,5000]:
    # use y=s(1−x) for large s to resolve peak
    scale=max(s,1)
    def moment(i):
        return quad(lambda y: y**(i+.5)*np.exp(-s*y/scale)*np.sqrt(max(2-y/scale,0)),0.,min(2*scale,100),epsabs=2e-11,epsrel=2e-11)[0]
    m1,m2=[moment(i)/moment(0) for i in [1,2]]
    value=0 if s==0 else ive(2,s)/ive(1,s)
    assert abs(value-(1-m1/scale)) < 2e-11
    derivative=.25 if s==0 else 1-value*value-3*value/s
    assert abs(derivative*scale**2-(m2-m1*m1)) < 2e-7
    assert s*m1/scale<=1.5+1e-10 and s*s*m2/scale**2<=3.75+1e-10
    if s>0: assert abs(value/s-(2*m1/scale-m2/scale**2)/3)<1e-10
    assert derivative*(1+s)**2>.20
print('Spherical moments and derivatives at 9 tilts verified')
# Haar sum radius for two independent quaternions, density r² sqrt(4−r²)/pi
assert abs(quad(lambda r: r*r*np.sqrt(4-r*r)/np.pi,0,2)[0]-1)<1.e-11
# E|sum_{j=1}^6 v_j|^4 via orthogonal projection on pair interactions
from itertools import product
rng=np.random.default_rng(424)
for _ in range(20):
    v=rng.normal(size=(6,3,4))
    v/=np.linalg.norm(v,axis=2)[:,:,None]
    prob=rng.dirichlet([1.,1.,1.],size=6)
    mu=np.einsum("ijk,ij->ik",v,prob)
    d=v-mu[:,None,:]
    cov=np.einsum("ijk,ijl,ij->ikl",d,d,prob)
    t=np.asarray(list(product(range(3),repeat=6)))
    p=prob[np.arange(6),t].prod(axis=1)
    R=np.sum(v[np.arange(6),t].sum(axis=1)**2,axis=1)
    M=np.sum(mu,axis=0)-mu
    V=4*sum(np.trace(cov[j]@cov[k]) for j in range(6) for k in range(j))
    V+=4*sum(M[j]@cov[j]@M[j] for j in range(6))
    assert abs((R*R)@p-(R@p)**2-V)<1.e-10
print('Orthogonal pair expansion verified on 20 products of 6 independent non-identical quaternion laws (729 atoms each)')
# Geometry of conditioning on collinear translated links in periodic 4D
for L in [4,5,6,8]:
    ez=np.eye(4,dtype=int)
    e=[tuple(i*ez[0]) for i in range(L)]
    C=[[tuple((u+d*ez[j])%L) for j in range(1,4) for d in [-1,1]] for u in e]
    flat=set(sum(C,[]))
    assert len(flat)==6*L
    for u in flat:
        count=sum(tuple((u+d*ez[j])%L) in flat for j in range(1,4) for d in [-1,1])
        assert count==0
    assert all(len(set(c))==6 for c in C)
print('Companion separation verified on 4 periodic periods')
# First-loss normalization, comparison with deterministic geometric weights
for beta in [1,8,50,1000]:
    r=ive(2,6*beta)/ive(1,6*beta)
    for m in [1,3,10,1000]:
        a=r*rng.random(m)
        w=(1-a)*np.r_[1.,a.cumprod()[:-1]]/(1-a.prod())
        assert abs(w.sum()-1)<1.e-12 and np.all(w<=r**np.arange(m)/(1-r**m)+1e-12)
print('First-loss allocation checked on 16 choices')

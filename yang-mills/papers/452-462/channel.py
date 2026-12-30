"""CDLV. Exhaustive output trees and derivatives of a six-staple angular model."""
import numpy as np
from scipy.special import softmax
rng=np.random.default_rng(455)
def eq(x,y):
    np.testing.assert_allclose(x,y,rtol=2.e-10,atol=3.e-12)
def reveal(pi,depth):
    if depth==0:
        return np.array([[1.,0.,0.,1.,pi,1.,0.]])
    f,g=softmax(rng.uniform(-1.2,1.2,(2,3)),axis=1)
    mix=pi*f+(1.-pi)*g
    proposal=(1-pi)*f+pi*g
    ell=np.log(f/g)
    k=np.log1p(4*pi*(1-pi)*np.sinh(.5*ell)**2)
    eq(proposal*np.exp(-k),f*g/mix)
    eq(np.exp(-ell),np.exp(ell[None,:]-ell[:,None])@g)
    d=np.ptp(ell)
    step=np.log(f*g/mix**2)
    cost=(1.+pi**3*np.sum((f-g)**2/g)+(1.-pi)**3*np.sum((f-g)**2/f))
    eq(mix@np.exp(-step),cost)
    assert -mix@step<=d*d/8+1.e-12
    for a,b in ((f,g),(g,f)):
        eq(np.sum((a-b)**2/b),a@(np.cosh(ell[:,None]-ell[None,:])-1.)@a)
    leaves=[]
    for j in range(3):
        sub=reveal(pi*f[j]/mix[j],depth-1)
        sub[:,0]*=mix[j]
        sub[:,1]+=step[j]
        sub[:,2]+=d*d
        sub[:,3]*=cost
        sub[:,5]*=proposal[j]
        sub[:,6]+=k[j]
        leaves.append(sub)
    return np.vstack(leaves)
for t in range(45):
    weights=softmax(rng.normal(size=3))
    p=rng.uniform(.08,.92,3)
    alpha=weights@(p*(1-p))
    paths=[]
    psi=0.
    for w,pi in zip(weights,p):
        tab=reveal(pi,3)
        eq(tab[:,4]*(1.-tab[:,4]),pi*(1-pi)*np.exp(tab[:,1]))
        psi+=w*(tab[:,0]@np.minimum(tab[:,4],1.-tab[:,4]))
        tab[:,0]*=w*pi*(1.-pi)/alpha
        tab[:,5]*=w*pi*(1.-pi)/alpha
        paths.append(tab)
    mass,L,V,B,q,proposal,k=np.vstack(paths).T
    eq(sum(mass),1.)
    eq(sum(proposal),1.)
    eq(proposal*np.exp(-k),mass*np.exp(L))
    c=psi/(2*alpha)
    assert proposal[k<=np.log(2/c)].sum()>=c/(2-c)-1.e-12
    for K in np.unique(k):
        assert psi/alpha+1.e-12>=np.exp(-K)*proposal[k<=K].sum()
    eq(mass@(np.exp(-L)/B),1.)
    y=mass@np.exp(L)
    assert y-1.e-12<=psi/alpha<=2*y+1.e-12
    assert y+1.e-12>=(mass@B**(-.5))**2
    assert y+1.e-12>=np.exp(-mass@V/8)
    for lam in (.05,.25,.5,1.,2.):
        assert mass@np.exp(-lam*L-(lam+lam**2)*V/8)<=1.+1.e-12
    for K in np.unique(V):
        s=min(mass[V<=K].sum(),1.)
        assert s*np.exp(-K/8-np.sqrt(-K*np.log(s)/2))<=y+1.e-12
print("L1-L5: 45 exhaustive three-fiber trees with 81 leaves each passed.")
# Mixtures of single U(1) Wilson weights with six hidden staple angles.
nodes,quad=np.polynomial.legendre.leggauss(96)
for trial in range(36):
    beta=rng.uniform(.2,2.)
    angles=rng.uniform(-np.pi,np.pi,(2,9,6))
    weights=softmax(rng.normal(size=(2,9)),axis=1)
    def raw(y):
        z=np.asarray(y)[...,None,None,None]+angles
        w=weights*np.exp(beta*np.cos(z).sum(axis=-1))
        t=w.sum(axis=-1)
        m=(np.sin(z).sum(axis=-1)*w).sum(axis=-1)/t
        return np.log(t[...,1]/t[...,0]),-beta*(m[...,1]-m[...,0])
    a=rng.uniform(-np.pi,np.pi)
    b=a+rng.uniform(-1.8,1.8)
    x=.5*(a+b)+.5*(b-a)*nodes
    eq(raw(b)[0]-raw(a)[0],.5*(b-a)*quad@raw(x)[1])
print("L3: 36 six-staple angular mixture comparisons passed.")

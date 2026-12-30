"""CDXL, parts 7-10. Deterministic finite checks, NumPy only.
The backgrounds are test configurations, not draws from the Wilson law.
Both bands are tested separately. The inequalities add over the two copies.
"""
import numpy as np
from itertools import combinations
if not __debug__:
    raise RuntimeError("Run with assertions enabled")
rng=np.random.default_rng(436)
pairs=list(combinations(range(3),2))
B=np.sign(np.arange(4)[None,:]-np.arange(4)[:,None])
assert np.isclose(np.linalg.norm(B,2),1+np.sqrt(2))
assert np.isclose(np.linalg.norm([[1,3,1,1],[1,1,3,1]],2)**2,20)
def near(x,y):
    assert np.allclose(x,y,atol=2e-10,rtol=2e-10),np.max(abs(x-y))
def adj(x):
    return x.conj().swapaxes(-1,-2)
def tr(x):
    return np.trace(x,axis1=-1,axis2=-2).real/d
def sq(x):
    return tr(adj(x)@x)
def alg():
    shape=(3,4,4,4,d,d)
    z=rng.normal(size=shape)+1j*rng.normal(size=shape)
    z=(z-adj(z))/(2*np.sqrt(d))
    return z-I*(np.trace(z,axis1=-1,axis2=-2)/d)[...,None,None]
def unitary(x):
    theta,v=np.linalg.eigh(-1j*x)
    return (v*np.exp(1j*theta)[...,None,:])@adj(v)
def shift(x,i):
    return np.roll(x,-1,axis=i)
def T(i,z):
    return u[i]@shift(z,i)@adj(u[i])
def Tstar(i,z):
    return np.roll(adj(u[i])@z@u[i],1,axis=i)
def comm(x,y):
    return x@y-y@x
def divergence(w):
    return sum(Tstar(i,w[i])-w[i] for i in range(3))
def divfree():
    # Gradient of the real trace of one spatial plaquette, via four frames.
    i,j=0,1
    o=(0,0,0)
    p=(1,0,0)
    r=(0,1,0)
    slots=[(i,*o),(j,*p),(i,*r),(j,*o)]
    links=[u[s] for s in slots]
    fac=links[:2]+[adj(h) for h in links[2:]]
    f=fac[0]@fac[1]@fac[2]@fac[3]
    z=(adj(f)-f)/2
    z-=I*np.trace(z)/d
    w=np.zeros_like(u);v=I
    for index,s in enumerate(slots):
        if index>=2:v=v@fac[index]
        w[s]=(1 if index<2 else -1)*(adj(v)@z@v)
        if index<2:v=v@fac[index]
    near(divergence(w),np.zeros_like(w[0]))
    return w
def check(w):
    rough=sum(sq(T(i,w[j])-w[j]).sum() for i in range(3) for j in range(3))
    div=sq(divergence(w)).sum()
    K=curl=hess=curv=weighted=0.
    A=sq(w).sum()
    for i,j in pairs:
        a,b,c,f=w[i],T(i,w[j]),T(j,w[i]),w[j]
        face=u[i]@shift(u[j],i)@adj(shift(u[i],j))@adj(u[j])
        # Derivatives of the raw product by direct matrix recursion.
        raw,first,second=I,0*I,0*I
        for k,(v,z) in enumerate([(u[i],w[i]),(shift(u[j],i),shift(w[j],i)),
                                  (shift(u[i],j),shift(w[i],j)),(u[j],w[j])]):
            dv=z@v;ddv=z@dv
            if k>=2:v,dv,ddv=adj(v),adj(dv),adj(ddv)
            raw,first,second=raw@v,first@v+raw@dv,second@v+2*first@dv+raw@ddv
        near(raw,face)
        cost=-tr(second)
        E=face-I;V=sq(E)/2
        W=sq(a)+sq(b)+sq(c)+sq(f)
        Z=[a,b,-face@c@adj(face),-face@f@adj(face)]
        C=sum(Z)
        bi=sum(comm(Z[r],Z[l]) for r,l in combinations(range(4),2))
        near(first,C@face)
        near(cost,sq(C)-.5*sq(C@E)-tr(bi@E))
        assert np.all(cost<=sq(C)+(1+np.sqrt(2))*W*np.minimum(1,np.sqrt(d*V))+1e-10)
        Cp=a+b-c-f
        Bp=comm(a,b)+comm(c,f)+comm(a+b,c+f)
        Y=(a+b+c+f)/2
        near(Bp-2*comm(c,b),comm(a-c,b+Y)+comm(b-f,c+Y))
        near(cost,sq(Cp)-.5*sq(Cp@E)-tr(Bp@E))
        K+=sq(C).sum(); curl+=sq(Cp).sum()
        hess+=cost.sum(); weighted+=(W*V).sum()
        curv+=2*tr(adj(b)@(face@c@adj(face)-c)).sum()
    near(curl+div-rough,curv)
    assert hess<=K+4*(1+np.sqrt(2))*A*min(1,np.sqrt(d*weighted/(4*A)))+1e-8
    assert hess<=2*curl+div+14*d*weighted+1e-8
    return curl,div
n=0
for d in (2,3,4):
    I=np.eye(d)
    for speed in (.0005,.025,.5,2.):
        u=unitary(speed*alg())
        check(alg())
        check(np.broadcast_to(alg()[:,0:1,0:1,0:1],u.shape))
        w=divfree()
        curl0,div0=check(w)
        n+=3
        wt=sq(w);time=cross=0.
        for q in range(1,5):
            old=u.copy()
            u=unitary(speed*alg())@old
            v=sq(old-u)/2
            time+=(wt*v).sum()
            cross+=sum((v[i]*shift(wt[j],i)).sum() for i in range(3)
                       for j in range(3) if i!=j)
            curl,div=check(w)
            assert div<=24*d*q*time+1e-9
            assert np.sqrt(curl)<=np.sqrt(curl0)+np.sqrt(16*d*q*cross)+1e-9
            n+=1
print(n,'finite SU(2), SU(3), SU(4) lattice identities and curvature bounds passed.')
print('48 temporal transport comparisons passed for gauge-invariant initial gradients.')

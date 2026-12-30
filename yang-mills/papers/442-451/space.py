"""CDXLVI. Projection and exchange checks using NumPy only.

The first and last tests use compact angle models, not full 4D measures.
The middle test checks the actual local Wilson incidence geometry. None of
these tests is evidence for a lower bound on a continuum spectral gap.
"""
import numpy as np
if not __debug__:
    raise RuntimeError("Enable assertions for these checks.")

def near(a,b):
    assert np.allclose(a,b,atol=5.e-10,rtol=5.e-10),np.max(np.abs(a-b))

rng=np.random.default_rng(446)

# Two incident angles with a shared face, fixed external staples and two
# temporal chains per angle. Each chain consists of independent tilted
# increments, observed only through the position of its pin.
grid=128
t=np.arange(grid)*(2*np.pi/grid)
x,y=t[:,None],t[None,:]
def convolve(a,b):
    return np.fft.ifft(np.fft.fft(a)*np.fft.fft(b)).real
for beta in (.1,.8,1.6,3.1):
    one=np.exp(beta*(np.cos(t)-1))
    one/=one.sum()
    score=beta*np.sin(t)
    info=(one*score**2).sum()
    near(info,beta*(one*np.cos(t)).sum())
    phase=rng.uniform(-1.,1.,(2,3))
    a=x-y+.2
    logp=beta*(np.cos(a)+sum(np.cos(x+w) for w in phase[0])
                          +sum(np.cos(y+w) for w in phase[1]))
    p=np.exp(logp-logp.max());p/=p.sum()
    u=.6
    v=np.sin(x)+.4*np.cos(3*x)
    A=(p*(u*u+v*v)).sum()
    div=beta*((u-v)*np.sin(a)+u*sum(np.sin(x+w) for w in phase[0])
                 +v*sum(np.sin(y+w) for w in phase[1]))
    spatial=beta*((u-v)**2*np.cos(a)+u*u*sum(np.cos(x+w) for w in phase[0])
                 +v*v*sum(np.cos(y+w) for w in phase[1]))
    near((p*div).sum(),0)
    near((p*div**2).sum(),(p*spatial).sum())
    assert (p*div**2).sum()+2*info*A<=18*beta*A
    f=np.cos(x-2*y)+.4*np.sin(x+2*y)
    fx=-np.sin(x-2*y)+.4*np.cos(x+2*y)
    fy=2*np.sin(x-2*y)+.8*np.cos(x+2*y)
    near((p*div*f).sum(),(p*(u*fx+v*fy)).sum())
    density=one.copy()
    numerator=one*score
    for s in range(1,9):
        # Conditional score of the sum equals the conditional expectation
        # of the first increment's score. Compare with a derivative in
        # Fourier coordinates computed from the marginal alone.
        frequencies=np.fft.fftfreq(grid)*grid
        derivative=np.fft.ifft(1j*frequencies*np.fft.fft(density)).real
        near(numerator,-derivative)
        Is=(numerator**2/density).sum()
        assert Is<=info/s+1.e-10
        projected=(p*div**2).sum()+(info+Is)*A
        assert projected<=(p*spatial).sum()+beta*(1+1/s)*A+1.e-10
        J=info+Is+.01
        q=(p*(fx*fx+fy*fy)).sum()/J
        predictable=(p*fx).sum()**2+((p*fy).sum(1)**2/p.sum(1)).sum()
        assert predictable<=(18*beta+.01)*q+1.e-10
        assert (p*np.hypot(fx,fy)).sum()<=np.sqrt(q*2*(6*beta+.01))+1.e-10
        density=convolve(density,one)
        numerator=convolve(numerator,one)
print("32 ordered score, pin information and projected derivative tests passed.")

# U(d) with normalized Hilbert-Schmidt Lie metric. lambda=1 and
# Gamma=pi^2/2 from the shortest principal eigenangles.
def adj(a):
    return np.swapaxes(a.conj(),-2,-1)
def random_unitary(shape,scale):
    a=rng.standard_normal(shape+(d,d))+1j*rng.standard_normal(shape+(d,d))
    z,w=np.linalg.eigh(scale*(a+adj(a))/2)
    return (w*np.exp(1j*z)[...,None,:])@adj(w)
def V(a):
    return (np.abs(a-np.eye(d))**2).sum(axis=(-1,-2))/(2*d)
Gamma=np.pi**2/2
count=0
for d in (1,2,3,4):
    for n in (1,3,11):
        for scale in (.001,.4,2.,8.):
            # Each selected near link has four spatial staples shared
            # by the two draws and two separately sampled temporal staples.
            common=random_unitary((n,4),scale)
            T1=np.concatenate([common,random_unitary((n,2),scale)],axis=1)
            T2=np.concatenate([common,random_unitary((n,2),scale)],axis=1)
            x1,x2=random_unitary((2,n),scale)
            def joint(a,b):
                return (V(a[:,None]@adj(T1))+V(b[:,None]@adj(T2))).sum()
            B=joint(x1,x2)
            g=x2@adj(x1)
            assert V(g).sum()<=2*B+1.e-12
            angles,frames=np.linalg.eig(g)
            theta=np.angle(angles)
            inv=np.linalg.inv(frames)
            assert np.sum(theta**2)/d<=2*Gamma*B+1.e-12
            for r in (-.5,-.3,.1,.5):
                shift=(frames*np.exp(1j*r*theta)[...,None,:])@inv
                u,v=shift@x1,shift@x2
                near(v@adj(u),g)
                assert joint(u,v)<=(2+6*Gamma)*B+1.e-11
                count+=1
            assert joint(x2,x1)<=50*B+1.e-11
print(count,"joint unitary rotations and 48 exchange bounds passed.")

# Complete finite cyclic enumeration. Each draw has one selected link x,
# outer pin y and inner pin z. The remaining near record is held fixed.
# Both orders of the exchange have exactly the same reference mass.
angles=np.arange(9)*2*np.pi/9
X,Y,Z=np.meshgrid(angles,angles,angles,indexing='ij')
for beta in (.1,.7,3.,7.):
    S=6-4*np.cos(X)-np.cos(X-Y)-np.cos(X-Z)
    law=np.exp(-beta*S+.5*np.cos(Y)-.8*np.sin(Z))
    law/=law.sum()
    G=np.sin(Z)+.7*np.cos(Z)
    H=(law*G).sum((1,2))/law.sum((1,2))
    nextH=(law*H[:,None,None]).sum((0,2))/law.sum((0,2))
    right=(law*(H[:,None,None]-nextH[None,:,None])**2).sum()
    var=(law*(H[:,None,None]-(G*law).sum())**2).sum()
    H1,H2=H[:,None,None,None,None,None],H[None,None,None,:,None,None]
    Y1=nextH[None,:,None,None,None,None]
    pair=law[:,:,:,None,None,None]*law[None,None,None,:,:,:]
    B=S[:,:,:,None,None,None]+S[None,None,None,:,:,:]
    swap=(3,1,2,0,4,5)
    assert np.all(B.transpose(swap)<=50*B+1.e-12)
    near(pair.transpose(swap),pair*np.exp(beta*(B-B.transpose(swap))))
    near((pair.transpose(swap)*(H2-Y1)**2).sum(),right)
    near((pair*(H1-H2)**2).sum(),2*var)
    for A in (.2,2.,5.):
        good=beta*B<=A
        v=pair[good]
        # Test S4's argument with the exact density ratio on the good set.
        ratio=(v/pair.transpose(swap)[good]).max()
        assert ratio<=np.exp(49*A)+1.e-12
        assert var<=(1+ratio)*right+8*pair[~good].sum()+1.e-10
print("Four full pair enumerations and 12 restricted exchange estimates passed.")

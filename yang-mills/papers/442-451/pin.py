"""Numerical checks for CDXLV. Only NumPy is required. No asymptotic proof by sampling."""
import numpy as np

rng = np.random.default_rng(5189)
def finite_channel(q):
    # Counting measure on each finite set; q is the joint probability matrix.
    n,h = q.shape
    nu,mu = q.sum(axis=1), q.sum(axis=0)
    p = q / nu[:,None]
    sqrt_nu = np.sqrt(nu)
    T = q / np.sqrt(nu[:,None]*mu)
    K = np.zeros((n,n))
    H = rng.normal(size=n) + 1j*rng.normal(size=n)
    var = nu@abs(H)**2 - mu@abs((q.T@H)/mu)**2
    direct = 0.
    for mass in rng.dirichlet(np.ones(4)):
        a,z = rng.permutation(n),rng.permutation(n)
        A,B = nu[a],nu[z]
        c = A*B/(A+B)
        J = np.sum(q[a]*q[z]/(q[a]+q[z]),axis=1)
        D = np.sqrt(p[a]*p[z]).sum(axis=1)
        assert min(J-c*D**2) >= -1e-12 and max(J-c) <= 1e-12
        coarse = p@rng.dirichlet(np.ones(3),size=h)
        assert min(np.sqrt(coarse[a]*coarse[z]).sum(axis=1)-D) >= -1e-12
        w = np.divide(c*J,c-J,out=c.copy(),where=c-J>1e-12)
        f = rng.normal(size=h) + 1j*rng.normal(size=h)
        t = p@f
        v = p@abs(f)**2 - abs(t)**2
        assert min(A*v[a]+B*v[z]-w*abs(t[a]-t[z])**2) > -1e-11
        delta = (np.eye(n)[a]-np.eye(n)[z])/sqrt_nu
        K += mass*.5*(delta.T*w)@delta
        direct += mass*.5*J@abs(H[a]-H[z])**2
    assert var >= direct-1e-11
    slack = np.linalg.inv(np.eye(n)+K)-T@T.T
    assert np.linalg.eigvalsh(slack).min() > -1e-10

for _ in range(96):
    shape = tuple(rng.integers(3,13,size=2))
    q = np.exp(rng.normal(size=shape))
    finite_channel(q/q.sum())
finite_channel(np.ones((5,3))/15)
print('CDXLV F1, F2, direct loss, affinity and garbling: 97 finite channels passed')

def rot(v):
    return np.diag([np.exp(1j*v),np.exp(-1j*v)])
def adj(U):
    return np.conjugate(U).T
def sample():
    a,b = rng.normal(size=2)+1j*rng.normal(size=2)
    return np.array([[a,b],[-b.conjugate(),a.conjugate()]])/np.sqrt(abs(a)**2+abs(b)**2)
def product(links):
    P = np.eye(2)
    for U in links: P = P@U
    return P
for L in (1,2,5,10,25):
    for _ in range(20):
        path = [sample() for _ in range(L)]
        prefix = [product(path[:i]) for i in range(L+1)]
        t = rng.uniform(.1,2)
        face = [sample() for _ in range(4)]
        r = min(L,4)
        def action(v):
            p = [rot(v*i/L)@P for i,P in enumerate(prefix)]
            links = [adj(p[i])@p[i+1] for i in range(L)]
            for i,V in enumerate(links):
                assert np.max(abs(V-adj(prefix[i])@rot(v/L)@prefix[i]@path[i])) < 1e-12
            assert np.max(abs(product(links)-rot(v)@prefix[-1])) < 1e-12
            U = [V if i%2 else adj(V) for i,V in enumerate(links[:r])]+face[r:]
            return 1-np.trace(product(U)).real/2
        gap = (action(t/2)+action(-t/2))/2-action(0)
        assert abs(gap) <= (r/L)**2*t*t/8 + 1e-12
print('CDXLV F3: 100 SU(2) path lifts and single-face second differences passed')

# Check the pointwise wrapped-Gaussian inequality and its two-pin joint
# consequence on the infinite return limit. Factor q(z) at width s is
# compared with heat by bounding the ratio for each of its s increments.
def heat(x,v):
    angles = x[:,None]+2*np.pi*np.arange(-6,7)
    return np.sqrt(np.pi/v)*np.exp(-angles**2/(4*v)).sum(axis=1)
for b in (8,16,32):
    n = 3000
    z,t = rng.uniform(-np.pi,np.pi,n),rng.uniform(1,2,n)/b
    for s in (1,3,7):
        v = s/b
        test = np.sqrt(heat(z+t/2,v)*heat(z-t/2,v))/heat(z,v)
        assert min(test - np.exp(-t**2/(16*v))) > -5e-13
    q = lambda u: heat(u,1/b)*(1+b**-3*np.cos((2.*b**3)**2*u))
    ratio = np.sqrt(q(z+t/2)*q(z-t/2))/q(z)
    assert min(ratio - (1-b**-3)/(1+b**-3)*np.exp(-b*t**2/16)) > -5e-13
print('CDXLV heat overlap: 9000 ripple and 27000 Gaussian comparisons passed')

# Sample a finite portion of the multiplier spectrum using quadrature.
# For an unconditioned stationary pole c=1/2, s+1 shifted steps have
# combined affinity ratio >=exp(-4(s+1)/b^3) relative to heat.
nodes,probs = np.polynomial.legendre.leggauss(80)
probs *= .5
for b in (64,256,1024,4096):
    t = (1.5+nodes*.5)/b
    s = int(np.sqrt(b))
    n = np.arange(1,4*b+1)
    m = (4*np.sin(n[:,None]*t/2)**2/t**2)@probs
    assert np.argmin(m)==0 and 1-1/b**2 < m[0] < 1
    w = .5/np.expm1(b*(1+1/s)*t*t/8+8*(s+1)/b**3)
    slope = b*np.log1p(.5*probs@(w*4*np.sin(t/2)**2))
    print(f'CDXLV infinite-return mode 1 lower log rate, b={b}, s={s}: {slope:.8f}')

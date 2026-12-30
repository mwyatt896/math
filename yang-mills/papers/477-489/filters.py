"""Finite checks for CDLXXXII. Fourier and Gaussian identities, not Wilson estimates."""
import numpy as np
from scipy.integrate import quad
from scipy.special import eval_genlaguerre, gammaincinv, gammaln, gamma
from scipy.stats import ncx2

def symbol(a, n):
    # Y3 after substituting u=a*sinh(t) for the logarithmic singularity.
    def integrand(t):
        u = a*np.sinh(t)
        s = np.sqrt(a*a + 4*np.sin(u/2)**2)
        return (a*np.cosh(t)*np.exp(-2*n*np.arcsinh(s/2))
                / (np.pi*s*np.sqrt(4+s*s)))
    return quad(integrand, 0, np.arcsinh(np.pi/a),
                epsabs=5e-12, epsrel=5e-12, limit=300)[0]

pairs = 0
for a in np.geomspace(0.12, np.sqrt(8), 8):
    p=2*np.pi*np.arange(1024)/1024
    q=4*np.sin(p/2)**2
    # Direct 2D transverse Fourier sum versus two analytic reductions.
    temporal=np.mean(1/(a*a+q[:,None]+q[None,:]),axis=0)
    for n in (0,1,2,7,17,30):
        assert abs(np.mean(temporal*np.cos(n*p))-symbol(a,n))<1.e-11
        pairs+=1
print("Y3 transverse Fourier comparisons:",pairs)
err=[]
for r in [1e3,1e6,1e9,1e12,1e15,1e20]:
    for alpha in (0,0.1,0.2,0.4,0.6,0.8,0.95,1,1.5):
        n=np.floor(r**alpha)
        e=symbol(1/r,n)-max(0,np.log(r/(1+n)))/(2*np.pi)
        err.append(abs(e))
        assert abs(e)<0.7
print("Y3 normal-frequency samples:",len(err))
# Y1 and Y10. Use the radial Laguerre form of the Hermite expansion and
# independent integration using a conditional noncentral chi-square law.
D=3
s=D/2
q=gammaincinv(s,.5)
k=np.arange(1,301)
coeff=(np.exp(-q)*q**s*eval_genlaguerre(k-1,s,q)/(k*gamma(s))
       *np.exp(.5*(gammaln(k+1)+gammaln(s)-gammaln(k+s))))
assert .22<np.dot(coeff,coeff)<.25
for c in np.linspace(.0,.94,24):
    lag=np.dot(coeff**2,c**(2*k))
    direct=quad(lambda x: np.exp(-x)*x**(s-1)/gamma(s)*
                ncx2.cdf(2*q/(1-c*c),D,2*x*c*c/(1-c*c)),
                0,q,epsabs=1.e-12,epsrel=1.e-12)[0]-.25
    assert abs(lag-direct)<2.e-10
    assert 0<=lag<=.25*c*c+1.e-15
    if c>0:
        p=.5-2*lag
        assert 0<p<.5
        assert np.log(2)+p*np.log(p)+(1-p)*np.log1p(-p)>0
print("Y1, Y8 and Y10 median-ball comparisons:",24)

# Y2 path derivative and Y9 second derivative. SU(2) variable paths
# use a zero-divergence moving generator and smooth projected field.
rng=np.random.default_rng(482)
def matt(v):
    a,b,c,d=v
    return np.array([[a+1j*b,c+1j*d],[-c+1j*d,a-1j*b]])
def su():
    x=rng.normal(size=4)
    return matt(x/np.linalg.norm(x))
def adj(A):
    return A.conj().T
def ex(H,t):
    w=np.sqrt(max(0.,-.5*np.trace(H@H).real))
    return np.cos(t*w)*np.eye(2)+np.sinc(t*w/np.pi)*t*H
def gen():
    return matt(np.r_[0,rng.normal(size=3)])
def field(W):
    return (W-adj(W))/2
def packet(A,B,F):
    return A@field(B@F)@adj(A)
def first(A,B,F,L,H):
    # Vary A by left L, and B by the left generator adj(A) H A.
    Y=packet(A,B,F)
    return L@Y-Y@L+A@field(adj(A)@H@A@B@F)@adj(A)
for _ in range(48):
    A,B,F=su(),su(),su()
    L,H,M,N=gen(),gen(),gen(),gen()
    Y=packet(A,B,F)
    T=su()
    assert np.allclose(packet(T@A,B,F),T@Y@adj(T),atol=1e-13)
    def vary(U,V,l,h,t):
        return ex(l,t)@U,ex(adj(U)@h@U,t)@V
    def f(t):
        U,V=vary(A,B,M,N,t)
        return packet(U,V,F)
    def g(t):
        U,V=vary(A,B,M,N,t)
        return first(U,V,F,L,H)
    def h(t,u):
        U,V=vary(A,B,M,N,t)
        U1,V1=vary(U,V,L,H,u)
        return packet(U1,V1,F)
    t=1.e-5
    assert np.max(abs((f(t)-f(-t))/(2*t)-first(A,B,F,M,N)))<1.e-7
    t=5.e-5
    fd=(h(t,t)-h(t,-t)-h(-t,t)+h(-t,-t))/(4*t*t)
    assert np.max(abs((g(t)-g(-t))/(2*t)-fd))<2.e-6
print("Y2 and Y9 SU(2) frame comparisons:",48)


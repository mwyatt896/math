"""Last-face Taylor and bounded clipped-response checks on a finite Wilson strip.
Two adjacent square plaquettes sharing one edge, Z/29 gauge group.  Normalized
cosine electric action and nonconstant spatial magnetic action at every slice.
Exact geometry and finite sums, evaluated in floating point. No gap inference
for a continuum model. Run with assertions enabled, Python 3 and NumPy.
"""
import os
for env in ("OPENBLAS_NUM_THREADS","MKL_NUM_THREADS","OMP_NUM_THREADS"):
    os.environ[env]="1"
import numpy as np
from numpy.testing import assert_allclose
from math import exp, comb, factorial
from fractions import Fraction as Fr

if not __debug__:
    raise RuntimeError("Keep assertions enabled")
q = 29
beta,magnetic = 2.8,.27
phi = 2*np.pi*np.arange(q)/q
states = np.indices((q,q)).reshape(2,-1)
L,R = states
n=q*q
g = np.exp(.5*magnetic*(np.cos(phi[L])+np.cos(phi[R])))
t = beta*(1+np.cos(phi))
raw = np.exp(t)
scale = raw.mean()

def transfer(face):
    # Divergence-free Z/q flows are two loop currents i,j. The shared
    # link carries i-j. Three private links per loop and one shared link.
    a = np.fft.fft(face).real / (q*scale)
    i,j = np.indices((q,q))
    dual = a[i]**3 * a[j]**3 * a[(i-j)%q]
    kernel = np.fft.fft2(dual).real
    # Independent contraction, summing the shared-edge noise first.
    private = np.fft.fft(a**3).real
    common = np.sum([(face[k]/scale/q)*np.outer(np.roll(private,k),
                        np.roll(private,-k)) for k in range(q)],axis=0)
    assert_allclose(common,kernel,atol=2.e-13)
    assert kernel.min()>0
    result = kernel[(L[:,None]-L)%q,(R[:,None]-R)%q]
    return result*g[:,None]*g[None,:]

K = transfer(raw)
assert np.linalg.eigvalsh(K)[0]>-1.e-10
T = K/np.linalg.eigvalsh(K)[-1]
# Anchors X,Y are the first two interior sites of a seven-step bridge.
left,right = T[q+2],np.linalg.matrix_power(T,5)[:,q*9+4]
joint = left[:,None]*T*right[None,:]
joint /= joint.sum()
px,py = joint.sum(1),joint.sum(0)
E_x = joint/px[:,None]          # predict from X
E_y = joint.T/py[:,None]        # predict from Y
weighted = joint / np.sqrt(px[:,None]*py[None,:])
rho2 = np.linalg.svd(weighted,compute_uv=False)[1]**2
# A nonproduct kernel because the shared edge correlates loop increments.
assert abs(K[0,0]*K[0,q+1]-K[0,1]*K[0,q]) > 1.e-4
print("Z/29 two-plaquette strip, true squared angle %.9f"%rho2)
rng=np.random.default_rng(397)
samples=np.column_stack([np.sign(np.cos(phi[L])),np.sign(np.sin(phi[R])),
        np.cos(phi[(L+R)%q]),np.sign(rng.normal(size=(n,48))),
        np.sin(phi[L]),np.sign(np.sin(phi[(L-R)%q]))])
b=py@samples
f=E_x@(samples-b)
h=E_y@f
vf=px@f**2
vg=py@(samples-b)**2
vy=py@h**2
assert np.all(vf-vy<=vg/4+1.e-13)

def check(m,projected=False):
    face=np.ones_like(t)
    term=np.ones_like(t)
    term0=1.
    sum0=1.
    for k in range(1,m+1):
        term*=t/k
        face+=term
        term0*=2*beta/k
        sum0+=term0
    alpha=(exp(-2*beta)*sum0)**7
    eta=(1-alpha)**2/(4*alpha)
    M=transfer(face)
    ratio=M/K
    assert ratio.min()>=alpha-1.e-12 and ratio.max()<=1+1.e-12
    low=np.minimum(np.arange(q),q-np.arange(q))<=m
    allowed=low[L]&low[R]&low[(L-R)%q]
    if projected:
        # Project after gauge averaging. Fourier coefficients are nonnegative.
        a=np.fft.fft(raw).real/(q*scale)
        dual=a[L]**3*a[R]**3*a[(L-R)%q]
        assert dual.min()>=-1.e-16
        retained=np.fft.fft2((dual*allowed).reshape(q,q)).real
        d=dual[~allowed].sum()
        lower=retained.min()
        assert lower>d>0
        epsilon=d/lower
        eta=epsilon**2/(1-epsilon**2)
        M=retained[(L[:,None]-L)%q,(R[:,None]-R)%q]*g[:,None]*g[None,:]
        assert (abs(K/M-1)<=epsilon+1.e-11).all()
        print("Projected tail %.9g   retained minimum %.9g"%(d,lower))
    # Remove the final magnetic half-weight, which is independent of X.
    Q=(M@left)/g
    E_m=M.T*left[None,:]/(Q*g)[:,None]
    hm=E_m@f
    assert np.all(py@(h-hm)**2<=eta*(vf-vy)+1.e-13)
    # Each numerator belongs to the retained spin span and all use Q.
    nums=np.column_stack([Q,hm*Q[:,None]])
    ft=np.fft.fft2(nums.reshape(q,q,-1),axes=(0,1)).reshape(n,-1)/n
    assert np.max(abs(ft[~allowed]))<1.e-11
    # Visible canonical angle on the complex span; closed under conjugation.
    modes=states[:,allowed]
    B=np.exp((2j*np.pi/q)*(states.T@modes))/Q[:,None]
    U=np.linalg.qr(np.sqrt(py[:,None])*B,mode='reduced')[0]
    visible=np.linalg.svd(weighted@U,compute_uv=False)[1]**2
    upper=(visible+eta)/(1+eta)
    assert visible<=rho2+1.e-11 and rho2<=upper+1.e-11
    # Check the nonlinear clipping repair at low and near-critical prices.
    for u in (.035,.11,.23,.4):
        v=np.clip(b+hm/u,-1,1)
        if u==.035:
            assert abs(v).max()==1.
        ev=py@v
        dev=v-ev
        result=px@(E_x@dev)**2-u*(py@dev**2)
        assert np.all(vf-u*vg<=result+eta*(vf-vy)/u+1.e-12)
        assert np.all(vf-(u+eta/(4*u))*vg<=result+1.e-12)
    print("m=%2d  modes=%3d  eta=%.5g  visible=%.10f  bound=%.9f"%
          (m,len(modes.T),eta,visible,upper))

def star():
    # SU(2) star at a vertex of an even cubic spatial torus. All asserted
    # constants below use exact integer or rational computations.
    d,limit=6,96
    multiplicity=[[1]]
    for k in range(limit):
        prev=multiplicity[-1]
        block=[(prev[j-1] if j else 0)+(prev[j+1] if j+1<len(prev) else 0)
               for j in range(k+2)]
        assert sum((j+1)*x for j,x in enumerate(block))==2**(k+1)
        multiplicity.append(block)
    def one_high(m,k):
        return sum(comb(k,r)*(d-1)**(k-r)*sum(
            a*b for a,b in zip(multiplicity[r][m+1:],multiplicity[k-r][m+1:]))
            for r in range(k+1))
    for m in range(10):
        # Combine d truncated character series by the SU(2) fusion rule.
        fac={(0,0):1}
        upto=2*m+4
        for _ in range(d):
            next_fac={}
            for (k,j),old in fac.items():
                for r in range(upto-k+1):
                    for a,mu in enumerate(multiplicity[r][:m+1]):
                        if mu==0: continue
                        weight=comb(k+r,r)*mu*old
                        for h in range(abs(j-a),j+a+1,2):
                            key=(k+r,h)
                            next_fac[key]=next_fac.get(key,0)+weight
            fac=next_fac
        for k in range(upto+1):
            drop=d**k*multiplicity[k][0]-fac.get((k,0),0)
            assert one_high(m,k)<=drop<=d*one_high(m,k)
            if k<2*m+2:
                assert drop==0
            if k==2*m+2:
                assert drop==comb(k,m+1)*(d*(d-1)**(m+1)-comb(d,2))
    # High-spin union bound through degree 96 plus geometric tail.
    beta=Fr(14,5)
    m,side=13,32
    exact=sum(d*one_high(m,k)*(beta/2)**k/factorial(k) for k in range(limit+1))
    remainder=(d*beta)**(limit+1)/factorial(limit+1)/(1-d*beta/(limit+2))
    D=exact+remainder
    assert D<Fr(119,10**8)
    w=(side**3//2)*D/(1-D**2)
    assert w<Fr(1,50)
    eta=(w/(1-w*w/6))**2
    assert eta<Fr(38,10**5)
    print("Exact SU(2) star checks, degree 0 through 2m+4, cutoffs m=0 to 9")
    print("SU(2) beta=14/5, side 32, m=13, D<=%.12g, eta<=%.12g (values rounded)"%
          (float(D),float(eta)))

if __name__=='__main__':
    star()
    for degree in [2,6,9,10,11,12]:
        check(degree)
    for degree in [2,3,4]:
        check(degree,True)
    print("Independent link sum, 477 predictions and 1908 clipped comparisons passed.")

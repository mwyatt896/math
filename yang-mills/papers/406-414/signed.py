"""One signed conditional update on finite Wilson strips.
Z/2: exact proof at all endpoints for every length at least seven.
Rational arithmetic with outward Loewner rounding and exact integer minors.
Z/29: floating-point cross-check on the example of VII p. 10 only.
Python 3.10+ and NumPy, with assertions enabled.
"""
if not __debug__:
    raise RuntimeError("Keep assertions enabled")
import os
for e in ("OPENBLAS_NUM_THREADS","MKL_NUM_THREADS","OMP_NUM_THREADS"):
    os.environ[e]="1"
from fractions import Fraction as Q
from itertools import product
import numpy as np

def exact_transfer(d):
    z=2**d
    bits=range(z)
    # each private link carries its face's current, shared links carry the xor
    def length(v):
        b=[v>>k&1 for k in range(d)]
        return sum((3 if k in [0,d-1] else 2)*b[k] for k in range(d))+sum(p^q for p,q in zip(b,b[1:]))
    currents=[49**length(k)*50**(3*d+1-length(k)) for k in bits]
    kernel=[sum((-1)**((x&k).bit_count())*currents[k] for k in bits) for x in bits]
    assert min(kernel)>0
    magnetic=[7**j.bit_count()*50**(d-j.bit_count()) for j in bits]
    return np.array([[kernel[i^j]*magnetic[j] for j in bits] for i in bits],dtype=object)

def forms(J,witness=None):
    n=len(J)
    p=J.sum(1)
    r=J.sum(0)
    P=J.sum()
    A=np.arange(n)//(n//2)
    C=np.array([[Q(int(e==a)) for e in A]for a in range(2)],dtype=object)
    # Coordinate basis g. h=E[g|A], U=E[h|X]+E[g-h|X,A], W=E[U|X,B].
    h=C*r/(C@r)[:,None]
    pxA=J@C.T
    U=(pxA@h/p[:,None])[:,None,:]+J[:,None,:]*C[None,:,:]/pxA[:,:,None]-h[None,:,:]
    pxB=J.reshape(n,2,n//2)
    W=(pxB.transpose(0,2,1)@U)/pxB.sum(1)[:,:,None]
    # Check centered prediction identity before centering.
    assert np.array_equal((W*pxB.sum(1)[:,:,None]).sum(axis=1),J)
    assert np.array_equal((U*pxA[:,:,None]).sum(axis=1),J)
    U=U-Q(1,P)*r
    W=W-Q(1,P)*r
    # The floor error per Gram entry is bounded by 5/scale since
    # each centered coefficient lies in [-2,2]. Pay n times this on the
    # diagonal. All forms returned are scaled by (P*scale)^2.
    scale=2**64
    cv=(np.diag(r)*P-np.outer(r,r))*scale**2
    def gram(Z,p,upper):
        Z=Z.reshape(-1,n)
        assert all(isinstance(x,Q) and abs(x)<=2 for x in Z.ravel())
        L=(Z*scale)//1
        E=5*scale*n*P*np.identity(n,dtype=object)
        return ((L.T*p.ravel())@L+upper*E)*P
    GW=gram(W,pxB.sum(1),1)
    if witness is not None:
        v=np.array(witness,dtype=object)
        GU=gram(U,pxA,-1)
        rho=Q(v@GU@v,v@cv@v)
        assert rho> (Q(515,1000) if n==4 else Q(554,1000))
        print("  U witness lower bound (rounded) %.9f"%float(rho))
    return cv,GW

def pos(H):
    # Positive pivots in fraction-free symmetric elimination.
    m=H.copy()
    last=1
    while len(m):
        a=m[0,0]
        assert a>0
        T=a*m[1:,1:]-np.outer(m[0,1:],m[0,1:])
        assert not np.any(T%last)
        m=T//last
        last=a


for d in (2,3):
    H=exact_transfer(d)
    n=len(H); m=Q(1715,10000) if d==2 else Q(2525,10000)
    for b in range(7,13):
        R=np.linalg.matrix_power(H,b-2)
        for i,j in product(range(n),repeat=2):
            J=H[i,:,None]*H*R[None,:,j]
            v=None
            if (d,i,j)==(2,3,1):v=[0,0,1,-4]
            if (d,i,j)==(3,6,2):v=[0,0,0,0,-1,0,2,2]
            CV,GW=forms(J,v)
            pos((m.numerator*CV-m.denominator*GW)[1:,1:])
        print("Z/2 d=%d n=%d all %d pin pairs certified"%(d,b,n*n))
    # Cross ratios of columns of H^10 control the relative variation of
    # every longer bridge against each at length twelve.
    D=np.max([max(Q(a,b) for a,b in zip(R[:,j],R[:,i]))/
              min(Q(a,b) for a,b in zip(R[:,j],R[:,i])) for i,j in product(range(n),repeat=2)])
    K=Q(100012,100000)
    assert D<=K
    err=(K-1)/2
    eu=err*(3+err)
    ew=eu+err*(2+eu)
    hi=Q(4142,10000) if d==2 else Q(5025,10000)
    lo=Q(717,1000) if d==2 else Q(744,1000)
    assert hi*hi>=m
    assert lo*lo<= (Q(515,1000) if d==2 else Q(554,1000))
    assert K*(hi+ew)**2 < (Q(172,1000) if d==2 else Q(253,1000))
    assert (lo-eu)**2/K > (Q(51,100) if d==2 else Q(55,100))
    print("Length-12 column cross-ratio %.11f, certified extension"%float(D))


def cyclic():
    q=29
    n=q*q
    L,R=np.indices((q,q)).reshape(2,n)
    c=np.cos(2*np.pi*np.arange(q)/q)
    a=np.fft.fft(np.exp(2.8*c)).real
    a/=a[0]
    kern=np.fft.fft2((a[L]**3*a[R]**3*a[(L-R)%q]).reshape(q,q)).real
    mag=np.exp(.27*(c[L]+c[R]))
    H=kern[(L[:,None]-L)%q,(R[:,None]-R)%q]*mag[None,:]
    H/=n
    assert H.min()>0
    V=H[:,9*q+4]
    for _ in range(4): V=H@V
    M=H[q+2,:,None]*H*V[None,:]
    M/=M.sum()
    py=M.sum(axis=0)
    px=M.sum(axis=1)
    panel=M.reshape(n,q,q)
    m=py.reshape(q,q)
    mu=m/m.sum(axis=1,keepdims=True)
    U=M-px[:,None]*py
    G=(U.T/px)@U
    J=panel.sum(axis=2)
    D=panel/J[:,:,None]-mu
    E0=np.zeros_like(G)
    for i in range(q):
        index=slice(i*q,(i+1)*q)
        E0[index,index]=(D[:,i,:].T*J[:,i])@D[:,i,:]
    dx=(D*J[:,:,None]).reshape(n,n)
    E0-=(dx.T/px)@dx
    Z=panel.sum(axis=1)
    E1=np.zeros_like(G)
    for start in range(0,n,40):
        j=slice(start,start+40)
        A=panel[j].transpose(0,2,1)/Z[j,:,None]-J[j,None,:]/px[j,None,None]
        B=(A[:,:,:,None]*D[j,None,:,:]).reshape(-1,n)
        E1+=(B.T*Z[j].ravel())@B
    y=py**.5
    def top(matrix):
        A=matrix/y[:,None]/y
        assert np.linalg.norm(A@y)<1.e-12
        return np.linalg.eigvalsh(A)[-1]
    values=np.array([top(T) for T in [G,G+E0,G+E1]])
    assert np.allclose(values,[.143768943,.160207090,.143842491],atol=1.e-9,rtol=0.)
    print("Z/29 floating squared gains, true %.9f, U %.9f, W %.9f"%tuple(values))
cyclic()

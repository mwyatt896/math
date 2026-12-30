"""Reproduce checks in Three Wilson intervals and the periodic vacuum.
Run without Python optimization. These controls do not simulate 4D continuum Yang-Mills.
"""
import itertools
import math
import numpy as np
import mpmath as mp
from scipy.integrate import quad

if not __debug__:
    raise RuntimeError("Assertions must be enabled")
rng = np.random.default_rng(372)

def check_angle(K):
    best = 0.
    for a,c in itertools.product(range(len(K)), repeat=2):
        joint = K[a,:,None] * K * K[None,:,c]
        z = joint / np.sqrt(joint.sum(1)[:,None] * joint.sum(0)[None,:])
        s = np.linalg.svd(z,compute_uv=False)
        assert abs(s[0]-1)<1.e-12
        K2=K@K
        D=K*np.sqrt((K[a,:,None]*K[None,:,c])/(K2[:,c,None]*K2[None,a,:]))
        assert np.allclose(D,z)
        gram=D.T@D
        for m in (1,2,3):
            cost=(s[1:]**(2*m)).sum()
            assert np.isclose(np.linalg.matrix_power(gram,m).trace(),1+cost)
            if cost>0:
                ratio=(s[1:]**(2*m+2)).sum()/cost
                assert ratio<=s[1]**2+1.e-12 and s[1]<=cost**(.5/m)+1.e-10
        best = max(best, s[1])
    return best

def check_heat(p,m=6):
    K = (np.ones((2,2)) + p*np.array([[1,-1],[-1,1]]))/2
    angle = check_angle(K)
    assert np.isclose(angle, p/(1+p*p))
    assert abs(math.acosh(.5/angle)+math.log(p)) < 1.e-12
    states = np.array(list(itertools.product(range(2), repeat=m)))
    law = K[states, np.roll(states,1,axis=1)].prod(axis=1)
    law /= law.sum()
    root = np.sqrt(law)
    I = np.eye(len(law))
    Q = []
    for j in range(m):
        others = np.delete(states,j,axis=1)
        same = (others[:,None,:] == others[None,:,:]).all(axis=2)
        P = root[:,None]*root[None,:]*same/(same @ law)[:,None]
        Q.append(I-P)
    A = sum(Q)
    val,U = np.linalg.eigh(A)
    assert abs(val[0])<1.e-12 and val[1]>=1-2*angle-1.e-12
    U=U[:,1:]
    val=val[1:]
    f=U.T@(root*(2*states[:,0]-1))
    def basis(Qj):
        return U.T@Qj@U
    W = np.array([f@(2*basis(Qj)/(val[:,None]+val[None,:]))@f for Qj in Q])
    assert abs(W.sum()-1)<1.e-11
    w=np.sqrt(np.maximum(W,0))
    assert np.all((w-angle*(np.roll(w,1)+np.roll(w,-1)))[1:]<=2.e-10)
    def logcost(T):
        v,X=np.linalg.eigh(T)
        return ((X.T@f)**2)@np.log(v)
    A0=np.diag(val)
    L = val[:,None]
    R = val[None,:]
    Rkernel = 1/(.5*(L+R))
    np.divide(np.log(L)-np.log(R),L-R,where=abs(L-R)>1.e-8,out=Rkernel)
    for j in range(m):
        B=basis(Q[j])
        s=f@(B*Rkernel)@f
        change=logcost(A0+B)-logcost(A0)
        assert .5*s-2.e-9<=change<=s+2.e-9

for p in [.12,.25,.52,.74,.9]:
    check_heat(p)
print("5 sign rings passed. Exact bridge rate, energy, remote recurrence and log cost.")

def matrix_checks(d,b,w,P,j):
    raw=rng.uniform(.05,1,(d,d))
    K=raw@raw.T
    v=np.linalg.eigvalsh(K)
    v=(v/v[-1])[::-1]
    T=K/np.linalg.eigvalsh(K)[-1]
    r=check_angle(T)
    if r<.5:
        assert v[1] <= 2*r/(1+np.sqrt(1-4*r*r))+1.e-10
    B=rng.normal(size=(d,d))+1j*rng.normal(size=(d,d))
    M=P-2*w
    Z=lambda t: (v**t).sum()
    def C(s):
        return (v**s)@(abs(B)**2)@(v**(M-s))/Z(P)
    h=P//2
    G=np.log(Z(h)*Z(P-h)/Z(P))
    assert (Z(P)-1)/np.sqrt(Z(P))<=v[1]**h * np.exp(G/2)+1.e-12
    nu=abs(B)**2*(v**M)[None,:]/Z(P)
    Q=B.T.conj()@B
    F4=((Q@Q).diagonal().real@v**(P-4*w))/Z(P)
    delta=nu.sum(0)@(1-v**b)
    assert delta**2<=(1-Z(P+b)/Z(P))*F4+1.e-10
    y=rng.normal(size=d)+1j*rng.normal(size=d)
    assert abs(nu.sum(0)@y)**2<=F4*(v**P@abs(y)**2)/Z(P)+1.e-10
    D=nu.sum(1)@v**(j*b)
    assert -1.e-10<=C(j*b)-D<=j*delta+(j*b/M)*C(M)+1.e-10
    mean=(B.diagonal()@v**(P-w))/Z(P)
    assert abs(B[0,0]-mean)**2<=(Z(P)-1)*(C(j*b)-abs(mean)**2)+1.e-10

for d in range(2,7):
    for i in range(18):
        matrix_checks(d,3,3,23+i,3)
print("90 positive transfer tests passed. Angles, cycle traces and equations (6)-(12), odd and even periods.")

def thermal(N,m=1.):
    # geometric sums, independent of the very large number of pairs
    n=math.floor(math.exp(m*N))
    q=math.exp(-m*N)
    def geo(x):
        return -math.expm1(-x)/math.expm1(x/n)
    logZ=n*math.log1p(q)+sum((-1)**(k+1)*q**k*geo(k*N)/k for k in range(1,10))
    corr=q*(geo(1)+geo(N-1))*math.exp(-logZ)
    return math.exp(logZ),corr
for N in (10,20,40,80,160):
    z,c=thermal(N)
    print(f"N={N:3d}   Z={z:.7f}   periodic C1={c:.7f}")
assert abs(z-math.e)<.02 and abs(c-(1-math.exp(-1))/math.e)<.002

def matrix_power(A,k):
    B=mp.eye(A.rows)
    while k:
        if k%2:
            B=B*A
        A=A*A
        k//=2
    return B

def path(n):
    # Resolve exponentially small entries and large powers of a near-identity matrix.
    b=n**(5*n)
    mp.mp.dps=2*len(str(b))+55
    mu=mp.mpf('.4')
    A=mp.diag([0]+[-mp.sqrt(n)]*(n-1)+[-mu])
    for j in range(n):
        A[j,j+1]=A[j+1,j]=mp.mpf(1)/n**2
    J=mp.zeros(n+1)
    J[0,n]=J[n,0]=1
    K=mp.expm(A/b)+J/(mp.mpf(b)**2)
    values,U=mp.eigsy(K)
    assert min(values)>0
    stride=U*mp.diag([t**b for t in values])*U.T
    if n<=8:  # independently check the discretization at small orders
        assert mp.norm(stride-matrix_power(K,b)) < mp.mpf("1.e-35")
    inv=U*mp.diag([1/t for t in values])*U.T
    H=4
    p=1
    def ins(w):
        return ((stride**p)*J*(stride**(w-p))-(stride**(p+1))*J*(stride**(w-p-1)))*inv
    def tr(T):
        return mp.fsum(T[i,i] for i in range(n+1))
    Z=tr(stride**(2*H))
    B=ins(3)
    actual=tr(B.T*stride*B*stride)/Z
    Bh=ins(H)
    G=mp.matrix(n+1)
    Kh=stride**H
    L=stride**(H-1)
    for i,j in itertools.product(range(n+1),repeat=2):
        G[i,j]=Bh[i,j]/Kh[i,j]
    # Contract opposite endpoints i,k. Check against direct summation on small paths.
    terms=[]
    for i,k in itertools.product(range(n+1),repeat=2):
        v=mp.matrix([stride[i,j]*L[j,k] for j in range(n+1)])
        w=mp.matrix([stride[k,r]*L[r,i] for r in range(n+1)])
        terms.append(G[i,k]*mp.fdot(v,G*w))
    val=mp.fsum(terms)/Z
    if n<=8:
        brute=mp.fsum(stride[i,j]*L[j,k]*stride[k,r]*L[r,i]*G[j,r]*G[i,k]
                      for i,j,k,r in itertools.product(range(n+1),repeat=4))/Z
        assert abs(brute-val)<mp.mpf('1.e-25')
    return float(actual),float(val)

for n in (4,8,12,16,20,24):
    unfolded,folded=path(n)
    print(f"Path n={n:2d}   physical={unfolded:.10f}   folded={folded:.10f}")
assert 0 < folded < unfolded/100 and unfolded>.03

for theta in (.01,.1,.3,.7,1.4,2.6):
    for s in (.005,.02,.05,.15,.4,1,2):
        x=math.exp(-s)
        disc=quad(lambda t:(1-x*x)/((1-x)**2+4*x*math.sin(t/2)**2),
                  0,theta,epsabs=1.e-11)[0]/math.pi
        pred=2*math.atan(math.tan(theta/2)/math.tanh(s/2))/math.pi
        assert abs(disc-pred)<1.e-9
print("42 harmonic measure comparisons passed.")
print("Finite controls only. The Wilson scaling estimates remain open.")


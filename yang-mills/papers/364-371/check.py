"""Finite controls for Wilson time, local resampling and the mass-gap test.
Requires Python 3, NumPy and SciPy. No cutoff or physical gap is computed.
"""
import math
import itertools
import numpy as np
import scipy.linalg as la
from scipy.special import iv
rng = np.random.default_rng(364)

def near(a,b,tol=3e-9):
    np.testing.assert_allclose(a,b,atol=tol,rtol=tol)
def check(x):
    if not x: raise ArithmeticError("failed comparison")
def sq(x):
    return np.sum(x*x)

# Quaternionic SU(2) temporal gauge transformation. The shifted arrays
# use source at (t+1), frame at t given by original temporal link.
def mul(a,b):
    a0,b0=a[...,0:1],b[...,0:1]
    u,v=a[...,1:],b[...,1:]
    return np.concatenate((a0*b0-(u*v).sum(axis=-1,keepdims=True),
                           a0*v+b0*u+np.cross(u,v)),axis=-1)
def inv(a):
    return a*np.array([1,-1,-1,-1])
def shift(a,j):
    return np.roll(a,-1,axis=j)
def faces(U):
    out=[]
    for i,j in itertools.combinations(range(4),2):
        a,b=U[i],U[j]
        out.append(mul(mul(a,shift(b,i)),inv(mul(b,shift(a,j))))[...,0])
    return np.array(out)
for period in [5,6,7]:
    U=rng.normal(size=(4,period,3,3,3,4))
    U/=la.norm(U,axis=-1,keepdims=True)
    V=np.array([mul(mul(U[0],shift(U[j],0)),inv(shift(U[0],j))) for j in range(4)])
    near(U[0],V[0]);near(np.roll(faces(U),-1,axis=1),faces(V))
print("Temporal gauge shift passed on 3 quaternionic SU(2) lattices.")

# One shared plaquette, other links fixed. U(1) periodic quadrature.
n=128
t=2*np.pi*np.arange(n)/n
x,y=t[:,None],t[None,:]
omega=np.fft.fftfreq(n,1/n)
def deriv(f,i):
    k=omega[:,None] if i==0 else omega[None,:]
    return np.fft.ifft(1j*k*np.fft.fft(f,axis=i),axis=i).real
for beta in [.2,1.7,6.,11.]:
    V=1-np.cos(x-y)+.27*np.sin(x)+.34*np.cos(y)
    p=np.exp(-beta*V);p/=p.sum()
    def P(f,i):
        return (p*f).sum(axis=i,keepdims=True)/p.sum(axis=i,keepdims=True)
    def mean(f):return (p*f).sum()
    for _ in range(12):
        u=sum(z*np.sin(i*x+j*y+.3) for i,j,z in zip(rng.integers(1,6,5),
            rng.integers(-5,6,5),rng.normal(size=5)))
        a,b=deriv(u,0),deriv(u,1)
        L=[-deriv(g,i)+beta*g*deriv(V,i) for i,g in enumerate([a,b])]
        Q=[u-P(u,i) for i in range(2)]
        near(mean(L[0]*L[1]),mean(deriv(a,1)**2-beta*np.cos(x-y)*a*b))
        near(deriv(Q[1],0),a-P(a,1)+beta*P(Q[1]*np.sin(x-y),1),2e-7)
        eta=1/(5*(1+beta))
        e=[mean(u*(L[i]/beta+eta*Q[i])) for i in range(2)]
        mu=la.eigvalsh([[1,math.sqrt(beta*eta)],[math.sqrt(beta*eta),eta]])[-1]
        check(mean((L[0]/beta+eta*Q[0])*(L[1]/beta+eta*Q[1]))>=-mu*math.sqrt(e[0]*e[1])-1e-9)
print("48 U(1) quadratures passed for drift, mixed derivatives and the jump estimate.")

# Reversible two-state nearest-neighbor ring. Work in probability square-root coordinates.
# Layer projections Q are the only generator here, so (3) holds with mu=1.
for n in [7,8]:
    X=np.array(list(itertools.product([-1.,1.],repeat=n)))
    p=np.exp(.58*(X*np.roll(X,1,axis=1)).sum(axis=1)+.05*X.sum(axis=1))
    p/=p.sum()
    w=np.sqrt(p)
    I=np.eye(len(p))
    def predict(i):
        r=np.arange(len(p))
        s=r^(1<<(n-i-1))
        P=np.zeros_like(I)
        P[r,r]=p/(p+p[s])
        P[r,s]=w*w[s]/(p+p[s])
        return P
    Q=np.array([I-predict(i) for i in range(n)])
    H=Q.sum(axis=0)
    l,U=la.eigh(H);l[0]=0
    near(H@w,0)
    d=(X[:,0]-X[:,1])*w
    h=(X[:,4]-X[:,5])*w
    di=np.minimum(np.arange(n),n-np.arange(n))
    di=np.minimum(di,np.roll(di,1))
    for t in [.001,.01,.3,1.7]:
        u=U@(np.exp(-t*l)*(U.T@d))
        v=Q@u
        for theta in [.12,.88,1.1]:
            s=np.sinh(theta*di)
            Fdot=-2*(s*s@v)@(H@u)
            rhs=-2*sq(s@v)-np.sum((s[:,None]-s[None,:])**2*(v@v.T))
            near(Fdot,rhs,1e-7)
            check(Fdot<=4*(np.cosh(theta)-1)*((1+s*s)@np.sum(v*v,axis=1))+1e-8)
            R=min(di[4],di[5])
            check(abs(h@(d-u))<=np.exp(2*t*(np.cosh(theta)-1))*la.norm(h)*la.norm(d)/np.cosh(theta*R/2)**2+1e-8)
    # Integrated variance profile via the Sylvester equation.
    ell=l[:,None]+l[None,:]
    rd=U.T@d
    rh=U.T@h
    def split(a,b):
        return np.array([2*np.sum(np.outer(a,b)*(U.T@q@U)/np.where(ell==0,np.inf,ell)) for q in Q])
    wd,wh=split(rd,rd),split(rh,rh)
    near(wd.sum(),sq(d));near(wh.sum(),sq(h))
    near(split(rh,rd).sum(),h@d)
    check(abs(h@d)<=np.sum(np.sqrt(np.maximum(0,wd*wh)))+1e-8)
    cls=[]
    for i in range(2):
        p0=I
        for j in range(i,n-n%2,2):
            p0=p0@(I-Q[j])
        near(p0@p0,p0);cls.append(p0)
    Y=cls[0]+cls[1]-I
    for j in range(3):
        near((X[:,3]*w)@np.linalg.matrix_power(Y,j)@(X[:,0]*w),(X[:,3]*w)@(X[:,0]*w))
    inds=[0,2,4]
    D=I
    for i in inds:D=D@(I-Q[i])
    check(la.eigvalsh(Q[inds].sum(axis=0)-I+D)[0]>-1e-8)
print("Odd and even rings passed the weighted energy identity, finite propagation bound,")
print("integrated dissipation, parity polynomial locality and simultaneous erasure.")

# Fourier multiplier of an explicit stationary covariance with wave speed one.
# e^{-m r} in one dimension, generator p^2+m^2. Laplace transform of
# c cosh(s sqrt(gamma)) minus shifted wave is exponentially small in r.
# At p>sqrt(gamma), the resolvent formula follows by partial fractions.
for mass in [.5,1.,2.]:
    for gamma in [.1,.2]:
        for r in [.05,.6,2.]:
            for p0 in [1.,2.,4.]:
                from scipy.integrate import quad
                M=math.sqrt(mass**2+p0*p0-gamma)
                got=quad(lambda x:2*mass/math.pi*p0/(p0*p0-gamma)/(x*x+M*M),
                         0,np.inf,weight="cos",wvar=r,epsabs=1e-11)[0]
                near(got,p0*mass/(p0*p0-gamma)/M*math.exp(-M*r),2e-9)
print("54 one-dimensional Gaussian resolvent controls passed.")

# Sine-square filter and its polynomial identity.
for J in [2,4,8,23,97]:
    t=np.linspace(0,np.pi,1025)
    q=(np.sinc(J*t/(2*np.pi))/np.sinc(t/(2*np.pi)))**2
    near(q,(J+sum(2*(J-j)*np.cos(j*t) for j in range(1,J)))/J**2)
    check(np.all(q*(1-np.cos(t))*J**2<=2+1e-10))
# PSD deletion for a U(1) periodic crossing plane with a test half-weight.
for beta in [.4,2.,5.]:
    x=np.linspace(0,2*np.pi,48,endpoint=False)
    K=np.exp(-beta*(1-np.cos(x[:,None]-x[None,:])))
    c=np.exp(-beta)*iv(0,beta)
    check(la.eigvalsh(K-c)[0]>-1e-9)
    other=np.exp(np.cos(2*x[:,None]-2*x[None,:])-1)
    check(la.eigvalsh((K-c)*other)[0]>-1e-9)
print("Fejer multipliers and positive-kernel deletion controls passed.")

# Outward-safe inequalities via rational bounds pi<22/7, 1-cos(x)<=x^2/2.
from fractions import Fraction as F
n=128
d=n*n+n-1
pi_hi=F(22,7)
lower_F=F(11*n*n,12)/pi_hi**2 * F(7,4*n)-11
lower_M=F(11*n*n,12*(1+2*n))/pi_hi**2
# For the first two printed strict decimal claims use the sharper 355/113 bound.
pi_up=F(355,113)
check(F(11*n*n,12)/pi_up**2*F(7,4*n)-11>F(980,100))
check(F(11*n*n,12*(1+2*n))/pi_up**2>F(592,100))
check(lower_F>2 and lower_M>5 and F(11,1+2*n)<F(43,1000))
check(1/(1-pi_hi**2/(2*n*n))<F(17,16))
L=11*n*n/(12*math.pi**2)
c=1-math.cos(2*math.pi/n)
Lm=L*d/(n*(1+2*n))
print("SU(128) fundamental exponent %.8f, mixed exponents %.8f and %.8f." %
      (L*(7/(4*n)-6*c),Lm*n/d,6*Lm*n*c/d))
print("Rational checks passed for all stated strict center thresholds.")


# Enumerate finite independent rotation columns. Check Doob expansion,
# scalar quadratic variation and the reverse recurrence lower bound.
def rot(q):
    q=q/la.norm(q);a=q[0];v=q[1:]
    S=np.array([[0,-v[2],v[1]],[v[2],0,-v[0]],[-v[1],v[0],0]])
    return (a*a-v@v)*np.eye(3)+2*np.outer(v,v)+2*a*S
for _ in range(20):
    K=4
    R=np.array([[rot(rng.normal(size=4)) for _ in range(3)] for _ in range(K)])
    probs=rng.dirichlet([1.,2.,3.],size=K)
    M=np.einsum("ij,ijab->iab",probs,R)
    a=rng.normal(size=(K,3))
    c=a.copy()
    for j in range(K-2,-1,-1):
        c[j]+=M[j+1]@c[j+1]
    check(sq(c)>=sq(a)/4)
    cov=np.zeros((K,K))
    for row in itertools.product(range(3),repeat=K):
        w,obs,prd,d=1.,np.zeros(3),np.eye(3),np.zeros(K)
        for j,k in enumerate(row):
            w*=probs[j,k]
            d[j]=(prd@(R[j,k]-M[j])@c[j])[0]
            prd=prd@R[j,k]
            obs+=prd@a[j]
        near(obs[0]-(M[0]@c[0])[0],sum(d))
        cov+=w*np.outer(d,d)
    near(cov,np.diag(np.diag(cov)))
print("20 shared-path column checks passed with 81 outcomes per column.")

# One-dimensional vectors for midpoint localization with extra coordinates.
# The tensor formula reduces opposite and adjacent overlaps to products.
for b in range(2,34):
    for widths in [[b]*7,[b,b+1,b,b+1,b+1,b,b]]:
        C=np.r_[0,np.cumsum(widths)]
        n=len(widths)
        def w(x):
            x=x%C[-1];i=np.searchsorted(C,x,side="right")-1
            theta=np.pi/2*max(0,x-C[i]-.5)/(widths[i]-.5)
            a=np.zeros(2*n)
            a[i],a[(i+1)%n]=np.cos(theta)**2,np.sin(theta)**2
            a[n+i]=np.sqrt(2)*np.sin(theta)*np.cos(theta)
            return a
        omega=np.pi/(2*b-1)
        for x in range(C[-1]):
            v,h,y=w(x),w(x+.5),w(x+1)
            for s in [v,h]:
                near(s@s,1);near(sum(s[:n]),1)
                for j in np.nonzero(s[:n]>1e-12)[0]:
                    check((x-C[j])%C[-1]<widths[j] or (C[j]-x)%C[-1]<widths[j-1])
            check(1-v@y<=omega**2+1e-11)
            check(1-min(v@h,h@y)**2<=omega**2/2+1e-11)
print("All midpoint overlap and support checks passed for 64 grids.")
print("All tests are finite checks. No numerical test establishes an interacting-limit estimate.")


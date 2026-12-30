"""Finite tests for CCCLVII-CCCLXIII. No interacting continuum estimate.
Python 3, numpy, scipy. Set OPENBLAS_NUM_THREADS=1 for reproducible timings.
"""
import math
from itertools import product,combinations
import numpy as np
import scipy.linalg as la
from scipy.special import gammainc

def near(x,y,tol=3e-10):
    np.testing.assert_allclose(x,y,atol=tol,rtol=tol)

def require(x,msg):
    if not x: raise ArithmeticError(msg)

rng=np.random.default_rng(357)

def quat(x,y):
    return np.r_[x[0]*y[0]-x[1:]@y[1:], x[0]*y[1:]+y[0]*x[1:]+np.cross(x[1:],y[1:])]
def conj(x):
    return np.r_[x[0],-x[1:]]
def group_test():
    axis=np.array([0.,1.,0.,0.])
    t=1e-6
    for _ in range(150):
        x,y=rng.normal(size=(2,4))
        x/=la.norm(x); y/=la.norm(y)
        near(la.norm(quat(x,y)-quat(y,x)),2*la.norm(np.cross(x[1:],y[1:])))
        U=quat(x,y)
        f=lambda a:1-quat(quat(x,np.cos(a)*np.array([1.,0.,0.,0.])+np.sin(a)*axis),y)[0]
        near((f(t)-f(-t))/(2*t),quat(quat(x,axis),conj(x))[1:]@U[1:],tol=1e-8)
    # Normalization of the clipped chi-square coefficient by the truncated gamma law
    kappa=(15*gammainc(3.5,.5)-9*gammainc(2.5,.5)+3*(gammainc(1.5,.5)-gammainc(2.5,.5)))/math.sqrt(6)
    from scipy.integrate import quad
    value=quad(lambda t:min(1,t)*(t-3)*math.sqrt(t)*math.exp(-t/2)/math.sqrt(12*math.pi),0,1)[0]
    value+=quad(lambda t:(t-3)*math.sqrt(t)*math.exp(-t/2)/math.sqrt(12*math.pi),1,np.inf)[0]
    near(kappa,value)
    require(kappa>0,"clip coefficient")
    print(f"150 quaternion tests passed. Clipped quadratic coefficient {value:.10f}.")

def weights():
    for b in range(2,42):
        a=np.sin(np.pi*np.arange(1,b)/b)
        a/=a.sum()
        m=(np.r_[a,0]+np.r_[0,a])/2
        s=np.r_[0,a]; t=np.r_[a,0]
        c=math.cos(math.pi/b);h=(1+c)/2
        R=h*(b/(2/math.tan(math.pi/(2*b))**2))**4
        near(R,(m@m)*(s@s)**3)
        near((s@t)/(s@s),c)
        # Four weighted link starts on one plaquette. Last two coordinates factor out.
        face=[np.outer(m,s),np.outer(m,t),np.outer(s,m),np.outer(t,m)]
        gram=np.array([[np.sum(x*y) for y in face] for x in face])*(s@s)**2/R
        expected=np.array([[1,c,h,h],[c,1,h,h],[h,h,1,c],[h,h,c,1]])
        near(gram,expected)
        near(6*(1-gram).sum(axis=0),12*(1-c)*np.ones(4))
        require(12*(1-c)<=6*math.pi**2/b**2+1e-12,"row estimate")
    for b in range(2,11):
        for N in (12,24):
            for P in range(b*N,(b+1)*N):
                centers=np.arange(N+1)*P//N
                for j in range(N):
                    left=centers[j-1] if j else centers[-2]-P
                    for end in range(centers[j],centers[j+1]):
                        require(left<end-b+1 and end<centers[j+1],"rounded support")
    print("Midpoint overlaps and all six plaquette costs passed for 40 widths. Rounded assignments passed.")

def greens():
    for P in [9,20,31,64]:
        I=np.eye(P)
        for lam in (.005,.13,1,7.7,12):
            r=np.arange(P)
            w=2*np.arcsinh(np.sqrt(lam)/2)
            G=(np.exp(-w*r)+np.exp(-w*(P-r)))/(2*np.sinh(w)*(-np.expm1(-w*P)))
            near(G,la.solve((2+lam)*I-np.roll(I,1,axis=0)-np.roll(I,-1,axis=0),I[:,0]))
    print("Periodic Green kernel matches 20 independent matrix inversions.")

def selected_box():
    # Only the selected frequency box, in sums over nonnegative products.
    c1=[];c2=[];c3=[]
    for k,b in product((1,2,4,8,16,32,64),(8,16,32,64)):
        N=200*k;P=N*b
        j=np.arange(b)
        x=np.arange(5,11)
        hat=np.exp(-2j*np.pi*np.outer(x,j)/P)@np.sin(np.pi*j/b)**4/np.sqrt(P)
        s=4*np.sin(np.pi*x/P)**2
        l1,l2,l3=np.meshgrid(s,s,s,indexing='ij')
        u,v,r=np.meshgrid(abs(hat),abs(hat),abs(hat),indexing='ij')
        W=b*b*l2*(l1+l2)*(u*v*r)**2
        w=2*np.arcsinh(np.sqrt(l1+l2+l3)/2)
        G=lambda t:(np.exp(-w*t)+np.exp(-w*(P-t)))/(2*np.sinh(w)*(-np.expm1(-w*P)))
        first=np.sum(W*G(k*b)); second=np.sum(W*G((k+1)*b))
        c1.append(W.min()*k**4*P**3/b**4)
        c2.append(first*k**6/b**2)
        c3.append((first-second)*k**7/b**2)
    require(min(c1+c2+c3)>1e-16,"selected box")
    print("Selected box scaled minima on grid",*[f"{min(c):.6e}" for c in [c1,c2,c3]])

def maxwell():
    # Four-dimensional periodic small check, N=2. No use of the large-volume square criterion here.
    P=4;b=2;N=P//b
    sites=P**4
    idx=np.arange(sites).reshape((P,)*4)
    I=np.eye(sites)
    diff=[I[np.roll(idx,-1,axis=i).ravel(),:]-I for i in range(4)]
    pairs=list(combinations(range(4),2))
    curl=np.zeros((6*sites,4*sites))
    for r,(i,j) in enumerate(pairs):
        curl[r*sites:(r+1)*sites,j*sites:(j+1)*sites]=diff[i]
        curl[r*sites:(r+1)*sites,i*sites:(i+1)*sites]=-diff[j]
    Q=la.orth(curl,rcond=1e-10)
    require(Q.shape[1]==3*(sites-1),"Maxwell dimension")
    C=Q.T@curl
    coords=np.array(list(product(range(P),repeat=4)))
    H=np.zeros((Q.shape[1],)*2)
    active=[]
    S=np.eye(len(H))
    for k in product(range(N),repeat=4):
        d=(coords-b*np.array(k))%P
        B=np.all(np.minimum(d,P-d)<b,axis=1)
        frame=la.orth(C[:,np.tile(B,4)],rcond=1e-10)
        Pi=frame@frame.T
        H+=Pi
        S-=frame@(frame.T@S)
        active.append(frame)
    alpha=la.eigvalsh(H,subset_by_index=[0,0])[0]
    require(alpha>=1/(2+N**2)-1e-10,"hat coercivity")
    # Independent slice source and shift, apply symmetric tensor powers as low-rank products.
    eta=np.zeros(6*sites)
    eta[pairs.index((1,2))*sites+idx[0,1,0,1]]=1
    eta[pairs.index((1,2))*sites+idx[0,1,1,1]]=-1
    target=Q.T@eta
    idx2=eta.reshape(6,P,P,P,P)
    shifted=Q.T@np.roll(idx2,b,axis=1).ravel()
    target/=la.norm(target);shifted/=la.norm(shifted)
    for i,frame in enumerate(active):
        near(frame.T@(target if i>=8 else shifted),0)
    def normsq(u):
        G=u.T@u
        return G[0,0]**2+G[1,1]**2-2*G[0,1]**2
    z=np.stack([target,shifted],axis=1)
    for _ in range(4):
        out=S@z
        loss=normsq(z)-normsq(out)
        energy=sum(normsq(out)-normsq(out-q@(q.T@out)) for q in active)
        require(energy+1e-12>=alpha*normsq(out),"quadratic lower")
        require(energy<=59**2*loss+1e-12,"sweep upper")
        z=S.T@out
    print(f"4D Maxwell dimension {Q.shape[1]}, smallest H1 eigenvalue {alpha:.9f}, quadratic sweep checks passed.")

def late_moments():
    for _ in range(80):
        x=rng.uniform(.01,.999,120); w=rng.random(120)
        m=(x[None,:]**np.arange(51)[:,None])@w
        require(np.min(np.diff(m[1:]/m[:-1]))>=-1e-12,"moment ratios")
        q=rng.uniform(.2,.999)
        alpha=np.arccosh(q**(-.5))
        for p in (1,4,9,14):
            coeff=np.r_[np.zeros(p),1.]
            F=lambda t:np.polynomial.chebyshev.chebval(2*t/q-1,coeff)/np.cosh(2*p*alpha)
            near(F(1.),1)
            require(np.max(abs(F(np.linspace(0,q,81))))<=2*np.exp(-2*p*alpha)+1e-12,"filter")
    print("Moment ratios and 320 Chebyshev comparisons passed.")

def mixed():
    # Four U(1) edges of a single plaquette. Quadrature of the mixed integration by parts.
    n=26
    t=np.arange(n)*(2*np.pi/n)
    x=np.ix_(t,t,t,t)
    eps=np.array([1,1,-1,-1])
    u=sum(e*a for e,a in zip(eps,x))
    form=np.array([1,-2,2,1])
    y=sum(e*a for e,a in zip(form,x))
    for beta in [0.2,1.,3.]:
        W=np.exp(beta*np.cos(u));W/=W.sum()
        deriv=[e*np.cos(y) for e in form]
        L=[e**2*np.sin(y)+beta*eps[i]*np.sin(u)*deriv[i] for i,e in enumerate(form)]
        for i,j in combinations(range(4),2):
            val=((form[i]*form[j]*np.sin(y))**2+
                   beta*eps[i]*eps[j]*np.cos(u)*deriv[i]*deriv[j])
            near((W*L[i]*L[j]).sum(),(W*val).sum(),tol=1.e-8)
    print("18 mixed derivative identities passed in single-plaquette U(1) quadrature.")

def reflection():
    for _ in range(20):
        x=rng.uniform(0.1,1,6)
        B=rng.normal(size=(6,6))
        M=30
        val=lambda k:np.sum(x[:,None]**k*x[None,:]**(M-k)*B**2)
        for k in [0,4,13,26,30]:
            T=np.diag(x)
            near(val(k),np.trace(B.T@np.linalg.matrix_power(T,k)@B@np.linalg.matrix_power(T,M-k)))
            clipped=np.sum(x[None,:]**M*B**2*np.minimum(1.,x[:,None]/x[None,:])**k)
            require(val(k)<=val(0)**(1-k/M)*val(M)**(k/M)+1e-10,"log convex")
            require(-1e-10<=val(k)-clipped<=k/M*val(M)+1e-10,"clip")
    print("100 thermal baseline, log-convexity and clipping checks passed.")

if __name__=="__main__":
    group_test(); weights(); greens(); selected_box(); maxwell(); late_moments(); mixed(); reflection()
    print("Finite checks complete. The cutoff estimates and analytic arguments need separate proof.")

"""Independent tests of CDXL and CDXLI on small, fully specified inputs."""
import numpy as np
from scipy.special import ive
from itertools import product
rng = np.random.default_rng(44143)
eq = np.testing.assert_allclose

# Three angles with nonlinear, nonanticipating velocities and fixed pins.
n=48
x,y,z=np.ogrid[:n,:n,:n]
x,y,z=(v*2*np.pi/n for v in (x,y,z))
for beta in (.13,.81,1.7,3.):
    w=np.cos(x)
    v=.9*np.sin(2*x)+.3
    u=np.cos(x-2*y)+.1*np.sin(x)
    terms=[(x-.2,w),(x-y,w-v),(y-z,v-u),(z+.85,u)]
    S=sum(1-np.cos(a) for a,_ in terms)
    p=np.exp(-beta*S)
    p/=p.sum()
    score=np.sin(x)+beta*sum(np.sin(a)*d for a,d in terms)
    hess=np.sin(x)**2+beta*sum(np.cos(a)*d**2 for a,d in terms)
    E=lambda f: (p*f).sum()
    eq(E(score),0,atol=2e-12)
    eq(E(score**2),E(hess),atol=2e-12)
    eq(E(np.sin(x)*score),E(w*w),atol=2e-12)
print('M1: 4 periodic quadratures of the moving test passed.')

# Each binary history of length q has its own two-vector. The realized
# Hessian is a random sum of squares coupling adjacent levels only.
for trial in range(40):
    n=trial%4+1
    eta=(.006,.23,.73)[trial%3]
    leaves=list(product(range(2),repeat=n))
    p=rng.random(len(leaves)); p/=p.sum()
    nodes=[z for q in range(n+1) for z in product(range(2),repeat=q)]
    idx={z:slice(2*i,2*i+2) for i,z in enumerate(nodes)}
    mat=np.zeros((2*len(nodes),)*2)
    prob={z:0. for z in nodes}
    for z,mass in zip(leaves,p):
        for q in range(n+1):
            a=z[:q]; prob[a]+=mass
            if q==0: continue
            B=rng.normal(size=(3,4))
            ij=[idx[a[:-1]].start+k for k in (0,1)]+[idx[a].start+k for k in (0,1)]
            mat[np.ix_(ij,ij)]+=mass*(B.T@B)
            mat[idx[a],idx[a]]+=mass*eta*np.eye(2)
    R={}; C={}
    for a in reversed(nodes):
        term=mat[idx[a],idx[a]]/prob[a]
        if a: C[a]=-mat[idx[a],idx[a[:-1]]]/prob[a]
        if len(a)<n:
            for b in (a+(0,),a+(1,)):
                term=term-prob[b]/prob[a]*(C[b].T@np.linalg.solve(R[b],C[b]))
        R[a]=term
        if a: assert np.linalg.eigvalsh(term).min()>=eta-1e-12
    w=rng.normal(size=2)
    sol={():w}
    for a in nodes[1:]: sol[a]=np.linalg.solve(R[a],C[a]@sol[a[:-1]])
    full=np.concatenate(list(sol.values()))
    direct=np.linalg.solve(mat[2:,2:],-mat[2:,:2]@w)
    eq(full[2:],direct,atol=2e-10)
    eq(full@mat@full,w@R[()]@w,atol=2e-10)
print('M2: 40 backward solves agree with dense minimization on unequal-probability trees.')

# Strip cost from a dense discrete Hessian including both pins.
for m,s in product([0.,1e-7,.01,.2,1.,16.],range(1,35)):
    L=(2+m)*np.eye(s)-np.eye(s,k=1)-np.eye(s,k=-1)
    val=1/np.linalg.inv(L)[0,0]
    t=1+m
    for _ in range(1,s): t=m+t/(1+t)
    eq(val,1+t,atol=1e-12)
    lin=1.-np.arange(s)/s
    eq(lin@L@lin,1.+1./s+m*(s+1)*(2*s+1)/(6*s),atol=1e-12)
    assert np.sum(lin**2*np.arange(s)**2)<=s**3/30+1e-12
print('M3: 204 pinned profiles checked.')

from scipy.linalg import expm
def su2():
    r=rng.normal(size=4); a,b,c,d=r/np.linalg.norm(r)
    return np.array([[a+1j*b,c+1j*d],[-c+1j*d,a-1j*b]])
for _ in range(100):
    x,y,g,h=[su2() for i in range(4)]
    X=su2(); X=(X-X.conj().T)/2
    Y=g.conj().T@X@g
    a,b=rng.normal(size=2)
    M=x@h@y.conj().T@g.conj().T
    def f(t):
        U=expm(t*a*X)@x@h@y.conj().T@expm(-t*b*Y)@g.conj().T
        eq(np.trace(U),np.trace(expm((a-b)*t*X)@M),atol=1e-12)
        return 1.-np.trace(U).real/2
    t=.0005
    d2=(-f(2*t)+16*f(t)-30*f(0)+16*f(-t)-f(-2*t))/(12*t*t)
    eq(d2,-(a-b)**2*np.trace(X@X@M).real/2,atol=4e-8)
print('M3: 100 noncommuting temporal comparisons passed.')

# P1 using a differentiable channel from a nonuniform circle to finitely
# many observations, and a conditional randomization of these observations.
for trial in range(18):
    x=np.arange(128)*2*np.pi/128
    a,b=(rng.normal(size=5) for i in range(2))
    logits=np.outer(np.cos(x),a)+np.outer(np.sin(x),b)
    P=np.exp(logits)
    P/=P.sum(1,keepdims=True)
    dlog=-np.outer(np.sin(x),a)+np.outer(np.cos(x),b)
    D=P*(dlog-np.sum(P*dlog,axis=1,keepdims=True))
    prob=np.exp(np.cos(x+.3))
    prob/=prob.sum()
    # Real Fourier basis in L2 of the nonuniform prior.
    k=np.arange(1,13)
    z=np.outer(x,k)
    U=np.column_stack([np.ones(len(x)),np.cos(z),np.sin(z)])
    dU=np.column_stack([np.zeros(len(x)),-k*np.sin(z),k*np.cos(z)])
    sw=np.sqrt(prob)[:,None]
    Q,R=np.linalg.qr(sw*U)
    dQ=(sw*dU)@np.linalg.inv(R)
    W=rng.random((5,4)); W/=W.sum(1,keepdims=True)
    bounds=[]
    for channel,deriv in ((P,D),(P@W,D@W)):
        info=(deriv**2/channel).sum(1)+.02
        Jinv=dQ/np.sqrt(info[:,None])
        KK=Jinv.T@Jinv
        bound=np.eye(25)-np.linalg.inv(np.eye(25)+KK)
        variational=Jinv.T@np.linalg.solve(np.eye(len(x))+Jinv@Jinv.T,Jinv)
        eq(bound,variational,atol=2e-11)
        # This finite trial is the Galerkin restriction of the scalar
        # resolvent. For the actual pin inequality use vector fields,
        # whose divergence under this prior is in Q for degrees <=11.
        V=Q[:,:23]
        score=dQ.T@V
        opt=score@np.linalg.solve(V.T@(info[:,None]*V)+score.T@score,score.T)
        T=Q.T@(sw*channel)/np.sqrt(prob@channel)[None,:]
        loss=np.eye(25)-T@T.T
        assert np.linalg.eigvalsh(loss-opt).min()>-1e-10
        bounds.append(opt)
    assert np.linalg.eigvalsh(bounds[1]-bounds[0]).min()>-1e-10
print('P1: 18 circle channels and their coarsenings, including the optimized divergence inequality.')

# SU(2) fusion and changes of the leading exponent.
for p in range(1,35):
    a=(p-1)//2; b=p-a
    allowed=[(l*(l+2)+m*(m+2),l,m) for l in range(2*p+2)
        for m in range(l+1,2*p+2) if m-l<=p<=l+m and (l+m+p)%2==0]
    val,L,M=min(allowed)
    assert (L,M)==(a,b)
    assert val==(11 if p==3 else a*(a+2)+b*(b+2))
    Q=p*(p+2)
    if p<10:
        beta=2.e4
        lam=ive(np.arange(1,2*p+4),beta)/ive(1,beta)
        best=min((-2*beta*np.log(lam[l]*lam[m]),l,m) for _,l,m in allowed)
        assert best[1:]==(a,b)
        eq(best[0],val,rtol=.0001)
        eq(-2*beta*np.log(lam[p]),Q,rtol=.0001)
        print('character %d   symmetric %d   aligned %d'%(p,val,Q))
print('P2-P3: 34 fusion minima, 9 high-beta comparisons.')


# Opposite-cut identity, moving predictions, centered far bound. A genuinely
# ordered complex word depends on BOTH endpoints. The return stays in.
from numpy.linalg import matrix_power as mp
for test in range(160):
    n=rng.integers(2,8)
    B=rng.random((n,n))
    K=B@B.T+.02*np.eye(n)
    K=(1-.9**(1+test%7))*K/np.linalg.eigvalsh(K).max()+.9**(1+test%7)*np.eye(n)
    b=1+test%4; k=1+test%3; w=b*(test%3)
    P=2*(k*b+w+b+3+test%9)
    R=P//2-k*b; r=R-w-b; l=P-R
    word=rng.normal(size=(n,n))+1j*rng.normal(size=(n,n))
    Z=np.trace(mp(K,P))
    law=mp(K,w)*mp(K,P-w)/Z
    word-=np.sum(law*word)
    F2=np.sum(law*abs(word)**2)
    A=mp(K,w)*word
    insert=A@mp(K,b)-mp(K,b)@A
    D=np.trace(mp(K,2*k*b)@insert@mp(K,2*r)@insert.conj().T)/Z
    norms=[]
    for j in range(1,k*b+1):
        pred=mp(K,j)@insert@mp(K,r)/mp(K,j+R)
        joint=mp(K,j+R)*mp(K,P-j-R)/Z
        norms.append(np.sum(joint*abs(pred)**2))
    assert max(np.diff(norms),default=0)<1e-10
    eq(norms[-1],D,atol=2e-12)
    far=(joint*pred).sum(0)/joint.sum(0)
    exact=np.diag(mp(K,l)@insert@mp(K,r))/np.diag(mp(K,P))
    eq(far,exact,atol=3e-12)
    m=lambda t:b/(t+b)*(t/(t+b))**(t/b)
    assert np.sum(joint.sum(0)*abs(far)**2)<=(m(l)+m(r))**2*F2+1e-12
    assert (m(l)+m(r))<=b/np.e*(1/r+1/l)+1e-12
print('P4-P5: 160 asymmetric complex readings on positive finite transfers passed.')

# Test the final recurrence on admissible spectral weights. This checks
# its arithmetic only. No Wilson spectral hypothesis is inserted as evidence.
for t in range(160):
    c=rng.uniform(.05,8); b=rng.integers(2,90)
    theta=b/(b+c); v=4.; bound=4.
    for j in range(3*b):
        mu=np.exp(rng.uniform(-9,2,8))
        weights=rng.random(8); weights*=v/weights.sum()
        low=weights[mu<c/b].sum()
        v=np.dot(weights,1/(1+mu))
        bound=theta*bound+(1-theta)*low
        assert v<=bound+1.e-12
print('P6: 160 synthetic recurrences passed. No four-dimensional rate asserted.')


# Independent character-kernel comparison using quadrature of the predictor
# norm and a separate transfer trace, with two cutoffs. Numerical only.
def cylinder_values(p,k,n,lim,N=480):
    d,b,beta=4,8,160.
    P=N*b; j=k*b
    z=np.arange(1,n+1)*np.pi/(n+1)
    wt=2*np.sin(z)**2/(n+1)
    wt=wt[:,None]*wt[None,:]
    v=np.arange(lim+1)
    chi=np.sin(np.outer(z,v+1))/np.sin(z[:,None])
    lam=(ive(v+1,beta)/ive(1,beta))**d
    def kt(t):return (chi*lam**t)@chi.T
    norm=(lam**P).sum()
    x=v[:,None]; y=v[None,:]
    fusion=((x+y>=p)&(abs(x-y)<=p)&((x+y+p)%2==0))/(p+1)
    comm=fusion*(lam[None,:]**b-lam[:,None]**b)
    def var(r):
        h=j+b+r
        ins=chi@((lam[:,None]**j)*comm*(lam[None,:]**r))@chi.T
        return (wt*ins**2*kt(P-h)/kt(h)).sum()/norm
    D=(((lam[:,None])**(2*j))*comm**2*(lam[None,:]**(P-2*(j+b)))).sum()/norm
    eq(var(P//2-j-b),D,rtol=5e-12,atol=0)
    return np.array([var(j),D])
for N0 in (120,160,200,240,320,480):
    late=np.log(cylinder_values(3,18,76,32,N0)/cylinder_values(3,26,76,32,N0))/1.6
    print('N =',N0,'third character slopes / 0.2:',np.round(late,5))
for p in range(1,6):
    values=[]
    for k in (18,26):
        V=cylinder_values(p,k,76,32)
        eq(V,cylinder_values(p,k,112,57),atol=0,rtol=1e-11)
        values.append(V)
    slope=np.log(values[0]/values[1])/8
    if p==3:
        print('Two-cut test at beta 160, p=3. Symmetric and opposite-cut slopes divided by 0.2:',np.round(slope/.2,5))
        assert 10.9<slope[0]/.2<11.25 and 14.9<slope[1]/.2<15.25
print('10 periodic character comparisons, two quadrature sizes, matched the reflected trace.')


# P8: independently minimize over the larger, unreduced fusion range.
for p in range(1,25):
    cap=2*p+7
    for sig in (2.5,3,4,5,6,20/3,7,8,12,24,40,(4*p+8)/3):
        g=sig/2-1
        cost=lambda m,n: m*(m+2)+g*n*(n+2)
        full=min(cost(m,n) for m in range(cap) for n in range(cap)
                 if m!=n and abs(m-n)<=p<=m+n and (m+n+p)%2==0)
        edge=min(cost(p-n,n) for n in range(1+p) if 2*n!=p)
        eq(full,edge,atol=2e-12)
        if p>=3:
            assert (abs(full-p*(p+2))<1.e-9)==(sig+1.e-10>=(4*p+8)/3)
print('P8: 288 fusion-envelope checks passed, including finite aspect-ratio thresholds.')


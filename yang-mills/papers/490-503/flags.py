"""Finite checks of two-cap localization, conditional losses and directed Ritz bounds.
The only ingredients here are auxiliary two-bit models, not Wilson estimates.
"""
from itertools import product
import numpy as np

V=np.arange(4)
bits=((V[:,None]>>np.arange(2))&1).astype(float)
I=np.eye(4)
def eq(x,y):
    np.testing.assert_allclose(x,y,rtol=1.e-10,atol=2.e-12)

def norm(A,pi):
    return np.sqrt(pi[:,None]/pi[None,:])*A

def PSD(A):
    eq(A,A.T)
    assert np.linalg.eigvalsh((A+A.T)/2).min()>-1.e-11

def observation(joint,lists):
    atoms=[]
    for spec,r in lists:
        for W in joint:
            for x,y in product(np.unique(V&spec),repeat=2):
                atom=W*r*((V&spec)==x)[:,None]*((V&spec)==y)[None,:]
                atoms.append(atom)
    atoms=np.array(atoms)
    eq(atoms.sum(axis=0),joint.sum(axis=0))
    omega=atoms.sum(axis=(1,2))
    L=atoms.sum(axis=2)/omega[:,None]
    R=atoms.sum(axis=1)/omega[:,None]
    left=L*np.sqrt(omega[:,None]/pi[None,:])
    right=R*np.sqrt(omega[:,None]/pi[None,:])
    return omega, L, R, left, right

rankone=trials=covars=tests=0
for eps in (.25,.015,1.e-4,1.e-8):
    # W is a pair of noisy labels; each cap has a hidden second bit.
    conditional=np.stack([np.where(bits[:,0]==i,1-eps,eps)/2 for i in range(2)])
    mix=np.array([[1-eps,eps],[eps,1-eps]])/2
    cross=bits@np.array([[.032,.014],[.014,.026]])@bits.T
    joint=np.array([mix[i,j]*conditional[i,:,None]*conditional[j,None,:]*np.exp(cross)
                    for i,j in product(range(2),repeat=2)])
    joint/=joint.sum()
    flow=joint.sum(axis=0)
    pi=flow.sum(axis=1)
    K=flow/pi[:,None]
    T=norm(K,pi)
    PSD(T)
    lam=np.linalg.eigvalsh(T)[::-1]
    log=np.log(joint)
    terms=[]; balls=[]
    for i in range(2):
        prev=0.
        for j in range(2):
            mask=3 if j==1 else (1<<i)
            x=V&mask&((1<<(i+1))-1)
            old=V&mask&((1<<i)-1)
            y=V&mask
            u=(log[:,x[:,None],y]-log[:,old[:,None],y]
                 -log[:,x,0][:,:,None]+log[:,old,0][:,:,None])
            terms.append(u-prev)
            eq(terms[-1],terms[-1][:,(V&mask)[:,None],V&mask])
            balls.append(mask)
            prev=u
    t=np.array([.035,.018,.035,.018])
    eq(sum(terms),np.broadcast_to(cross,joint.shape))
    w=np.array(terms)
    assert np.all(np.abs(w)<=t[:,None,None,None])
    activate=1-np.exp(-w-t[:,None,None,None])
    assert np.all(activate>=0) and np.all(activate<=2*t[:,None,None,None])
    pools={}
    total=0.
    for flags in product((False,True),repeat=4):
        f=np.array(flags)
        mask=np.bitwise_or.reduce(np.where(f,balls,0))
        pools[mask]=pools.get(mask,0.)+np.prod(np.where(f,2*t,1-2*t))
        part=joint*np.prod(np.where(f[:,None,None,None],activate,1-activate),axis=0)
        total+=part
        for M in part:
            for x in np.unique(V&mask):
                cond=M[(V&mask)==x,:]
                if cond.sum()>0:
                    cond=cond/cond.sum()
                    eq(cond,cond.sum(axis=1)[:,None]*cond.sum(axis=0)[None,:])
                    rankone+=1
    eq(total,joint)
    for fit in ((0,),(0,1,2),(0,1,2,3)):
        q=sum(pools[k] for k in fit)
        assert q>=.5
        obs=observation(joint,[(k,pools[k]/q) for k in fit])
        omega,L,R,P,Q=obs
        J=(P+Q)/2
        H=(P-Q)/2
        B=I-J.T@J
        c=.5*(1+1/q)
        PSD(2*(I-T)/q-(2*I-P.T@P-Q.T@Q))
        PSD(c*(I-T)-B)
        PSD(B-J.T@H@H.T@J)
        eq(omega@L,pi)
        eq(omega@R,pi)
        covars+=1
        for m in (1,4,18,100):
            M=np.linalg.matrix_power(T,m)
            C=Q@M@P.T
            A=(C+C.T)/2
            eq(A,J@M@J.T-H@M@H.T)
            rho=np.maximum(0,np.linalg.eigvalsh(A)[::-1][:4])
            assert np.all(rho<=lam**m+1.e-10)
            assert np.all(rho>=lam**m-3*c*(1-lam)-1.e-10)
            if m>=4:
                ratio=(1-rho[1:])/(1-lam[1:]**(m+1))
                assert np.all(ratio>=1/(1+1/m)-1.e-7)
                assert np.all(ratio<=1+6*c*np.log(np.e*m)/m+1.e-7)
            trials+=1
            # True lagged pair laws determine the deterministic-list tests.
            gaps=np.linalg.matrix_power(K,m)
            for a in range(1,15):
                read=((a>>V)&1).astype(float)
                mass=pi@read
                if mass>.5: continue
                err=pi@((1-read)*(K@gaps@read))/mass
                choices=[]
                for mask in fit:
                    M0=[(mask,1.)]
                    wt,ll,rr,left,right=observation(joint,M0)
                    v=ll@read
                    choices.append((wt@(v*(1-v)),wt,v,rr@gaps@(ll.T*wt/pi[:,None])))
                loss,wt,post,chain=min(choices,key=lambda el:el[0])
                assert loss<=2*mass*err/q+1.e-12
                decide=(post>=.5).astype(float)
                flow=(wt*decide)@chain@(1-decide)
                assert flow<=mass*err*(1+8/q)+1.e-12
                tests+=1
print("Two-sided marks:",rankone,"conditional products,",covars,"variance forms,",
      trials,"directed spectral comparisons,",tests,"deterministic questions.")


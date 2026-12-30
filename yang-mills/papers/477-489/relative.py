"""Finite checks for translated records, coarea identities and lost memory."""
import numpy as np
from numpy.linalg import eigh, matrix_power
from scipy.linalg import expm
from scipy.special import gammaincc

rng=np.random.default_rng(477481)
def eq(x,y):
    assert np.allclose(x,y,atol=5e-10,rtol=1e-10),(x,y)

def quad(w,v):
    return np.dot(w,v*v)

def thresholds(f,joint):
    # Exact integration of step functions on the interval of possible levels.
    t=np.unique(np.r_[-2,f,2])
    a=(f[:,None,None]>t[:-1])!=(f[None,:,None]>t[:-1])
    length=np.diff(t)
    squared=np.einsum('jkl,jkm,jk,l,m',a.astype(float),a.astype(float),
                       joint,length,length,optimize=True)
    single=np.einsum('jkl,jk,l',a,joint,np.diff(t*abs(t)))
    return squared,single

moment_trials=0
score_trials=0
for b in (1,2,4):
    for d in (2,3,4):
        for coupling in (.005,.15,.4):
            N=60
            size=N*b
            L=rng.uniform(.1,1,(d,d))
            L=L+L.T
            K=expm(coupling*(L-np.diag(L.sum(axis=1))))
            Z=np.trace(matrix_power(K,size))
            eig,U=eigh(K)
            assert min(eig)>0
            F=np.diag(rng.uniform(-1,1,d))
            A=matrix_power(K,b)
            B=F@A-A@F
            measure=(U.T@B@U)**2*eig[None,:]**(size-2*b)/Z
            x=(eig[:,None]/eig[None,:])**b
            def H(t):
                return matrix_power(K,t)
            def a(h,j):
                m=(j+1)*b
                return ((H(m)@B@H(size-h-m-b))/H(size-h)).T.ravel()
            def bm(h):
                return ((H(h-2*b)@B.T@H(b))/H(h)).ravel()
            def wall(h):
                joint=np.einsum('xu,uy,yv,vx->xyuv',A,H(h-b),
                                A,H(size-h-b))/Z
                joint=joint.reshape(d*d,d*d)
                w=joint.sum(axis=1)
                eq(w,joint.sum(axis=0))
                eq(w,(H(h)*H(size-h)/Z).ravel())
                return w,joint/w[:,None],joint
            for j in range(5):
                m=(j+1)*b
                D=(measure*x**(j+2)).sum()
                eq(np.trace(B.T@H((j+2)*b)@B@H(size-(j+4)*b))/Z,D)
                Lhalf=size//2
                op=H(m)@B@H(Lhalf-m-b)
                eq((op*op).sum()/Z,(measure*x**(2*j+2)).sum())
                for t in range(1,b+1):
                    moved=H(m+t)@B@H(Lhalf-m-b-t)
                    err=((op-moved)**2).sum()/Z
                    eq(err,(measure*x**(2*j+2)*(1-x**(t/b))**2).sum())
                    assert err<=8*(t/b)**2
                for h in range(N*b//4,N*b//3+1,b):
                    w,C,joint=wall(h)
                    a0=a(h,0)
                    aj=a(h,j)
                    # Histories recorded exactly by their endpoints.
                    eq(w@(bm(h)*aj),D)
                    eq(quad(w,aj) <= (measure*x**(2*j+2)).sum()+1e-12,True)
                    for i in range(j+1):
                        aj1=a(h,i+1)
                        ai=a(h,i)
                        w1=wall(h+b)[0]
                        diff=quad(w1,a(h+b,i))-quad(w,ai)
                        assert quad(w,C@ai-aj1)<=diff+1.e-12
                    pred=matrix_power(C,j)@a0
                    err=0
                    for i in range(j):
                        err+=np.sqrt(max(0,quad(wall(h+b)[0],a(h+b,i))-quad(w,a(h,i))))
                    assert abs(w@(bm(h)*pred)-D)<=2*err+1.e-11
                    moment_trials+=1
                    if j>0: continue
                    for s in (0.,1.,4.):
                        f=expm(s*(C-np.eye(d*d)))@a0
                        v=quad(w,f)
                        loss=1-w@(f*(C@f))/v
                        eq(w@f,0)
                        num,nt=thresholds(f,joint)
                        den,dt=thresholds(f,np.outer(w,w))
                        eq(num/den,loss)
                        eq(den,2*v)
                        assert loss/2-1e-10<=nt/dt<=2*np.sqrt(max(0,2*loss))+1e-10
                        # In (R8), use the actual error sum for this single h.
                        J=5
                        err=0.
                        weight=np.exp(-s)
                        total=0.
                        for l in range(J+1):
                            total+=2*weight*err
                            err+=np.sqrt(max(0.,quad(wall(h+b)[0],a(h+b,l))-quad(w,a(h,l))))
                            weight*=s/(l+1)
                        for u in (.2,.75,1.):
                            lhs=u*u*np.exp(-(1-u)*s)*gammaincc(J+1,u*s)*measure[x>=u].sum()
                            rhs=2*np.sqrt(v)+total+4*(1-gammaincc(J+1,s))
                            assert lhs<=rhs+1.e-11
                        score_trials+=1
print('Periodic endpoint predictions and physical moments:',moment_trials)
print('Relative losses, two threshold integrals and truncated bounds:',score_trials)
# A positive transfer with hidden signs and noisy observed signs.
n=0
for lam in (.2,.6,.9,.999):
    for rho in (.2,.8,.99,1.):
        sensor=np.array([[1+rho,1-rho],[1-rho,1+rho]])/2
        K=np.array([[1+lam,1-lam],[1-lam,1+lam]])/2
        C=sensor.T@K@sensor
        G=(np.eye(2)-K)@np.array([-1.,1.])
        v=sensor.T@K@G
        for j in (0,1,10,50):
            truth=G@matrix_power(K,j+2)@G/2
            predicted=v@matrix_power(C,j)@v/2
            eq(truth,(1-lam)**2*lam**(j+2))
            eq(predicted,truth*rho**(2*j+2))
            n+=1
print('Noisy hidden-sign countermodel pairings:',n)

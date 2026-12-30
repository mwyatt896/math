"""Finite checks of the two-pin information on the SU(2) Wilson cylinder.

Compute positive class kernels directly, using angular integration rather
than the character expansion in the proof. NumPy and SciPy. No downloads.
"""
from math import exp
import numpy as np
from scipy.special import ive
from scipy.linalg import eigh
if not __debug__:
    raise RuntimeError("Enable assertions.")

def kernels(b, d, m):
    beta=b*d
    x=np.arange(1,m+1)*np.pi/(m+1)
    si=np.sin(x)
    co=np.cos(x)
    weights=2/(m+1)*si**2
    B=beta*np.outer(si,si)
    # Haar average of e^{beta cos(angle)} over the relative axis,
    # with the exponential at the pole divided out.
    positive=np.exp(-beta*(1-np.cos(x[:,None]-x[None,:])))
    positive*=(-np.expm1(-2*B))/(2*B)
    density=positive*beta/(2*ive(1,beta))
    grad=beta*(-np.outer(si,co)+np.outer(co,si)*(1/np.tanh(B)-1/B))
    T=density*weights
    Tgrad=T*grad
    assert np.max(abs(np.sum(T,axis=1)-1))<1.e-11
    assert np.max(abs(np.sum(Tgrad,axis=1)))<1.e-10
    eigen=lambda k: (ive(k+1,beta)/ive(1,beta))**d
    power=np.linalg.matrix_power(T,d-1)
    K=T@power
    Kgrad=Tgrad@power
    # Angular characters and their derivatives.
    orders=np.arange(1,14)
    F=np.sin(x[:,None]*orders)/si[:,None]
    D=(orders*np.cos(x[:,None]*orders)-co[:,None]*F)/si[:,None]
    L=orders**2-1
    assert np.max(abs(K@F-F*eigen(orders-1)))<2.e-10
    assert np.max(abs(Kgrad@F-D*eigen(orders-1)))<3.e-9
    # Integrated Bochner identity with the singular pole cost.
    D2=-F*L-2*(co/si)[:,None]*D
    assert np.max(abs((D2.T*weights)@D2+2*(D.T*(weights/si**2))@D-np.diag(L**2)))<1.e-8
    return x,weights,K,Kgrad,F,D,L,eigen

def case(b,m):
    d=4
    x,w,K,Kd,F,D,L,eig=kernels(b,d,m)
    r=m//3
    t1,t2=6*b,8*b
    p1,p2=[np.linalg.matrix_power(K,t)[:,r] for t in [t1,t2]]
    marginal=w*p1*p2
    marginal/=sum(marginal)
    def info(s,h):
        T=np.linalg.matrix_power(K,s-1)
        Kt,grad=K@T,Kd@T
        # Rows for conditional output given initial class. Gather Fisher.
        score=grad/Kt
        I=np.sum((Kt*score)*score,axis=1)
        assert np.all(I<=b/s+1.e-8)
        q,z=eig(1)**s,eig(2)**s
        v=(1-z)/4+(z-q*q)*np.cos(x)**2
        assert np.all(I*v >= (q*np.sin(x))**2-3.e-11)
        tilt=np.linalg.matrix_power(K,h-s)[:,r]
        B=Kt*tilt
        B/=B.sum(axis=1)[:,None]
        centered=score-(B*score).sum(axis=1)[:,None]
        J=((B*centered)*centered).sum(axis=1)
        ratio=B/Kt
        assert np.all(J>=ratio.min(axis=1)*I-3.e-9)
        assert np.all(J<=ratio.max(axis=1)*I+3.e-9)
        return J
    J1=info(1,t1)
    # Independent finite-character inversion bound. Average the conditional
    # covariance with its Haar initial law, not the long-ring density.
    results=[]
    for s in (1,2,4):
        Js=info(s,t2)
        A=b/(J1+Js+1/d)
        upper=np.zeros((5,5))
        for t,pinlength,weight in [(1,t1,s/(s+1)),(s,t2,1/(s+1))]:
            kernel=np.linalg.matrix_power(K,t)
            ratio=np.linalg.matrix_power(K,pinlength-t)[:,r]
            q=eig(np.arange(5))**t
            study=F[:,:5]/q
            assert np.max(abs(kernel@study-F[:,:5]))<3.e-7
            upper += b*weight**2*(ratio.max()/ratio.min())*np.diag(q**(-2)-1)*np.max(marginal/w)
        M=(F.T*marginal)@F
        E=(D.T*(marginal*A))@D
        assert np.linalg.eigvalsh(upper-E[:5,:5]).min()>-5.e-8
        vals,evec=eigh(E,M)
        assert abs(vals[0])<1.e-11
        alpha=s/(s+1)
        # Uniformly constrained variational quotient with conditional
        # density comparison and operator-norm errors on fixed subspace.
        rho=np.sqrt(marginal/w)
        u,basis=np.linalg.eigh(M)
        sq=(basis*np.sqrt(u))@basis.T
        res=sq@((evec/(1+vals))@evec.T)@sq
        err=np.linalg.norm(res-np.diag(1/(1+alpha*L)),2)
        cutoff=5*alpha
        proj=sq@evec[:,(vals>0.1)&(vals<cutoff)]
        dst=np.linalg.norm(proj@proj.T-np.diag(1.*(L==3)),2)
        assert err<2/b and dst<4/b and proj.shape[1]==1
        results.extend([vals[1],err,dst])
    return np.array(results)

for b in (4,8,16,32,64):
    coarse=case(b,160)
    fine=case(b,224)
    assert np.max(abs(coarse-fine))<2.e-4
    print("b=%d, first positive values at widths 1,2,4: %.5f, %.5f, %.5f"%
          (b,fine[0],fine[3],fine[6]))
assert np.max(abs(fine[::3]-np.array([1.5,2.,2.4])))<.12
print("30 two-pin cylinder form and projection tests passed (13-mode truncations).")

def weight(b,k,c):
    q=(ive(2,4*b)/ive(1,4*b))**4
    theta=b/(b+c)
    return (1-theta)*(1-q**b)**2/4*sum(theta**(k*b-1-j)*q**(2*j)
                                              for j in range(1,k*b))
for c in (2.,3.,4.,8.):
    for k in (1,2,3):
        t=(exp(-3*k)-exp(-c*k))/(c-3) if c!=3 else k*exp(-3*k)
        exact=c*(1-exp(-1.5))**2*t/4
        assert abs(weight(8192,k,c)-exact)<2.e-5
print("12 weighted sums verified, assuming retention of the leading mode.")

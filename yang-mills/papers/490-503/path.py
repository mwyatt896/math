"""Offline identities behind (H1)-(H5). Benchmarks, not Wilson sampling."""
import numpy as np
from itertools import product
from scipy.linalg import eigh

def assert_psd(M):
    assert np.linalg.eigvalsh((M+M.T)/2)[0] >= -2e-10

# Positive Gaussian fields. Test the mixed Hessian estimate in its
# regression form using the exact smallest curvature and coupling.
rng=np.random.default_rng(490497)
for k in range(60):
    n=11
    A=rng.normal(size=(n,n))
    A=A.T@A+np.eye(n)*.4
    R=np.linalg.inv(A)[:7,:7]
    J=np.linalg.inv(R)
    q=np.linalg.norm(J[:3,3:],2)/np.linalg.eigvalsh(A)[0]
    X=R[:3,:3]
    Y=R[3:,3:]
    L=R[:3,3:]
    # Largest squared canonical correlation, conditioning on X.
    m=eigh(L.T@np.linalg.solve(X,L),Y,eigvals_only=True)[-1]
    assert 0<=m<=q*q/(1+q*q)+1e-10
print("Conditional canonical correlations: 60 Gaussian blocks.")

# Two-spin transfer states: fine spin X, observed row W. Exact path
# summation over 4**8 ring configurations. Ratio comparison makes no
# appeal to a convexity hypothesis for these discrete examples.
states=np.array(list(product([-1,1],repeat=2)))
x,w=states.T
N=8
b=4
paths=np.array(list(product(range(4),repeat=N)))
bits=paths%2
codes=bits@2**np.arange(N)
win=bits[:,[-1,0,1]]@2**np.arange(3)
middle=paths[:,0]
other=paths[:,b]
def hist2(row,col,nrow,ncol,w):
    return np.bincount(row*ncol+col,weights=w,minlength=nrow*ncol).reshape(nrow,ncol)

for j in range(12):
    a,c,h=rng.uniform(.03,.34),rng.uniform(.2,1.3),rng.uniform(.1,1.)
    T=np.exp(a*np.outer(x,x)+c*np.outer(w,w)+h*(x*w+(x*w)[:,None])/2)
    P=np.prod(T[paths,np.roll(paths,-1,axis=1)],axis=1)
    P/=P.sum()
    row=(middle//2)*2+other//2
    joint=hist2(codes,row,2**N,4,P).reshape(-1,2,2)
    joint/=joint.sum(axis=(1,2),keepdims=True)
    px=joint.sum(axis=2)
    py=joint.sum(axis=1)
    corr=np.linalg.det(joint)/np.sqrt(px.prod(axis=1)*py.prod(axis=1))
    r=np.max(np.abs(corr))
    window=hist2(win,middle//2,8,2,P)
    window/=window.sum(axis=1,keepdims=True)
    allwin=np.array([((i>>7)&1)+2*(i&1)+4*((i>>1)&1) for i in range(256)])
    delta=np.max(np.abs(np.log(px/window[allwin])))
    assert delta<np.log(2)
    def residual(label,nlabels):
        J=hist2(label,middle,nlabels,4,P)
        return np.diag(J.sum(axis=0))-J.T@(J/J.sum(axis=1,keepdims=True))
    Vall=residual(codes,256)
    Vlocal=residual(win,8)
    JJ=hist2(middle,other,4,4,P)
    E=np.diag(JJ.sum(axis=1))-(JJ+JJ.T)/2
    assert_psd(E-(1-r)*Vall)
    assert_psd(Vall-(1-np.expm1(delta)**2)*Vlocal)
    AR=1/((1-r)*(1-np.expm1(delta)**2))
    assert_psd(AR*E-Vlocal)
print("Relative localization: 12 periodic laws, 65536 configurations each.")

# Stationary deterministic windows, and both sides of (H5).
for j in range(24):
    a,c,h=rng.uniform(.05,.6),rng.uniform(.3,1.7),rng.uniform(.1,.8)
    T=np.exp(a*np.outer(x,x)+c*np.outer(w,w)+h*(x*w+(x*w)[:,None])/2)
    lam,vec=np.linalg.eigh(T)
    u=abs(vec[:,-1])
    K=T*u[None,:]/u[:,None]/lam[-1]
    stride=int(rng.integers(3,10))
    # bridges conditional on fine states of the two center slices
    inner=np.array(list(product(range(4),repeat=3)))
    y,z,t=inner.T
    lab=inner%2@2**np.arange(3)
    J=hist2(lab,z,8,4,u[y]**2*K[y,z]*K[z,t])
    pi=u**2
    Vloc=np.diag(pi)-J.T@(J/J.sum(1,keepdims=True))
    gap=np.linalg.matrix_power(K,stride-2)
    E=np.diag(pi)-pi[:,None]*np.linalg.matrix_power(K,stride)
    # best variance constant via restriction to functions vanishing at 0
    AR=eigh(Vloc[1:,1:],E[1:,1:],eigvals_only=True)[-1]
    Q=np.stack([np.diag((np.arange(4)%2)==q) for q in (0,1)])
    W=np.stack([Q[i]@K@Q[j]@K@Q[k] for i,j,k in product((0,1),repeat=3)])
    pair=(pi@W)@gap@(W.sum(axis=2)).T
    p=pair.sum(axis=1)
    V=np.diag(p)-np.outer(p,p)
    Ewin=np.diag(p)-(pair+pair.T)/2
    gamma=eigh(Ewin[1:,1:],V[1:,1:],eigvals_only=True)[0]
    first=lam[-2]/lam[-1]
    assert gamma+1e-10>=1-first**(stride-2)
    assert 1-first**stride+1e-10>=gamma/(AR*gamma+(1+np.sqrt(2*AR))**2)
print("Stationary window gap comparisons: 24 reversible transfers.")


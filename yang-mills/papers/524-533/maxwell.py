"""Finite checks of sign conditioning and the Gaussian Maxwell comparison.
Run with Python 3 and NumPy. No samples from the Wilson measure are used.
"""
import itertools as it
import numpy as np
from numpy.testing import assert_allclose
rng=np.random.default_rng(524)
K=4
edges=list(it.combinations(range(K),2))
spins=np.array(list(it.product([-1,1],repeat=K)))
pairs=spins[:,[i for i,j in edges]]*spins[:,[j for i,j in edges]]
bits=np.array(list(it.product([False,True],repeat=len(edges))))
classes=(np.arange(2**len(edges))[:,None]|np.arange(2**len(edges))[None,:])
def connect(row):
    adj=np.eye(K,dtype=bool)
    for (i,j),flag in zip(edges,row):
        adj[i,j]=adj[j,i]=flag
    for _ in range(K):adj=adj@adj
    return adj
adj=np.array([connect(b) for b in bits])
link=np.array([[np.array([np.all(adj_obs[i,[i,j,k,l]]) for adj_obs in
                  [connect(b|bits[1<<(len(edges)-1-v)]) for b in bits]])
                for v,(k,l) in enumerate(edges)] for i,j in edges])
def law(a,P):
    J=np.array([-P[i,j]*a[i]*a[j] for i,j in edges])
    u=np.exp(pairs@J);u/=u.sum()
    return u,J
def check_graph(a,P):
    u,J=law(a,P)
    m=u@pairs
    C=pairs.T@(u[:,None]*pairs)-np.outer(m,m)
    p=(pairs==np.sign(J))*(1-np.exp(-2*abs(J)))
    lawB=u@np.prod(np.where(bits[None,:,:],p[:,None,:],1-p[:,None,:]),axis=-1)
    assert_allclose(lawB.sum(),1)
    assert np.all(abs(m)<=(lawB@adj[:,[i for i,j in edges],[j for i,j in edges]])+1e-12)
    lawUnion=np.bincount(classes.ravel(),weights=np.outer(lawB,lawB).ravel(),minlength=len(bits))
    assert np.all(abs(C)<=2*(link@lawUnion)+1e-12)
    # Derivative of the posterior expectation of all quadratic monomials.
    def expected(x):
        return spins.T@(law(x,P)[0][:,None]*spins)*np.outer(x,x)
    for k in range(K):
        e=np.eye(K)[k]
        dj=np.array([-P[i,j]*(a[i]*e[j]+e[i]*a[j]) for i,j in edges])
        exact=(np.outer(e,a)+np.outer(a,e))*(spins.T@(u[:,None]*spins))
        y=C@dj
        for v,(i,j) in enumerate(edges):exact[i,j]=exact[j,i]=exact[i,j]+a[i]*a[j]*y[v]
        h=1e-5
        got=(expected(a+h*e)-expected(a-h*e))/(2*h)
        assert_allclose(got,exact,atol=2e-7,rtol=1e-6)
for _ in range(60):
    A=rng.normal(size=(K,K));P=A.T@A+np.eye(K)
    check_graph(rng.uniform(.1,2,K),P)
print("Sign graphs: 360 pair and 2160 product covariance bounds, 240 derivative matrices")
# Finite periodic Maxwell spectrum. Cross-check against the Fourier transform
# of actual square currents using the transverse projection, including modes
# where one spatial momentum vanishes.
count=0
for L,h in [(16,2),(24,3),(32,4)]:
    d=np.exp(2j*np.pi*np.arange(L)/L)-1
    q=np.stack(np.broadcast_arrays(d[:,None,None],d[None,:,None],d[None,None,:]),axis=-1)
    q2=np.sum(np.abs(q)**2,axis=-1)
    current=np.zeros((L,L,L,3))
    current[:h,0,0,0]=current[h,:h,0,1]=1
    current[:h,h,0,0]=current[0,:h,0,1]=-1
    J=np.fft.fftn(current,axes=(0,1,2))/np.sqrt(h)
    assert_allclose((np.conj(q)*J).sum(axis=-1),0,atol=5e-13)
    direct=np.sum(abs(J)**2,axis=-1)
    z=abs(np.fft.fft(np.r_[np.ones(h),np.zeros(L-h)]))**2
    formula=np.outer(z,z)[:,:,None]*np.sum(abs(q[:,:,:,:2])**2,axis=-1)/h
    assert_allclose(direct,formula,atol=1e-11)
    omega=2*np.arcsinh(np.sqrt(q2)/2)
    omega[0,0,0]=1
    for s in [0,1,h,h*h]:
        cov=np.fft.ifftn(formula*np.exp(-s*omega)/(2*np.sinh(omega))).real
        if s==0:g0=cov[0,0,0]
        tor=cov[::2*h,::2*h,::2*h]
        assert np.min(np.fft.fftn(tor).real)>-1e-11
        cut=((1+g0)**2-tor**2)**(-1.5)-(1+g0)**(-3)
        assert np.min(cut)>-1e-11
        assert np.min(np.fft.fftn(cut).real)>-1e-11
        count+=tor.size
print("Gaussian Maxwell: 3 transverse square spectra and",count,"finite lag modes")
# Cancellation of disconnected replica assignments, integers only.
from math import comb,factorial
for b,c in it.product(range(1,10),repeat=2):
    assert sum((-1)**(b+c-j-1)*factorial(b+c-j-1)*comb(b,j)*comb(c,j)*factorial(j)
               for j in range(min(b,c)+1))==0
print("Disconnected replica coefficients: 81 exact cancellations")
# Cumulants and fourth Wick derivative evaluated independently.
def fourth(P,Q,a):
    pr=law(a,P)[0]
    y=spins*a
    m=np.einsum("n,ni,nj->ij",pr,y,y)
    mm=np.einsum("n,ni,nj,nk,nl->ijkl",pr,y,y,y,y)
    cumul=mm-(np.einsum("ij,kl->ijkl",m,m)+np.einsum("ik,jl->ijkl",m,m)+np.einsum("il,jk->ijkl",m,m))
    # Explicit contraction with repeated random directions checks all
    # symmetric fourth-order coefficients by polynomial evaluation.
    return pr,y,m,cumul
count=0
for _ in range(35):
    V=rng.normal(size=(K,K))
    P=V.T@V+np.eye(K)
    Q=np.linalg.inv(P)
    a=rng.uniform(.1,2,K)
    for i in range(K):
        u=rng.normal(size=K);u=u/np.linalg.norm(u)
        h=1e-5; e=np.eye(K)[i]
        def jet(a):
            pr,y,m,c=fourth(P,Q,a)
            v=u@Q@u; z=y@u
            return np.array([pr@(z**4-6*v*z*z+3*v**2),np.einsum("ijkl,i,j,k,l",c,u,u,u,u),u@(m-Q)@u])
        j=jet(a);dj=(jet(a+h*e)-jet(a-h*e))/(2*h)
        assert_allclose(dj[0],dj[1]+6*j[2]*dj[2],atol=3e-7,rtol=1e-6)
        count+=1
print("Conditional fourth Wick derivative checks:",count)

"""Finite checks for CDLVI. Rings, rigid misclassification, momentum and signed transfers."""
from collections import defaultdict
import numpy as np
from numpy.linalg import matrix_power as power
rng = np.random.default_rng(45206)
eq = lambda x,y: np.testing.assert_allclose(x,y,rtol=2e-9,atol=4e-12)

def realgroup(n):
    row = rng.uniform(0.,.8,size=n)
    row[0] += rng.uniform(1,7)
    m = np.array([np.roll(row/row.sum(),i) for i in range(n)])
    return m@m.T

def shift(A,q):
    return np.roll(A,(-q,-q),axis=(0,1))

count=0
for sample in range(16):
    n = 5
    N = 32
    k = 2
    K = realgroup(n)
    P = [power(K,m) for m in range(N+1)]
    Z = np.trace(P[-1])
    F = rng.uniform(-1,1,(n,n))+1j*rng.uniform(-1,1,(n,n))
    F /= np.maximum(1.,abs(F))
    C = (F*K)@K-K@(F*K)
    shifts = tuple(rng.integers(1,n,size=3))
    wt = {(k,0):1.}
    for s in range(k):
        def pred(h):
            return sum(v*(P[j]@shift(C,z)@P[N-h-j-2]).T for (j,z),v in wt.items())/P[N-h].T
        D = np.trace(C.T.conj()@P[2*k]@C@P[N-2*k-4])/Z
        if s==0:
            eq(D,np.sum(P[N//2]**2*abs(pred(N//2))**2)/Z)
        wtnew = defaultdict(float)
        for (j,z),w in wt.items():
            wtnew[j,z]+=.5*w
            wtnew[j+1,z]+=w/8.
            for u in shifts:
                for sign in (1,-1):
                    wtnew[j,(z+sign*u)%n]+=w/16.
        for h in range(N//4,N//3+1):
            # u, p, v, q are times -h, -h+1, 0, 1
            joint = np.einsum("up,pv,vq,qu->upvq",K,P[h-1],K,P[N-h-1])/Z
            pi = P[h]*P[N-h].T/Z
            pi1 = P[h+1]*P[N-h-1].T/Z
            eq(joint.sum(axis=(1,3)),pi)
            f,f1 = pred(h),pred(h+1)
            prev,wt = wt,wtnew
            g=pred(h)
            wt=prev
            projected=.5*f+sum(shift(f,sign*u) for u in shifts for sign in (-1,1))/16
            projected+=np.einsum("upvq,uq->uv",joint,f1)/(8*pi)
            eq(g,projected)
            v0=np.sum(pi*abs(f)**2)
            eta=np.sum(pi1*abs(f1)**2)-v0
            Es=sum(np.sum(pi*abs(f-shift(f,u))**2) for u in shifts)
            Et=np.sum(joint*abs(f[:,None,:,None]-f[None,:,None,:])**2)
            assert np.sum(pi*abs(g)**2)<=v0+3*eta/16-(Es+Et)/32+1e-11
            # Directly insert F for the flip pairing at times -h-1,-h,-1,0.
            A=f.real>np.median(f.real)
            law = np.einsum('up,pv,vq,qu->upvq',K,P[h-1],K,P[k]@(F*K)@P[N-h-2-k])/Z
            flip = np.sum(law*(A[None,:,None,:]*1.-A[:,None,:,None]))
            eq(flip,np.sum(A*P[h]*(P[k]@C@P[N-h-k-2]).T)/Z)
            count+=1
        wt=wtnew
print(f"F2 and F6: {count} complex paired histories and direct signed changes passed.")

for k in [2,4,11,45,85,190]:
    Q=int(np.ceil(2*np.pi*np.sqrt(k)))
    p=rng.uniform(-np.pi,np.pi,(500,3))
    best=np.max(np.cos(p[:,:,None]*np.arange(1,Q+1)),axis=2)
    x=rng.uniform(0,1,500)
    assert np.all(((4+x+best.sum(axis=1))/8)**k+2.e-13>=.5*x**k)
print("F3-F4: 3000 momentum selections passed.")

for sample in range(50):
    K=realgroup(5)
    d=2
    N=18
    factors=[rng.uniform(-1,1,K.shape)+1j*rng.uniform(-1,1,K.shape) for _ in range(2)]
    A,B=[power(K,d)*f for f in factors]
    l,U=np.linalg.eigh(K)
    w=(U.T@A@U)*(U.T@B@U).T*l[:,None]**(N-2*d)/np.trace(power(K,N))
    ratio=l[None,:]/l[:,None]
    for j in range(6):
        eq(np.sum(w*ratio**j),np.trace(A@power(K,j)@B@power(K,N-2*d-j))/np.trace(power(K,N)))
        assert np.sum(abs(w)*ratio**j)<=4+1.e-10
    # Conjugate tails of a signed moment, independent of the transfer.
    z=np.exp(1j*rng.uniform(.2,6.0))
    t=rng.uniform(0,.85,9)
    nu=rng.normal(size=9)+1j*rng.normal(size=9)
    exact=(nu*z**(-d)/(1-t/z)+nu.conj()*z**d/(1-t*z)).sum()
    series=2*sum((nu@t**(j-d)*z**(-j)).real for j in range(d,260))
    eq(exact,series)
print("Spatial propagation inputs: 300 signed trace moments and 50 analytic tails passed.")


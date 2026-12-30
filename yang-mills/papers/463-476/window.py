"""Finite algebra tests for XIV. No samples are used as Wilson estimates."""
import numpy as np
from scipy.special import xlogy
rng=np.random.default_rng(463475)
# T3 and P17. Direct integral in time frequency vs the reduced expression.
errors=[]
for r in (3,5,9):
    i=np.arange(-r,r+1)
    theta=np.maximum(0.,1-(i/r)**2)**4
    for n in (0,1,r,3*r,10*r):
        for _ in range(8):
            p=rng.uniform(.20,.60,3)
            q=4*np.sin(p/2)**2
            a=q.sum()
            w=(q[0]+q[1])/np.sqrt(a*(4+a))
            om=2*np.arcsinh(np.sqrt(a)/2)
            t=2*np.pi*np.arange(2048)/2048
            envelope=(theta@np.exp(1j*np.outer(i,t)))**2
            direct=np.mean(envelope*np.exp(1j*(n+2*r)*t)
                           *(q[0]+q[1])/(a+4*np.sin(t/2)**2))
            reduced=w*np.exp(-(n+2*r)*om)*np.dot(theta,np.exp(i*om))**2
            f=r**20*q[2]**8/r**2
            errors.append(abs(f*direct-f*reduced)/(f*max(1,abs(reduced))))
assert max(errors)<2e-12
print('temporal inversions:',len(errors),'max scaled difference %.3g'%max(errors))
def power(x,n):
    out=np.ones((1,1))
    for _ in range(n): out=np.kron(out,x)
    return out
def flip(p,n):
    return power(np.array([[1-p,p],[p,1-p]]),n)
trials=0
for N in range(1,7):
    d=2**N
    A=flip(.25,N)
    for j in range(80):
        rho=rng.dirichlet(.2*np.ones(d))
        p=rho@A
        v=rho@flip(.1,N)
        M=flip(3/16,N)
        assert np.allclose(v@M,p)
        z=v/p
        assert z.sum()**2/d-1e-10<=z@M@z<=z.sum()+1e-10
        assert np.sum((rho@(A*A))/p)<=(5/4)**N+1e-10
    for r in [1,2,4,8]:
        for lam in [.05,.4,.95,.999]:
            K=flip((1-lam)/2,N)
            C=A.T@np.linalg.matrix_power(K,2*r)@A
            joint=C/d
            assert np.allclose(joint.sum(0),1/d)
            info=xlogy(joint,joint*d*d).sum()
            one=joint[:d//2,:d//2].sum()-.25
            assert info>=2*N*one**2-1e-12
            hs=(C*C).sum()
            ev=np.linalg.eigvalsh(K)
            assert np.exp(info)<=hs+1e-11 and hs<=sum(ev**(4*r))+1e-10
            k=(ev>=np.exp(-N*np.log(5/4)/(4*r))).sum()
            assert k+1e-10 >= np.exp(info)-1
            obs=A[:,:d//2].sum(1)-.5
            for u in [.03,.2,1.]:
                n=int(np.floor(r/u))
                moment=obs@np.linalg.matrix_power(K,n)@obs/d
                mass=(obs@obs/d)*(-r*np.log(lam)<=u)
                assert mass<=np.e*moment+1e-10
            trials+=1
print('marked product transfers:',trials,'including',3*trials,'spectral window checks')
print('correlated latent bit laws:',6*80)


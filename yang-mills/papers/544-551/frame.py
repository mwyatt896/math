"""Local, noncommuting SU(2) checks of DXLVIII.1-5, independent of any Gibbs law."""
import numpy as np
rng=np.random.default_rng(548)
eye=np.eye(2,dtype=complex)
basis=1j*np.array([[[0,1],[1,0]],[[0,-1j],[1j,0]],[[1,0],[0,-1]]],complex)
def norm(x):return np.linalg.norm(x)
def gen():return np.einsum('k,kij->ij',rng.normal(size=3),basis)
def inv(x):return x.conj().T
def ex(x):
    n=norm(x)/np.sqrt(2)
    return np.cos(n)*eye+np.sinc(n/np.pi)*x
def ad(x,v):return x@v@inv(x)
errs=[]
for h in range(100):
    pi,px,py,ix,iy,link=(ex(gen()) for j in range(6))
    qx=px@inv(ix)@inv(pi)
    qy=py@inv(iy)@inv(pi)
    ax=px@link@inv(py)
    ai=ix@link@inv(iy)
    errs.append(norm(qy-inv(ax)@qx@pi@ai@inv(pi)))
    u=gen()
    v=ad(inv(pi),u)
    eps=1e-5
    a,b,c=rng.random(3)
    # Reverse step on right, forward step in middle, two transported tails.
    def flow(z):
        return ex(z*a*v)@px@ex(z*b*ad(inv(ix),v))@link@inv(ex(z*c*u)@py)
    deriv=a*v@ax+b*ad(qx,u)@ax-c*ax@u
    errs.append(norm((flow(eps)-flow(-eps))/(2*eps)-deriv))
    # Own-color Hessian of Re tr along a four-link word has zero linear part at identity.
    k=rng.normal(size=4)
    shifts=[gen() for j in range(4)]
    def second(z):
        p=eye
        p1=np.zeros_like(eye)
        p2=np.zeros_like(eye)
        for t,w in zip(k,shifts):
            L=ex(z*w)
            g=t*u
            p2,p1,p=(p2+2*p1@g+p@g@g)@L,(p1+p@g)@L,p@L
        return np.trace(p2).real
    errs.append(abs((second(eps)-second(-eps))/(2*eps)))
assert max(errs)<1e-6,max(errs)
print('300 SU(2) frame, path derivative and Hessian checks, errors below 1e-6')

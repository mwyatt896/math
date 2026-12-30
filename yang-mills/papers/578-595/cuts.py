"""DLXXXVI diagnostics. Finite transfer and quadrature examples only."""
import numpy as np

def bump(x):
    # Return a compactly supported smooth profile and its first two derivatives.
    y = np.maximum(1-x*x,1e-25)
    z = np.exp(-1/y)
    return z,-2*x*z/y**2,z*(4*x*x/y**4 -2/y**2-8*x*x/y**3)

def ratio(b):
    # Arbitrary positive transfer levels and a real spatial Fourier pair for each.
    E=np.array([.03,.07,.1,.15])
    q=2*np.pi*np.array([[1,2,3],[2,3,1],[3,4,2],[1,0,3]])/53
    t=np.arange(int(3*b)+2)
    s=(t+.5)/b
    eta,detadt,_=bump(s-1.5)
    T=np.exp(-E[:,None]*t)
    W=T@eta
    dW=T@(-s*detadt)
    j=np.arange(-int(b)-2,int(b)+3)
    x=(j+.5)/b
    h=bump(x)
    Y=np.exp(1j*q[:,:,None]*j)
    def test(i):
        U,dU=W,dW
        for l in range(3):
            n=int(i==l)
            A=Y[:,l]@h[n]
            dA=Y[:,l]@(-x*h[n+1])
            U,dU=U*A,dU*A+U*dA
        return np.vdot(U,U).real, 2*np.vdot(U,dU).real
    D,dD=test(-1)
    N,dN=sum(np.array(test(i)) for i in range(3))
    return N/D,(dN-(N/D)*dD)/D

def scalar(a):
    # Positive time and radial frequency quadrature for SC4.
    R=np.sqrt(a*a+X)
    # Shift by exp(2*s_* a) and evaluate R-a stably for large a.
    W=(.5+.5*np.exp(-R))**2*np.exp(-X/(R+a))/R
    return W@X/W.sum()

if __name__=='__main__':
    eps=1e-6
    err=max(abs((ratio(b*np.exp(eps))[0]-ratio(b*np.exp(-eps))[0])/(2*eps)-ratio(b)[1])
            for b in [3.3,5.8,7.6,9.2])
    print('SC1 derivative error %.3g'%err)
    assert err<1e-7
    X=np.array([.4,1.,3.,7.])
    target=.5*X.var()
    assert np.all(np.diff([scalar(a) for a in np.geomspace(.001,1e5,300)])>0)
    a=1e6
    single=a*(X.mean()-scalar(a))
    twice=a*(scalar(2*a)-scalar(a))
    print('SC4 %.7f vs %.7f. SC6 at m=1 %.7f vs %.7f'%(single,target,twice,target/2))
    assert abs(single-target)<1e-4 and abs(twice-target/2)<1e-4

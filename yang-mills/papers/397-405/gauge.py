"""Finite checks of center projection on a ring and one spatial SU(2) winding tube.

Python 3, NumPy, SciPy. The matrix model includes a hidden twist and an
invariant edge reading. The winding tube keeps temporal plaquettes only
above a periodic line of four spatial links. It is not a full Wilson box.
"""
import numpy as np
from numpy.testing import assert_allclose
from scipy.special import ive
from itertools import product

if not __debug__:
    raise RuntimeError("Leave assertions enabled.")


def twists(n):
    # State (x,s) with x in {0,1}, s a sign. N is the neutral transfer.
    N = np.array([[.64,.36],[.36,.64]])
    attenuation = np.array([.997,.83])
    q = np.outer(attenuation, attenuation)
    B = q*N
    K = np.block([[N+B,N-B],[N-B,N+B]])/2
    P = np.kron(np.ones((2,2))*.5,np.eye(2))
    assert np.linalg.eigvalsh(K).min() > 0 and K.min()>0
    assert_allclose((K@P).T,K@P)
    Z = np.trace(np.linalg.matrix_power(K,n))
    Z0 = np.trace(P@np.linalg.matrix_power(K,n))
    assert_allclose(Z0,np.trace(np.linalg.matrix_power(N,n)))
    assert Z0 <= Z <= 2*Z0
    # Quotient paths labeled by x_i and the glued relative sign u_i.
    bits = np.array(list(product(range(2),repeat=n)))
    modes = 2*bits-1
    probs = []
    full = []
    mean = []
    for x in bits:
        t = np.roll(x,-1)
        p = np.prod(N[x,t]*(1+modes*q[x,t])/2,axis=1)
        probs.extend(p/Z0)
        full.extend(p*(1+np.prod(modes,axis=1))/Z)
        mean.extend(np.mean((2*x-1)*modes,axis=1))
    w,h,m = map(np.asarray,(probs,full,mean))
    assert_allclose([sum(w),sum(h)],[1,1],atol=3.e-13)
    assert np.max(h/w) <= 2+1.e-13
    # Direct transfer insertion for the reading (2x_i-1)*s_i*s_{i+1}.
    sign = np.array([1,1,-1,-1])
    f = np.array([-1,1,-1,1])
    A = K*(f*sign)[:,None]*sign[None,:]
    D = A@np.linalg.matrix_power(K,n-1)
    assert_allclose([h@m,w@m],[np.trace(D)/Z,np.trace(P@D)/Z0],atol=1.e-13)
    assert abs((h-w)@m)**2 <= (2*Z0/Z-1)*(w@(m-w@m)**2)+1.e-13
    return 2*Z0/Z,(h-w)@m


def winding(beta,size,degree):
    a = np.pi*np.arange(1,size+1)/(size+1)
    H = 2*np.sin(a)**2/(size+1)
    y = 2*np.cos(a)
    j = np.arange(degree+1)
    f = np.sin(a[:,None]*(j+1))/np.sin(a[:,None])
    coeff = (ive(j+1,beta)/ive(1,beta))**4
    # chi_j(0) and d_t chi_j(0), with t the unnormalized trace.
    v = np.where(j%2==0,(-1.)**(j//2),0.)
    dv = np.where(j%2==1,(-1.)**(j//2)*((j+1)//2),0.)
    K = f@(coeff*v)
    Q = f@(coeff*dv)
    assert K.min()>0
    assert_allclose(Q+Q[::-1],0,atol=1e-12)
    assert_allclose(H@(Q*y),coeff[1],atol=1e-12)
    projected = f@(coeff*dv*(j%2==0))
    assert_allclose(projected,0,atol=1e-12)
    # The first and last pins of the Y segment are at trace zero.
    w = H*K*(f@(coeff**5*v))
    w /= w.sum()
    score = Q/K
    assert_allclose((score*w)@f[:,::2],0.,atol=1e-12)
    var = w@(score**2)
    odd_captured = (w@(score*y))**2/(w@(y**2))
    assert 0<odd_captured<var
    return np.array([var,odd_captured])


if __name__=='__main__':
    for n in [3,5,7]:
        cap,err = twists(n)
        print('N=%d density cap=%.8f, mean displacement=%+.8f'%(n,cap,err))
    for beta in (5.,10.,20.):
        low = winding(beta,80,28)
        high = winding(beta,160,40)
        assert_allclose(low,high,atol=1e-12)
        print('winding beta=%2d variance=%.8f, even=0, first odd=%.8f'%(beta,*high))

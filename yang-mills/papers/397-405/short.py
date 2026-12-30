"""Short bridges with a two-pin Hilbert factorization.

Schatten charges, dyadic mixed differences and arbitrary-order differences
on finite periodic transfers. This checks analytic bounds, not YM scaling.
Requires Python 3 and NumPy. All functions use counting measure.
"""
from functools import lru_cache
from math import comb
import numpy as np
from numpy.testing import assert_allclose

if not __debug__:
    raise RuntimeError("Keep assertions enabled.")


def close(x, y):
    assert_allclose(x, y, rtol=2e-10, atol=1e-11)


def le(x, y):
    assert x <= y + 1.e-11*(1+abs(y)), (x, y)


def check(K, L, W, R, rng):
    n = L+W+R
    N = 4*n+5
    t = 2
    a, b, c = L+W+t, R-W-t, N-n
    M = L//3
    H = 1 << (M.bit_length()-1)
    assert H<=M<2*H and M>=6 and b>2*M+W+3
    d=len(K)
    lam,V=np.linalg.eigh(K)
    assert min(lam)>1.e-8 and K.min()>0.
    lam=lam/lam[-1]
    Z=sum(lam**N)

    @lru_cache(None)
    def T(j):
        assert j>=0
        return (V*lam**j)@V.T if j else np.eye(d)

    def reading():
        return rng.uniform(-1,1,(d,d))*np.exp(2j*np.pi*rng.random((d,d)))

    F,A=T(W)*reading(),T(W)*reading()
    # Neumann approximation of the bounded two-pin predictor, with
    # explicitly normalized kernel rows. Work with the actual pin law.
    left,right=T(L),T(R)
    U=left/np.linalg.norm(left,axis=1,keepdims=True)
    D=right/np.linalg.norm(right,axis=1,keepdims=True)
    B=U@T(W)@D.T
    C=U@F@D.T
    law=T(n)*T(c).T/Z
    close(law.sum(),1.)
    predictor=T(L)@F@T(R)/T(n)
    close(predictor,C/B)
    le(abs(predictor).max(),1.)
    le(np.linalg.norm(F,2),1.)
    assert B.min()>0
    le(B.max(),1.)
    for deg in [1,2,4,8]:
        approx=C*sum((1-B)**j for j in range(deg))
        le(np.sum(law*abs(approx-predictor)),np.sum(law*(1-B)**deg))

    # Each vector represents a different endpoint, with many components.
    # Check full-rank approximants, arbitrary signed data and complex values.
    errors=[]
    for u,v in [(np.eye(d),approx.T), (reading(),reading())]:
        price=np.linalg.norm(u,axis=1).max()*np.linalg.norm(v,axis=1).max()
        Q=u.conj()@v.T

        @lru_cache(None)
        def P(i,j):
            return np.sum(Q*(T(a+i)@A@T(b-j))*T(c+j-i).T)/Z

        def trace_bound(i,j,axis):
            if axis==0:
                small=u.conj().T
                big=(A@T(b-j))[None,:,:]*v.T[:,None,:]
                x,y,dx,dy=a+i,c+j-i,0,W+b-j
            else:
                small=v.T
                big=u.conj().T[:,:,None]*(T(a+i)@A)
                x,y,dx,dy=c+j-i,b-j,W+a+i,0
            Ue=V.T@(small[:,:,None]*V)
            Ve=V.T@big@V
            for s in [-M,0,M]:
                left=np.outer(lam**(y-s+dy),lam**(x+s+dx))
                right=np.outer(lam**(y-s-dy),lam**(x+s-dx))
                charge=sum((abs(Ue)**2*left).sum((1,2)))/Z
                cost=sum((abs(Ve.swapaxes(1,2))**2*right).sum((1,2)))/Z
                terms=Ue*Ve.swapaxes(1,2)*np.outer(lam**(y-s),lam**(x+s))/Z
                close(terms.sum(),P(i+(axis==0)*s,j+(axis==1)*s))
                le(abs(terms).sum(),np.sqrt(charge*cost))
                le(charge,np.max(np.sum(abs(small)**2,axis=0)))
                le(np.sqrt(charge*cost),price)

        for i,j in [(0,0),(-H,H),(H+1,-H),(1,1)]:
            for axis in [0,1]:
                trace_bound(i,j,axis)
                for r in [1,2,3,4]:
                    diff=sum((-1)**(r-s)*comb(r,s)*
                             P(i+(axis==0)*s,j+(axis==1)*s) for s in range(r+1))
                    le(abs(diff),2*price*(r/M)**r)
        def mixed(h):
            return (P(h,1+h)-P(h,1-h)-P(-h,1+h)+P(-h,1-h))/(4*h*h)

        B2=8*price/M**2
        B3=54*price/M**3
        h=1
        while h<H:
            le(abs(mixed(2*h)-mixed(h)),.75*h*B3)
            h*=2
        le(abs(mixed(H)),price/H**2)
        forward=P(1,2)-P(0,2)-P(1,1)+P(0,1)
        le(abs(forward-mixed(1)),2*B2)
        diag=P(2,2)-2*P(1,1)+P(0,0)
        le(abs(diag),137*price/M**2)
        errors.append(abs(diag)*M**2/price)
        for r in [1,2,3,4]:
            val=sum((-1)**k*comb(2*r,k)*P(k,k) for k in range(2*r+1))
            le(abs(val),2*price*(8*r/M)**r)
    print('L=%d W=%d R=%d, dyadic H=%d, peak scaled second difference %.6g' %
          (L,W,R,H,max(errors)))


if __name__=='__main__':
    rng=np.random.default_rng(397)
    A=rng.uniform(.1,1.,(5,5))
    for raw in [A@A.T+5*np.eye(5), A@A.T+950*np.eye(5)]:
        for p in [(24,2,47),(51,3,111),(120,5,301)]:
            check(raw,*p,rng)
    print("Two-pin Hilbert, pure and mixed shift, and even-difference checks passed.")


def mask_check():
    """High angular filter. Test its action, support and entropy budget."""
    from math import ceil, exp, log
    from scipy.special import bdtrc, gammaln

    def A(v):
        return (2*v-np.roll(v,1)-np.roll(v,-1))/4

    N=8192
    t=np.arange(N)*2*np.pi/N
    x=np.sin(t/2)**2
    probe=np.maximum(x-.9,0.)**4
    rng=np.random.default_rng(3971)
    signal=rng.normal(size=N)+1j*rng.normal(size=N)
    for m in [8,16,32,64,128,256]:
        k=ceil(.75*m)
        filt=bdtrc(k-1,m,x)
        if m<=16:
            v=np.zeros_like(signal)
            for j in range(k,m+1):
                w=signal.copy()
                for _ in range(j):
                    w=A(w)
                for _ in range(m-j):
                    w=w-A(w)
                v+=comb(m,j)*w
            close(v,np.fft.ifft(filt*np.fft.fft(signal)))
        err=np.sum(np.abs(np.fft.fft((1-filt)*probe)))/N
        print('m=%3d  high arc probe Fourier error %.4g'%(m,err))
        if m==256:
            le(err,1.e-10)
        # A bounded bilateral solution with a cusp at zero does not have
        # the required support. Its spectrum gives a positive witness.
        p=.8
        density=(1-p*p)/(1-2*p*np.cos(t)+p*p)
        assert (filt*probe*density).mean()>1.e-8
        L=20*m
        budget=log(2.)+.02*L+m*log(2.)-.75*m*log(5.)
        assert budget<=log(2.)-.00535*L
        j=np.arange(k,m+1)
        costs=(gammaln(m+1)-gammaln(j+1)-gammaln(m-j+1) +
               j*np.log(4*j/L))
        le(2*exp(.02*L)*np.exp(costs).sum(),exp(budget))
    print("High arc masks, positive cusp witness and exponential budget passed.")


if __name__=='__main__':
    mask_check()

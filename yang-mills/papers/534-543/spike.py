"""Finite checks for the score splitting and pressure transport formulas."""
import numpy as np
rng=np.random.default_rng(535)
n=4096
x=np.arange(n)*2*np.pi/n
k=1j*np.fft.fftfreq(n,1/n)
k[np.abs(k)>64]=0
def d(a):
    return np.fft.ifft(k*np.fft.fft(a)).real
def trig():
    return rng.normal(size=4)@np.array([np.sin(x),np.cos(x),np.sin(2*x),np.cos(3*x)])
for _ in range(64):
    M=trig()*rng.uniform(.1,3.)
    a=trig()/2
    def L(y):return a*d(y)
    w=np.exp(-M);w/=sum(w)
    V=d(a);R=L(M)-V
    U=M-R;J=V+L(U)
    DJ=L(M-L(M))-L(J)
    W=U-w@U;Mc=M-w@M
    close=np.testing.assert_allclose
    close([w@R,w@(Mc**2),w@(2*Mc**2-Mc**3)],
          [0,w@(J+W**2),w@(DJ+2*W**2-3*W*J-W**3)],atol=2e-9,rtol=2e-10)
print("Periodic density pressure transports",64)
cnt=0
for L in (8,14,22,48,96):
    for t in list(np.linspace(0.,1.,30))+[1-1e-10]:
        q=np.arange(L//2+1)*2*np.pi/L
        j=np.arange(1,L)
        F=np.cos(q[:,None]*j)@(t**(j-1))
        assert np.max(np.diff(F))<=1e-10
        cnt+=1
print("Axial monotonicity comparisons",cnt)

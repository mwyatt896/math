"""Analytic checks for DLXXXV. This is a finite Gaussian comparator only."""
import numpy as np
from itertools import product

def test(L,m):
    # i=1,j=2,k=3. Direct inverse of the vector precision at each frequency.
    T=256
    sites=np.array(list(product(range(L),repeat=3)))
    p=2*np.pi*sites/L
    u=2*np.pi*np.arange(T)/T
    k=np.empty((len(p),T,4))
    k[:,:,:3]=p[:,None]
    k[:,:,3]=u
    xi=np.exp(1j*k)-1
    planes=[(0,3),(1,2)]
    curl=np.zeros((len(p),T,2,4),dtype=complex)
    for i,(a,b) in enumerate(planes):
        curl[:,:,i,a]=-xi[:,:,b]
        curl[:,:,i,b]=xi[:,:,a]
    # d*d = |xi|² I - xi xi*
    M=(m*m+(abs(xi)**2).sum(axis=-1))[:,:,None,None]*np.eye(4)
    M=M-xi[:,:,:,None]*xi[:,:,None,:].conj()
    C=curl@np.linalg.inv(M)@curl.conj().swapaxes(-2,-1)
    assert np.max(abs(C[:,:,0,1]))<1.e-12
    # Average the first face over directions 2,3 and the second over 1,4.
    C1=C[:,:,0,0]*(np.cos(p[:,1]/2)*np.cos(p[:,2]/2))[:,None]**2
    C2=C[:,:,1,1]*(np.cos(p[:,0]/2)[:,None]*np.cos(u/2)[None,:])**2
    e=np.fft.ifft(C1,axis=1)
    b=np.fft.ifft(C2,axis=1)
    h=(4*np.sin(p[:,1:]/2)**2).sum(axis=1)
    w=2*np.arcsinh(np.sqrt(m*m+(4*np.sin(p/2)**2).sum(axis=1))/2)
    W1=(m*m+h)*(np.cos(p[:,1]/2)*np.cos(p[:,2]/2))**2/(2*np.sinh(w))
    W2=h*(np.cos(p[:,0]/2)*np.cosh(w/2))**2/(2*np.sinh(w))
    err=0.
    for q in sites:
        l=np.ravel_multi_index(((q-sites)%L).T,(L,L,L))
        d=w+w[l]
        wf=W1*W2[l]
        assert np.min(wf)>=0
        for lag in (1,2,4,9):
            direct=-np.mean(e[:,lag]*b[l,lag])
            formula=np.mean(wf*np.exp(-lag*d))
            err=max(err,abs(direct-formula))
        if not np.any(q):
            assert abs(np.min(d[wf>0])-4*np.arcsinh(np.sqrt(m*m+4*np.sin(np.pi/L)**2)/2))<1.e-12
            lam=np.exp(-d)
            Z=wf*lam
            for block in (1,2,4):
                if L%block: continue
                full=block**3*sum(np.mean(Z*lam**(block+i+j))
                           for i in range(block) for j in range(block))
                closed=np.mean(Z*lam**block*block**3*((1-lam**block)/(1-lam))**2)
                assert abs(full-closed)<1.e-12
    assert err<1.e-12
    print('L',L,'m',m,'momenta',L**3,'four lags, Proca inverse, first level, blocking passed')

if __name__=='__main__':
    for side in (4,6,8):
        for mass in (.4,1.):
            test(side,mass)

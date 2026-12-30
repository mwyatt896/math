"""Finite algebra diagnostics for DLXVI. No Wilson asymptotic claim."""
import numpy as np
pi = np.pi
def grid(n):
    return 2*pi*np.arange(n)/n

def gram(N,n0,rho):
    j = np.arange(1,2*N)
    a = j+n0
    k = j[:,None]+j[None,:]
    b = np.minimum(j,2*N-j)*rho**a
    w = 2*np.outer(b,b)/(k**3-k)
    return a,w

def kernel(N,n0):
    rho = np.exp(-16/N)
    a,w = gram(N,n0,rho)
    c = np.zeros(8192)
    c[0] = 1
    c[1:2*n0+2] = 2*rho**np.arange(1,2*n0+2)
    np.add.at(c,a[:,None]+a[None,:],6*w)
    Poisson = (1-rho**2)/abs(1-rho*np.exp(1j*grid(len(c))))**2
    err = abs(np.fft.fft(c).real/Poisson-1).max()
    assert err < .5
    print('kernel N',N,'n0',n0,'max rel error %.3g'%err)

def direct():
    # Small 2D massive scalar, all layer variables observed on both cuts.
    # Use a smaller offset, taper and N for the algebraic checks.
    L,T,n0,N,rho,r = 48,96,2,3,.94,2
    a,w = gram(N,n0,rho)
    m = L//2
    spec = 1/(.13+4-2*np.cos(grid(T)[:,None])-2*np.cos(grid(L)[None,:]))
    cov = np.fft.ifft2(spec).real
    def B(d):
        return np.array([(t,(t+d)%L) for t in range(T)])
    def C(x,y):
        d = (x[:,None,:]-y[None,:,:])%np.array([T,L])
        return cov[tuple(np.moveaxis(d,-1,0))]
    Z=np.concatenate((B(0),B(m)))
    def obs(z):
        return np.c_[np.zeros(len(z),int),z]
    h=C(Z,obs(-a))-C(Z,obs(-a)[:,::-1])
    k=C(Z,obs(a))-C(Z,obs(a)[:,::-1])
    def projected(X):
        return X.T@np.linalg.solve(C(Z,Z),X)
    direct1=np.sum(w*projected(h+k))/4
    direct2=np.sum((r/(r+a-n0))*np.diag(projected(h)))
    err1=0.
    byline=[]
    for j,s in enumerate(grid(T)):
        F=spec[(j-np.arange(L)*(T//L))%T,np.arange(L)]
        coeff=np.fft.fft(F)/L
        cuts=np.array([0,m])
        G=coeff[(cuts[None,:]-cuts[:,None])%L]
        def pair(b):
            return coeff[(b[None,:]-cuts[:,None])%L]*np.exp(1j*s*b/2)
        f=pair(-a)
        g=pair(a)
        cross=f.conj().T@np.linalg.solve(G,g)
        indexes=a[:,None]+a[None,:]
        err1=max(err1,abs(cross-coeff[indexes]*np.exp(1j*s*indexes/2)).max())
        H=(f-g).conj().T@np.linalg.solve(G,f-g)
        h0=np.sin(a*s/2)
        byline.append([np.sum(w*np.outer(h0,h0)*H.real),np.sum((r/(r+a-n0))*np.diag(H).real)])
    err4=max(abs(np.mean(byline,axis=0)-[direct1,direct2]))
    assert max(err1,err4)<1e-11
    print('J1 max abs error %.3g, J4 max abs error %.3g'%(err1,err4))

def spikes(N):
    a,w=gram(N,2,np.exp(-16/N))
    out=[]
    for phi in [pi/2,pi/4]:
        b=2*np.sin(a*phi)*np.sin(a*pi/4)
        out.append(b@w@b)
    print('N',N,'line test, displaced %.5g on target %.5g'%tuple(out))

if __name__=='__main__':
    for N in [16,64,256]:
        kernel(N,N//3)
        spikes(N)
    direct()

"""Gaussian diagnostics for DLIII. Fourier conventions and cuts, not a Wilson bound."""
import math
import numpy as np
pi=np.pi
def grid(n): return 2*pi*np.arange(n)/n
def proj(a,cuts,obs):
    c=np.array(cuts)
    g=a[(c[None,:]-c[:,None])%len(a)]
    b=sum(z*a[(j-c)%len(a)] for j,z in obs)
    return np.vdot(b,np.linalg.solve(g,b)).real
def evaluate(F,s,n,diagnostics):
    L=len(F)
    m=L//2
    a=np.fft.fft(F)/L
    def I(n,d):
        return sum(proj(a,[sign*n,-sign*d],[(0,1)]) for sign in [-1,1])/2
    J=I(n,m)
    B=I(n,m-n)-J
    D=.5*proj(a,[n,n+m],[(0,1),(2*n,-np.exp(1j*n*s))])
    diagnostics['H1']=max(diagnostics['H1'],abs((np.exp(1j*n*s)*a[2*n]).real-J-B+D))
    assert min(J,B,D,I(n,m)-I(n+1,m),F.mean()-J)>-1e-11
    return np.array([B,D])
def main():
    diag={'H1':0,'H2':0,'H5':0}
    lengths=(12,14,22)
    T=math.lcm(*lengths)
    assert all(math.gcd(i,j)==2 for i in lengths for j in lengths if i!=j)
    for L in lengths:
        N=L//4
        q=grid(L)
        ids=np.arange(L)*(T//L)
        for j in ids:
            assert len(np.unique((np.arange(T)-j)%T))==T
        def K(u): return np.abs(np.exp(2j*np.outer(u,np.arange(N))).sum(axis=1))**2/N
        for j,s in enumerate(grid(T)):
            F=1/(.17+4-2*np.cos(s-q)-2*np.cos(q))
            a=np.fft.fft(F)/L
            for n in range(1,N): evaluate(F,s,n,diag)
            k=q[j%L]
            l=(F*(K(q-k)+K(q-(s-k)))).mean()/2
            rhs=F.mean()+2*sum((1-n/N)*np.cos(n*(s-2*k))*(np.exp(1j*n*s)*a[2*n]).real for n in range(1,N))
            assert l>=F[j%L]*N/(2*L)-1e-12
            diag['H2']=max(diag['H2'],abs(l-rhs))
    print('Unequal sides',lengths,'T',T,'all temporal angles. n starts at 1 in the scalar test.')
    T,L,R=24,12,4
    mu=.33
    spec=1/(mu**2+6-2*np.cos(grid(T)[:,None,None])-2*np.cos(grid(L)[None,:,None])-2*np.cos(grid(R)[None,None,:]))
    cov=np.fft.ifftn(spec).real
    def C(a,b):
        offsets=(a[:,None,:]-b[None,:,:])%np.array([T,L,R])
        return cov[tuple(np.moveaxis(offsets,-1,0))]
    def boundary(d):
        return np.array([(t,(t+d)%L,z) for t in range(T) for z in range(R)])
    for prior in [False,True]:
        obs=[0] if prior else list(range(R))
        for n in (1,2):
            def direct(cuts,diff=False):
                X=np.concatenate([boundary(d) for d in cuts])
                Y=np.array([(0,0,z) for z in obs])
                b=C(X,Y).sum(axis=1)
                if diff: b-=C(X,Y+np.array([-n,n,0])).sum(axis=1)
                return b@np.linalg.solve(C(X,X),b)/len(obs)
            def I(n,d): return .5*sum(direct([n*j,-d*j]) for j in (-1,1))
            B=I(n,L//2-n)-I(n,L//2)
            D=.5*direct([n,n+L//2],True)
            byfreq=[]
            for s in grid(T):
                for p in (grid(R) if prior else [0]):
                    q=grid(L)
                    F=1/(mu**2+6-2*np.cos(s-q)-2*np.cos(q)-2*np.cos(p))
                    byfreq.append(evaluate(F,s,n,diag))
            diag['H5']=max(diag['H5'],np.max(np.abs(np.mean(byfreq,axis=0)-[B,D])))
            print('prior',prior,'n',n,'B and D',B,D)
    print('max errors',diag)
    assert max(diag.values())<1e-10
if __name__=='__main__': main()

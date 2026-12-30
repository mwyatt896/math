"""Finite product checks of local identities, non-Wilson transfer and no gauge projection."""
import numpy as np

def probe(L, seed):
    rng = np.random.default_rng(seed)
    bit=((np.arange(2**L)[:, None] >> np.arange(L))&1)*2.-1
    gamma=rng.uniform(.15,.55); k=rng.uniform(.13,.35)
    M=np.exp(gamma*np.sum(bit*np.roll(bit,1,axis=1),axis=1)/2)
    C=np.exp(k*bit@bit.T)
    T=M[:,None]*M[None,:]*C
    l,Q=np.linalg.eigh(T)
    K=T/l[-1]; psi=Q[:,-1]; l=l/l[-1]
    J=K*psi[:,None]*psi[None,:]
    Ds=[]
    for i in range(L):
        f=bit[:,i]*bit[:,(i+1)%L]
        d=bit[:,i,None]*bit[:,i][None,:]+.6*(f[:,None]+f[None,:])
        Ds.append(d-(J*d).sum())
    Ds=np.asarray(Ds)
    cov=(Ds.reshape(L,-1)*J.ravel())@Ds.reshape(L,-1).T
    g=(K[None,:,:]*Ds)@psi
    # Local supported temporal bond plus nearest neighbor endpoint product
    a=((g@Q)/l[None,:])@Q.T
    h=a@a.T-g@g.T
    cont=cov-g@a.T
    err=[abs(l[-1]-1.), np.max(np.abs(g@psi)), np.max(np.abs(a@K-g))]
    for i in range(L):
        for j in range(L):
            dist=min(abs(j-i),L-abs(j-i))
            if dist>1:
                err.append(abs(cont[i,j]))
            # B_i=M^-1 C^-1 C_i M has support i-1,...,i+2
            if dist>3:
                err.append(abs(h[i,j]))
    for p in range(L):
        w=np.exp(2j*np.pi*np.arange(L)*p/L)/np.sqrt(L)
        mu=np.abs(w@g@Q)**2
        err.append(abs(w.conj()@h@w-((1/l**2-1)*mu).sum()))
        err.append(abs(w.conj()@cont@w-w.conj()@cov@w+(mu/l).sum()))
        for t in [.13,.5,1,2]:
            orig=w.conj()@cov@w+2*np.sum((np.cos(t)-l)/(1-2*l*np.cos(t)+l*l)*mu)
            alt=w.conj()@cont@w+np.sum(.5*(1/l**2-1)*mu/(1-np.cos(t)+(1-l)**2/(2*l)))
            err.append(abs(orig-alt))
    return max(err),np.max(np.abs(cont[0,:2])),np.max(np.abs(h[0,:4]))

if __name__=='__main__':
    tests=[probe(L,seed) for L in [8,9] for seed in range(6)]
    err,u,h=map(max,zip(*tests))
    assert err<2e-7 and u>1e-4 and h>1e-4
    print(len(tests),'finite product tests, maximum error below 2e-7')
    print('maximum error:',err)

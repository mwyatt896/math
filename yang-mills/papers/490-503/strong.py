"""Finite checks of U1-U4 and the finite periodic comparison V2."""
from itertools import product
import numpy as np
from numpy.linalg import norm, eigvalsh, matrix_power, solve

rng=np.random.default_rng(503)
def sym(M,p):
    return M/np.sqrt(p[:,None]*p[None,:])
def ret(A,F):
    N=len(A)
    J=A.sum(1)
    G=np.diag(J)-A
    B=~F
    E=G[np.ix_(F,F)]-G[np.ix_(F,B)]@solve(G[np.ix_(B,B)],G[np.ix_(B,F)])
    return eigvalsh(sym(E,J[F]))[1:]

cases=periods=0
for eps in [.0002,.09,.57,.97]:
    pi=np.array([.09,.52,.39])
    root=np.sqrt(pi)
    K=(1-eps)*np.eye(3)+eps*np.ones((3,1))*pi
    Kh=sym(pi[:,None]*K,pi)
    s=4
    for rep in range(7):
        # Sample a noisy finite reading on a path.
        path=np.indices((3,)*(s+1)).reshape(s+1,-1)
        p=pi[path[0]]*np.prod(K[path[:-1],path[1:]],axis=0)
        if rep==0:
            w=np.eye(3)[path[s//2]]
        else:
            w=rng.normal(size=(len(p),3))
            w[:,0]-=10*rep
            w=np.exp(w)
            w/=w.sum(axis=1,keepdims=True)
        J=np.zeros((3,3,3))
        for i in range(3):
            np.add.at(J[i],(path[0],path[-1]),p*w[:,i])
        omega=J.sum(axis=(1,2))
        L=J.sum(axis=2)/np.sqrt(omega[:,None]*pi[None,:])
        R=J.sum(axis=1)/np.sqrt(omega[:,None]*pi[None,:])
        U=np.eye(3)-np.outer(root,root)
        gamma=max(norm(sym(np.einsum('i,ijk->jk',np.asarray(sign)-omega@sign,J),pi),2)
                  for sign in product([-1.,1.],repeat=3))
        for sides in [L,R]:
            dif=sides.T@sides-2*(np.eye(3)-matrix_power(Kh,s))
            assert eigvalsh(U@dif@U)[-1]<=5*gamma+1.e-11
        for m in [1,21,100]:
            O=R@matrix_power(Kh,m)@L.T
            corr=norm(O-np.sqrt(omega[:,None]*omega[None,:]),2)
            assert corr<=5*gamma+2*s/np.e/m+1.e-11
            if rep==0:
                assert corr<=3*gamma+1.e-11
            cases+=1
            # Compare finite-ring energies after first return to two labels.
            F=np.array([True,False,True])
            ordinary=O*np.sqrt(omega[:,None]*omega[None,:])
            e=ret((ordinary+ordinary.T)/2,F)
            H=J/pi[None,:,None]
            for j in [3,20,500]:
                back=matrix_power(K,j)
                lo,hi=(back/pi).min(),(back/pi).max()
                ring=np.einsum('aij,jk,bkl,li->ab',H,matrix_power(K,m),H,back)
                ring/=ring.sum()
                er=ret((ring+ring.T)/2,F)
                # Common normalization cancels from Rayleigh quotients.
                assert np.all(er>=lo/hi*e-2.e-11) and np.all(er<=hi/lo*e+2.e-11)
                periods+=1
print('Transcript norm tests:',cases,'finite-ring first-return comparisons:',periods)


"""Finite angular model for the long-stride check of DCXLV.7-8.

The eight axial quaternions are a finite subgroup. This checks the
matrix identities and the leading signal on that subgroup, not convergence
of a discretization to the SU(2) model. Leading spectral powers are scaled
before calculating the signal to avoid catastrophic cancellation.
"""
import numpy as np

axes=np.vstack([np.eye(4),-np.eye(4)])
X=axes @ axes.T
q=X.ravel()
swap=np.arange(64).reshape(8,8).T.ravel()
S=(axes[:,None,:]+axes[None,:,:]).reshape(64,4)
checks=0
for lam in (0.,.5,1.):
    nu=np.exp(lam*q)
    nu/=nu.sum()
    m=nu @ q
    v=nu @ ((q-m)**2)
    target=8*v/(1+m)**2
    P=2*S@S.T/(1+m)
    for beta in (.1,.05):
        c=beta**2/4
        p=np.exp(beta*X)
        p/=p.sum(axis=1,keepdims=True)
        k=np.kron(p@p,p@p)*64
        k=(k+k[:,swap])/2
        D=np.sqrt(nu)
        mat=D[:,None]*k*D[None,:]
        ev,U=np.linalg.eigh(mat)
        ev/=ev[-1]
        s=ev[-2]
        assert np.max(abs(ev[-5:-1]-s))<1e-12
        assert abs(s/c-(1+m)/4)<.01 and abs(ev[-6])<.01*s
        pi=U[:,-1]**2
        root=np.sqrt(pi)
        for n in (1,2,3,8,16,32):
            # J^n divided by both ground vectors, in reference pi.
            J=(U[:,:-1]*((ev[:-1]/s)**n))@U[:,:-1].T
            J/=np.outer(root,root)
            assert np.max(abs(J-P))<.04
            B=s**n
            for end,sign in ((0,1),(36,-1)):
                A=J[0,:][:,None]
                C=J[:,end][None,:]
                W=np.outer(pi,pi)
                base=(1+B*(A+J+C)+B**2*(A*J+A*C+J*C))*W
                f0=(q @ base.sum(axis=1))/base.sum()
                term=A*J*C*W
                coeff=((q-f0) @ term.sum(axis=1))/(base.sum()+B**3*term.sum())
                assert abs(coeff-sign*target)<.01
                checks+=1
print('DCXLV:',checks,'scaled finite-subgroup stride checks passed.')

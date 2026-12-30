"""Finite reflection and rare-event transfer tests for DI.
These check the operator identities, not Wilson asymptotic estimates."""
import numpy as np
from numpy.linalg import eigh,matrix_power,norm
rng=np.random.default_rng(490501)
s=np.array([-1.,1.])
x=np.repeat(s,2)
y=np.tile(s,2)
nt=nr=ne=0
b=3
word=np.indices((4,)*(b+1),dtype=np.int16).reshape(b+1,-1)
for a,J in ((.0,.4),(.1,.3),(.8,.7),(2.,1.5)):
    # Spatial reflection about a bar between coupled Ising columns.
    D=np.exp(.5*a*x*y)
    T=np.exp(J*(np.outer(x,x)+np.outer(y,y)))*np.outer(D,D)
    val,V=eigh(T)
    ground=abs(V[:,-1])
    K=T/val[-1]
    assert np.max(abs(K@ground-ground))<1.e-12
    weights=K[word[:-1],word[1:]].prod(axis=0)
    def transfer(H):
        G=np.zeros_like(K)
        np.add.at(G,(word[0],word[-1]),weights*H)
        return G
    np.testing.assert_allclose(transfer(1),matrix_power(K,b))
    def Y(z):
        return z[word[1]]-.8*z[word[2]]+.11*z[word[1]]*z[word[2]]
    for t in [-2.,-.7,-.2,.2,.35,1.6]:
        P=transfer(np.exp(t*Y(x)))
        Q=transfer(np.exp(t*(Y(x)+Y(y))))
        assert norm(P,2)**2<=norm(Q,2)*(1+2.e-12)
        nt+=1
        for n in (1,2,4):
            def ring(B):
                return matrix_power(B@B.T,n).trace()/matrix_power(K,2*n*b).trace()
            assert ring(P)**2 <= ring(Q)*(1+2.e-12)
            nr+=1
    for _ in range(80):
        # Arbitrarily rare, ordered events on the two private rows.
        alpha=10**(-rng.uniform(0,10))
        A=alpha*rng.random((4,4))
        P=transfer(A[word[1],word[2]])
        p=ground@P@ground
        e=1-ground@P@P@ground/p
        assert e>=(1-norm(P,2))/2-1.e-12
        assert p*(1-2*e)-1.e-13<=ground@P@P@P@ground<=p*norm(P,2)+1.e-13
        ne+=1
print("DI reflected exponential norms:",nt,"cyclic inequalities:",nr,"rare exits:",ne)


# Verify the adaptive hybrid in a separate finite binary model with
# weakly cap-dependent, mutually dependent replies.
n=6
bits=np.array(np.unravel_index(np.arange(2**n),[2]*n)).T
num=0
for _ in range(25):
    K=.7*np.eye(2)+.3*J
    raw=np.exp(rng.normal(0,.02,size=(len(bits),2,2)))
    laws=raw/raw.sum(0)*K
    # Dominate all signed choices of the common exterior multiplier.
    eta=max(norm(np.abs(laws-.5*(laws+laws[np.arange(len(bits))^(1<<k)])).sum(0),2)
            for k in range(n))
    perm=rng.permutation(n)
    Q=bits[:,perm[0]]
    W=bits[np.arange(len(bits)),perm[1+Q]]
    out=rng.uniform(-1.,1.,size=(2,2))
    F=out[Q,W]
    assert norm(np.einsum("i,ijk->jk",F,laws)-out.mean()*K,2)<=2*eta+1.e-14
    num+=1
print("DI adaptive comparisons:",num)


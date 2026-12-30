"""CDXIII. Exact margin and combinatorial tests, followed by numerical controls.
The finite sign chain below fixes the magnitudes. It checks the path arguments,
not the growing-volume SU(2) bound. SciPy is used for cylinder identities only.
"""
from fractions import Fraction as F
from itertools import combinations, product
from math import exp, pi, sin
import numpy as np
from scipy.special import ive, eval_chebyu
if not __debug__:
    raise RuntimeError('Run with assertions enabled')

def span(q):
    d = (1+q)/(1-q)**3-1
    return (1+d)/(1-d)

def margins():
    fast, wall = span(F(1,8192)), span(F(1,16))
    assert fast < F(1002,1000) and wall < 3
    assert F(12,26)/F(1002,1000)**8 > F(45,100)
    for n in range(3,36):
        for copies in [1,2]:
            counts = np.zeros(3, dtype=int)
            for i,j in combinations(range(1,n+1),2):
                for a,b in product(range(copies),repeat=2):
                    path = np.ones((copies,n+1),dtype=int)
                    path[a,i:] *= -1
                    path[b,j:] *= -1
                    assert np.prod(path[:,-1]) == 1
                    U,V = (np.prod(path[:,1:3],axis=0)<0)
                    counts += np.array([U,V,U and V],int)
            assert np.array_equal(counts,copies**2*np.array([n-1,2*(n-2),n-2]))
    print('Rational margins, 66 one- and two-copy reversal counts passed')

def cylinders():
    # Closed form of the single-face diagonal and the cylinder composition.
    t = np.arange(1,101)*pi/101
    h = np.cos(t)
    mu = 2*np.sin(t)**2/101
    k = np.arange(64)
    chi = eval_chebyu(k[None,:],h[:,None])
    for A in [.25, 1., 5., 21.]:
        d = ive(k+1,A)/ive(1,A)
        diag1 = (chi**2)@d
        exact = -np.expm1(-2*A*np.sin(t)**2)/(4*ive(1,A)*np.sin(t)**2)
        assert np.max(abs(diag1-exact))<1.e-9
        for p in [2,4,16]:
            half = (chi*d**(p//2))@chi.T
            diag = (chi**2)@d**p
            assert np.max(abs((half**2)@mu-diag)) < 1.e-9
            assert np.all(diag<=diag1+1.e-9)
            assert np.all(half[:50,:50]>=half[:50,::-1][:,:50]-1.e-9)
    print('Cylinder diagonal, composition and sign checks passed')

def power(T,n):
    return np.linalg.matrix_power(T,n)

def joint(T,a,c,n):
    return T[a,:,None]*T*power(T,n-2)[None,:,c]

def corr(J,z):
    P=J/J.sum()
    x,y=z@P.sum(1),z@P.sum(0)
    return (z@P@z-x*y)**2 / (x*(1-x)*y*(1-y))

def bridge():
    S,H,Y=np.array(list(product([1,-1],repeat=3))).T
    r,m,t=1.e-5,1.e-4,1.001
    n,h=14,3
    N=n+h
    u=.45
    # Temporal S mismatch r, S' alignment penalty m and spatial wall .6.
    f=np.sqrt(np.where(S==H,1.,m)*np.where(H==Y,1.,.6))
    T=(np.outer(f,f)*np.where(S[:,None]==S,1.,r)
       *np.where(Y[:,None]==Y,t,1.))
    T/=np.linalg.eigvalsh(T)[-1]
    rev=np.arange(7,-1,-1)
    assert np.allclose(T,T[rev,:][:,rev])
    ring=power(T,n)*power(T,h).T/np.trace(power(T,N))
    assert abs(ring.sum()-1)<1.e-12
    bad=cost=0.
    for a,c in product(range(len(T)),repeat=2):
        J=joint(T,a,c,n)
        good=(S==S[a])&(H==S[a])
        M=good[:,None]*T*good[None,:]
        G=joint(M,a,c,n)/J.sum()
        J/=J.sum()
        nu=J.sum(0)
        s=G.sum()
        p=1-s
        bad+=ring[a,c]*p
        if s==0:
            w=(1-u)*np.ones_like(nu)
        else:
            post=G.sum(0)/nu
            w=2*(1-u)*(1-post+(p/s)*post)
            idx=np.flatnonzero(good)
            sub=G[np.ix_(idx,idx)]
            R=sub/np.sqrt(np.outer(sub.sum(1),sub.sum(0)))
            assert np.linalg.svd(R,compute_uv=False)[1]**2 < u
        # Full conditional prediction, no spin truncation.
        D=J.T@(J/J.sum(1)[:,None])-(1-u)*np.outer(nu,nu)-u*np.diag(nu)
        assert np.linalg.eigvalsh(np.diag(w*nu)-D)[0] > -1.e-12
        cost+=ring[a,c]*(w@nu)
    assert cost<=4*(1-u)*bad+1.e-12 and bad<=N*(r+m)
    odd=corr(joint(T,0,0,n),(S<0).astype(float))
    # The two-copy simultaneous twist and independent interior lifts.
    both=np.kron(T,T)
    both_rev=np.kron(np.eye(8)[rev],np.eye(8)[rev])
    plus=(both+both@both_rev)*.5
    z=(np.kron(S,S)<0).astype(float)
    even=corr(joint(plus,0,0,n),z)
    direct=joint(both,0,0,n)
    twisted=joint(both,0,63,n)
    assert abs(even-corr(direct+twisted,z))<1.e-10
    ratio=np.trace(power(T,N)[:,rev])/np.trace(power(T,N))
    assert ratio<=N*r*t
    assert min(odd,even)>.45
    print('Finite sign control, ring bad %.9g, allowance %.9g'%(bad,cost))
    print('Squared sign correlations %.9f, neutral product %.9f'%(odd,even))

if __name__=='__main__':
    margins()
    cylinders()
    bridge()

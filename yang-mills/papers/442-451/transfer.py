"""Checks for CDXLVIII. Finite matrices and a radial heat-kernel computation.

The finite Cayley tests below check the transitivity and commutator calculation.
The small group used for these tests need not be free to radius N^2.
The radial check separately evaluates the tree formulas.
"""
from itertools import permutations
from math import exp, sqrt
import numpy as np
from scipy.linalg import expm, eigh_tridiagonal

if not __debug__:
    raise RuntimeError("Enable assertions")
rng=np.random.default_rng(448)
def matnormsq(z):
    return abs(z)**2
def close(a,b):
    assert abs(a-b)<2.e-10*(1+abs(a)+abs(b)),(a,b)

# General transfers including zero eigenvalues. Check orthogonal splitting,
# the row formula and the centered pressure comparison for complex insertions.
cases=0
for nsites in [3,5,7]:
    for rank in [1,nsites-1,nsites]:
        for run in range(24):
            c=rng.uniform(.01,1.,(nsites,rank))
            K=c@c.T
            K/=np.linalg.eigvalsh(K)[-1]
            def T(i):
                return np.linalg.matrix_power(K,int(i))
            def Z(i):
                return np.trace(T(i))
            n=int(rng.integers(8,24)); P=2*n
            w=int(rng.integers(1,n//2))
            h=int(rng.integers(1,n-w))
            d=int(rng.integers(0,h+1))
            t=n-d
            A=T(w)*(rng.uniform(-.6,.6,K.shape)+1j*rng.uniform(-.6,.6,K.shape))
            den=Z(P)
            U=A@T(n-w)
            V=T(n)
            U1=A@T(t-w)
            H=U1/T(t)
            Hstar=U/V
            Hzero=(U*V).sum(axis=1)/(V*V).sum(axis=1)
            # x, near-side far pin, antipodal pin
            weights=T(t)[:,:,None]*T(d)[None,:,:]*V[:,None,:]/den
            close(weights.sum(),1)
            diff1=np.sum(weights*matnormsq(H[:,:,None]-Hstar[:,None,:]))
            diff2=np.sum(weights*matnormsq(Hstar[:,None,:]-Hzero[:,None,None]))
            diff=np.sum(weights*matnormsq(H[:,:,None]-Hzero[:,None,None]))
            close(diff,diff1+diff2)
            close(diff2,(matnormsq(U).sum()-
                    np.sum(matnormsq((U*V).sum(axis=1))/(V*V).sum(axis=1)))/den)
            close(diff1,(np.sum(matnormsq(H)*T(t)*(T(P-t)-T(t)))+
                          matnormsq(U1).sum()-matnormsq(U).sum())/den)
            xi=np.log(Z(P+2*h)*Z(P-2*h)/den**2)
            assert diff1<=10*(d/h)*(1+xi)+1.e-11
            cases+=1
print(cases,'complex row, nested projection and centered pressure checks passed.')

# Permutations of four letters with a noncentral generator set.
groups=list(permutations(range(4)))
index={a:i for i,a in enumerate(groups)}
def shift(u):
    return np.eye(len(groups))[[index[tuple(g[i] for i in u)] for g in groups]]
S=shift((1,2,3,0))
T=shift((1,2,0,3))
M=(S+S.T+T+T.T)/4
Q=expm(M-np.eye(len(groups)))
A=Q*S
c=Q[0,index[(1,2,3,0)]]
assert np.allclose(A,c*S)
B=A@Q-Q@A
cases=0
for k in [1,2,3]:
    for N in [16,20,26]:
        U=lambda t:np.linalg.matrix_power(Q,int(t))
        den=np.trace(U(N))
        L=N-2*k-4
        D=np.trace(B.T@U(2*k)@B@U(L))/den
        near=U(k)@B@U(L//2)
        weights=U(N//2)**2/den
        H=near/U(N//2)
        close((matnormsq(H)*weights).sum(),D)
        assert np.max(abs((H*weights).sum(axis=0)))<1.e-12
        assert np.max(abs((H*weights).sum(axis=1)))<1.e-12
        q=U(L)/np.trace(U(L))
        comm=S@M-M@S
        gain=exp(-4*k-4)*c*c
        assert D>=gain*np.trace(q@comm.T@comm)-1.e-14
        assert D>=gain*np.trace(q@(M-S.T@M@S))**2-1.e-14
        assert D>1.e-9
        cases+=1
print(cases,'finite Cayley two-pin and zero single-pin tests passed.')

# The radial subspace of the four-regular tree. The Jacobi matrix has
# off-diagonals 1/2, sqrt(3)/4, ... . Evaluate root tilts at large times.
def radial(m):
    d=np.full(m-1,sqrt(3)/4)
    d[0]=.5
    eig,vec=eigh_tridiagonal(np.zeros(m),d)
    values=[]
    for length in [10,100,1000,10000]:
        row=vec[:4]@(vec[0]*np.exp(length*(eig-eig[-1])))
        unit=row/row[0]/np.sqrt([1,4,12,36])
        values.append(unit)
    return np.array(values)
x=radial(480)
y=radial(640)
assert np.max(abs(x-y))<1.e-10
phi=np.array([(1+l/2)*3**(-l/2) for l in range(4)])
close((phi[1]-phi[3])/2,1/(3*sqrt(3)))
assert np.max(abs(x[-1]-phi))<1.e-3
assert abs((x[-1,1]-x[-1,3])/2-1/(3*sqrt(3)))<1.e-3
print('Radial heat ratios agree at two truncations and approach the tree constants.')

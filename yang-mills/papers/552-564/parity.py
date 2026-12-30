"""Odd-sector tests. No Wilson sampling or verification of analytic estimates."""
import itertools
import numpy as np
from fractions import Fraction as F

indices=list(itertools.product((0,1),repeat=4))
eye=np.eye(2,dtype=complex)
def su2():
    a,b,c,d=rng.normal(size=4)
    return np.array([[a+1j*b,c+1j*d],[-c+1j*d,a-1j*b]])/(a*a+b*b+c*c+d*d)**.5
def adj(x):
    return x.conj().T
def step(x,i):
    return tuple(v^(j==i) for j,v in enumerate(x))
def V(U):return 1-np.trace(U).real/2
def corner(cell,x,i,j):
    v=x
    U=eye
    for k in (i,j,i,j):
        U=U@cell[v,k]
        v=step(v,k)
    assert x==v
    return U
def observable(cell):
    ret=np.zeros(3)
    for x in indices:
        for i in range(3):
            A=corner(cell,x,i,3)
            B=corner(cell,x,(i+1)%3,(i+2)%3)
            ret[i]+=(-1)**sum(x)*(V(A@B)-V(A@adj(B)))/32.
    return ret
rng=np.random.default_rng(552)
for _ in range(20):
    cell={}
    for x in indices:
        for i in range(4):
            if x[i]==0:
                cell[x,i]=U=su2()
                cell[step(x,i),i]=adj(U)
    base=observable(cell)
    assert np.linalg.norm(base)>.00001
    gauge={x:su2() for x in indices}
    alt={(x,i):gauge[x]@U@adj(gauge[step(x,i)]) for (x,i),U in cell.items()}
    assert np.max(abs(observable(alt)-base))<1e-12
    for i in range(4):
        reverse={(x,k):cell[step(x,i),k] for x,k in cell}
        assert np.max(abs(observable(reverse)+base))<1e-12
print('20 gauge changes and 80 coordinate reflections on synthetic SU(2) cubes')
for _ in range(120):
    z=rng.normal(size=4)
    z/=np.linalg.norm(z)
    R=np.eye(4)-2*np.outer(z,z)
    pairs=[(i,3) for i in range(3)]+[((i+1)%3,(i+2)%3) for i in range(3)]
    O=np.array([[R[i,k]*R[j,l]-R[i,l]*R[j,k] for k,l in pairs] for i,j in pairs])
    A=O[:3,:3]; C=O[:3,3:]
    assert np.max(abs(A+O[3:,3:]))<1e-12
    assert np.max(abs(C+O[3:,:3]))<1e-12
    assert np.max(abs(C+C.T))<1e-12
    assert np.max(abs((A**2+C**2).sum(axis=0)-1))<1e-12
    for i,j in itertools.permutations(range(3),2):
        k=3-i-j
        assert abs(C[i,j]**2-4*z[3]**2*z[k]**2)<1e-12
# E(W_i^2 W_j^2), E(a^2 W_i^2), and the Gram constants
aa=F(5,2); bb=F(3,2); denom=(aa+bb)*(aa+bb+1)
h4=bb*(bb+1)/denom/15
h22=aa*bb/denom/3
off=4*(h4+h22); diag=1-2*off
assert (h4,h22,off,diag,diag-off)==(F(1,80),F(1,16),F(3,10),F(2,5),F(1,10))
print('120 two-form reflections and exact rank-three Gram factors')

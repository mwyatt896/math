"""Finite checks for CDLXXXIII. No inference about the full Wilson gap."""
from itertools import product, combinations
import numpy as np
from scipy.linalg import expm

rng=np.random.default_rng(477483)

# Compare the two fixed endpoint products with the single-chain formula.
for n in range(1,9):
    signs=np.array(list(product([-1,1],repeat=n+1)))
    for _ in range(20):
        a=rng.normal(size=(n,2,2))/2
        J=(a[:,0,0]+a[:,1,1]-a[:,0,1]-a[:,1,0])/2
        prob=np.exp((signs[:,:-1]*signs[:,1:])@J)
        z=prob@(signs[:,0]*signs[:,-1])/prob.sum()
        np.testing.assert_allclose(z,np.prod(np.tanh(J)),atol=1e-14)
        k=np.eye(2)
        for layer in a:
            k=k@np.exp(layer)
        logor=np.log(k[0,0])+np.log(k[1,1])-np.log(k[0,1])-np.log(k[1,0])
        # Summing over unordered pairs only contracts each single-link ratio.
        assert abs(np.tanh(logor/4))<=np.prod(np.abs(np.tanh(J/2)))+1e-13
print("R2: 160 binary pin and sign chains")

# Full likelihood bounds on small finite products with arbitrary endpoint factors.
for _ in range(80):
    K=np.ones((4,4))
    u=0.
    for _ in range(4):
        k=rng.uniform(.4,1.5,size=(2,2))
        k=k@rng.uniform(.4,1.5,size=(2,2))
        i,j=rng.integers(0,2,size=(2,4))
        K*=k[i[:,None],j[None,:]]
        u+=abs(np.log(k[0,0]*k[1,1]/(k[0,1]*k[1,0])))
    K*=np.exp(rng.normal(0,5,(4,1))+rng.normal(0,5,(1,4)))
    K/=K.sum()
    p,q=K.sum(1),K.sum(0)
    ratio=K/np.outer(p,q)
    assert abs(np.log(ratio)).max()<=u+1e-12
    rho=min(1.,np.expm1(u))
    f=rng.normal(size=4)
    f-=p@f
    g=f@K/q
    assert (q@(g*g))<=rho**2*(p@(f*f))+1e-12
print("R1-R3: 80 product likelihood and conditional projection checks")

# The complete 4^3 torus. Verify the shared links, every wedge and wall sign.
def shift(x,i,t):
    y=list(x)
    y[i]=(y[i]+t)%4
    return tuple(y)

def odd(x):
    return sum(i%2 for i in x)

def wall(x,y):
    if odd(x)<odd(y):
        return wall(y,x)
    if odd(x)==3:
        raise ValueError("unshared arm")
    if odd(x)==1:
        return 1
    i=next(k for k in range(3) if x[k]%2==0)
    j=next(k for k in range(3) if x[k]!=y[k])
    return 1 if (j-i)%3==1 else -1

vertices=list(product(range(4),repeat=3))
cells=[v for v in vertices if odd(v)==3]
assert len(cells)==8 and len(vertices)-len(cells)==56
wedges=0
for c in cells:
    for i,j in combinations(range(3),2):
        for a,b in product([-1,1],repeat=2):
            x,y=shift(c,i,a),shift(c,j,b)
            z=shift(x,j,b)
            assert wall(x,z)*wall(z,y)==-1
            wedges+=1
assert wedges==96
print("R4: all 96 shared two-link wedge products are minus identity")

def pf(A):
    if len(A)==2:
        return A[0,1]
    return sum((-1)**(j+1)*A[0,j]*pf(np.delete(np.delete(A,[0,j],axis=0),[0,j],axis=1))
               for j in range(1,len(A)))
def rot():
    q,_=np.linalg.qr(rng.normal(size=(6,6)))
    q[:,0]*=np.linalg.det(q)
    return q
def arm_cost(Q):
    return sum(1+(Q[i]*Q[j]).sum()/6 for i,j in combinations(range(6),2) if i//2!=j//2)
def defect(Q):
    return sum(np.linalg.norm(Q[i]+Q[j]+Q[k])**2/24
               for i,j,k in product((0,1),(2,3),(4,5)))
def bit(Q):
    w=-Q[0]@Q[2].T
    return np.sign(pf(w-w.T))
I=np.eye(6)
J=np.kron(np.eye(3),np.array([[0,-1],[1,0]]))
Q=np.repeat(np.stack([I,-I/2+np.sqrt(3)/2*J,-I/2-np.sqrt(3)/2*J]),2,axis=0)
assert abs(arm_cost(Q)-6)<1e-12 and abs(bit(Q))==1
D=np.diag([-1.,1,1,1,1,1])
for _ in range(80):
    B=[rot() for _ in range(6)]
    assert abs(arm_cost(B)-6-defect(B))<1e-12
    g=rot()
    assert bit(g@Q)==bit(Q) and bit(D@Q@D.T)==-bit(Q)
    A=rng.normal(size=(6,6,6))*1e-4
    V=np.stack([expm(x-x.T) for x in A])@Q
    assert defect(V)/2+sum(1-(x*y).sum()/6 for x,y in zip(V,Q))<1/4096
    assert bit(g@V)==bit(Q)
print("R4-R5: 80 SO(6) cell identities, conjugations and low-energy transitions")

"""Finite two-bit transfer check of the exact marked separator, (E1)-(E5),(E7)-(E8).

The matrix is a reversible positive test chain. No data are sampled from
a lattice gauge field and no uniform action bounds are tested here.
"""
from itertools import product
import numpy as np
from scipy.linalg import expm
from numpy.linalg import eigvals, eigvalsh, matrix_power, svd

def equal(a,b):
    np.testing.assert_allclose(a,b,rtol=3e-10,atol=3e-12)

# A strictly positive reversible kernel with nonuniform stationary masses.
T=np.array([[.55,.26,.10,.07],[.26,.35,.04,.18],
            [.10,.04,.4,.11],[.07,.18,.11,.19]])
T=expm(T)
pi=T.sum(axis=1)/T.sum()
K=T/T.sum(axis=1)[:,None]
def unit(M,law):
    return M*np.sqrt(law[:,None]/law[None,:])
equal(unit(K,pi),unit(K,pi).T)
lam=eigvalsh(unit(K,pi))[::-1]
assert lam[-1]>0 and lam[1]<1
# The collar lasts two steps. The next two make the connecting gap.
d,m=2,2
b=d+m
D=matrix_power(K,d)
gap=matrix_power(K,m)
joint=pi[:,None]*D
L=np.log(joint)
# First cap state has binary coordinates (i=0,i=1), spatial distance one.
x=np.arange(4)
w=np.zeros((2,2,4,4))
def restrict(x,i,r,include):
    return sum(x & (2>>j) for j in range(i+int(include)) if abs(j-i)<=r)
for i,r in product(range(2),repeat=2):
    on=restrict(x,i,r,True)
    off=restrict(x,i,r,False)
    u=L[on]-L[off]-(L[on,0]-L[off,0])[:,None]
    w[i,r]=u-(w[i,0] if r else 0.)
equal(w.sum(axis=(0,1)),L-L[:,0,None]-L[0]+L[0,0])
assert np.max(abs(w[1,1]))>.01
bounds=np.max(abs(w),axis=(0,2,3))+.035
p=-np.expm1(-bounds[None,:,None,None]-w)
assert np.all(p>0) and np.all(p<=2*bounds[None,:,None,None])
equal(np.exp(w)*(1-p),np.broadcast_to(np.exp(-bounds)[None,:,None,None],w.shape))
# Enumerate each mark pattern, split its mass by the observed coordinates.
parts=[]
unaugmented=np.zeros_like(joint)
extra=0.
for flags in product([False,True],repeat=4):
    f=np.array(flags).reshape(2,2)
    weight=np.prod(np.where(f[:,:,None,None],p,1-p),axis=(0,1))
    raw=joint*weight
    unaugmented+=raw
    seen={j for i,r in zip(*np.where(f)) for j in range(2) if abs(i-j)<=r}
    extra+=len(seen)*raw.sum()
    mask=sum(2>>j for j in seen)
    for value in np.unique(x&mask):
        parts.append(raw*((x&mask)==value)[:,None])
equal(unaugmented,joint)
joint_z=np.stack(parts)                       # [record,left,right]
equal(joint_z.sum(axis=0),joint)
omega=joint_z.sum(axis=(1,2))
assert np.all(omega>0) and 0<extra<2
Us=joint_z.sum(axis=2)/omega[:,None]          # left | record
Vs=joint_z.sum(axis=1)/omega[:,None]          # right | record
equal(joint_z/omega[:,None,None],Us[:,:,None]*Vs[:,None,:])
U=joint_z.sum(axis=2).T/pi[:,None]
V=joint_z.sum(axis=1).T/pi[:,None]
equal(U@Vs,D)
C=Vs@gap@U
equal(C.sum(axis=1),np.ones(len(omega)))
equal(omega@C,omega)
equal(C/omega[None,:],Vs@(gap/pi[None,:])@Us.T)
Chat=unit(C,omega)
irreversibility=np.linalg.norm(Chat-Chat.T)
assert irreversibility>1e-3
ev=eigvals(Chat)
equal(np.sort(ev[abs(ev)>1e-10]),np.sort(lam**b))
for j in range(1,6):
    Cj=matrix_power(C,j)
    equal(Cj,Vs@matrix_power(K,j*b-d)@U)
    equal(U@Cj@Vs,matrix_power(K,j*b+d))
    sj=svd(unit(Cj,omega),compute_uv=False)
    assert np.all(sj[:4]>=lam**(j*b+d)-1e-11)
    assert np.all(sj[:4]<=lam**(j*b-d)+1e-11)
    assert np.max(sj[4:])<1e-12
    equal(Cj.trace(),matrix_power(K,j*b).trace())
rho=eigvalsh((Chat+Chat.T)/2)[-2]
for r in (rho,svd(Chat,compute_uv=False)[1]):
    assert lam[1]**b-1e-12<=r<=lam[1]**m+1e-12
    assert -np.log(r)/b-1e-12 <= -np.log(lam[1]) <= -np.log(r)/m+1e-12
# E7: every triple of records by cap summation vs a cyclic product.
slabs=joint_z/pi[None,:,None]
B=slabs@gap
table=np.einsum('aij,bjk,cki->abc',B,B,B,optimize=True)
equal(table,C[:,:,None]*C[None,:,:]*C.T[:,None,:])
equal(table.sum(),matrix_power(K,3*b).trace())
# E8: independent direct enumeration of every site of an eight-step cycle.
a,g,z=np.indices((4,4,4))
F=np.sin(1+a+3*g+5*z)
G=np.cos(4*a-2*g+z)
def insert(H):
    return np.einsum('ij,ijk,jk->ik',K,H,K)
CF,CG=Vs@insert(F)@U,Vs@insert(G)@U
path=np.indices((4,)*(2*b),dtype=np.int16).reshape(2*b,-1)
weights=np.prod(K[path,np.roll(path,-1,axis=0)],axis=0)
weights/=weights.sum()
expected=weights@(F[path[d],path[d+1],path[b]]*G[path[b+d],path[b+d+1],path[0]])
equal(expected,(CF@CG).trace()/(C@C).trace())
assert np.all(abs(CF)<=C+1.e-14) and np.all(abs(CG)<=C+1.e-14)
equal(insert(F.transpose(2,1,0)),(pi[:,None]*insert(F)).T/pi[:,None])
CFref=Vs@insert(F.transpose(2,1,0))@U
assert np.linalg.norm(unit(CFref,omega)-unit(CF,omega).T)>1e-3
print('Positive two-bit transfer: 16 mark patterns,',len(parts),'rank-one conditional laws, 5 powers')
print('Record triples:',table.size,'full paths for two oriented gap insertions:',path.shape[1])
print('Nonreversibility norm %.6f, marked moment %.8f'%(irreversibility,expected))
# E9-E10. Undo the h transform and reconstruct the stationary chain from an
# open-slab factorization. No L^2 identification of counting and pi measures.
ground=np.sqrt(pi)
lam0=1.73
bare=lam0*unit(K,pi)
raw=joint_z*lam0**d/(ground[None,:,None]*ground[None,None,:])
mu=raw.sum(axis=(1,2))
left=raw.sum(axis=2)/mu[:,None]
right=raw.sum(axis=1)/mu[:,None]
equal(raw.sum(axis=0),matrix_power(bare,d))
B=right@matrix_power(bare,m)@left.T*mu[None,:]
w=right@ground
u=left@ground
equal(B@w,lam0**b*w)
equal((u*mu)@B,lam0**b*u*mu)
equal(omega,mu*u*w/lam0**d)
equal(C,B*w[None,:]/w[:,None]/lam0**b)
for N in (2,3,4,6,10,20):
    ring=B*matrix_power(B,N-1).T
    ring/=ring.sum()
    equal(ring.sum(0),ring.sum(1))
    if N==20:
        equal(ring/(omega[:,None]*C),np.ones_like(C))
print("Open factors, Doob normalization and six closed adjacent flow laws passed.")


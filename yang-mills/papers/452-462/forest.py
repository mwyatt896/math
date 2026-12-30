"""Check the two-slice gauge obstruction, quotients, reference and face recovery."""
from itertools import product
import numpy as np

rng=np.random.default_rng(45253)
eq=np.testing.assert_allclose
def haar():
    a,b,c,d=rng.normal(size=4)
    return np.array([[a+1j*b,c+1j*d],[-c+1j*d,a-1j*b]])/np.sqrt(a*a+b*b+c*c+d*d)

def triangle(length):
    nx,ny,nz=length
    I=np.eye(2)
    def shift(site,i):
        u=list(site)
        u[i]=(u[i]+1)%length[i]
        return tuple(u)
    def oriented_square(site,i,j):
        return [((site,i),1),((shift(site,i),j),1),((shift(site,j),i),-1),((site,j),-1)]
    E={}
    tree=set()
    for site in product(range(nx),range(ny),range(nz)):
        for i in range(3):
            e=site,i
            if site[i]+1<length[i] and all(v==0 for v in site[:i]):
                E[e]=I
                tree.add(e)
            else:
                E[e]=haar()
    assert len(tree)==nx*ny*nz-1
    seam={((nx-1,0,0),0),((0,ny-1,0),1),((0,0,nz-1),2)}
    known={e:E[e] for e in tree | seam}
    seen=set()
    def recover(site,i,j):
        assert (site,i,j) not in seen
        seen.add((site,i,j))
        face=oriented_square(site,i,j)
        missing=[(e,a) for e,a in face if e not in known]
        assert len(missing)==1
        loop=I
        left=I
        right=I
        before=True
        for e,a in face:
            term=E[e] if a==1 else E[e].conj().T
            loop=loop@term
            if e not in known:
                before=False
            elif before:
                left=left@term
            else:
                right=right@term
        e,a=missing[0]
        missing_term=left.conj().T@loop@right.conj().T
        known[e]=missing_term if a==1 else missing_term.conj().T
        eq(known[e],E[e],atol=1.e-12)
    for y in range(ny-1):
        for z in range(nz):
            recover((0,y,z),1,2)
    for z in range(nz-1):
        recover((0,ny-1,z),1,2)
    for x in range(nx-1):
        for y,z in product(range(ny),range(nz)):
            for j in [1,2]:
                recover((x,y,z),0,j)
    for y in range(ny-1):
        recover((nx-1,y,0),0,1)
    for y in range(ny):
        for z in range(nz-1):
            recover((nx-1,y,z),0,2)
    assert set(known)==set(E) and len(seen)==2*nx*ny*nz-2
    return len(seen)
total=sum(triangle(length) for length in [(4,4,4),(4,5,6),(6,5,4),(7,4,5)])
print("G3: four SU(2) torus substitutions verified on %d distinct faces."%total)

def flow(prior,L,A,dz):
    x=L*A
    y=L*(1-A)
    psi=dz@np.minimum(prior@x,prior@y)
    history=[]
    for j in range(8):
        J=np.minimum(x[:,None,:],y[None,:,:])
        dec_x=np.einsum("ijk,j->ik",J,prior)
        dec_y=np.einsum("ijk,i->jk",J,prior)
        x=np.maximum(0,x-dec_x)
        y=np.maximum(0,y-dec_y)
        history.append(psi-dz@np.minimum(prior@x,prior@y))
    return psi,np.array(history)
# Synthetic cyclic tree gauge and one cycle coordinate. G1 is replaced
# with the actual moment. A cyclic group does not have Lie asymptotics.
for beta,m in product([.2,1.,4.,20.,100.],[3,5,7,9,14,19]):
    h=np.arange(m)
    cost=1-np.cos(2*np.pi*(h[:,None]-h[None,:])/m)
    q=np.exp(-beta*cost)
    q/=q.mean(axis=1,keepdims=True)
    prior=rng.dirichlet(np.ones(3))
    labels=rng.integers(2,size=(3,4))
    cycle=rng.dirichlet(np.ones(4),size=3)*4
    L=np.einsum("ij,ab->iajb",q,cycle).reshape(m*3,m*4)
    pi=np.tile(prior/m,m)
    dz=np.ones(4*m)/(4*m)
    A=np.tile(labels,(m,m))
    psi,path=flow(pi,L,A,dz)
    reduced=np.ones(4)/4
    psibar,pathbar=flow(prior,cycle,labels,reduced)
    eq(psi,psibar,atol=1.e-12)
    assert path[0]<=pathbar[0]+1.e-12
    ref=rng.dirichlet(np.ones(4))
    densities=cycle*(reduced/ref)[None,:]
    psir,pathr=flow(prior,densities,labels,ref)
    eq(pathbar,pathr,atol=1.e-12)
    eq(psibar,psir,atol=1.e-12)
    bad=np.argmax(densities.max(axis=0))
    keep=np.arange(4)!=bad
    hgood=densities[:,keep].max()
    assert np.all(psir-pathr<=ref[bad]*(prior@densities)[bad]+hgood/np.arange(2,10)+1.e-12)
    overlap=dz@(pi@np.sqrt(L))**2
    assert np.all(path<=np.arange(1,9)*overlap+1.e-12)
    a=beta/4
    price=np.mean(np.exp(-a*cost/4))*np.mean(q*np.exp(a*cost))
    assert overlap<=price+1.e-12
print("G2-G3: 30 finite gauge channels passed overlap, quotient and reference checks.")

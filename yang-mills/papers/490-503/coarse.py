"""Independent finite checks for CDXCIV. These do not prove total variation bounds."""
from itertools import product
import numpy as np
from scipy.special import ive
from scipy.integrate import quad

rng=np.random.default_rng(504490)
def near(a,b,tol=2e-10):
    np.testing.assert_allclose(a,b,atol=tol,rtol=tol)
# A variable-spacing coarse patch. Compare each path to the signed
# interchanges filling it by plaquettes of an arbitrary Abelian link field.
extents=(2,1,1,1)
spacing=((2,3),(2,),(3,),(2,))
steps=np.identity(4,dtype=int)
def shift(x,j):
    return tuple(np.asarray(x)+steps[j])
def word(x):
    return [j for j,q in enumerate(x) for _ in range(q)]
def fine(x):
    return tuple(sum(spacing[j][:r]) for j,r in enumerate(x))
def current(path):
    x=(0,)*4
    p=[]
    for j in path:
        p.append((x,j)); x=shift(x,j)
    return p
def checkfill(path,values):
    def evaluate(path):
        return sum(values[q] for q in current(path))
    ans=0.
    path=path[:]; initial=evaluate(path)
    for a in range(len(path)-2,-1,-1):
        i,j=path[a:a+2]
        if i<=j: break
        x=current(path)[a][0]
        ans+=values[x,i]+values[shift(x,i),j]-values[x,j]-values[shift(x,j),i]
        path[a],path[a+1]=j,i
    near(ans,initial-evaluate(path))
    assert path==sorted(path)
def vertices(ends):
    return product(*(range(n+1) for n in ends))
def edges(ends):
    return [(x,j) for x in vertices(ends) for j in range(4) if x[j]<ends[j]]
coarse=edges(extents)
tails=edges(fine(extents))
edge_id={e:q for q,e in enumerate(coarse)}
fine_id={e:q for q,e in enumerate(tails)}
leg=np.zeros((len(coarse),len(tails)))
rows=[]
chords=[]
for e,(x,j) in enumerate(coarse):
    start=fine(x)
    for a in range(spacing[j][x[j]]):
        leg[e,fine_id[tuple(np.asarray(start)+a*steps[j]),j]]=1
    if word(x)+[j]==word(shift(x,j)): continue
    row=np.zeros(len(coarse));row[e]=1
    for y,sign in ((x,1),(shift(x,j),-1)):
        for key in current(word(y)):row[edge_id[key]]+=sign
    rows.append(row);chords.append(e)
A=np.stack(rows)
near(A[:,chords],np.eye(len(rows)))
near(leg@leg.T,np.diag(leg.sum(1)))
values={e:rng.normal() for e in tails}
for row,e in zip(A,chords):
    x,j=coarse[e]
    base=word(fine(x)); line=base+[j]*spacing[j][x[j]]
    near(row@leg@np.array(list(values.values())),
         sum(values[q] for q in current(line))-sum(values[q] for q in current(sorted(line))))
    for m in range(1,spacing[j][x[j]]+1):
        checkfill(word(tuple(np.asarray(fine(x))+(m-1)*steps[j]))+[j],values)
print("Rectangular coarse patch:",len(coarse),"edges,",len(rows),"chord currents")
# Periodic massive Green operator on each direction with a positive scalar
# mass. Check zero divergence and the lower bound on chord covariance.
L=8
coords=2*np.pi*np.arange(L)/L
z=np.exp(1j*coords)-1
d=np.stack(np.meshgrid(z,z,z,z,indexing='ij'),axis=-1).reshape(-1,4)
symbol=(abs(d)**2).sum(1)
q=np.arange(L**4).reshape((L,)*4)
currents=np.zeros((len(chords),L**4,4))
for k,(x,j) in enumerate(tails):currents[:,q[x],j]=(A@leg)[:,k]/np.sqrt(2.)
f=np.fft.fftn(currents.reshape((len(chords),)+(L,)*4+(4,)),
              axes=(1,2,3,4),norm="ortho").reshape(currents.shape)
near((f*d.conj()).sum(axis=2),0)
green=1/(symbol+.1)
Q=np.einsum("iua,jua,u->ij",f.conj(),f,green,optimize=True)
assert np.linalg.eigvalsh(Q).min()>=1/16.1
print("Fourier divergence and covariance checks:",L**4,"frequencies")
# Infinite-lattice Green line charge and nearest collinear interactions.
gamma=quad(lambda t:ive(0,2*t)**3,0,np.inf,epsabs=1.e-10)[0]
G=np.array([quad(lambda t:ive(n,2*t)*ive(0,2*t)**3,0,np.inf,
                 epsabs=1.e-12)[0] for n in range(128)])
def block(m):
    i=np.arange(m)
    return np.mean(G[abs(i[:,None]-i)].sum(axis=1)),np.mean(G[abs(i[:,None]-m-i)].sum(axis=1))
pairs=[block(2**i) for i in range(7)]
assert all(0<a<b<gamma for (a,_),(b,_) in zip(pairs,pairs[1:]))
assert all(0<y<=gamma-x for x,y in pairs)
assert 0.25<gamma<0.26
print("Green line sum %.8f, tested %d collinear segments"%(gamma,len(pairs)))


"""Sharp local recovery of an L by L square from a width-w surrounding ring.
Known site coordinates and block phase. Operations over the binary field.
"""
from functools import lru_cache
import numpy as np
import json
from pathlib import Path

def reduce2(A):
    """Row reduction over GF(2)."""
    A=A.copy()
    piv=[]
    for j in range(A.shape[1]):
        i=len(piv)
        nonzero=np.flatnonzero(A[i:,j])
        if not len(nonzero):continue
        k=i+nonzero[0]
        A[[i,k]]=A[[k,i]]
        others=A[:,j].copy()
        others[i]=0
        A[others.astype(bool)]^=A[i]
        piv.append(j)
        if len(piv)==len(A):break
    return A,piv

def null(A):
    R,piv=reduce2(A)
    free=[j for j in range(A.shape[1])if j not in piv]
    N=np.zeros((len(free),A.shape[1]),dtype=np.uint8)
    N[:,free]=np.eye(len(free),dtype=np.uint8)
    if piv:N[:,piv]=R[:len(piv),free].T
    assert not np.any((A@N.T)&1)
    return N

def inv(A):
    n=len(A)
    assert A.shape==(n,n)
    R,piv=reduce2(np.hstack([A,np.eye(n,dtype=np.uint8)]))
    assert piv==list(range(n))
    return R[:,n:]

def cyclic(k,n):
    assert 0<k<=n
    I=np.eye(k,dtype=np.uint8)
    if n==k:return I
    if n>=2*k:
        q=(n-k)//k
        return np.hstack([I]*q+[cyclic(k,n-q*k)])
    return null(cyclic(n-k,n))

@lru_cache(None)
def matrix(L,w):
    b=L+w
    G=cyclic(L,b)
    H=np.zeros((L,b),dtype=np.uint8)
    c=np.arange(b)
    for i in range(L):
        v=null(G[:,(c<i)|(c>i+w)].T)
        assert len(v)==1
        H[i]=(v@G)[0]&1
        assert H[i,i] and H[i,i+w] and H[i].sum()==H[i,i:i+w+1].sum()
    for j in range(b):
        assert len(reduce2(H[:,(j+np.arange(L))%b])[1])==L
    return H

def encode(L,w,bits):
    H=matrix(L,w); b=L+w
    X=np.zeros((b,b),dtype=np.uint8)
    free=np.ones_like(X,dtype=bool);free[:L,:L]=False
    X[free]=bits
    P=inv(H[:,:L])
    X[:L,:L]=(P@H@X@H.T@P.T)&1
    assert not np.any((H@X@H.T)&1)
    return X

@lru_cache(None)
def sections(L,w,s):
    """Per block return global erasure coordinates, parity rows and inverse."""
    H=matrix(L,w); b=L+w
    pieces=[]
    for base in range((s//b)*b,s+L,b):
        g=np.arange(max(s,base),min(s+L,base+b))
        if len(g)==0:continue
        rel=g-base
        rows=H[:len(g)] if rel[0]==0 else H[-len(g):]
        A=inv(rows[:,rel])
        col=np.flatnonzero(rows.any(axis=0))
        assert min(col+base)>=s-w and max(col+base)<s+L+w
        pieces.append((g,col+base,rows[:,col],A))
    return pieces

def recover(L,w,x,y,read):
    """The only data source is read(i,j) for a known helper in the ring."""
    Y=np.zeros((L,L),dtype=np.uint8)
    probes=set()
    for g,I,F,A in sections(L,w,x):
        for h,J,G,B in sections(L,w,y):
            T=np.zeros((len(I),len(J)),dtype=np.uint8)
            for u,i in enumerate(I):
                for v,j in enumerate(J):
                    if x<=i<x+L and y<=j<y+L:continue
                    assert x-w<=i<x+L+w and y-w<=j<y+L+w
                    probes.add((i,j))
                    T[u,v]=read(i,j)
            Y[np.ix_(g-x,h-y)]=(A@F@T@G.T@B.T)&1
    return Y,len(probes)

def test(L,w,seed=1967):
    b=L+w
    rng=np.random.default_rng(seed+b*1049+L)
    grid=np.block([[encode(L,w,rng.integers(0,2,b*b-L*L,dtype=np.uint8))
                    for _ in range(2)]for _ in range(2)])
    reads=[]
    for x in range(b):
        for y in range(b):
            Y,r=recover(L,w,x,y,lambda i,j:grid[i,j])
            assert np.array_equal(Y,grid[x:x+L,y:y+L])
            reads.append(r)
    return [L,w,b*b-L*L,b*b,min(reads),max(reads)]
if __name__=='__main__':
    out=[test(L,w)for L in range(1,13)for w in range(1,13)]
    print('12 x 12 parameter pairs, phase tests',sum(x[3] for x in out),flush=True)
    for L,w in [(16,1),(16,4),(16,8),(16,16),(16,32)]:
        out.append(test(L,w)); print(out[-1],flush=True)
    print('total phase tests',sum(r[3] for r in out))
    Path('square-results.json').write_text(json.dumps(out))

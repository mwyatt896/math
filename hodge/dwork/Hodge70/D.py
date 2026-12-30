"""H70 D. Exact finite-field check on six disjoint planes using only Python stdlib."""
from itertools import product
from collections import Counter
from math import comb
p=101
def rank(rows):
    B={}
    for u in rows:
        w={i:c%p for i,c in u.items() if c%p}
        while w:
            i=min(w)
            if i not in B:
                s=pow(w[i],-1,p)
                B[i]={j:s*v%p for j,v in w.items()}
                break
            s=w[i]
            for j,c in B[i].items():
                v=(w.get(j,0)-s*c)%p
                if v:w[j]=v
                else:w.pop(j,None)
    return len(B)
def basis(n):
    return [a for a in product(range(5),repeat=3) if sum(a)==n]
T=tuple(range(1,7))
# In this coordinate order y^a with any j factors changed to x.
# Each a gives a Vandermonde block with columns indexed by j.
for n in range(3,8):
    R=len(basis(n))*rank({j:pow(t,j,p) for j in range(n+1)} for t in T)
    c=comb(n+5,5)
    print('degree, ambient, restriction rank, mixed kernel', n,c,R,c-R)
    assert R==min(6,n+1)*len(basis(n))
    assert sorted(tuple(4-i for i in a) for a in basis(n))==sorted(basis(12-n))
# Each unknown block is a pair P,Q with Q*M_source = M_target*P for six variables.
A=basis(5)
B=basis(6)
a,b=len(A),len(B)
def rows(s,t):
    for j in range(3):
        h={u:B.index(tuple(y+int(i==j) for i,y in enumerate(v))) for u,v in enumerate(A) if v[j]<4}
        g={v:u for u,v in h.items()}
        for c,d in [(1,1),(s,t)]:
            for u,v in product(range(a),range(b)):
                e={}
                if u in h:e[a*a+b*v+h[u]]=c
                if v in g:e[a*g[v]+u]=-d
                yield e
dims={}
for s,t in product(T,T):
    z=a*a+b*b-rank(rows(s,t))
    assert z==int(s==t)
    dims[s,t]=z
# Verify dimensions of all scalar directions and lack of additional endomorphisms
print('block domains',a,b,'intertwiner dimensions',Counter(dims.values()),'total',sum(dims.values()))
# Test recovery via linear multiplication kernels on each block
for t in T:
    vectors=[]
    for c in [1,t]:
        for j in range(3):
            vectors.append({u*b+B.index(tuple(y+int(i==j) for i,y in enumerate(v))):c for u,v in enumerate(A) if v[j]<4})
    assert rank(vectors)==3
    for j in range(3):assert vectors[j+3]=={k:t*v for k,v in vectors[j].items()}
print('six component linear kernels recovered')

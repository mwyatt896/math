"""Direct finite-field tests for the radius-two code. Standard Python 3.10+."""
import itertools as it
import json
from pathlib import Path
assert __debug__
p=65537
colors=range(3)
M=tuple(((0,0,1),(1,c+1,0)) for c in colors)

def rank(rows):
    piv={}
    for r in rows:
        s=[v%p for v in r]
        for j in range(len(s)):
            t=s[j]
            if t==0:continue
            if j not in piv:
                piv[j]=[(a*pow(t,-1,p))%p for a in s]
                break
            s=[(x-t*y)%p for x,y in zip(s,piv[j])]
    return len(piv)

def push(rows,dim,terms):
    for k in range(2):
        row=[0]*dim
        for n,A in terms:
            if n is not None:row[3*n:3*n+3]=A[k]
        rows.append(row)
def zero_first(rows,n):
    # x0 must vanish exactly when its three columns add three ranks.
    return rank(rows)-rank([r[3:]for r in rows])==3

MODES=(4,5,6)
def D(q):
    return ((q,0,0),(0,q,0))
def checks():
    # Use original matrix equations. No kernel parametrization.
    assert all(rank(b)==2 for b in M)
    assert all(rank([*M[a],*M[b]])==3 for a,b in it.combinations(colors,2))
    single=short=long=0
    legs=[(c,a) for c in colors for a in colors if a!=c]
    for x,y,z,w in it.product(MODES,repeat=4):
        rows=[]
        push(rows,30,[(0,D(x))]+[(1+c,M[c]) for c in colors])
        for c,lam in enumerate((y,z,w)):
            push(rows,30,[(0,M[c]),(1+c,D(lam))]+[(4+j,M[a]) for j,(b,a) in enumerate(legs) if b==c])
        for E in it.combinations(range(1,10),2):
            cols=[3*i+j for i in (0,)+E for j in colors]
            assert zero_first([[r[j] for j in cols] for r in rows],9)
            single+=1
    def ep(rows,i,j,edge,quiet,dirty,x,y,aux):
        push(rows,12,[(i,M[quiet])])
        terms=[(i,D(x)),(j,M[edge])]
        if y:
            terms.append((aux,M[dirty]))
            push(rows,12,[(i,M[dirty]),(aux,D(y))])
        push(rows,12,terms)
    for a,c,d in it.permutations(colors):
        for x,y,w in it.product(MODES,(0,)+MODES,MODES):
            for f in colors:
                if f==a:continue
                for z in (0,)+MODES:
                    rows=[]
                    ep(rows,0,1,a,c,d,x,y,2)
                    ep(rows,1,0,a,f,3-a-f,w,z,3)
                    assert zero_first(rows,12)
                    short+=1
            for b in colors:
                if b==a:continue
                for f in colors:
                    if f==b:continue
                    rows=[]
                    ep(rows,0,1,a,c,d,x,y,3)
                    push(rows,12,[(1,M[3-a-b])])
                    push(rows,12,[(2,M[f])])
                    push(rows,12,[(0,M[a]),(1,D(w)),(2,M[b])])
                    assert zero_first(rows,12)
                    long+=1
    assert (single,short,long)==(2916,1728,864)
    return dict(singleton=single,edge=short,path=long)
if __name__=='__main__':print(json.dumps(checks(),indent=2))

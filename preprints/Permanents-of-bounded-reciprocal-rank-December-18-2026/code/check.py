"""Python 3.10+ standard library. Finite checks only. Run without -O."""
from fractions import Fraction as Q
from itertools import permutations
from math import factorial, prod
if not __debug__:
    raise RuntimeError("Enable assertions")

def permanent(A):
    # Subset DP, exact for integer entries
    d = {0: 1}
    for row in A:
        nxt = {}
        for s,v in d.items():
            for j,x in enumerate(row):
                if x and not (s>>j)&1:
                    t=s|(1<<j)
                    nxt[t]=nxt.get(t,0)+x*v
        d=nxt
    return d.get((1<<len(A))-1,0)

def rank(A):
    a=[list(map(Q,row)) for row in A]
    k=0
    for j in range(len(a[0])):
        i=next((i for i in range(k,len(a)) if a[i][j]),None)
        if i is None: continue
        a[i],a[k]=a[k],a[i]
        for i in range(k+1,len(a)):
            r=a[i][j]/a[k][j]
            a[i]=[x-r*y for x,y in zip(a[i],a[k])]
        k+=1
    return k

def reduction(n,mask):
    points=[(i,0) for i in range(1,n+1)]
    lines=[(0,1,-j) for j in range(1,n+1)]
    B=[[(mask>>(i*n+j))&1 for j in range(n)] for i in range(n)]
    target=sum(prod(B[i][j] for i,j in enumerate(s)) for s in permutations(range(n)))
    for i,row in enumerate(B,1):
        for j,b in enumerate(row,1):
            if not b: continue
            for u in range(n+1,n+3*mask.bit_count()+2):
                if any(x==u or (u-i)*y==j*(x-i) for x,y in points[n:]):continue
                if any(a*u+b*j+c==0 for a,b,c in lines[n:]):continue
                points.append((u,j))
                lines.append((-j,u-i,j*i))
                break
            else: raise AssertionError
    F=[[a*x+b*y+c for a,b,c in lines] for x,y in points]
    N=len(F)
    assert permanent([[int(f==0) for f in row] for row in F])==target
    H=max(1,max(abs(f) for row in F for f in row))
    m=factorial(n).bit_length()
    q=1<<(m+H.bit_length())
    T=N*(N-1)+1
    K=H+T*q*q*(max(x for x,y in points)+N)
    L=(((K<<(N+3))+q-1)//q)|1
    for t in range(1,T+1):
        D=[[q*L+f+t*q*q*(x+j) for j,f in enumerate(row,1)] for (x,y),row in zip(points,F)]
        if rank([[Q(q,d) for d in row] for row in D])==N:break
    else:raise AssertionError
    ds=sum(D,[])
    assert rank(D)<=3 and min(ds)>0 and ((max(ds)-min(ds))<<N)<=min(ds)
    # Exact integer oracle via row scaling. C has an extra S/row_product per row.
    S=prod(ds)
    U=[[q*(prod(row)//d) for d in row] for row in D]
    oracle=permanent(U)*S**(N-1)
    z=Q(oracle*L**N,S**N)
    assert z.denominator%2 and z.numerator*pow(z.denominator,-1,2**m)%2**m==target

for n in [1,2,3]:
    for b in range(1<<(n*n)):reduction(n,b)
print("530 binary inputs passed subdivision, rank, positivity, spread and exact decoding.")

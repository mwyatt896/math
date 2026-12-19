"""Two descriptions of the predicted abelian groups and a small Smith test."""
from collections import Counter
from flint import fmpz_mat
from math import comb

def steps(p,d,n,m):
    if n == m == 0:
        return Counter()
    if n>=m:
        old, size = steps(p,d,n-1,m), d*(p**m-1)
    else:
        old, size = steps(p,d,n,m-1), d*(2*p**n-1)
    assert size>=sum(old.values())
    old[0] = size-sum(old.values())
    return Counter({k+1:v for k,v in old.items() if v})

def formula(p,d,n,m):
    ans=Counter()
    for i in range(1,min(n,m)+1):
        ans[n+m-2*i+2]=d*p**(i-1)
        ans[n+m-2*i+1]=d*(p-2)*p**(i-1)
    if m>n:
        ans[m-n]=d*p**n
    return ans

for p in (13,29):
    for d in (2,4):
        for n in range(8):
            for m in range(8):
                a=steps(p,d,n,m)
                assert a==formula(p,d,n,m)
                phi=lambda i:(p-1)*p**(i-1)
                assert sum(k*v for k,v in a.items())==d*(m+sum(
                    min(phi(j),2*phi(i)) for i in range(1,n+1) for j in range(1,m+1)))
    # A scalar module for the relation u=v^2. On (1+v)^p=1
    # the other relation acts as (1+v^2)^p-1, represented by a circulant.
    a=[0]*p
    for j in range(1,p+1):
        for k in range(2*j+1):
            a[k%p]+=comb(p,j)*comb(2*j,k)*(-1)**k
    S=fmpz_mat([[a[(i-j)%p] for j in range(p)] for i in range(p)]).snf()
    orders=Counter()
    assert S[p-1,p-1]==0
    for i in range(p-1):
        x=int(S[i,i])
        assert x
        k=0
        while x%p==0:
            k+=1
            x//=p
        if k: orders[k]+=1
    assert orders==steps(p,1,1,1)
    print("p =",p,"Smith exponents and multiplicities at (1,1) for d=1",dict(orders))
print("All group identities checked through n,m=7. The scalar example is a model only.")
# A skew subgroup with the short generator (1,p) and the long generator
# (0,p^2).  Compute directly on the group algebra of Z/p x Z/p^2
# in adapted generators U,V.  The original generator is U V^{-p}.
p=5
m=p**3
A=fmpz_mat(m,m)
for i in range(p):
    for j in range(p*p):
        a=i*p*p+j
        for di,dj,co in [(0,2,1),(0,1,-2),(0,0,2),(1,-p,-1)]:
            b=((i+di)%p)*p*p+(j+dj)%(p*p)
            A[b,a]+=co
S=A.snf()
assert S[m-1,m-1]==0 and all(S[i,i] for i in range(m-1))
orders=Counter()
for i in range(m-1):
    t=int(S[i,i]);j=0
    while t%p==0:t//=p;j+=1
    if j:orders[j]+=1
assert orders==formula(p,1,1,2)
print('Skew layer (1,2) for p=5, scalar Smith exponents',dict(orders))

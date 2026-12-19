"""Finite checks for both types of intersecting Fermat lines. No dependencies."""
from itertools import combinations, product

p = 41
mu = sorted(x for x in range(1,p) if pow(x,5,p)==1)
assert len(mu)==5

def rank(rows):
    basis={}
    for original in rows:
        row=[a%p for a in original]
        for j in range(len(row)):
            if not row[j]:
                continue
            if j not in basis:
                m=pow(row[j],-1,p)
                basis[j]=[(m*a)%p for a in row]
                break
            row=[(a-row[j]*b)%p for a,b in zip(row,basis[j])]
    return len(basis)

def row(i,j,z):
    return tuple(int(h==i)+z*int(h==j) for h in range(4))

lines=[]
for j in (1,2,3):
    i,k=sorted({1,2,3}-{j})
    for r,t in product(mu,repeat=2):
        lines.append((j,[row(0,j,r),row(i,k,t)]))
same=diff=0
for (j,L),(l,M) in combinations(lines,2):
    n=rank(L+M)
    assert n in (3,4)
    if n==3:
        if j==l: same+=1
        else: diff+=1
assert (same,diff)==(300,375)
print('75 Fermat lines, intersecting pairs by type',same,diff)

def powers(d,x,y,z):
    return [x**i*y**j*z**(d-i-j) for i in range(d+1) for j in range(d-i+1)]

def verify(eta=None):
    rows=[]
    # The grid detects every polynomial in 3 variables of degree <= 5.
    for x,y,z in product(range(6),repeat=3):
        if eta is not None:
            # Here x,y,z stand for U,z,w of the text.
            q=(y+z)*(y+eta*z)
            h=1
            for m in mu:
                if m not in (1,eta):
                    h*=y+m*z
            assert (q*h-y**5-z**5)%p==0
            f=5*x**4
            g=x*x*y*z
            anti=x
        else:
            w=-x-y-z
            q=(x+y)*(x+z)
            h=-5*(y+z)*(x*x+y*y+z*z+x*y+x*z+y*z)
            assert q*h==x**5+y**5+z**5+w**5
            f=5*w**4
            g=-x*y*z*w
            anti=y-z
        cols=[q*v for v in powers(3,x,y,z)]+[h*v for v in powers(2,x,y,z)]
        cols+=[f*anti,g*anti]
        cols+=[v*t for v in (x,y,z) for t in (f,g)]
        rows.append(cols)
    ranks=tuple(rank(r[:j] for r in rows) for j in (16,18,24))
    assert ranks==(15,17,20),ranks
    return ranks

for eta in mu[1:]:
    print('Same pairing, eta mod 41',eta,'ranks',verify(eta))
print('Different pairings, ranks',verify())

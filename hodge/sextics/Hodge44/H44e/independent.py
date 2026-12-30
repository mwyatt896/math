"""Full-node lower-bound control over F_41. No sign characters or block reduction."""
from itertools import product, combinations_with_replacement
from math import prod
assert __debug__
p=41
root=lambda a:next(k for k in range(p) if k*k%p==a%p)
iv=lambda n:pow(n,-1,p)
i=root(-1); w=root(-5); t=(-20*iv(w))%p
assert (t*t+80)%p==0
nodes=[]; lam=[]; T=[]
for xs in product([0,1,-1,i,-i],repeat=6):
    k=sum(x!=0 for x in xs)
    if k not in (2,4) or sum(x*x for x in xs)%p or next(x for x in xs if x)!=1:continue
    nodes.append(xs);lam.append(iv(3));T.append((-45*iv(30) if k==2 else 5*iv(360))%p)
assert len(nodes)==390
for j in range(6):
    for signs in product([1,-1],repeat=5):
        if prod(signs)!=1:continue
        nodes.append(tuple(a*(w if b==j else 1) for b,a in enumerate((1,)+signs)))
        lam.append(iv(63));T.append(iv(9*96))
N=len(nodes)
assert len(set(nodes))==N==486
for xs,l in zip(nodes,lam):
    assert sum(x*x for x in xs)%p==0 and (sum(x**6 for x in xs)-6*t*prod(xs))%p==0
    for j,x in enumerate(xs):
        assert (2*x-l*6*(x**5-t*prod(xs[:j]+xs[j+1:])))%p==0
def cols(k):
    return [[prod(xs[i] for i in idx)%p for xs in nodes]
        for idx in combinations_with_replacement(range(6),k)]
def basis(rows):
    piv={}
    for row in rows:
        v=row
        for j in range(len(v)):
            if v[j]:
                if j in piv:
                    a=v[j]
                    v=[(x-a*y)%p for x,y in zip(v,piv[j])]
                else:
                    a=iv(v[j])
                    piv[j]=[(x*a)%p for x in v]
                    break
    return list(piv.values())
E2=cols(2); E6=cols(6)
assert len(E2)==21 and len(E6)==462
assert all(sum(x*y for x,y in zip(col,T))%p==0 for col in cols(8))
U=basis(E6)
Phi=[[l*x%p for l,x in zip(lam,row)] for row in U]
A=basis(E2); D=basis(E2+Phi)
B=[]
for phi in Phi:
    z=[x*y%p for x,y in zip(T,phi)]
    B.append([sum(x*y for x,y in zip(z,h))%p for h in U])
ranks=(len(A),len(U),len(D)-len(A),len(basis(B)))
assert ranks==(20,320,300,300)
print('F_41 full 486 nodes, E2 E6 obstruction pairing:',ranks)

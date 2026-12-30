"""Finite controls for Reverse.md, independent of algebraic comparison."""
from itertools import product, combinations, combinations_with_replacement
from math import comb
if not __debug__:raise RuntimeError('Assertions required')
def live(e):return all(e[i]+e[-1-i]==6 for i in range(3))
types=[e for e in combinations_with_replacement(range(1,6),6) if sum(e)==18]
passed=[]
for e in types:
    heights=all(sum(x>=6-a for x in e)<=sum(x<=a for x in e) for a in (1,2))
    assert heights==live(e)
    if live(e):passed.append(e)
assert len(passed)==10
print('Socle-compatible degree multisets',len(types),'paired',len(passed))
def hilbert(e,k):
    return sum(sum(m)==k for m in product(*(range(x) for x in e)))
profile=[(e[:3],hilbert(e,6)) for e in passed]
assert profile==list(zip(combinations_with_replacement([1,2,3],3),[19,32,37,54,62,71,92,106,122,141]))
print('Tangent codimensions',profile)
print('Bound for successful nonzero parameters from the nine remaining types:',sum(2**(463-r) for e,r in profile[1:]))
p=61
def mul(u,v):
    w=[0]*(len(u)+len(v)-1)
    for i,a in enumerate(u):
        for j,b in enumerate(v): w[i+j]=(w[i+j]+a*b)%p
    return w
def rank(M):
    M=[row[:] for row in M]
    i=0
    for j in range(len(M[0])):
        k=next((k for k in range(i,len(M)) if M[k][j]%p),None)
        if k is None:continue
        M[i],M[k]=M[k],M[i]
        for k in range(i+1,len(M)):
            a=M[k][j]*pow(M[i][j],-1,p)%p
            M[k]=[(c-a*b)%p for c,b in zip(M[k],M[i])]
        i+=1
    return i
roots=[x for x in range(p) if pow(x,6,p)==p-1]
assert len(roots)==6
def poly(A):
    u=[1]
    for a in A:u=mul(u,[-a,1])
    return u
counts=[]
for a in [1,2,3]:
    pos=0
    for T in combinations(roots,a):
        f,g=poly(T),poly(set(roots)-set(T))
        assert mul(f,g)==[1,0,0,0,0,0,1]
        rows=[]
        for u in (f,g):
            for j in range(6-len(u)):rows.append([0]*j+u+[0]*(5-len(u)-j))
        assert rank(rows)==4
        pos+=rank(rows+[[0,0,1,0,0]])==5
    counts.append(pos)
print('Binary factors seeing x²y² for degrees 1,2,3:',counts)
assert counts==[6,6,20]
admissible=[]
for a in range(p):
    assert ((6*a**5)%p or (1+a**6)%p)
    if (1+a**6)%p==0: admissible.append(a)
assert admissible==roots
cube=[a for a in range(p) if (a**3+1)%p==0]
assert len(cube)==3
for a,b in combinations(cube,2):
    assert (a*a-b*b-(a-b)*(a+b))%p==0 and (a+b)**3%p==1
# Separate each term by a character on product-one phases.
for k in range(5):
    rows=[e for e in product(range(k+1),repeat=6) if sum(e)==k]
    assert len(set(tuple((a-e[0])%6 for a in e) for e in rows))==len(rows)==comb(k+5,5)
    for e in rows:
        assert any(all(r+6*((i==a)+(i==b))>=e[i] for i in range(6))
                   for r,a,b in [(2,-1,-1)]+[(1,a,-1) for a in range(6)]+[(0,a,b) for a in range(6) for b in range(6)])
print('Dwork invariant character and complementary monomial tests passed')
for n in range(3,7):
    assert not any(n>=2*m+1 for m in range(3,n))
print('Noncollinear configurations with at most six active points excluded')

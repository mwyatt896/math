"""Exact polarizations. Python 3 standard library."""
from itertools import combinations_with_replacement,permutations
from fractions import Fraction as Q
from math import prod
assert __debug__
def rank(rows):
    piv={}
    for row in rows:
        x=list(map(Q,row))
        for j in range(len(x)):
            if not x[j]: continue
            if j in piv:
                x=[a-x[j]*b for a,b in zip(x,piv[j])]
            else:
                piv[j]=[a/x[j] for a in x]
                break
    return len(piv)
def norm(k,m): return 0 if not k else (k-1)%m+1
def shape(a,m): return tuple(norm(i,m) for i in a)
def basis(n,m):
    return {shape((a,b,n-a-b),m) for a in range(n+1) for b in range(n-a+1)}
for d in range(3,21):
    m=d-2
    N=1+(d-1)+(d-1)**2
    assert (m+1)**3-1==m*N
    assert len(basis(2*m,m))==N-1 and len(basis(3*m,m))==N
    assert basis(3*m,m)-basis(2*m,m)=={(m,m,m)}
A=sorted(basis(6,4)-basis(2,4))
assert len(A)==19 and all(sum(a)==6 for a in A)
def mul(a,b): return shape([x+y for x,y in zip(a,b)],4)
def pair(a,b): return int(mul(a,b)==(4,4,4))
B=[[pair(a,b) for a in A] for b in A]
assert rank(B)==19 and all(sum(row)==1 for row in B)
assert all(pair(a,tuple(4-x for x in a))==1 for a in A)
pos,neg,alt=(2,2,2),(4,2,0),(0,2,4)
assert pos in A and neg in A and pair(pos,pos)==1 and pair(neg,neg)==0
assert pair(neg,alt)==1 and mul(neg,neg) in basis(8,4)
print('Plane family d=3..20 ranks verified by exponent reduction')
print('Plane sextic tangent dimension and pairing rank:',len(A),rank(B))
print('Self tests + / - and mixed - / complement:',pair(pos,pos),pair(neg,neg),pair(neg,alt))
def patterns(initial): return sorted(y for y in set(permutations(initial)) if next(a for a in y if a)>0)
Y2=patterns((1,-1,0,0,0,0))
Y4=patterns((1,1,-1,-1,0,0))
Y6=sorted(set(permutations((1,1,1,1,1,-5))))
def monos(y,k):
    if k<0: return []
    return [prod(y[i] for i in a) for a in combinations_with_replacement(range(6),k)]
def block(A):
    C=tuple(i for i in range(6) if i not in A)
    E2,E6,E8,lam,weights=[],[],[],[],[]
    for patterns_,factor,w in [(Y2,Q(1,3),-45),(Y4,Q(1,3),5),(Y6,Q(1,63),Q(1,9))]:
        for y in patterns_:
            u=prod(y[i] for i in A); v=prod(y[i] for i in C)
            if not (u or v):continue
            # Reference multiplier x_A, or x_C/W0 if x_A vanishes.
            ratio=Q(1,u) if u and v else int(bool(v))
            coeff=u if u else Q(v,-5)
            def row(k):
                return [int(bool(u))*z for z in monos(y,k-len(A)//2)]+[ratio*z for z in monos(y,k-len(C)//2)]
            E2.append(row(1)); E6.append(row(3)); E8.append(row(4))
            lam.append(factor)
            weights.append(Q(w,len(patterns_))*factor*coeff)
    # Ordinary and scaled columns use the same row factors.
    # Pairings restore their squares.
    dim=rank([v+[l*x for x in u] for v,u,l in zip(E2,E6,lam)])-rank(E2)
    gram=[[sum(w*x*y for w,x,y in zip(weights,g,h)) for g in zip(*E6)] for h in zip(*E6)]
    result=(len(E2),rank(E2),rank(E6),rank(E8),dim,rank(gram))
    return result
trivial=block(())
pairs=block((0,1))
print('Rows, rank E2, rank E6, rank E8, tangent dimension, Gram rank')
print('Trivial block',trivial,'pair block',pairs)
totals=tuple(x+15*y for x,y in zip(trivial,pairs))
print('Dwork totals',totals)
assert trivial==(66,5,35,60,30,30)
assert pairs==(28,1,19,28,18,18)
assert totals==(486,20,320,480,300,300)

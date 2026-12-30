from math import gcd,factorial,prod
from collections import Counter
# count patterns via cyclic missing / doubled sets. No imports from E.
def gen(d):
 def rec(i,U,V):
  if i==d:
   if sum(V)-sum(U)==d//2:
    for a in range(1,d):
     if gcd(a,d)>1:continue
     for h in U:
      if sum((a*(j-h))%d for j in V)-sum((a*(j-h))%d for j in U)!=d//2:return
    yield (U,V)
   return
  for j in range(i+2,d+1):
   for k in range(i+1,j):yield from rec(j,U+(i,),V+(k,))
 yield from rec(0,(),())
def affine(P,d):
 U,V=P
 return {tuple(tuple(sorted((a*(j-h))%d for j in W)) for W in P) for h in U for a in range(1,d) if gcd(a,d)==1}
for d in [6,12,18]:
 S=set(gen(d))
 print('degree',d,'total',len(S))
 parts=[]
 while S:
  U,V=P=min(S)
  O=affine(P,d)
  assert O<=S
  S-=O
  per=min(i for i in range(1,d+1) if all({(j+i)%d for j in W}==set(W) for W in P))
  assert all(affine(Q,d)==O for Q in O)
  size=factorial(d)//2**len(U)*len(O)
  print('U',U,'V',V,'period',per,'profiles',len(O),'rank',size)
  parts.append((per,len(O),size))
 print(len(parts),Counter(p for p,z,n in parts))
# Exact affine closure, reduction to shortest period, induction checks.
for d in [2,4,6,8,10,12,14,16,18]:
 G=set(gen(d))
 P=Counter()
 for M,D in G:
  n=min(i for i in range(1,d+1) if all({(j+i)%d for j in W}==set(W) for W in (M,D)))
  assert d%n==0 and n%2==0
  folded=tuple(tuple(j for j in W if j<n) for W in [M,D])
  assert folded in set(gen(n))
  assert all(tuple(sorted(j+n*r for j in W for r in range(d//n)))==X for W,X in zip(folded,(M,D)))
  assert affine((M,D),d)<=G
  P[n]+=1
 print('d',d,'period counts',dict(sorted(P.items())))
 if d in (12,18):
  assert P[d]=={12:33,18:39}[d]
  t={min(affine((M,D),d)) for M,D in G if not any(all({(j+i)%d for j in W}==set(W) for W in (M,D)) for i in range(1,d))}
  assert len(t)=={12:11,18:8}[d]

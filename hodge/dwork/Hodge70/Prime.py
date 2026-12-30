from itertools import combinations
from collections import Counter
from math import gcd
def pure(n,M,V):
 for u in range(1,n):
  if gcd(n,u)!=1:continue
  L=sorted([(u*x%n,0) for x in M]+[(u*x%n,1) for x in V])
  if any(b!=i%2 for i,(a,b) in enumerate(L)):return False
  if sum(a*(2*b-1) for a,b in L)!=n//2:return False
 return True
def small(p):
 n=2*p
 for h in range(1,p+1):
  for rest in combinations(range(1,n),h-1):
   M=(0,)+rest
   for V in combinations(sorted(set(range(n))-set(M)),h):
    if pure(n,M,V): yield M,V
for p in (3,5,7):
 L=list(small(p))
 print(p,Counter(len(m) for m,v in L))
 for m,v in L:
  if len(m)==3 and p==5: assert set(range(0,10,2))-set(m) <= {(x+5)%10 for x in v}
  if len(m)==3 and p==7:
   print(m,v)
   assert all(x%2==1 and (x+p)%14 not in m for x in v)
for p in (3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
 n=2*p
 L=[((0,),(p,)),(tuple(range(0,n,2)),tuple(range(1,n,2)))]
 for a in range(1,p):
  L.append(((0,p),(a,n-a)))
  L.append(((0,2*a),(a,a+p)))
 assert len(set(L))==2*p and all(pure(n,m,v) for m,v in L)
 print('base types',n,len(L))

from collections import defaultdict,Counter
from itertools import combinations
from math import gcd,factorial
from functools import lru_cache
import csv
def solve(p):
 n=len(p)
 rows=defaultdict(list)
 def add(r,c):
  b,q,m,labels=r
  vec=Counter(j for a in labels for j in range(a,n,n//b))
  assert all(x==1 for x in vec.values())
  for j in vec: rows[j].append((r,c,tuple(vec)))
 for b in range(1,n):
  if n%b: continue
  d=n//b
  A=[a for a in range(1,d) if all(p[j] for j in range(a,n,d))]
  for a in A:add((b,d,1,(a,)),1)
  for m in range(3,d+1):
   if d%m:continue
   q=d//m
   for a in range(q):
    ys=[x for x in A if x%q==a]
    for k in range(min(len(ys),m-1),max(m//2,m-4),-1):
     for labels in combinations(ys,k):add((b,q,m,labels),(0 if q==1 and k==m-1 else m-k+1))
 @lru_cache(None)
 def rec(P,budget):
  if not any(P):return 0,0,()
  if budget<0:return n+1,0,()
  i=min((i for i,x in enumerate(P) if x),key=lambda i:len(rows[i]))
  ans=(n+1,0,())
  for r,c,v in sorted(rows[i],key=lambda t:-len(t[-1])/(t[1]+0.01)):
   if c>budget:continue
   if any(not P[j] for j in v):continue
   Q=list(P)
   for j in v:Q[j]-=1
   a,h,z=rec(tuple(Q),min(ans[0],budget)-c)
   b,q,m,L=r
   ans=min(ans,(c+a,h-(b*q if m>=3 else 0),(r,)+z))
  return ans
 return rec(p,7)
with open("Cpart.csv","w") as file:
 w=csv.writer(file)
 for nn,p,orb in csv.reader(open("Corbs.csv")):
  a,h,z=solve(tuple(map(int,p)))
  w.writerow([nn,p,orb,a,h,z]);file.flush()
  if a>6 and not (a==7 and any(2*b==int(nn) for b,q,m,L in z)): print(p,orb,a,z,flush=True)

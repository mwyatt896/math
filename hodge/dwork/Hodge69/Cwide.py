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
    for k in range(m-1,max(m//2, m-6),-1):
     for labels in combinations(ys,k):add((b,q,m,labels),m-k+1)
 @lru_cache(None)
 def rec(P,budget):
  if not any(P):return 0,0,()
  if budget<1:return n+1,0,()
  i=min((i for i,x in enumerate(P) if x),key=lambda i:len(rows[i]))
  ans=(n+1,0,())
  for r,c,v in sorted(rows[i],key=lambda t:-len(t[-1])/t[1]):
   if c>budget:continue
   if any(not P[j] for j in v):continue
   Q=list(P)
   for j in v:Q[j]-=1
   a,h,z=rec(tuple(Q),min(ans[0],budget)-c)
   b,q,m,L=r
   ans=min(ans,(c+a,h-(b*q if m>=3 else 0),(r,)+z))
  return ans
 return rec(p,6)
out=[]
for R in list(csv.reader(open('../Hodge68/Ctable.csv')))[1:]:
 n=int(R[0])
 if n!=30:continue
 p=tuple(map(int,R[1]));a,h,z=solve(p)
 out.append([n,R[1],int(R[2]),int(R[3]),a,-h,z])
 if n==30: print(*out[-1],flush=True)
for n in sorted({r[0] for r in out}):
 d=Counter()
 for N,s,k,b,a,h,z in out:
  if n==N:d[a,h>0]+=k
 print(n,d)
with open('Cwide.csv','w') as f:
 w=csv.writer(f); w.writerow(['n','profile','orbit','old minimum','new count before parity','extra weight','partition']);w.writerows(out)

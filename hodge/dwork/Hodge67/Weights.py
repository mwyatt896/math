from collections import Counter
from math import factorial,prod
from functools import lru_cache
exec(open('../Hodge66/E.py').read().split('for d in (6,12,18):')[0])
@lru_cache(None)
def split(n,p):
 if not p:return ()
 a=p[0];c=Counter(p)
 opts=[]
 for m in range(2,n+1):
  if n%m or a%m==0:continue
  row=tuple(range(a%m,n,m))
  if all(c[b] for b in row):
   opts.append(((m,a%m),)+split(n,tuple(sorted((c-Counter(row)).elements()))))
 return min(opts,key=lambda x:(len(x),x))
import csv
out=[]
for n in (12,18):
 counts=Counter();totals=Counter()
 for p in sorted(p for p in shapes(n) if pure(p)):
  prof=tuple(x+1 for x in p)
  s=split(n,prof)
  b=[n//m for m,a in s]
  assert sorted(x for m,a in s for x in range(a,n,m))==list(prof)
  l=len(b); method='small';weights=list(b)
  if l%2:weights.append(n//2)
  if l==5:method='positive'
  if l==6:
   assert n==18
   ids=[a for m,a in s if m==18]
   assert len(ids)>=2 and len(set(ids))==len(ids)
   weights.remove(1);weights.append(2);method='swap'
  if l==7:
   assert n==18 and sorted(b)==[1,1,1,1,2,3,9]
   assert all(a%2==0 for m,a in s if m in (18,6))
   assert len({a for m,a in s if m==18})==4
   weights=[6,2,2,4,2,4];method='square swap'
  if l>=5:assert len(weights)==6 and sum(weights)>n
  else:assert len(weights) in (2,4)
  counts[method]+=1;totals[method]+=orb(p)
  out.append([n,' '.join(map(str,p)),s,method,weights,orb(p)])
 print(n,counts,totals,sum(totals.values()))
with open('Blocks.csv','w',newline='') as f:
 w=csv.writer(f);w.writerow(['degree','sorted exponents','(modulus,residue) blocks','route','final weights','dimension']);w.writerows(out)

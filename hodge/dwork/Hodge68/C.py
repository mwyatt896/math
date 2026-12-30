from math import gcd,prod,factorial
from functools import lru_cache
from collections import Counter,defaultdict
import csv
def split(p):
 n=len(p)
 blocks=defaultdict(list)
 for m in range(2,n+1):
  if n%m:continue
  for a in range(1,m):
   b=tuple(range(a,n,m))
   if all(p[i] for i in b):
    for i in b:blocks[i].append((m,a,b))
 @lru_cache(None)
 def rec(v):
  if not any(v):return ()
  opt=None
  for i,t in enumerate(v):
   if not t:continue
   choices=[(m,a,b) for m,a,b in blocks[i] if all(v[j] for j in b)]
   if opt is None or len(choices)<len(opt):opt=choices
   if len(choices)==1:break
  best=None
  for m,a,b in opt:
   q=list(v)
   for j in b:q[j]-=1
   ans=((m,a),)+rec(tuple(q))
   if best is None or len(ans)<len(best):best=ans
  return best
 return rec(p)
S=defaultdict(set)
for line in open('Cdata.txt'):
 p=tuple(map(int,line.strip())); n=len(p);S[n].add(p)
db=[]
for n,rows in S.items():
 sums=Counter();second=Counter()
 while rows:
  p=min(rows)
  orb={tuple(p[(j*u+h)%n] for j in range(n)) for u in range(n) if gcd(n,u)==1 for h,t in enumerate(p) if not t}
  assert orb<=rows and all(sum(j*x for j,x in enumerate(q))==n*n//2 for q in orb)
  rows-=orb
  k=split(p)
  assert Counter(j for m,a in k for j in range(a,n,m))==Counter({i:x for i,x in enumerate(p) if x})
  sums[len(k)]+=len(orb)
  groups=defaultdict(set)
  for m,a in k:groups[m].add(a)
  extra=max([0]+[(m-1)//2*2 for m,v in groups.items() if m>2 and len(v)==m-1])
  second[len(k)-extra]+=len(orb)
  db.append((n,''.join(map(str,p)),len(orb),len(k),k,extra))
 print(n,sum(sums.values()),sorted(sums.items()),'largest full row diagnostic',sorted(second.items()),flush=True)
with open('Ctable.csv','w') as f:
 w=csv.writer(f);w.writerow(['n','multiplicities indexed from 0','affine orbit size','minimum blocks','one cover by (modulus,residue)','size of largest full-row even part (diagnostic)']);w.writerows(db)

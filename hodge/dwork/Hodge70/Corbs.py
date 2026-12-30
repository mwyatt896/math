from math import gcd,prod,factorial
from functools import lru_cache
from collections import Counter,defaultdict
import csv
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
  print(n,''.join(map(str,p)),len(orb),sep=',')

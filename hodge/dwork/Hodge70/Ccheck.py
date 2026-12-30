from math import gcd,factorial
from itertools import combinations
from collections import Counter
from ast import literal_eval
import csv
seen=set();count=Counter();ranks=Counter()
with open("Ccert.csv","w") as f:
 w=csv.writer(f);w.writerow(['n','profile','orbit','rows','degree','weights'])
 for nn,p,orb,a,h,part in csv.reader(open("Cpart.csv")):
  n=int(nn);z=literal_eval(part)
  def test(u,t):
   A=Counter();L=[];full=0
   for b,q,m,Y in z:
    assert b*q*m==n
    Z=[(pow(u,-1,n)*(i-t))%(q*m) for i in Y]
    assert len(set(Z))==len(Z) and min(Z)>0 and len({i%q for i in Z})==1
    for i in Z:A.update(range(i,n,q*m))
    k=len(Z)
    if m==1:assert k==1
    else:assert m//2<k<m
    if q==1 and k==m-1:full+=1;continue
    L.extend([b*k]+[b*q*j for j in range(1,m-k+1)])
   assert full<=1 and len(L)==int(a)
   if len(L)%2:L.append(n//2)
   if L.count(n//2)==2 and len(L)>4:L.remove(n//2);L.remove(n//2)
   assert len(L) in (2,4,6)
   g=gcd(n,*L);d=n//g;L=[j//g for j in L]
   if len(L)==6:
    for i in range(6):
     g=gcd(*(L[:i]+L[i+1:]))
     assert d%g==0;d//=g
     L=[x if j==i else x//g for j,x in enumerate(L)]
    assert all(gcd(*I)==1 for I in combinations(L,5)) and sum(L)>d
    for I in combinations(L,4):
     if gcd(*I)>1:print('stratum',n,p,z,d,L,I)
   s=''.join(p[(u*j+t)%n] for j in range(n))
   assert s==''.join(str(A[i]) for i in range(n))
   assert sum(i*A[i] for i in range(n))==n*n//2
   return s,d,tuple(sorted(L))
  _,d,L=test(1,0);G=set()
  for u in range(n):
   if gcd(u,n)!=1:continue
   for t,v in enumerate(p):
    if v=='0':
     s,D,W=test(u,t)
     assert (d,L)==(D,W)
     G.add(s)
  assert not seen&G and len(G)==int(orb)
  seen|=G
  count[n,len(L)-2]+=len(G)
  ranks[n]+=len(G)*factorial(n)//2**p.count('2')
  w.writerow([n,p,orb,z,d,L])
assert seen==set(open("Cdata.txt").read().split())
print(count,ranks)

import csv,ast
from collections import Counter
from math import gcd,factorial
from itertools import combinations
patch={
'011111111111121111021111021111':((1,30,1,(6,)),(1,30,1,(12,)),(5,1,6,(1,2,3,4,5)),(1,6,5,(13,19,25))),
'011111111201112111021111111102':((6,5,1,(4,)),(1,10,3,(6,16)),(1,10,3,(12,22)),(5,6,1,(2,)),(15,2,1,(1,))),
'011111111202111111110211101112':((6,1,5,(1,2,3,4)),(1,10,3,(5,15)),(1,10,3,(9,29)),(1,10,3,(11,21)))}
def check(p,z):
 w=[];t=Counter();extra=0
 for b,q,m,A in z:
  assert b*q*m==30 and len(set(A))==len(A)
  assert all(0<a<q*m and (a-A[0])%q==0 for a in A)
  for a in A:t.update(range(a,30,q*m))
  extra+=(b-1)*len(A)
  w.append(b*len(A))
  if m>1:
   k=len(A);s=m-k
   assert m//2<k<m
   extra+=k-1-s
   w.extend(b*q*i for i in range(1,s+1))
   if p in patch and q==1:
    assert k==m-1;w=w[:-2];extra+=2
  else:assert len(A)==1
 assert tuple(t[i] for i in range(30))==tuple(map(int,p))
 if extra%2:w.append(15)
 if p in patch and p.startswith('011111111201'):
  assert w.count(15)==2; w.remove(15);w.remove(15)
 assert len(w) in (2,4,6)
 g=gcd(30,*w);d=30//g;w=[j//g for j in w]
 if len(w)==6:
  assert sum(w)>d
  for i in range(6):
   g=gcd(*(w[:i]+w[i+1:]))
   if g>1:
    assert d%g==0
    w=[x//g if j!=i else x for j,x in enumerate(w)];d//=g
  assert all(gcd(*J)==1 for J in combinations(w,5)) and sum(w)>d
  for J in combinations(w,4):
   if gcd(*J)>1: print('stratum',p,z,w,d,J)
 return d,tuple(sorted(w))
obs=Counter();N=0;rows=[];seen=set()
for _n,p,n0,old,a,h,part in list(csv.reader(open('Cwide.csv')))[1:]:
 z=patch.get(p,ast.literal_eval(part));d,w=check(p,z)
 orbit=set()
 for u in range(1,30):
  if gcd(u,30)!=1:continue
  for h0,c in enumerate(p):
   if c!='0':continue
   x=''.join(p[(u*j+h0)%30] for j in range(30))
   Z=tuple((b,q,m,tuple((pow(u,-1,30)*(r-h0))%(q*m) for r in A)) for b,q,m,A in z)
   ZZ=tuple((b,q,m,A) for b,q,m,A in Z)
   r0=Counter(i for b,q,m,A in ZZ for a in A for i in range(a,30,q*m))
   assert all(min(A)>0 and len(set(A))==len(A) and all((a-A[0])%q==0 for a in A) for b,q,m,A in ZZ)
   assert x==''.join(str(r0[i]) for i in range(30))
   assert sum(i*int(c) for i,c in enumerate(x))==450
   orbit.add(x)
 assert len(orbit)==int(n0) and not seen&orbit;seen|=orbit
 obs[len(w)-2]+=len(orbit);N+=len(orbit)*factorial(30)//2**p.count('2')
 rows.append([p,n0,old,z,('square' if z==patch.get(p) and p.startswith('011111111201') else 'full' if z==patch.get(p) else 'none'),d,w])
assert seen=={x.strip() for x in open('../Hodge68/Cdata.txt') if len(x.strip())==30}
print(len(rows),len(seen),obs,N)
with open('Ccert.csv','w') as f:
 a=csv.writer(f);a.writerow(['representative','orbit size','H68 min','rows b q m labels','extra removal','normalized degree','normalized weights']);a.writerows(rows)

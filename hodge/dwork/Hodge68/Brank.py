from collections import defaultdict
from itertools import product
def rank(rows):
 B={}
 for a in rows:
  while a:
   x=min(a)
   if x not in B:B[x]=a;break
   c=a[x]*pow(B[x][x],-1,61)%61
   for i,y in B[x].items():
    a[i]=(a.get(i,0)-c*y)%61
    if not a[i]:del a[i]
 return len(B)
def mon(n,d):
 if n==1:yield(d,);return
 for a in range(d+1):
  for m in mon(n-1,d-a):yield(a,)+m
def rows(g):
 for v in g:
  for a in mon(3,15-sum(next(iter(v)))):
   yield {tuple(i+j for i,j in zip(m,a)):c%61 for m,c in v.items() if c%61}
# rescale C by fourth root k so kY→Y. Hesse Y³/4+Z³+T³ mod g=Y+Z+T gives −3Y(Z+Y/2)^2. quotient R=(T²−T(Z+Y)+(Z+Y)^2)
g=[{(4,0,0):1,(0,4,0):1,(0,0,4):1},{(6,0,0):1,(2,4,0):2},{(0,0,8):1}]
def test(g):
 n=rank(list(rows(g)))
 print(n)
 print([p for p in mon(3,15) if rank(list(rows(g))+[{p:1}])!=n])
test(g)
gline=g
k=18
g=[{(4,0,0):1,(0,4,0):1,(0,0,4):1,(2,0,2):-k},{(5,0,1):6*k,(1,0,5):6*k,(3,0,3):-3*(1+k*k)},{(0,8,0):1}]
test(g)
import csv,ast
profiles=list(csv.reader(open('../Hodge67/Cprofiles.csv')))[1:]
def check(i,m):
 e=tuple(sorted(a+j*(12//b) for b,a in m for j in range(b)))
 r=profiles[i]
 assert tuple(int(x,16) for x in r[1])==e and r[3]=='open'
 print(r[:3],m)
 return int(r[2])
n=0
for i,u in [(0,0),(17,1),(35,3),(38,4)]:
 n+=check(i,[(6,0),(2,1),(2,3),(1,u),(1,10-u)])
for i,t in [(4,(0,7,8)),(26,(2,3,10)),(32,(2,7,6)),(37,(4,3,8)),(39,(5,3,7))]:
 assert rank(list(rows(gline if i==39 else g))+[{t:1}])==136
 n+=check(i,[(6,0),(3,1)]+[(1,u) for u in t])
assert (k**4-6*k**2-3)%61==0 and (4*k**3-12*k)%61
print('added',n,'cumulative',n+1264863600)

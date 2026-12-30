from math import factorial,prod,gcd
from collections import Counter
from itertools import permutations, product
patterns=['012234','001344','011334','011244','002334','002244']
def orb(p):return factorial(len(p))//prod(factorial(n) for n in Counter(p).values())
def lift(p,r):return tuple(a+6*k for k in range(r) for a in p)
def pure(p):
 d=len(p)
 for u in range(1,d):
  if gcd(d,u)!=1:continue
  m=Counter((u*(a+1))%d for a in p)
  for j in range(d):
   if not m[j] and sum(((i-j)%d)*n for i,n in m.items())!=d*d//2:return False
 return True
for r in (1,2,3,9):
 P=[lift(list(map(int,s)),r) for s in patterns]
 assert all(pure(p) for p in P)
 print(6*r,[orb(p) for p in P],sum(orb(p) for p in P))
# coefficient of det on a block, after multiplication by column variables
def det(a,b,c):
 v=[a,b,c];rows=[v,[x*(3*x-sum(v)) for x in v],[1,1,1]]
 return sum((-1)**sum(i>j for k,i in enumerate(p) for j in p[k+1:])*prod(rows[i][p[i]] for i in range(3)) for p in permutations(range(3)))
for a,b,c in product(range(-2,3),repeat=3):assert det(a,b,c)==3*(b-a)*(c-a)*(c-b)
for d in (6,18,54):
 z=[tuple(e+d*x for x in v) for e in range(d-1) for v in permutations(range(3))]
 assert len(set(z))==len(z)==6*(d-1) and max(map(max,z))==3*d-2
def shapes(d):
 def rec(left,missing,doubled):
  if left==0:
   if 2*sum(doubled)==2*sum(missing)+d:
    counts=[1+(i in doubled)-(i in missing) for i in range(d)]
    yield tuple(i-1 for i,n in enumerate(counts) for j in range(n))
   return
  j=d-left
  for gap in range(2,left+1):
   if left-gap==1:continue
   for index in range(1,gap):yield from rec(left-gap,missing+[j],doubled+[j+index])
 return rec(d,[],[])
for d in (6,12,18):
 extended={tuple(sorted(lift(list(map(int,s)),d//6))) for s in patterns}
 good=[p for p in shapes(d) if pure(p)]
 assert extended.issubset(good)
 print('d',d,'all balanced',len(good),sum(map(orb,good)),'remaining',len(set(good)-extended),'example',next(iter(sorted(set(good)-extended)),None))

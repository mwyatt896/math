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
def spl(p):
 if not p:yield ();return
 a=p[0]
 for m in [6,4,3,2,1]:
  k=12//m
  if a>=k:continue
  s=list(p)
  for j in range(m):
   b=a+k*j
   if b not in s:break
   s.remove(b)
  else:
   for t in spl(tuple(s)):yield ((m,a),)+t
ps=sorted(p for p in shapes(12) if pure(p))
def pat(p):return ''.join('0123456789AB'[i] for i in p)
import csv
exec(open('Ctest.py').read() )
odd=[8,0,17,0,8];bo=mul([1,0,1],[2+4*8**3,0,4*(1+2*8**3)-6+6*8**2,0,2+4*8**3])
even=[-1,0,2,0,-1];be=[0,12,0,-15,0,12,0]
assert (8**3+6*8**2+6*8+2)%11==(2**4-6*2**2-3)%11==0
def cert(a,b,k,i):
 rows=[[0]*j+[x%11 for x in P]+[0]*(13-len(P)-j) for P in [mul(a,a),b] for j in range(14-len(P))]
 assert rank(rows,11)==12
 return rank(rows+[[0]*i+([1] if k==0 else a)+[0]*(12-i-4*k)],11)==13
def hit(t):
 s=''.join(str(x) for x,y in t)
 u,v,w,z=[a for m,a in t]
 if s=='6321' and u==0 and v==1 and 2*w+z==9:return s
 if s=='4431' and u+v==1 and 3*w+z==8:return s
 if s=='6411' and u==0 and 4*v+w+z==12:
  for name,a,b in [('odd',odd,bo),('even',even,be)]:
   if cert(a,b,v,w):return s+name
 return ''
def label(p):
 sets=sorted(set(tuple(sorted(s,reverse=True)) for s in spl(p) if len(s)%2==0))
 for s in sets:
  if len(set(x for x,y in s))==1 and len(s)<12:return 'H66',s
 for s in sets:
  if len(s)==4 and hit(s):return hit(s),s
 return 'open',min(sets,key=len)
with open('Cprofiles.csv','w') as f:
 out=csv.writer(f);out.writerow(['ID','Capped exponents','Orbit','Method','Pairs (block size,base exponent)','Stabilizer order','Missing residues','Doubled residues'])
 ranks=Counter();ns=Counter()
 for i,p in enumerate(ps):
  l,s=label(p);ns[l]+=1;ranks[l]+=orb(p)
  out.writerow(['P%02d'%i,pat(p),orb(p),l,s,factorial(12)//orb(p),[j for j in range(12) if j-1 not in p],[j for j in range(12) if p.count(j-1)==2]])
  print(i,pat(p),l,s)
 print(ns,ranks,sum(ranks.values())-ranks['open'])

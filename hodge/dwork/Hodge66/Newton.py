from collections import Counter
from fractions import Fraction as F
from math import factorial
def partitions(n,m):
 if n==0:yield ();return
 for i in range(1,min(n,m)+1):
  for a in partitions(n-i,i):yield (i,)+a
for r in range(2,25):
 k=(r-1)//2
 coeff=Counter()
 for a in partitions(r,r):
  c=F((-1)**(r-len(a))*r*factorial(len(a)-1))
  for x in Counter(a).values():c/=factorial(x)
  assert c.denominator==1
  coeff[a]=int(c)
 assert coeff.pop((r,))==(-1)**(r-1)*r
 if r%2==0:assert coeff.pop((r//2,r//2))==r//2
 assert all(a[-1]<=k for a in coeff)
 for i in range(1,k+1):assert coeff[r-i,i]==(-1)**r*r
 for start in [1,2,3]:
  roots=list(range(start,start+r))
  e=[1]+[0]*r
  for x in roots:
   for j in range(r,0,-1):e[j]+=x*e[j-1]
  p=(-1)**(r-1)*r*e[r]+(0 if r%2 else r//2*e[r//2]**2)
  for a,c in coeff.items():
   for j in a:c*=e[j]
   p+=c
  assert p==sum(x**r for x in roots)
 print(r,'passed',len(coeff))

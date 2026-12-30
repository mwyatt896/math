from math import gcd, factorial
from itertools import product
def newton(e,p):
 # p-1 elementary entries, e[0]=1
 v=[0]
 for k in range(1,p+1):
  v.append(sum((-1)**(j+1)*e[j]*v[k-j] for j in range(1,k))+((-1)**(k+1)*k*e[k] if k<p else 0))
 return v[p]
for p in range(2,41):
 n=2*p
 for u in range(-2,3):
  s=(-1)**(p+1)*u
  for shift in [-1,0,1]:
   E=[s**j+(shift*(j+1) if 2*j>p else 0) for j in range(p)]
   assert newton(E,p)+p*u*E[-1]==(-1)**(p+1)*s**p
   if p%2==0:
    for w in [1,-1,2]:
     e=E[:];e[p//2]+=w
     assert newton(e,p)+p*u*e[-1]==(-1)**(p+1)*s**p+(-1)**p*(p//2)*w*w
 table=set()
 for a in range(1,n):
  profile=tuple(sorted([a,n-a]+list(range(1,p))+list(range(p+1,n))))
  table.add(profile)
  for r in range(1,n):
   if gcd(r,n)!=1:continue
   for h in [0,p]:
    if h in profile:continue
    assert sum((r*(j-h))%n for j in profile)==n*n//2
 assert len(table)==p
 if n in [6,12,14,18,20,24,30,36]:
  profiles={tuple(int(k) for k in line.strip()) for line in open('Cdata.txt') if len(line.strip())==n}
  seen={tuple(v.count(j) for j in range(n)) for v in table}
  assert seen<=profiles
  print(n,p,(p+1)*factorial(n)//4)
print('Newton stationary substitution, even square and purity through degree 80 passed')

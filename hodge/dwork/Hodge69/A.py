"""Degree-12 audit. Standalone stdlib, no ledger or branch scripts required."""
from itertools import combinations_with_replacement,product
from collections import Counter
from math import prod,factorial
import csv
def pure(r):
 for u in [1,5,7,11]:
  for t in set(range(12))-set((-u*i)%12 for i in r):
   if sum((u*i+t)%12 for i in r)!=72:return False
 return True
profiles=[tuple(x-1 for x in r) for r in combinations_with_replacement(range(1,12),12) if sum(r)==72 and pure(r)]
rank=[factorial(12)//prod(factorial(c) for c in Counter(r).values()) for r in profiles]
assert len(profiles)==40 and sum(rank)==2941369200
print('pure',len(profiles),sum(rank))
class P(dict):
 def __add__(x,y):
  s=Counter(x);s.update(y)
  return P({k:v%p for k,v in s.items() if v%p})
 def __rmul__(x,a):return P({k:v*a%p for k,v in x.items() if v*a%p})
 def __sub__(x,y):return x+(-1)*y
 def __mul__(x,y):
  d=Counter()
  for a,i in x.items():
   for b,j in y.items():d[tuple(m+n for m,n in zip(a,b))]+=i*j
  return P(d)+P()
 def __pow__(x,j):return one if not j else x*x**(j-1)
def init(n,q):
 global one,p
 one=P({(0,)*n:1});p=q
 return [P({tuple(int(i==j) for i in range(n)):1}) for j in range(n)]
def det(M):
 a=[list(r) for r in M];d=1
 for i in range(len(a)):
  k=next((k for k in range(i,len(a)) if a[k][i]%p),None)
  if k is None:return 0
  if k!=i:d=-d;a[i],a[k]=a[k],a[i]
  d=d*a[i][i]%p
  for j in range(i+1,len(a)):
   v=a[j][i]*pow(a[i][i],-1,p)%p
   a[j]=[(x-v*y)%p for x,y in zip(a[j],a[i])]
 return d
cert={}
def check(name,weights,rows,want,extra=(),square=False):
 # determinant contribution = product of coefficients times determinant of exponent rows.
 caps=[12//w-2 for w in weights]
 if square:caps[-1]=0
 D=Counter()
 for T in product(*(r.items() for r in rows)):
  M,c=zip(*T)
  e=tuple(j+1-sum(v) for j,v in zip(caps,zip(*M)))
  if all(0<=a<=b for a,b in zip(e,caps)):D[e]+=prod(c)*det(M)
 found=set()
 for e,v in D.items():
  if not v%p:continue
  pairs=list(zip(weights,e))[:len(weights)-int(square)]+list(extra)
  r=tuple(sorted(a+j*(12//b) for b,a in pairs for j in range(b)))
  if r in profiles:
   i=profiles.index(r)
   if i in want:
    found.add(i);cert.setdefault(i,(name,p,e,v%p,pairs))
 print(name,sorted(found))
 assert found==set(want),(name,set(want)-found)
def sumsq(X,Y,n):return sum((X**j*Y**(n-1-j) for j in range(n)),P())
def triple(a,b,c):
 return a*a+b*b+c*c,a**4+b**4+c**4-(a*b)**2-(a*c)**2-(b*c)**2
a,b,c,x,y,z=init(6,97)
l=next(i for i in range(p) if (i**6+1)%p==0)
u,v=a*b,c*x
check('sextic1',[2]*6,[u+v,u*u-u*v+v*v,a**3+b**3,c**3+x**3,y-l*z,sumsq(y,l*z,6)],[6,22,28])
check('sextic2',[2]*6,[*triple(a,b,c),*triple(x,y,z),a*b*c,x*y*z],[10])
a,b,c,x,y,z=init(6,11)
k=next(i for i in range(p) if (4*i**3+1)%p==0)
s=x*x+y*y;d=x*x-y*y
check('sextic3',[2]*6,[*triple(a,b,c),z*z-k*s,z**4+k*s*z*z+k*k*s*s+3*k*k*d*d,a*b*c,z*d],[12,19])
x,y,z,w=init(4,97)
l=next(i for i in range(p) if (i**4+1)%p==0)
check('quartic',[3]*4,[x-l*y,sumsq(x,l*y,4),z*z+w*w,z*w],[20])
W,Y,Z,T=init(4,97)
k=next(i for i in range(p) if (i**6+1)%p==0)
check('6321',[6,3,2,1],[W,Y**2,Z-k*T*T,sumsq(Z,k*T*T,6)],[3,18,21,31,33])
check('4431',[4,4,3,1],[W+Y,W*W-W*Y+Y*Y,Z-l*T**3,sumsq(Z,l*T**3,4)],[7,25,27])
Y,Z,T=init(3,11)
for h in [2,8]:
 if h==2:
  A=h*(Z*T)**2-Z**4-T**4;B=Z*T*(6*h*(Z**4+T**4)-(3+3*h*h)*(Z*T)**2)
  want=[2,9,14,30]
 else:
  g=1+2*h**3
  A=h*(Z**4+T**4)+(1+2*h)*(Z*T)**2
  B=(Z*Z+T*T)*(2*g*(Z**4+T**4)+(4*g-6+6*h*h)*(Z*T)**2)
  want=[15,36]
 H=(1 if h==2 else 2)*A**3+Z**12+T**12
 assert H and any(i*B**2==H for i in range(1,p))
 check('6411-'+str(h),[4,1,1],[Y-A,Y*Y+A*Y+A*A,B],want,[(6,0)])
a,b,x,y=init(4,97)
l=4
assert (1+l**12)%97==0
check('BI',[2,2,1,1],[a*a+b*b,a**4-(a*b)**2+b**4,x-l*y,sumsq(x,l*y,12)],[0,17,35,38],[(6,0)])
S=a*a+b*b;T=x**4+y**4;R=a*b;Q=(x*y)**2
check('cross',[2,2,1,1],[S+T,S*S-S*T+T*T-3*R*R,R+Q,3*T*(R-Q)],[1,11,29],[(6,0)])
check('parallel',[2,2,1,1],[S-10*R,S*S+10*S*R,T-10*Q,T*T+10*T*Q],[13],[(6,0)])
x,y,z=init(3,61)
k=18
M=k*x*x*z*z-x**4-z**4
H=x**12+z**12+M**3
B=x*z*(6*k*(x**4+z**4)-3*(1+k*k)*x*x*z*z)
assert H and any(i*B**2==H for i in range(1,p))
check('BII' ,[1]*3,[y**4-M,sumsq(y**4,M,3),x*z*(6*k*(x**4+z**4)-3*(1+k*k)*x*x*z*z)],[4,26,32,37],[(6,0),(3,1)])
M=(-1)*(x**4+y**4)
assert x**12+4*y**12+4*M**3==(-3)*x**4*(x**4+2*y**4)**2
check('BIII' ,[1]*3,[z**4-M,sumsq(z**4,M,3),x*x*(x**4+2*y**4)],[39],[(6,0),(3,1)])
c,x,y,z=init(4,37)
X=x**4+y**4;Q=x*y
U=3*c*c+3*c*Q+5*Q*Q
V=3*c**3+5*c*c*Q+3*c*Q*Q+Q**3
assert V*V+c**6+U**3==3*U*Q**4
cols=[3*c**(2-i)*Q**i*(U*U-Q**4) for i in range(3)]+[2*c**(3-i)*Q**i*V for i in range(4)]
d=det([[f.get((6-i,i,i,0),0) for i in range(7)] for f in cols])
assert d
print('section derivative determinant mod 37',d)
check('section',[2,1,1,6],[X-U,X**2+X*U+U**2-3*Q**4,z-V,z+V],[5,8,16,23,24,34],[(4,1),(4,0)],True)
assert len(cert)==40
with open('Acert.csv','w',newline='') as fp:
 w=csv.writer(fp);w.writerow(['Profile','Capped powers','Dimension','Family','Prime','Core test','Coefficient up to units','Blocks'])
 for i,r in enumerate(profiles):
  w.writerow(['P%02d'%i,''.join('%X'%j for j in r),rank[i],*cert[i]])
assert {tuple(10-i for i in reversed(r)) for r in profiles}==set(profiles)
print('certified weighted coefficients',len(cert))

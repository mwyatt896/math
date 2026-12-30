from itertools import product,combinations
from fractions import Fraction as Q
def add(u,i,a=1):
 return tuple((x+a*(i==j))%L[j] for j,x in enumerate(u))
def square(o,i,j):
 return {(o,i),(o,j),(add(o,i),j),(add(o,j),i)}
count=0
for L in product(range(5,14),repeat=3):
 roots=[add((0,0,0),0,s) for s in (-1,0,1)]
 patches=[]
 for r in roots:
  d=add(add(r,0,-1),1,-1)
  patches.extend([(square(r,0,1),(add(r,1),0)),(square(d,0,1),(d,0))])
 E={e for _,e in patches}
 assert len(E)==6
 assert all(p&E=={e} for p,e in patches)
 for e,i in E:
  for j in (1,2):
   for o in [e,add(e,j,-1)]:
    assert len(E&square(o,i,j))==1
 count+=1
print(count,'periodic triples checked by translation invariance')
def quat(x):
 s=sum(t*t for t in x)
 return tuple(Q(2*t,1+s) for t in x)
def dot(x,y):
 return sum(a*b for a,b in zip(x,y))
def cross(x,y):
 return tuple(x[i-2]*y[i-1]-x[i-1]*y[i-2] for i in range(3))
A=[quat(x) for x in product(range(-2,3),repeat=3)]
for a,b in product(A,repeat=2):
 c=cross(a,b)
 assert dot(c,a)==dot(c,b)==0
 assert dot(c,c)==dot(a,a)*dot(b,b)-dot(a,b)**2
 assert dot(a,a)+dot(b,b)<=2
print(len(A)**2,'rational Gram pairs checked')

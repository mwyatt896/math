# Fermat determinant check over Q[k]/(4k^3+1) with h=k.
from fractions import Fraction as Q
from itertools import permutations
from collections import Counter
class P(dict):
 def __add__(s,o):
  r=P(s)
  for j,v in o.items():r[j]=r.get(j,0)+v
  return P({j:v for j,v in r.items() if v})
 def __rmul__(s,c):return P({j:c*v for j,v in s.items() if v*c})
 def __sub__(s,o):return s+(-1)*o
 def __mul__(s,o):
  r=P()
  for i,v in s.items():
   for j,w in o.items():
    u=tuple(a+b for a,b in zip(i,j));r[u]=r.get(u,0)+v*w
  return P({j:v for j,v in r.items() if v})
 def __pow__(s,n):return one if n==0 else s*(s**(n-1))
 def diff(s,i):
  r=P()
  for j,v in s.items():
   if j[i]:
    u=list(j);u[i]-=1;r[tuple(u)]=v*j[i]
  return r
one=P({(0,)*9:1})
a,b,c,x,y,z,t,k,h=[P({tuple(int(i==j) for j in range(9)):1}) for i in range(9)]
S=x*x+y*y;D=x*x-y*y
q=a*a+b*b+c*c;p=z*z-k*S
A=a**4+b**4+c**4-a*a*b*b-a*a*c*c-b*b*c*c
B=z**4+k*S*z*z+k*k*S*S-3*t*t*x*x*y*y+3*h*h*D*D
u=a*b*c-t*x*y*z-h*z*D;v=3*(a*b*c-t*x*y*z+h*z*D)
F=sum((w**6 for w in (a,b,c,x,y,z)),P())-6*t*a*b*c*x*y*z
err=F-q*A-p*B-u*v
assert err==S*((one+k**3+3*k*h*h)*D*D+(one+4*k**3-3*t*t*k)*x*x*y*y)
print('polynomial identity passed')
def det(L,I):
 if not L:return one
 return sum(((-1)**j*L[0].diff(i)*det(L[1:],I[:j]+I[j+1:]) for j,i in enumerate(I)),P())
T=det([q,A,p,B,u,v],list(range(6)))
def coeff(T):
 out=Counter()
 for e,w in T.items():
  if max(e[:6])<=4 and e[6]==0:
   n=sum(e[7:]);out[''.join(str(4-x) for x in e[:6]),n%3]+=w*Q(-1,4)**(n//3)
 return {f:w for f,w in out.items() if w}
L=coeff(T)
from itertools import product
from math import factorial,prod
def patterns(rows):
 return sorted(set(''.join(sorted(e)) for e,u in rows))
print('degree 12',patterns(L))
assert patterns(L)==['011244','012234','002334'] or patterns(L)==['002334','011244','012234']
q2=x*x+y*y+z*z; A2=x**4+y**4+z**4-x*x*y*y-y*y*z*z-z*z*x*x
# constant change of basis from last pair abc +- i xyz to abc, xyz
H=coeff(det([q,A,q2,A2,a*b*c,x*y*z],list(range(6))))
print('rank 3',patterns(H),len(H),H.get(('024024',0)))
assert patterns(H)==['002244']
# Fermat Jacobian rows x0 x1 x2 x3; last factor 6 lambda^(r+1) nonzero
G=(a*b-c*x)*(b**3-a**3)*(x**3-c**3)
J=coeff(G*sum((y**(4-j)*z**j for j in range(5)),P()))
print('degree 6',patterns(J),len(J))
def character(e):return tuple((j-e[-1])%6 for j in e)
W={}
for e in product(range(5),repeat=6):
 if sum(e)%6==0:W.setdefault(character(e),[]).append(e)
pure=[v for v in W.values() if all(sum(e)==12 for e in v)]
Pats=Counter(''.join(map(str,sorted(e))) for v in pure for e in v)
print(Pats,len(pure),sum(Pats.values()))
assert set(Pats)==set(patterns(J)+patterns(H)+patterns(L))
for n in [1,2,3,4]:
 z=sum(factorial(6*n)//prod(factorial(j) for j in Counter(p).values())**n for p in Pats)
 print(n,z)
# Quartic plane conic at Fermat. Alpha squared = 2. Ordered pair factor.
# z^2 +/- alpha*z*w + w^2. 2 by 2 determinant = 4 alpha*(w^2-z^2).
q1=c*c+a*c*x+x*x
q2=c*c-a*c*x+x*x
assert det([q1,q2],[2,3])==4*a*(x*x-c*c)
assert (q1+t*y*y)*(q2-t*y*y)==c**4+x**4+(2*one-a*a)*c*c*x*x-2*a*t*y*y*c*x-t*t*y**4
def ext(p,n):return tuple(sorted(int(j)+len(p)*k for j in p for k in range(n//len(p))))
for n in (4,12,18,24):
 fam={ext(p,n) for p in list(Pats)+['0112','0022'] if n%len(p)==0}
 print(n,len(fam),sum(factorial(n)//prod(factorial(j) for j in Counter(p).values()) for p in fam))

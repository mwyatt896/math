# sparse determinant at Fermat mod p
from itertools import permutations,product
from collections import defaultdict
def add(*xs):
 d=defaultdict(int)
 for x in xs:
  for e,v in x.items():d[e]+=v
 return {e:v%p for e,v in d.items() if v%p}
def mul(*xs):
 d={(0,)*n:1}
 for x in xs:
  h=defaultdict(int)
  for a,b in d.items():
   for u,v in x.items():h[tuple(i+j for i,j in zip(a,u))]+=b*v
  d=h
 return add(d)
def sc(a,x):return {e:v*a%p for e,v in x.items() if v*a%p}
def pw(x,j):return mul(*([x]*j))
def vars0():return [{tuple(int(i==j) for j in range(n)):1} for i in range(n)]
def jac(L):
 def diff(F,i):
  return {tuple(a-int(k==i) for k,a in enumerate(e)):v*e[i] for e,v in F.items() if e[i]}
 def det(rows,cols):
  if not rows:return mul()
  return add(*(sc((-1)**i,mul(diff(rows[0],j),det(rows[1:],cols[:i]+cols[i+1:]))) for i,j in enumerate(cols)))
 return det(L,list(range(n)))
p=97;n=4
A,B,C,D=vars0()
S=add(pw(A,2),pw(B,2));P=mul(A,B);T=add(pw(C,4),pw(D,4));Q=mul(pw(C,2),pw(D,2))
def split(a,b,r):return [add(a,sc(-r,b)),add(pw(a,2),sc(r,mul(a,b)),sc(r*r-3,pw(b,2)))]
def check(L):
 assert add(mul(*L[:2]),mul(*L[2:]))==add(pw(A,6),pw(B,6),pw(C,12),pw(D,12))
 J=jac(L)
 return [J.get(tuple(x-y for x,y in zip((4,4,10,10),u)),0) for u in [(4,0,9,1),(2,0,9,5),(4,0,7,3),(4,2,5,1)]]
for r in range(1,p):
 if r*r%p==3:print('parallel',r,check(split(S,P,r)+split(T,Q,r)))
for r in range(1,p):
 if (r**3+1)%p==0:
  for s in [r,-r]:
   # S=rT, P=sQ
   L=[add(S,sc(-r,T)),add(pw(S,2),sc(r,mul(S,T)),sc(r*r,pw(T,2)),sc(-3,pw(P,2))),add(P,sc(-s,Q)),sc(-3*r,mul(T,add(P,sc(s,Q))))]
   print('cross',r,s,check(L))
def sect(p):
 roots=defaultdict(list)
 for j in range(1,p):roots[j*j%p].append(j)
 for a,b,c in product(range(p),repeat=3):
  if not roots[(-1-a**3)%p]:continue
  t=(-1-a**3,-3*a*a*b,-3*a*b*b-3*a*a*c,-b**3-6*a*b*c,3*a-3*a*c*c-3*b*b*c,3*b-3*b*c*c,3*c-c**3)
  d=roots[t[0]%p][0];w=pow(2*d,-1,p)
  e=t[1]*w%p;f=(t[2]-e*e)*w%p;g=(t[3]-2*e*f)*w%p
  if all(a1%p==0 for a1 in (t[4]-f*f-2*e*g,t[5]-2*f*g,t[6]-g*g)):yield a,b,c,d,e,f,g
def rank(R):
 b={}
 for x in R:
  x=list(x)
  for i,v in enumerate(x):
   if v%p:
    if i not in b:
     b[i]=[u*pow(v,-1,p)%p for u in x];break
    x=[(a-v*c)%p for a,c in zip(x,b[i])]
 return len(b)
def calc(h):
 a,b,c,d,e,f,g=h
 l=[a*a,2*a*b,b*b+2*a*c,2*b*c,c*c-1]
 if rank([[0]*i+l+[0]*(2-i) for i in range(3)]+[[0]*i+[d,e,f,g]+[0]*(3-i) for i in range(4)])!=7:return
 C,x,y,Z=vars0();X=add(pw(x,4),pw(y,4));Q=mul(x,y)
 def form(v):return add(*(sc(j,mul(pw(C,len(v)-1-i),pw(Q,i))) for i,j in enumerate(v)))
 U=form(h[:3]);V=form(h[3:])
 L=[add(X,sc(-1,U)),add(pw(X,2),mul(X,U),pw(U,2),sc(-3,pw(Q,4))),add(Z,sc(-1,V)),add(Z,V)]
 assert add(mul(*L[:2]),mul(*L[2:]))==add(pw(Z,2),pw(C,6),pw(x,12),pw(y,12))
 J=jac(L)
 return [J.get((4-r,10-u,10-v,0),0) for r,u,v in [(3,8,0),(0,9,5),(1,10,2),(4,5,1),(1,8,4),(3,6,2)]]
for p in (13,37,61,73,97):
 for h in sect(p):
  u=calc(h)
  if u and all(u):print('section',p,h,u);assert (p,h,u)==(37,(3,3,5,3,5,3,1),[13,16,2,12,22,25]);quit()
 print('none',p)

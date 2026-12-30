from itertools import combinations,product
from math import factorial,gcd,prod
from collections import Counter
from ast import literal_eval as parse
import csv

def pure(n):
 units=[u for u in range(1,n) if gcd(u,n)==1]
 def forbidden(x):return sum(1<<((x+i)%n) for i in units)
 forb=list(map(forbidden,range(n)))
 def missing(M,ban):
  yield M
  for j in range(M[-1]+1,n):
   if not ban>>j&1:yield from missing(M+[j],ban|forb[j])
 for M in missing([0],forb[0]):
  gaps=[range(i+1,j) for i,j in zip(M,M[1:]+[n])]
  def doubled(D,ban):
   if len(D)==len(M):
    if sum(D)-sum(M)!=n//2:return
    for u in units:
     for z in M:
      if sum(u*(j-z)%n for j in D)-sum(u*(j-z)%n for j in M)!=n//2:return
    yield tuple(sorted((list(set(range(n))-set(M))+D)))
   else:
    for j in gaps[len(D)]:
     if not ban>>j&1:yield from doubled(D+[j],ban|forb[j])
  yield from doubled([],0)
def dim(t):return factorial(len(t))//prod(factorial(x) for x in Counter(t).values())
def mon(w,d):
 if not w:
  if d==0:yield ()
  return
 for i in range(d//w[0]+1):
  for t in mon(w[1:],d-w[0]*i):yield (i,)+t
class Poly(dict):
 def __add__(x,y):
  v=Counter(x);v.update(y)
  return Poly({e:k%p for e,k in v.items() if k%p})
 def __sub__(x,y):return x+(-1)*y
 def __rmul__(x,c):return Poly({e:k*c%p for e,k in x.items() if k*c%p})
 def __mul__(x,y):
  t=Counter()
  for a,b in product(x,y):t[tuple(i+j for i,j in zip(a,b))]+=x[a]*y[b]
  return Poly(t)+Poly()
 def __pow__(x,j):return one if j==0 else x*x**(j-1)
def variables(w0,p0):
 global w,p,one
 w=w0;p=p0;one=Poly({(0,)*len(w):1})
 return [Poly({tuple(int(i==j) for j in range(len(w))):1}) for i in range(len(w))]
def push(basis,v):
 while v:
  i=max(v)
  if i not in basis:
   basis[i]=pow(v[i],-1,p)*v
   return True
  v=v-v[i]*basis[i]
 return False
def dot(a,b):return sum(i*j for i,j in zip(a,b))
def test(tag,deg,rows,recode):
 assert sum((f*g for f,g in zip(rows[::2],rows[1::2])),Poly())==sum((v**(deg//j) for j,v in zip(w,variables(w,p))),Poly())
 top=len(w)//2*deg-sum(w)
 B={};size=len(list(mon(w,top)))
 for f in rows:
  d,={dot(w,e) for e in f}
  for m in mon(w,top-d):push(B,Poly({m:1})*f)
 assert len(B)==size-1
 selected=[]
 for i,(name,b,e) in enumerate(inputs):
  if name!=tag:continue
  t=tuple(recode(e));assert dot(w,t)==top and min(t)>=0 and len(t)==len(w)
  assert push(B.copy(),Poly({t:1}))
  selected.append(i);ok.add(i)
 print(tag,size-1,size,selected)
def diff(fun,t,q):
 global p
 p=q
 assert all(a%q==0 for a in fun(*t))
 basis={}
 for i in range(len(t)):
  tt=t.copy();tt[i]+=q
  assert push(basis,Poly({j:((a-b)//q)%q for j,(a,b) in enumerate(zip(fun(*tt),fun(*t))) if ((a-b)//q)%q}))
 print('derivative rank',len(basis),'mod',q)
def sect(a,b,c,d,e,f,g):
 A=[a,b,c];B=[d,e,f,g];h=[1,0,0,0,0,0,1]
 for t,j in [(A,3),(B,2)]:
  for I in product(range(len(t)),repeat=j):h[sum(I)]+=prod(t[i] for i in I)
 return h
def col(m,a,b,c,n,d):return [m*m+3*a,2*m*n-3*(a*a+b),2*m*d+3*b*c,n*n+a**3+3*c+3*a*b,2*n*d+b**3-3*c*c-3*a*b*c,d*d+c**3+1]
L=sorted(pure(18))
inputs=[];ok=set()
for i,(idx,name,B,E,N) in enumerate(list(csv.reader(open('../Hodge69/Coverage.csv')))[1:]):
 b,e=parse(B),parse(E)
 assert int(idx)==i and len(b)==len(e)
 assert sorted(t+1+k*(18//j) for j,t in zip(b,e) for k in range(j))==list(L[i])
 assert int(N)==dim(L[i])
 inputs.append((name,b,e))
 if name=='Newton':
  assert b==[2]*8+[1,1] and e[:8]==list(range(8)) and sum(e[8:])==16
  ok.add(i)
assert len(L)==len(inputs)==45
print(len(L),sum(map(dim,L)),Counter(x[0] for x in inputs))
diff(col,[2,10,9,7,1,8],17)
diff(sect,[2,1,73,10,43,76,49],109)
y,a,b,x=variables((9,6,2,1),17)
u=(-1)*b**3+10*b**2*x**2+9*b*x**4+7*x**6
v=x*(2*b*u+b**3*x**2+8*x**8)
test('9621',18,[a-u,a**2+a*u+u**2,y-v,y+v],lambda e:e)
c,d,x,z=variables((3,2,1,9),109)
u=2*c**2+c*x**3+73*x**6;v=10*c**3+43*c**2*x**3+76*c*x**6+49*x**9
test('Section',18,[d**3-u,d**6+d**3*u+u**2,z-v,z+v],lambda e:e[2:]+[0])
c,d,a,x=variables((3,3,2,1),61)
test('Hesse4',18,[c**2+d**2,c**4-c**2*d**2+d**4,a+x**2,sum(((-1)**i*a**(8-i)*x**(2*i) for i in range(9)),Poly())],lambda e:e[1:])
u,d,x,y,z,t=variables((3,1,1,1,1,1),61)
h=x**3+y**3;j=z**3+t**3;l=4*d*z*t
test('Hesse6',9,[h,h**2-3*(x*y)**3,j+d**3,j**2-j*d**3+d**6-3*(z*t)**3,u+l,u**2-u*l+l**2],lambda e:[(e[1]-1)//2,e[2]]+[(i-1)//2 for i in e[3:]])
x,y=variables((9,9),13)
test('99',18,[x-5*y,x+5*y],lambda e:e)
x,y=variables((6,3),13)
test('963',18,[x+y**2,x**2-x*y**2+y**4],lambda e:e[1:])
x,y,c,d=variables((6,6,3,3),13)
test('6633',18,[x+y,x**2-x*y+y**2,c-2*d,sum((2**i*c**(5-i)*d**i for i in range(6)),Poly())],lambda e:e)
assert ok==set(range(45))
print('all passed')
L=set(pure(30));print(len(L),sum(map(dim,L)))
seen=set();end=Counter()
for source,count,_,part,extra,degree,weights in list(csv.reader(open('../Hodge69/Ccert.csv')))[1:]:
 rows=parse(part)
 orbit=set()
 for u in range(1,30):
  if gcd(u,30)!=1:continue
  for t in range(30):
   w=[];r=[];rem=False
   for b,q,m,A in rows:
    d=m*q;assert b*d==30
    I=[(u*a+t)%d for a in A]
    if 0 in I:break
    k=len(I)
    r.extend(i+j*d for j in range(b) for i in I)
    assert len(set(I))==k and len({j%q for j in I})==1
    if m==1:
     assert k==1
     if extra=='square' and b==15 and not rem:rem=True
     else:w.append(b)
    elif q==1 and extra=='full' and not rem:
     assert k==m-1
     rem=True
    else:
     assert m>k and 2*k>m
     w+=[b*k]+[j*q*b for j in range(1,m-k+1)]
   else:
    assert rem==(extra!='none')
    r=tuple(sorted(r))
    if u==1 and t==0:assert ''.join(str(r.count(i)) for i in range(30))==source
    assert r in L
    orbit.add(r)
    if len(w)%2:w.append(15)
    elif extra=='square':assert (30-len(w)-1)%2==1
    g=gcd(*w,30);w=[j//g for j in w];D=30//g
    if len(w)==6:
     for i in range(6):
      g=gcd(*(w[:i]+w[i+1:]))
      if g>1:
       assert D%g==0
       D//=g;w=[a if i==j else a//g for j,a in enumerate(w)]
     assert all(gcd(*sub)==1 for sub in combinations(w,5)) and sum(w)>D
    assert sorted(w)==list(parse(weights)) and D==int(degree)
 assert len(orbit)==int(count) and not seen & orbit
 seen.update(orbit);end[len(parse(weights))-2]+=len(orbit)
assert seen==L;print('degree 30',end)

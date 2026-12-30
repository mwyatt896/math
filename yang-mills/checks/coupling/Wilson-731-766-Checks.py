"""Rational checks for Yang-Mills 731-766. Python 3, standard library."""
from fractions import Fraction as F
from math import factorial
from functools import lru_cache
def up(x,n=10**10):
    return F(-((-x*n)//1),n)
def down(x,n=10**10):
    return F((x*n)//1,n)
@lru_cache(None)
def vs(t):
    s=t*t
    l,h=F(0),F(1,30)
    for j in range(28,3,-2):
        l,h=1/(j+s*h),1/(j+s*l)
    return l,h
def high(t):return vs(t)[1]
def low(t):return vs(t)[0]
def w(t,upper):
    if not t:return F(1,96)
    v=vs(t)[int(upper)]
    return (4*v+t*t*v*v-1)/(2*t*t)
def costs(b,x,v,n=400):
    emax=dmax=F(0)
    for i in range(n):
        l,r=b*i/n,b*(i+1)/n
        curvature=(2*w(max(0,l-x),True)+w(l,True))/3
        e=up((r*x)**2*curvature)
        f=down((l*x)**2*w(r+x,False))
        assert 0<=f<=e<F(1,20)
        d=e*(1-v)+e*e/8-3*v*f
        emax=max(emax,e)
        dmax=max(dmax,d)
    return up(emax),up(dmax)
from math import isqrt
from itertools import combinations
U=10**9
def cap(x):return -((-x*U)//1)
def mul(x,y):return (x*y+U-1)//U
def root(x):return isqrt(x*U)+1
def cert(b,N,g3,g4):
 B=5*b
 assert B+b<=F(18,5)
 u=up(B*high(B))
 y=up(b*u)
 e,d=costs(B,b,down(low(B+y)))
 e2,_=costs(B,y,F(0))
 err=[0,0,0,cap(e/2),cap((d+e2)/2)]
 m=[cap(x*B/N*high(x*B/N)) for x in range(N+1)]
 def pval(x,j):
  l=x*B/N
  h=b*u**max(0,j-2)
  v=high(max(0,l-h))
  if l<h:return root(cap(v))
  factor=F(1,4)-h/(12*l) if 3*l>=4*h else F(5,32)
  w=(1-factor)*v*v+factor*high(l+h)**2
  return root(root(cap(w)))
 p=[[pval(x,j) for x in range(N)] for j in range(5)]
 @lru_cache(None)
 def c(i,j,ls=()):
  k=len(ls)+2
  a=mul(cap(b),mul(p[k][i[0]],p[k][j[0]]))
  for l in ls:a=mul(a,m[l[1]])
  return a+err[k]
 for k,g in ((3,g3),(4,g4)):
  def check(L):
   I=range(k)
   g=g3 if k==3 else cap(g4+F(6,10000)*(25-F(25*min(a[0] for a in L)**2,N**2)))
   gprev=U-max(c(x,y) for x,y in combinations(L,2)) if k==3 else g3
   X=[[0]*k for _ in I]
   W=[[0]*k for _ in I]
   V=[[0]*k for _ in I]
   P=[[0]*k for _ in I]
   for i,j in combinations(I,2):
    X[i][j]=X[j][i]=c(L[i],L[j],tuple(L[z] for z in I if z!=i and z!=j))
    P[i][j]=P[j][i]=c(L[i],L[j])
   for i in I:
    for j in I:
     if i==j:continue
     rest=[z for z in I if z!=i and z!=j]
     if k==3:
      W[i][j]=mul(X[i][rest[0]],X[i][rest[0]])
     else:
      def choice(l,h):
       r=mul(X[i][l],X[i][l])
       t=c(L[i],L[h],(L[j],))
       return r+mul(U-r,mul(t,t))
      W[i][j]=min(choice(*rest),choice(*rest[::-1]))
     V[i][j]=W[i][j]+mul(U-W[i][j],mul(P[i][j],P[i][j]))
   t=270000000 if k==3 else 385000000
   D=[]
   for i in I:
    mv=min(V[i][:i]+V[i][i+1:])
    assert sum(P[i])<=U
    D.append(mul(t,t)+mul(U+2*t,mv)+sum(mul(P[i][j],V[i][j]-mv) for j in I))
   A=[[D[i] if i==j else mul(mul(t,t)+2*t+mul(P[i][j],P[i][j]),X[i][j])+mul(U-P[i][j]**2//U,root(mul(W[i][j],W[j][i]))) for j in I] for i in I]
   for _ in range(8):
    D=[sum(a*y for a,y in zip(row,D)) for row in A]
   M=max(sum(a*y for a,y in zip(row,D))//D[i]+1 for i,row in enumerate(A))
   assert all(x>0 for x in D)
   return (U-g+t)**2*(k*gprev-(k-1)*g)//(U*gprev)-M,L

  queue=[((0,N),)*k]
  seen=set(queue)
  verified=[]
  while queue:
   L=queue.pop()
   result=check(L)
   if result[0]>0:
    verified.append(result)
    continue
   size=max(r-l for l,r in L)
   if size==1:
    raise AssertionError((b,k,g,result))
   i=next(i for i,(l,r) in enumerate(L) if r-l==size)
   l,r=L[i]
   for interval in [(l,(r+l)//2),((r+l)//2,r)]:
    child=tuple(sorted(L[:i]+(interval,)+L[i+1:]))
    if child not in seen:
     seen.add(child)
     queue.append(child)
  else:
   print('pass',b,k,g,len(seen),len(verified),min(verified),flush=True)
# Face incidence calculation and the two remaining scalar enclosures
T=F(18,5)
l=1/(6+T*T/8)
cc=(1+T/6)/5
assert 4*cc**2>l and T*T/6<4
assert (1+T*T*cc*cc)/(4+T*T*l)<F(409,1000)<F(413,1000)<4*l-T*T*l*l/2
assert T/(6+T*T/(8+T*T/10))<F(1,2)
b=F(3,5)
cert(b,512,832000000,F(816,1000))
def w_upper(l):
    if l<b:return F(1,16)
    factor=F(1,4)-b/(12*l) if 3*l>=4*b else F(5,32)
    return (1-factor)*high(l-b)**2+factor*high(l+b)**2
# For t<2 use 1/4. For t>=2 round spatial cost at the upper
# endpoint and the decreasing temporal penalty at the lower.
gamma=F(12,1000)
def spatial(t):return F(264,1000)+F(6,10000)*(96-2*t*t-4*t)
assert spatial(2)-2*b/4==gamma
for j in range(400,1200):
    left,right=F(j,200),F(j+1,200)
    a=spatial(right)-gamma
    assert a>0 and a*a>4*b*b*w_upper(b*(left-1))
def cosh_hi(x):
    terms=[x**(2*i)/factorial(2*i) for i in range(13)]
    return sum(terms)+terms[-1]*x*x/(25*26-x*x)
assert cosh_hi(F(2819,10000))<1+2*gamma/b
print("761–765: raw gap >= 0.012, physical energy > 0.2819")

# Character series for the realizable antialigned face.
def alpha(k,t):
    u=F(t,2)
    terms=[u**(k-1+2*j)/(factorial(j)*factorial(j+k)) for j in range(42)]
    return sum(terms[:-1]),sum(terms)+terms[-1]
def signed(acc,lo,hi,sgn):
    if sgn<0:lo,hi=-hi,-lo
    return acc[0]+lo,acc[1]+hi
eps=F(1,10**18)
# The successive term ratio for k>=13 is at most this bound.
tail=32*13**4*(F(5,2)**12/factorial(13))**5
assert F(14,13)**4*F(5,28)**5<F(1,2) and 2*tail<eps
Z=L=Q=(-eps,eps)
for k in range(1,13):
    a,b=alpha(k,1)
    c,d=alpha(k,5)
    e,f=alpha(k+1,5)
    p,q=k*k*a*c**4,k*k*b*d**4
    sign=(-1)**(k-1)
    Z=signed(Z,p,q,sign)
    L=signed(L,p*(k-1+5*e/d),q*(k-1+5*f/c),sign)
    Q=signed(Q,p*(k*k-1)/3,q*(k*k-1)/3,sign)
assert 7652<Z[0]<=Z[1]<7653 and 26699<L[0]<=L[1]<26700
assert -2309<Q[0]<=Q[1]<-2308
assert L[1]/(L[1]-3*Q[1])<F(795,1000)
assert 0<F(24,100)<low(F(1))
print('Antialigned face trial below 0.795')

from fractions import Fraction as F
def upper(s):
    x = F(0)
    for j in range(28, 3, -2):
        x = 1/(j + s*x)
    return x
assert upper(F(16)) < F(165,1000)
for i in range(-32,32):
    l,r = F(i,32),F(i+1,32)
    assert (1-min(l*l,r*r))*upper(26-10*r)**2/3 < F(69,10000)
v0,v1 = F(29007,25*7653),F(29009,25*7652)
c0,c1 = F(2308,25*7653),F(2309,25*7652)
D = v0-F(69,10000)
assert D/(v1+3*c1) > F(770,1000)
assert D/(v1-c0) > F(1036,1000)

# 736--740: alignment charged to the distant commuting derivatives.
def exp_series(x,n):
    return sum(x**j/factorial(j) for j in range(n+1))
assert sum(F(9**i,factorial(i)*factorial(i+1)) for i in range(8))>F(204,10)
assert exp_series(F(6),30)+2*F(6**31,factorial(31))<404
assert F(2236,1000)**2<5
for delta,limit in [(F(1,10),F(3,100)),(F(1,20),F(3,10000)),(F(1,100),F(14,10**9))]:
    p=20**4*(10*delta-delta*delta)**6/(720*5**4*F(2236,1000)*16*F(314,100)**2*(1-2*delta)**4)
    assert F(38,3)*p<limit
    print("740: cost at",float(5-delta),"below",float(limit))
# Verify the 24 witnesses and the identity of their contributing interactions.
def plus(v,w):return tuple(x+y for x,y in zip(v,w))
def neg(v):return tuple(-x for x in v)
x,y,z,t=[tuple(int(k==i) for k in range(4)) for i in range(4)]
o=(0,0,0,0)
def incident(link):
    p,i=link
    for j in (x,y,z):
        if i!=j:
            for q in (p,plus(p,neg(j))):
                yield frozenset([(q,i),(q,j),(plus(q,j),i),(plus(q,i),j)])
    for j in (t,neg(t)):
        yield frozenset([link,(plus(p,j),i)])
center=(o,x)
def witnesses():
    d=(y,z,neg(y),neg(z))
    for u,v in zip(d,d[1:]+d[:1]):
        yield (u,x),[(plus(u,q),x) for q in (u,v,t,neg(t))]
    for s in (t,neg(t)):
        yield (s,x),[(plus(s,s),x),(s,y),(plus(s,neg(y)),y),(plus(x,s),z)]
used=set()
for link,J in witnesses():
    assert not used.intersection(J)
    used.update(J)
    assert all(not set(J).intersection(face) for face in incident(center))
    assert all(len(set(J).intersection(face))<=1 for a in J for face in incident(a))
    assert all(sum(a in face and center not in face for face in incident(link))==1 for a in J)
    assert sum(bool(set(J).intersection(face)) for face in incident(link))==4
assert len(used)==24
# 745: exact inverse bound.
sigma=F(21,50)
r=(F(1,4)/sigma)**2
cost=(1+r)/sigma+r*r/(sigma-F(1,4))
assert cost==F(52409275,13224708)
assert 1-cost/4>F(92,10000) # log(4/cost) >= 1-cost/4
# 747--749: spherical mean and sixfold convolution
p=6*high(F(6))
assert p<F(76273,100000)
assert (1-p*p-p/2)*(1-p*p)>F(15,1000)
a=[F(1)]+[F(0)]*49
h=[F(1,factorial(i)*factorial(i+1)) for i in range(50)]
for _ in range(6):
    a=[sum(a[i]*h[j-i] for i in range(j+1)) for j in range(50)]
part=sum(a[j]**2*factorial(j)*factorial(j+1)/4**j for j in range(50))
tail=F(324**50,factorial(50)*factorial(51))/(1-F(324,51*52))
assert 2061<part<F(4123,2) and tail<F(9,10**6)
assert exp_series(36*F(21199,100000),48)>2062
assert (F(6,8)-F(51,384))/6>F(10286,100000)
assert F(212,1000)-F(10286,100000)<F(1092,10000)
# 753--758
assert (1+F(36,168)-F(288,1000))**2>F(144,168)
assert 4*(1+F(1,4))/(1-F(1,4))**3==F(320,27)
assert F(88,100000)/(F(88,100000)+(F(881,100)*F(556,1000)/4)**2)>F(58,100000)

# Relative accuracy of 766 for N >= 192.
# log(4) = 4 atanh(1/3), using a positive partial sum.
ln4lo=4*sum(F(1,3)**(2*i+1)/(2*i+1) for i in range(8))
assert F(82,100)*ln4lo>F(11362,10000)
assert 4*ln4lo-5>F(54,100)
assert 5**41 * F(75,32)**50 < 9**50
assert F(1,4)/exp_series(192*F(27,1000),24)+2/exp_series(192*F(4308,10000),24)<F(15,10000)
print('766: relative transfer deficit error < 0.0015')
print('All rational and incidence checks passed')

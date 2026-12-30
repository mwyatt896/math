from itertools import combinations,product
from collections import Counter
def shift(o,a,t=1):
 l=list(o);l[a]+=t;return tuple(l)
def face(o,a,b):return frozenset(((o,a),(o,b),(shift(o,b),a),(shift(o,a),b)))
def faces(e):
 o,a=e
 return frozenset(face(shift(o,b,t),a,b) for b in range(4) if b!=a for t in (-1,0))
def star(e):return frozenset().union(*faces(e))
def union(H):return frozenset().union(*H)
def incidence(H):return Counter(i for f in H for i in f)
def conn(H):
 V={next(iter(H))}
 while True:
  W=V|{q for q in H if q&union(V)}
  if W==V:return V==H
  V=W
def pair(a,b):
 c,d=sorted(set(range(4))-{a,b})
 return frozenset(face(shift(shift((0,)*4,c,t),d,u),a,b) for t,u in product((0,1),repeat=2))
H=pair(0,1)|pair(2,3)
K=pair(0,2)|pair(1,3)
B=pair(0,3)|pair(1,2)
A=union(H)
extras=[frozenset(b) for b in combinations(sorted(B,key=lambda p:sorted(p)),3) if conn(H|set(b)) and conn(K|set(b))]
assert len(extras)==24
print('Connected bridge sets',len(extras))
J=set().union(*(star(i) for i in A))-A
assert len(A)==32 and max(len(star(j)&A) for j in J)==3
print('Exterior links with nonempty intersection',len(J))
def covers(H):
 def rec(M,avail):
  if not M:yield frozenset();return
  e=min(M,key=lambda i:sum(i in f for f in avail)-M[i])
  for fs in combinations([f for f in avail if e in f],M[e]):
   s=incidence(fs)
   if s-M:continue
   t=M-s
   for u in rec(t,[f for f in avail if f<=t.keys()]):yield u|set(fs)
 return list(rec(incidence(H),list(H0)))
H0=H|K|B
assert H0=={f for i in A for f in faces(i) if f<=A}
for b in extras:
 assert set(covers(H|b))=={H|b,K|b}
print('Every direct class consists of the two colliding families.')
loss=Counter(max(sum(incidence(H|b)[i] for i in star(j)&A) for j in J) for b in extras)
assert max(loss)<=6
print('Maximum star incidence histogram',loss)
def ext(b):
 M=incidence(H|b)
 def rec(M,avail,k):
  if not M:return True
  if sum(M.values())>4*k:return False
  e=min(M,key=lambda i:sum(i in f for f in avail)-M[i])
  for f in avail:
   if e in f and rec(M-Counter(f),avail-{f},k-1):return True
  return False
 return [j for j in J if rec(Counter({i:m for i,m in M.items() if i not in star(j)}),H0,10)]
assert all(not ext(b) for b in extras)
print('No surviving exterior candidates.')
from fractions import Fraction as F
from math import factorial as fact
from functools import lru_cache
def corners(H):
 out={v:[] for v in product(range(2),repeat=4)}
 for f in H:
  a,b=sorted({a for o,a in f})
  x=min(o for o,a in f)
  for v,i,j in ((x,b,a),(shift(x,a),a,b),(shift(shift(x,a),b),b,a),(shift(x,b),a,b)):
   out[v].append((i,j))
 return out
def poly(E):
 t=Counter({(0,)*4:1})
 for i,j in E:
  p=Counter()
  for m,val in t.items():
   p[shift(m,j)]+=val
   p[shift(m,i)]-=val
  t=p
 return t
@lru_cache(None)
def inner(E,D):
 m=Counter(i for p in E for i in p)
 assert m==Counter(i for p in D for i in p)
 q=poly(D)
 z=F(0)
 for r,c in poly(E).items():
  w=F(c*q[r])
  for i,b in enumerate(r):
   w*=F(fact(b)*fact(m[i]-b),fact(m[i]+1))
  z+=w
 return z
def gram(S,T):
 cs,ct=corners(S),corners(T)
 x=F(2**len(A),4**len(S))
 for v in cs:
  x*=inner(tuple(sorted(cs[v])),tuple(sorted(ct[v])))
 return x
def gc(b):
 S,T=H|b,K|b
 a,c,d=gram(S,S),gram(S,T),gram(T,T)
 assert a==d and abs(c)<a
 return a,c/a,a-abs(c)
hist=Counter(gc(b) for b in extras)
print('Histogram (diagonal, relative cross term, minimum eigenvalue)',hist)
assert max(r for a,r,z in hist)==F(1,8503056)
b0=frozenset((face((0,0,0,0),1,2),face((0,0,1,0),0,3),face((0,1,0,0),0,3)))
assert b0 in extras and gc(b0)[:2]==(F(49,782757789696),F(1,20575296))
print("Five.py logged extra set",gc(b0))

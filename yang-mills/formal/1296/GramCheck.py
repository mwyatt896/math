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
def ext(S):
 M=incidence(S)
 def rec(M,avail,k):
  if not M:return True
  if sum(M.values())>4*k:return False
  e=min(M,key=lambda i:sum(i in f for f in avail)-M[i])
  for f in avail:
   if e in f and rec(M-Counter(f),avail-{f},k-1):return True
  return False
 return [j for j in J if rec(Counter({i:m for i,m in M.items() if i not in star(j)}),H0,len(S)-1)]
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
families=[H|K,H|B,K|B]
assert all(conn(S) and len(S)==16 and incidence(S)==Counter({i:2 for i in A}) for S in families)
assert set(covers(families[0]))==set(families)
assert max(sum(incidence(families[0])[i] for i in star(j)&A) for j in J)==6
assert all(len(f&A)<=1 for i in A for f in faces(i) if f not in H0)
assert not ext(families[0])
print("Connected size-16 families",len(families),"no exterior rivals")
G=[[gram(S,T) for T in families] for S in families]
print("G",G)
a,c=G[0][0:2]
assert all(x==(a if i==j else c) for i,row in enumerate(G) for j,x in enumerate(row))
assert a-c>0 and a+2*c>0
print("relative cross",c/a,"eigenvalues",a-c,a-c,a+2*c)
# At a first differing base, the first four rows recover outgoing incidence;
# last three record the second-coordinate exponents on +1,+2,-0.
pairs=list(combinations(range(4),2))
rows=[[int(j in p) for p in pairs] for j in range(4)]+[
 [int(a<j and b==j) for a,b in pairs] for j in (1,2)]+[
 [int(a==0 and b<3) for a,b in pairs]]
def det(M):
 if not M:return 1
 return sum((-1)**i*x*det([r[:i]+r[i+1:] for r in M[1:]]) for i,x in enumerate(M[0]) if x)
minors=[det(rows[:i]+rows[i+1:]) for i in range(7)]
assert 1 in map(abs,minors)
print("Ordered columns",pairs,"six-row minors deleting each row in turn",minors)
def leading(S):
 E=Counter()
 for f in S:
  a,b=sorted({j for v,j in f})
  v=min(v for v,j in f)
  for i,j in product(range(2),repeat=2):
   x=shift(shift(v,a,i),b,j)
   E[x,max((0,1,2,4)[a] if not i else (3,5,6,7)[a],(0,1,2,4)[b] if not j else (3,5,6,7)[b])]+=1
 return tuple(sorted(E.items()))
assert len({leading(S) for S in families})==3
print("Distinct leading terms for all three families.")

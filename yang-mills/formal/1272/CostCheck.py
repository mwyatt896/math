from itertools import combinations, permutations, product
from functools import lru_cache
from collections import Counter
@lru_cache(None)
def shift(o,a,t=1):
 l=list(o);l[a]+=t;return tuple(l)
def face(o,a,b):return frozenset(((o,a),(o,b),(shift(o,b),a),(shift(o,a),b)))
@lru_cache(None)
def faces(e):
 o,a=e
 return frozenset(face(shift(o,b,t),a,b) for b in range(4) if b!=a for t in (-1,0))
@lru_cache(None)
def star(e):return frozenset().union(*faces(e))
@lru_cache(None)
def near(p):return frozenset().union(*(faces(e) for e in p))-{p}
from collections import defaultdict
from functools import reduce
from operator import xor
e=((0,0,0,0),0)
p=face(e[0],0,1)

def families(roots):
 Q={frozenset([r]) for r in roots}
 for size in range(1,5):
  yield Q
  if size<4:Q={H|{s} for H in Q for s in set().union(*(near(t) for t in H))-H}
def union(H):
 return frozenset().union(*H)
def odd(H):
 return reduce(xor,H)
def contained(A):
 return frozenset(f for i in A for f in faces(i) if f<=A)
def sig(H):
 return (len(H),len(union(H)),len(contained(union(H))),len(odd(H)))
def flat(H):return tuple(sorted(tuple(sorted(q)) for q in H))
def orbit(H):
 for perm in permutations(range(4)):
  for sign in product((-1,1),repeat=4):
   def conv(o,a):
    return tuple(sign[i]*o[perm[i]]-(perm[i]==a and sign[i]<0) for i in range(4)),perm.index(a)
   v=[frozenset(conv(*x) for x in q) for q in H]
   for q in v:
    if {(a) for o,a in q}=={0,1}:
     lo=tuple(map(min,zip(*(o for o,a in q))))
     yield frozenset(frozenset((tuple(x-y for x,y in zip(o,lo)),a) for o,a in r) for r in v)
def rel(i,j):
 (o,a),(z,b)=i,j
 l=[0,1,2,3]; l[0],l[b]=b,0
 return tuple(o[k]-z[k] for k in l),l[a]
def abslink(i,j):
 (o,a),(z,b)=i,j
 l=[0,1,2,3]; l[0],l[b]=b,0
 return tuple(o[l[k]]+z[k] for k in range(4)),l[a]
def check(k):
 Q=list(families([p]))[k-1]
 print('fixed-face families',len(Q))
 reps=[]
 for H in sorted(Q,key=flat):
  if H in Q:
   reps.append(H)
   for K in orbit(H):Q.discard(K)
 assert not Q
 print('shapes',len(reps),sorted(Counter(sig(H) for H in reps).items()))
 L=list(families(faces(e)))[:k]
 print('incident on e',list(map(len,L)))
 D=defaultdict(set)
 for HH in L:
  for K in HH:
   for i in union(K):
    D[i].add(K)
 print('index',len(D))
 covers,fail,inside=Counter(),Counter(),Counter()
 total=0
 missing=[]
 for n,H in enumerate(reps):
  A=union(H)
  O=odd(H)
  deg=Counter(i for q in H for i in q)
  def mark(K,I):
   m=Counter(i for q in K for i in q)
   gap=(O^odd(K))&I
   t=min(gap,key=lambda i:(m[i]-deg[i],i))
   deg[t]=max(deg[t],m[t])
  assert all(any(all(i not in r for r in H-{q}) for i in q) for q in H)
  anchor=min(A)
  for KL in set.intersection(*sorted([D[rel(i,anchor)] for i in A],key=len)):
   K=frozenset(frozenset(abslink(x,anchor) for x in r) for r in KL)
   if K==H:continue
   assert A<=union(K)
   mismatch=(O^odd(K))&A
   inside[len(union(K)-A),len(mismatch)]+=1
   assert mismatch
   mark(K,A)
  J=set().union(*(star(i) for i in A))-A
  for j in sorted(J):
   I=A-star(j)
   assert I
   allr=[D[rel(i,j)] for i in I]
   candidates=sorted(set.intersection(*sorted(allr,key=len)),key=flat)
   total+=sum(map(len,L))
   for KL in candidates:
    K=frozenset(frozenset(abslink(x,j) for x in r) for r in KL)
    B=union(K)
    assert j in B and I<=B
    bad=len((O^odd(K))&I)
    covers[len(K),len(A),len(B),bad]+=1
    mark(K,I)
    if not bad:
     fail[n,len(K),len(A),len(B)]+=1
     missing.append((n,H,K,j))
  assert sum(deg.values())==4*k
  print('budget',n,sum(deg.values()))
 print('direct rival coverings (extra links,mismatches)',inside)
 print('total',total,'covers',sum(covers.values()),sorted(covers.items()))
 print('unresolved',sum(fail.values()),sorted(fail.items()))
 assert not fail
 if k!=4:return
 assert len(reps)==95 and len(L[-1])==53928
 assert total==541357452 and sum(covers.values())==197
 assert inside=={(1,5):2,(0,8):2,(1,6):1}
 assert 58*8**5>32*9**5
 print('integer J coefficient',-(-(13*58*19*53928**2)//121))
 print('radius four ball bound',1+18*sum(17**j for j in range(4)))
 for n,H,K,j in missing[:3]:
  print('example',n,flat(H),flat(K),j)

for k in (2,3,4):check(k)

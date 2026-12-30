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
def reps(k):
 Q=list(families([p]))[-1]
 assert len(Q)==11132
 if k==5:
  Q={H|{s} for H in Q for s in set().union(*(near(t) for t in H))-H}
 hist=Counter(len(union(H)) for H in Q)
 print("rooted at a face", len(Q),sorted(hist.items()),"rooted at link",sum(i*n*6 for i,n in hist.items())//20,flush=True)
 while Q:
  H=Q.pop()
  for K in orbit(H):Q.discard(K)
  yield H

def incidence(H):
 return Counter(i for r in H for i in r)
def covers(H,N,k,req=None):
 # Search sets of <=k different faces meeting all multiplicity lower bounds
 # outside N. Select one face through an unsatisfied link at a time.
 if req is None:req={i:m for i,m in incidence(H).items() if i not in N}
 # suppress impossible candidates by summing maximal coverage
 hit=defaultdict(int)
 for i in req:
  for f in faces(i):hit[f]+=1
 if sum(sorted(hit.values(),reverse=True)[:k])<sum(req.values()):return
 def go(rem,slots,K):
  if not rem:
   yield K;return
  need=sum(rem.values())
  if not slots or need>4*slots:return
  i=max(rem,key=rem.get)
  for f in faces(i):
   if f in K or hit[f]<need-4*(slots-1):continue
   rr=rem.copy()
   for l in f:
    if l in rr:
     rr[l]-=1
     if rr[l]==0:del rr[l]
   if sum(rr.values())<=4*(slots-1):
    yield from go(rr,slots-1,K|{f})
 yield from go(req,k,frozenset())
def check():
 hs=list(reps(5));print("shapes",len(hs),flush=True)
 stats=Counter()
 ex=[]
 for H in hs:
  A=union(H)
  assert set(covers(H,set(),5))=={H}
  J=set().union(*(star(i) for i in A))-A
  for j in J:
   N=star(j)
   deficit=sum(len(f&N) for f in H)
   stats[deficit]+=1
   if deficit<5:continue
   for K in set(covers(H,N,4)):
    ex.append((H,j,K))
 print(stats,"unfinished",len(ex),flush=True)
 for H,j,K in ex[:2]:print(flat(H),j,flat(K))
def examples():
 def conn(H):
  V={next(iter(H))}
  while True:
   W=V|{q for q in H if q&union(V)}
   if W==V:return V==H
   V=W
 # Cube minus one face. Identical supports, different parity.
 C=frozenset(face(shift(e[0],c,t),a,b) for a,b,c in [(0,1,2),(0,2,1),(1,2,0)] for t in (0,1))
 H=C-{p}
 K=C-{face(e[0],0,2)}
 assert conn(H) and conn(K) and union(H)==union(K) and odd(H)!=odd(K)
 print("five-face cube collision, parity difference",len(odd(H)^odd(K)))
 def pair(a,b):
  c,d=sorted(set(range(4))-{a,b})
  return frozenset(face(shift(shift(e[0],c,t),d,u),a,b) for t,u in product((0,1),repeat=2))
 H=pair(0,1)|pair(2,3)
 K=pair(0,2)|pair(1,3)
 assert H!=K and incidence(H)==incidence(K)
 B=pair(0,3)|pair(1,2)
 for n in range(1,9):
  for b in combinations(B,n):
   S=H|set(b); T=K|set(b)
   if conn(S) and conn(T):
    assert S!=T and incidence(S)==incidence(T)
    print("connected incidence collision",len(S),"extra squares",flat(b));return
 raise AssertionError
if __name__=='__main__':examples();check()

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
def typ(p,q,r):
 if p&q&r:return "star"
 return {10:"path",9:"corner"}[len(p|q|r)]
@lru_cache(500)
def triples(e):
 return {p|q|r:typ(p,q,r) for p in faces(e) for q in near(p) for r in (near(p)|near(q))-{p,q}}
origin=(0,)*4
e=(origin,0)
p=face(origin,0,1)
def canonical(A):
 def rep(perm,sign):
  def conv(o,a):
   return tuple(sign[i]*o[perm[i]]-(perm[i]==a and sign[i]<0) for i in range(4)),perm.index(a)
  v=[conv(*x) for x in A]
  lo=tuple(map(min,zip(*(o for o,a in v))))
  return tuple(sorted((tuple(x-y for x,y in zip(o,lo)),a) for o,a in v))
 return min(rep(perm,sign) for perm in permutations(range(4)) for sign in product((-1,1),repeat=4))

def contained(A):
 return frozenset(f for i in A for f in faces(i) if f<=A)
def odd(A):
 a,b,c=contained(A)
 return a^b^c
def check():
 reps={}
 for q,r in combinations(sorted(near(p),key=sorted),2):
  A=p|q|r
  assert contained(A)=={p,q,r}
  reps[canonical(A)]=(A,typ(p,q,r))
 kinds=Counter(t for _,t in reps.values())
 link=Counter(triples(e).values())
 assert kinds==dict(path=9,star=2,corner=1)
 assert link==dict(path=2010,star=200,corner=72)
 print('Triple types per link',dict(sorted(link.items())),'shapes',dict(sorted(kinds.items())))
 total=0
 covers=Counter()
 for key in sorted(reps):
  A,t=reps[key]
  J=frozenset().union(*(star(a) for a in A))-A
  assert len(A) in [9,10]
  examples=[]
  for j in sorted(J):
   diff=A-star(j)
   rival=triples(j)
   assert len(rival)==2282
   total+=len(rival)
   for B,s in rival.items():
    if diff<=B:
     mismatch=(odd(A)^odd(B))&diff
     assert mismatch
     covers[t,s,len(mismatch)]+=1
     examples.append((j,sorted(B),min(mismatch)))
  print(t,len(J),'exterior links',len(examples),'coverings, all parity-repaired')
  if examples: print('Example A, (j,B,repair link)',sorted(A),min(examples))
 assert covers=={('path','path',3):4,('corner','path',2):6}
 print('Total',total,'comparisons. Coverings by target/rival/parity mismatch count',sorted(covers.items()))
 print('No surviving coupling. Integer bound',-(-(40*19*2282**2)//81))
if __name__=='__main__': check()

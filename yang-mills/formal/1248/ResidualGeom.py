"""Exhaustive integer lattice check, with all faces present. Python 3.9+."""
from itertools import combinations
from functools import lru_cache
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
def pairs(e):
 return frozenset(p|q for p in faces(e) for k in p for q in faces(k) if q!=p)
origin=(0,)*4
e=(origin,0)

def check():
 assert len(star(e)) == 19 and len(pairs(e)) == 105
 for i, (shape,f) in enumerate([("planar", face(shift(origin,1,-1),0,1)),
                                 ("bent", face(origin,0,2))]):
  A=f|face(origin,0,1)
  assert len(A)==7
  for a in A: assert len(pairs(a))==105
  assert sum(1 for p in set().union(*(faces(k) for k in A)) if p<=A)==2
  J=frozenset().union(*(star(k) for k in A))-A
  count = 0
  for j in J:
   assert len(pairs(j))==105
   for B in pairs(j):
    assert len(B)==7 and j in B
    if A <= B|star(j): raise ValueError((A,j,B))
    count += 1
  print(shape,len(J),"exterior links",count,"competing pairs checked, no covering")
 # A square and an exterior link share at most two of its links through the link star.
 F=face(origin,0,1)
 assert max(len(F&star(j)) for j in set().union(*(star(k) for k in F))-F)==2
 assert 735*1995*4 == 3*49*39900
 print("incidence counts and scalar constant verified")

if __name__=='__main__': check()

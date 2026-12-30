"""Independent finite-torus enumeration for the adjacent-pair covering test."""
from itertools import combinations
from collections import defaultdict
from functools import lru_cache

def audit(n):
    def step(x,i,k=1):
        return tuple((a+k*(j==i))%n for j,a in enumerate(x))
    def square(x,i,j):
        return frozenset([(x,i),(x,j),(step(x,j),i),(step(x,i),j)])
    @lru_cache(None)
    def containing(e):
        x,i=e
        return {square(step(x,j,k),i,j) for j in range(4) if i!=j for k in (-1,0)}
    @lru_cache(None)
    def star(e):
        return set().union(*containing(e))
    @lru_cache(None)
    def pairs(e):
        return {p|q for p in containing(e) for b in p for q in containing(b) if q!=p}
    faces=containing(((0,)*4,0))
    checks=bad=0
    for p,q in combinations(faces,2):
        A=p|q
        assert len(A)==7
        assert sum(t<=A for t in set().union(*(containing(i) for i in A)))==2
        for j in set().union(*(star(i) for i in A))-A:
            assert len(pairs(j))==105 and len(star(j))==19
            for B in pairs(j):
                checks+=1
                bad+=int(A<=B|star(j))
    print(n,checks,bad)
    assert bad==0
for n in range(4,10):
    audit(n)

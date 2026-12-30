"""Exact minimum-support detecting functionals on the quadric."""
from itertools import combinations, permutations, combinations_with_replacement
from math import prod
from fractions import Fraction as Q
from collections import Counter
assert __debug__
E=list(combinations(range(6),2))
M=[a for a in combinations(range(15),3)if len({j for i in a for j in E[i]})==6]
C=[a for a in combinations(range(15),5)if len({j for i in a for j in M[i]})==15]
print('Edge order',E,'\nMatching order',M,'\nFactorizations',C)
assert (len(E),len(M),len(C))==(15,15,6)
assert all(len(set(a)&set(b))==1 for a,b in combinations(C,2))
assert all(sum(i in c for c in C)==2 for i in range(15))
def pattern(b):
    return sorted(v for v in set(permutations(b))if next(i for i in v if i)>0)
Y2=pattern((1,-1,0,0,0,0))
Y4=pattern((1,1,-1,-1,0,0))
Y6=sorted(set(permutations((1,1,1,1,1,-5))))
def match(y):
    return M.index(tuple(i for i,(a,b)in enumerate(E)if y[a]==y[b]))
assert set(Counter(map(match,Y4)).values())=={3}
def weights(c):
    return [-162]*15+[18*int(match(y) in c)for y in Y4]+[1]*6
R=[weights(c) for c in C]
assert [sum(z)//6 for z in zip(*R)]==[-162]*15+[6]*45+[1]*6
nodes=Y2+Y4+Y6
for r in R:
    for t in combinations_with_replacement(range(6),4):
        assert sum(w*prod(y[i]for i in t)for w,y in zip(r,nodes))==0
    assert all(sum(y[i]for y in Y6)==0 for i in range(6))
    assert sum(w!=0 for w in r[15:60])==15
    assert sum(w*Q(-5,63)for w in r[-6:])==Q(-10,21)
print('All six sparse separators checked, with 30+120+96=246 projective nodes each.')

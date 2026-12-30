"""Exact finite-channel checks. Run from any directory with Python 3."""
from fractions import Fraction as F
from itertools import product
def tv(rows):
    return max(sum(abs(a-b) for a,b in zip(x,y))/2 for x in rows for y in rows)
def norm(row):
    return [F(x,sum(row)) for x in row]
def compose(a,b):
    return [[sum(t*u for t,u in zip(row,col)) for col in zip(*b)] for row in a]
def check(weights,L):
    forward=list(map(norm, weights))
    reverse=list(map(norm,zip(*weights)))
    lim=F(L-1,L+1)
    for rows in (forward,reverse):
        assert tv(rows)<=lim
        for x,y in product(rows,repeat=2):
            ratios=[a/b for a,b in zip(x,y)]
            assert max(ratios)<=L**2*min(ratios)
    assert tv(compose(forward,reverse))<=lim**2
for L in range(1,10):
    check([[L,1],[1,L]],L)
    assert tv([[F(L,L+1),F(1,L+1)],[F(1,L+1),F(L,L+1)]])==F(L-1,L+1)
print('9 binary extremizers')
count=0
for s in range(2,5):
    z=list(product((0,1),repeat=s))
    for syndrome in range(2):
        fiber=[x for x in z if sum(x)%2==syndrome]
        d=max(sum(a!=b for a,b in zip(x,y)) for x,y in product(fiber,repeat=2))
        for b in range(2,5):
            weights=[[(i+1)*(j+3)*b**sum(a==c for a,c in zip(x,y)) for j,y in enumerate(z)] for i,x in enumerate(fiber)]
            check(weights,b**d)
            count+=1
print(count,'parity-conditioned channels with nonuniform weights')

from fractions import Fraction as F
from itertools import product,combinations
from collections import Counter
from math import sqrt,acosh,atanh
for L in (4,6,8):
    rows=Counter()
    pairs=Counter()
    costs=Counter()
    for x in product(range(L),repeat=3):
        def shift(i): return tuple((v+(j==i))%L for j,v in enumerate(x))
        for i,j in combinations(range(3),2):
            face=[(x,i),(shift(j),i),(x,j),(shift(i),j)]
            assert len({(d,(sum(y)-y[d])%2) for y,d in face})==4
            for a in face:
                for b in face:
                    if a==b: continue
                    rows[a]+=1
                    pairs[a,b]+=1
                    for c in face:
                        if c!=a and c!=b: costs[a,c]+=1
    assert len(rows)==3*L**3 and set(rows.values())=={12}
    assert set(pairs.values())=={1} and set(costs.values())=={2}
    print(L,len(rows),len(pairs))
def cost(b):
    t=6*b
    k=t/(4+t*t/(6+t*t/8))
    m=k*k+(1-k*k)*b/4
    return 2*b+12*b*m+8*b*b/(1-b*F(289,1000))
assert F(289,1000)**2>F(1,12)
for i in range(1,355):
    b=F(i,1000)
    assert cost(b)<3
    if i in (200,300,350,354):
        g=1-cost(b)/3
        print(float(b),float(cost(b)),float(g),acosh(6/(6-float(g))),2*atanh(sqrt(float(g)/(6*(1+2*float(b)/sqrt(12))))))
for i in range(1,101):
    s=F(i,i+1)
    for n in range(1,11):
        assert sum((-s)**abs(a-b) for a in range(n) for b in range(n))==n*(1-s)/(1+s)+2*s*(1-(-s)**n)/(1+s)**2
print('1000 alternating sums')

from itertools import product,combinations
from collections import Counter
from fractions import Fraction as F
from math import sqrt,cos,sin,pi,prod,acosh,log
for L in [4,6,8]:
    cnt=Counter()
    def col(x,i): return i,(sum(x)-x[i])%2
    for x in product(range(L),repeat=4):
        def shift(i): return tuple((a+(i==j))%L for j,a in enumerate(x))
        for i,j in combinations(range(4),2):
            p=[(x,i),(x,j),(shift(i),j),(shift(j),i)]
            assert len(set(col(*e) for e in p))==4
            for e in p:
                for h in p:
                    if h!=e: cnt[e,col(*h)]+=1
    assert len(cnt)==4*L**4*7
    assert all(v==(6 if e[1]==c[0] else 2) for (e,c),v in cnt.items())
    print('period',L,'checked links',4*L**4)
for n in range(1,101):
    s=F(n,n+1)
    assert (1-s*s)/(1+s*s)*(1-s)/(1+s)==1-2*s/(1+s*s)
    for N in range(1,11):
        direct=sum(s**abs(i-j) for i in range(N) for j in range(N))
        assert direct==N*(1+s)/(1-s)-2*s*(1-s**N)/(1-s)**2
print('1000 exact temporal sums')
C=2+sqrt(3)
for n in range(1,501):
    t=[n/500*cos((i+.5)*pi/6) for i in range(6)]
    gamma=3-abs(sum(complex(cos(2*x),sin(2*x)) for x in t))/2
    D=1-prod(cos(x-y)**2 for x,y in zip(t,t[1:]))
    assert gamma/(C+(1+C/6)*gamma)-1e-12<=D<=4*gamma+1e-12
print('500 planar sweeps')
for beta in [0.1,0.15,0.19]:
    g=1-3*sqrt(3)*beta
    print(beta,g,g/(C+(1+C/6)*g),acosh(6/(6-g)))

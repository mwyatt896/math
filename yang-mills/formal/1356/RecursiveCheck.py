"""Exact finite torus cycle calculations and rational operator tail budgets."""
import itertools, math, fractions
F=fractions.Fraction
for L in range(3,8):
    vertices=list(itertools.product(range(L),repeat=3)); I={x:i for i,x in enumerate(vertices)}
    def e(x,a):return 1<<(3*I[x]+a)
    def shift(x,a):return tuple((y+(i==a))%L for i,y in enumerate(x))
    pivots={}
    def add(k):
        while k:
            p=k.bit_length()-1
            if p not in pivots:
                pivots[p]=k
                return True
            k^=pivots[p]
        return False
    for x in vertices:
        for a,b in itertools.combinations(range(3),2):
            add(e(x,a)^e(shift(x,a),b)^e(shift(x,b),a)^e(x,b))
    V=L**3; E=3*V
    assert len(pivots)==E-V+1-3
    for a in range(3):
        assert add(sum(e(tuple(j*(i==a) for i in range(3)),a) for j in range(L)))
    assert len(pivots)==E-V+1
    print('L',L,'face rank',len(pivots)-3,'with windings',len(pivots))
    for beta in (1,3,8):
        n=beta+1
        while True:
            bound=E*F(beta**n,math.factorial(n))*F(n+1,n+1-beta)
            if bound<=F(1,100):break
            n+=1
        print('beta',beta,'max per-link degree',n-1,'bound',bound)

"""Exact checks for the pairwise-audit example. Python 3.10+, no dependencies."""
from fractions import Fraction as Q
from itertools import combinations, product
from collections import defaultdict,Counter
from functools import lru_cache

def require(test):
    if not test:
        raise ValueError("invalid certificate")

def endpoint(m,triple_allowed):
    # Generate the laws directly. Every allowed pair of locations must be uniform.
    weights = (1-Q(1,m),0,Q(1,m)) if triple_allowed else (1-Q(3,m),Q(3,m),0)
    counts = (m*(m-1)*(m-2),3*m*(m-1),m)
    mass = [p/n for p,n in zip(weights,counts)]
    return {xyz:mass[3-len(set(xyz))] for xyz in product(range(m),repeat=3)
            if mass[3-len(set(xyz))]}

def check_pairs(law,m):
    for i,j in combinations(range(3),2):
        pair=Counter()
        for xyz,p in law.items(): pair[xyz[i],xyz[j]]+=p
        require(len(pair)==m*m and set(pair.values())=={Q(1,m*m)})

def predicted(m,triple_allowed):
    return Q((m-1)*(m+2),2*m*m) if triple_allowed else Q(3,m)

def solve(m,law):
    # Enumerate the uniform prior. Minimize the total weighted cost within each
    # observed triple by trying every informative coordinate as the next test.
    cells=defaultdict(dict)
    for x in range(1<<m):
        for indices,mass in law.items():
            observations=tuple(x^(1<<i) for i in indices)
            cells[observations][x]=mass/(1<<m)
    @lru_cache(None)
    def opt(states):
        if len(states)<=1: return Q(0)
        weight=sum(p for x,p in states)
        def test(i):
            return frozenset(s for s in states if (s[0]>>i)&1)
        return weight+min(opt(left)+opt(states-left) for i in range(m)
                          if 0<len(left:=test(i))<len(states))
    return sum(opt(frozenset(c.items())) for c in cells.values())
for m in [4,5,6,7,42]:
    for triple_allowed in [False,True]:
        law=endpoint(m,triple_allowed)
        check_pairs(law,m)
        if m<=7: require(solve(m,law)==predicted(m,triple_allowed))
    first,second=predicted(m,False),predicted(m,True)
    print(m, 'facts. All pair laws checked.', 'Optimal costs checked by DP.' if m<=7 else 'Costs from theorem.',
          first,second,'second / first',second/first)

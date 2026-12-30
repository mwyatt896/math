"""Exact toric support and symmetric orbit span tests. Python 3.11+, stdlib."""
from itertools import combinations_with_replacement, combinations
from collections import Counter
from fractions import Fraction
from math import factorial, prod

assert __debug__


def support(p, n):
    for e in combinations_with_replacement(range(p+n), 6):
        if e[0]:
            continue
        if sum(max(sum(e)-p+n-6*x, 0) for x in e) < 6*n:
            yield e


def direct(p, n):
    # Check all ray inequalities (the smallest k entries minimize the sum).
    for e in combinations_with_replacement(range(p+n), 6):
        if e[0]:
            continue
        if all(6*sum(e[:k]) - k*sum(e) + k*p + (6-k)*n > 0
               for k in range(1, 6)):
            yield e


def orbit(e):
    m = min(e)
    return tuple(sorted(a-m for a in e))


def multiply(A, B):
    out = Counter()
    for a, c in A.items():
        for b, d in B.items():
            out[tuple(x+y for x, y in zip(a, b))] += c*d
    return out


def power(k):
    if k in ('e3','e2'):
        return Counter(tuple(int(j in I) for j in range(6))
                       for I in combinations(range(6),int(k[1])))
    return Counter(tuple(k*int(i == j) for j in range(6)) for i in range(6))


def expand(degrees):
    P = {(0,)*6: 1}
    for k in degrees:
        P = multiply(P, power(k))
    out = Counter()
    for a, c in P.items():
        out[orbit(a)] += c
    # Orbit totals differ from coefficients by a nonzero diagonal matrix.
    return out


def rank(rows):
    R = [[Fraction(x) for x in row] for row in rows]
    i = 0
    for j in range(len(R[0])):
        for s in range(i, len(R)):
            if R[s][j]:
                R[s], R[i] = R[i], R[s]
                break
        else:
            continue
        for s in range(i+1, len(R)):
            m = R[s][j]/R[i][j]
            R[s] = [x-m*y for x, y in zip(R[s], R[i])]
        i += 1
    return i


def check(p, n, powers):
    basis = list(support(p, n))
    assert basis == list(direct(p,n))
    num = sum(factorial(6) // prod(factorial(v) for v in Counter(e).values()) for e in basis)
    rows = []
    for deg in powers:
        coeff = expand(deg)
        assert coeff.keys() <= set(basis), (deg, coeff.keys()-set(basis))
        rows.append([coeff[x] for x in basis])
    r = rank(rows)
    assert r == len(basis) == len(rows)
    print('P,N =',p,n,'monomials =',num,'orbits = rank =',r)


linear = [(),(1,),(2,),(1,1),(-1,),(1,-1)]
check(2,1,linear)
check(1,2,[tuple(-x for x in t) for t in linear])
check(2,2,[(),(1,),(1,1),(2,),('e3',),(-1,),(-1,-1),(-2,),
           (1,-1,-1),(1,-1),(2,-1),(1,1,-1),(1,-2)])
check(1,4,[(),(-1,),(-1,-1),(-2,),(-1,-1,-1),(-1,-2),(-3,),
           (-1,-1,-1,-1),(-1,-1,-2),(-2,-2),(-1,-3),(-4,),
           (1,),(1,-1),(1,-2),(1,-3),(1,-1,-1),(1,-1,-2),(-1,'e2'),(1,'e3')])

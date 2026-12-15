"""Finite tests for interpolation, the two-coordinate reduction and the ring bound.
Use Python 3.9+ from this directory. All arithmetic is exact.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from math import prod
from sign_bias import (PINS, F, T, phase_lift, cubicize, check_cubic,
                       valid, planted, connected)
if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def lagrange(xs, m):
    """Return the linear weights for coefficient m."""
    result = []
    for x in xs:
        f = [1]
        q = 1
        for z in xs:
            if x == z:
                continue
            q *= x-z
            g = [0]*(len(f)+1)
            for i,v in enumerate(f):
                g[i] -= z*v
                g[i+1] += v
            f = g
        result.append(Q(f[m],q))
    return result


def check_interpolation():
    # Check the two successive coefficient transformations for graphs with
    # 1 to 3 vertices. At the inner layer enumerate the multiplicity of each
    # occupied group of left vertices. Every free edge copy on the right
    # then has two choices, conditional on those left selections.
    total = 0
    for h in range(1,4):
        full = list(combinations(range(h),2))
        for mask in range(1<<len(full)):
            E = [edge for j,edge in enumerate(full) if mask>>j & 1]
            direct = [0]*(h+1)
            for t in product((0,1),repeat=h):
                if all(t[i]+t[j] <= 1 for i,j in E):
                    direct[sum(t)] += 1
            outer = [(1<<a)-1 for a in range(1,h+2)]
            recovered = []
            for a in range(1,h+2):
                # left groups have size a. If r_i are counts of unselected
                # copies, the number of uncovered edges is sum r_i*r_j.
                from math import comb
                terms = [(prod(comb(a,k) for k in r),sum(r[i]*r[j] for i,j in E))
                         for r in product(range(a+1),repeat=h)]
                xs = [1<<b for b in range(1,len(E)*a*a+2)]
                values = [sum(weight*x**d for weight,d in terms) for x in xs]
                recovered.append(sum(c*v for c,v in zip(lagrange(xs,0),values)))
            for m,y in enumerate(direct):
                assert y == sum(c*v for c,v in zip(lagrange(outer,m),recovered))
                total += 1
    print("Double interpolation: recovered",total,"independence polynomial coefficients.")


def check_two():
    examples = [PINS+[(F,2,3)], PINS, PINS+[(F,4,5)], PINS+[(4,5,6),(F,4,7)]]
    for source in examples:
        logical, words, phases, count = phase_lift(source)
        rows, owner = cubicize(logical)
        i,j = [owner.index(3*T+t) for t in (0,1)]
        assert all(not (w[owner[i]] and w[owner[j]]) for w in phases)
        cost = []
        for w in words:
            x = tuple(w[jj] for jj in owner)
            assert valid(rows,x)
            cost.append(len(x)-sum(x)+2-x[i]-x[j])
        assert min(cost)==2*len(rows)//3+int(count==0)
    print("The two marked slots detect existence on four source systems.")


def check_rings():
    for d in range(3,7):
        rows = [((j+t)%d,d+2*j,d+2*j+1) for j in range(d) for t in range(3)]
        check_cubic(rows)
        witnesses = [(1,)*d+(0,0)*d,(0,)*d+(0,1)*d,(0,)*d+(1,0)*d]
        assert all(valid(rows,w) for w in witnesses)
        assert all(sum(t)==1 for t in zip(*witnesses))
        counts = [0,0]
        for w in product((0,1),repeat=3*d):
            if valid(rows,w):
                counts[w[0]] += 1
        assert counts==[2**d,1]
    print("Sharp constant-estimator examples verified by enumeration for d = 3, 4, 5, 6.")


if __name__ == "__main__":
    check_interpolation()
    check_two()
    check_rings()

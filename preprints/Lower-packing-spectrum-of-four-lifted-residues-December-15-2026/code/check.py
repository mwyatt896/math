#!/usr/bin/env python3
"""Exact finite checks for the four-lift packing paper. Python 3.10+, no packages."""
from argparse import ArgumentParser
from collections import Counter
from itertools import combinations, combinations_with_replacement, permutations, product
from math import isqrt

if not __debug__:
    raise RuntimeError("This program requires assertions. Run without -O.")

U = (-1, 4, 3, 2)
V = (-1, 3, -4, 2)
SIGNED = sorted(tuple(a*b for a, b in zip(p, s))
                for p in permutations(range(1, 5)) for s in product((-1, 1), repeat=4))


def primes(lo, hi):
    return [r for r in range(lo, hi+1) if all(r % j for j in range(2, isqrt(r)+1))]


def tile(r, ell):
    m = 6*r
    p = (0, 2*r+6, 3*r+6, 5*r)
    h = {6, 2*r, 3*r, (5*r+6) % m}
    result = (set(range(m)) - h) | {b+m*l for b, l in zip(p, ell)}
    assert len(result) == m
    return result


def legal(A, T, centers):
    """Exact injectivity of all template positions at all centers modulo T."""
    return T > 0 and len({(c+x) % T for c in centers for x in A}) == len(centers)*len(A)


def plane(d):
    return ([(x, 0) for x in range(6)],
            [(x, 0) for x in (0, 1, 4, 5)] + [(0, d[0]), (5, d[3])],
            [(x, 0) for x in (1, 2, 3, 4)] + [(2, d[1]), (3, d[2])])


def fibers(d, k):
    return [[x+6*k*y for x, y in f] for f in plane(d)]


# A four-digit key is a normalized d modulo 5. The origin is implicit.
TORUS = {
    "1123 1133 1221 1231 1234 1243 1321 1331 1343": [(2, 1), (4, 2), (6, 3)],
    "1122 1312 1313 1342 1422 1423":                [(2, 3), (4, 1), (6, 4)],
    "1132 1242":                                    [(2, 1), (4, 3), (6, 4)],
    "1212 1432":                                    [(2, 4), (4, 3), (6, 2)],
    "1213 1433":                                    [(2, 2), (4, 1), (6, 3)],
    "1224 1324 1334":                               [(1, 1), (3, 2), (4, 3)],
}


def large():
    table = {key: [(0, 0)]+w for keys, w in TORUS.items() for key in keys.split()}
    seen = set()
    assert len(table) == 24 and len(set(SIGNED)) == 384
    for d in SIGNED:
        key = ''.join(str((x * pow(d[0], -1, 5)) % 5) for x in d)
        seen.add(key)
        centers = [(i, (j*d[0]) % 5) for i, j in table[key]]
        for f in plane(d):
            assert len({((x+i) % 10, (y+j) % 5) for x, y in f for i, j in centers}) == 24
        for k in range(7, 12):
            C = [x+6*k*j for i, j in centers for x in range(i, 6*k-5, 10)]
            assert 9*len(C) >= 4*5*k
            for f in fibers(d, k):
                assert legal(f, 30*k, C)
            # Independent physical controls include the wrapped deletion at r = 5.
            if k == 7:
                for r in (5, 11):
                    assert legal(tile(r, [k*x for x in d]), 30*k*r, [c*r for c in C])
    assert seen == set(table)
    print("10 x 5 torus: 24 normalized patterns, 384 signed permutations, 768 physical checks")


def find_period(fib):
    """Look for a witness, never use failure of the search as an upper bound."""
    differences = {abs(a-b) for f in fib for a, b in combinations(f, 2)}
    for n in (1, 2, 3):
        for L in range(6*n, 27*n//2+1):
            bad = {s*x % L for x in differences for s in (-1, 1)}
            if 0 in bad:
                continue
            for xs in combinations(range(6, L-5), n-1):
                C = (0,)+xs
                if any((a-b) % L in bad for a, b in combinations(C, 2)):
                    continue
                assert 9*6*n >= 4*L and all(legal(f, L, C) for f in fib)
                return L, C
    return None


def small():
    residual = set()
    for k in range(1, 7):
        count = Counter()
        for d in SIGNED:
            out = find_period(fibers(d, k))
            if out is None:
                residual.add((d, k))
                count[0] += 1
            else:
                count[len(out[1])] += 1
        print(f"k={k}, witnesses with 1,2,3 centers and residual: "
              f"{[count[i] for i in (1, 2, 3, 0)]}")
    assert residual == {(d, 1) for d in {U, V} | set(AFFINE)}


# T = jr + b. If a second center is used, its location is ar + e.
AFFINE = {
    (-4, -1, -2, -3): (11, -6),
    (-4,  1, -2,  3): (12, -6),
    (-4,  2, -1,  3): (23,  1,  8, 0),
    (-4,  2,  1, -3): (11,  6),
    (-3,  1, -2,  4): (26,  0,  8, 7),
    (-3,  2, -1,  4): (27,  0, 11, 6),
    (-2, -3, -4,  1): (12, -3),
    (-2,  3, -4,  1): (12, -3),
    (-2,  4, -3,  1): (23,  6, 11, 7),
    (-2,  4,  3,  1): (19,  6,  8, 0),
    (-1, -3, -4,  2): (27, -6,  8, 0),
    (-1, -2, -3, -4): (13, -6),
    (-1,  3,  2, -4): (13,  6),
    (-1,  4, -3,  2): (27, -6,  9, 0),
    ( 1, -4,  3, -2): ( 7,  6),
    ( 1, -3,  4, -2): (21,  0,  6, 7),
    ( 2, -4,  3, -1): (21,  7,  9, 0),
    ( 2, -3,  4, -1): (12,  3),
    ( 3, -1, -2,  4): (11, -6),
    ( 3,  2,  1,  4): (11,  6),
    ( 4, -2, -3,  1): (13, -6),
    ( 4,  3,  2,  1): (12,  6),
}

def repair(r, A):
    """Only needed for small primes. Brute force directly on physical residues."""
    for n in (1, 2):
        for T in range(6*r*n, 27*r*n//2+1):
            s = {x % T for x in A}
            if len(s) != len(A):
                continue
            if n == 1:
                return T, [0]
            bad = {(x-y) % T for x in s for y in s}
            for c in range(1, T//2+1):
                if c not in bad:
                    return T, [0, c]
    raise AssertionError((r, A))


def residual(show_repairs=False):
    total = 0
    fixed = Counter()
    assert len(AFFINE) == 22
    for d, (j, b, *term) in AFFINE.items():
        assert 7 <= j <= 27 and abs(b) <= 7
        assert not term or (0 <= term[0] <= 11 and abs(term[1]) <= 7)
        for r in primes(5, 101):
            A = tile(r, d)
            T, C = j*r+b, [0]+([term[0]*r+term[1]] if term else [])
            if r == 101:
                assert all(y-x >= 6*r for x, y in zip(C, C[1:]+[T]))
                assert 54*len(C) >= 4*j
            if not legal(A, T, C) or 54*r*len(C) < 4*T:
                assert r < 101
                T, C = repair(r, A)
                if show_repairs:
                    print(f"Repair r={r}, layers={d}, period={T}, centers={C}")
                fixed[r] += 1
            assert legal(A, T, C) and 54*r*len(C) >= 4*T
            total += 1
    assert total == 528 and fixed == {5: 15, 7: 10, 11: 8, 13: 3, 17: 1, 19: 1, 23: 1}
    print(f"Affine schedules: {total} prime-pattern pairs through 101, {sum(fixed.values())} replacements")
    print("Replacements by prime:", sorted(fixed.items()))
    for r, T, C in [(5, 171, [0, 31, 101]), (7, 237, [0, 41, 139])]:
        assert legal(tile(r, U), T, C) and 54*r*len(C) >= 4*T


def pairs(A, bound):
    """All unordered pairs u,v with u,v,u+v legal and u+v <= bound."""
    D = {abs(a-b) for a, b in combinations(A, 2)}
    G = sorted(set(range(1, bound+1)) - D)
    return [(u, v) for u, v in combinations_with_replacement(G, 2)
            if u+v <= bound and u+v not in D]


def exact_cases():
    for r in primes(11, 101):
        A = tile(r, U)
        assert pairs(A, 29*r-1) == [(9*r, 19*r+6), (14*r, 14*r)]
        assert legal(A, 14*r, [0])
        assert legal(A, 28*r+6, [0, 9*r])
    for r in primes(5, 101):
        A = tile(r, V)
        if r == 5:
            T, allowed = 131, [(31, 100), (40, 91)]
        elif r in (7, 11, 13):
            T, allowed = 27*r+6, [(6*r+6, 21*r), (9*r, 18*r+6)]
        elif r == 17:
            T, allowed = 455, [(108, 347)]
        else:
            T, allowed = 27*r-6, [(6*r+6, 21*r-12)]
        obs = pairs(A, T)
        if r < 19:
            assert obs == allowed
        assert obs and min(a+b for a, b in obs) == T
        for u, v in allowed:
            assert u+v == T and legal(A, T, [0, u])
    print("U and V gap bounds and disjoint periodic schedules checked through prime 101")


def earliest_start():
    """Reproduce the scheduling example. After steps 2 and 4 the decision state agrees."""
    for d, T in ((U, 331), (V, 303)):
        A = tile(11, d)
        bad = {abs(a-b) for a, b in combinations(A, 2)}
        centers = [0]
        for _ in range(4):
            c = centers[-1]+1
            while any(c-t in bad for t in centers):
                c += 1
            centers.append(c)
        assert centers == [0, 72, T, T+72, 2*T]
        def state(i):
            return {centers[i]-t for t in centers[:i+1] if centers[i]-t <= max(bad)}
        assert state(2) == state(4) and legal(A, T, [0, 72])
    print("Earliest-start schedules at r=11: both periods verified")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--repairs", action="store_true", help="Print each replacement period and its centers.")
    args = parser.parse_args()
    large()
    small()
    residual(args.repairs)
    exact_cases()
    earliest_start()
    print("All finite checks passed.")


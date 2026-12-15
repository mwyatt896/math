"""Finite tests of the new rational threshold argument.

Use python3 -B rational_thresholds.py in this directory. Graph counts are
evaluated exactly by summing over all left supports. No random sampling.
"""
from fractions import Fraction
from itertools import product
from math import gcd
from sign_graphs import ONE, disjoint, sum_poset, down, ideals

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def number(n):
    """A poset with n ideals, by binary doubling and incrementing."""
    assert n >= 1
    p = ()
    for bit in bin(n)[3:]:
        p = disjoint(p, ONE)
        if bit == '1':
            p = sum_poset(p, ())
    assert len(ideals(p)) == n
    return p


def vertex(P, Q, c, b):
    A, B = len(ideals(P)), len(ideals(Q))
    assert A != B and 0 < 2*c < b
    bottom = disjoint(P, number(b-2*c))
    top = disjoint(Q, number(2*c))
    R = sum_poset(bottom, top)
    h, s = len(R), len(bottom)
    k = 2*h + 2*(b-1).bit_length() + 4
    W = 2**k-1
    assert W > b*b*(2**h) + b*(4**h) + 2*b
    Z, M = 0, 0
    # When the chosen left groups are L, each remaining right group
    # independently contributes all 2^k subsets if no adjacent group is in L.
    for left in range(1 << h):
        d = bin(left).count('1')
        f = h-bin(down(R, left)).count('1')
        ways = W**d << (k*f)
        Z += ways
        if (left >> s) & 1:
            M += (ways//W) << (k-1)
    assert 0 < 2*M <= Z
    sign = b*M-c*Z
    principal = c*(b-2*c)*(B-A)*W**h + b*c*B*W**(h-1)
    assert abs(sign-principal) <= b*4**h*W**(h-1)
    assert (sign > 0) == (B > A) and abs(sign) > 2*b
    return Z, M


def thresholds():
    tests = 0
    ratios = [Fraction(a, b) for b in range(2, 8)
              for a in range(1, b) if gcd(a, b) == 1]
    for a0, b0 in product(range(1, 6), repeat=2):
        if a0 == b0:
            continue
        P, Q = number(a0), number(b0)
        for ratio in ratios:
            a, b = ratio.numerator, ratio.denominator
            if 2*a < b:
                Z, M = vertex(P, Q, a, b)
                C, T = Z, M
            elif 2*a > b:
                Z, M = vertex(Q, P, b-a, b)
                C, T = Z, Z-M
            else:
                Z, M = vertex(Q, P, 1, 3)
                C, T = 3*Z-M, 2*(Z-M)
            assert (b*T-a*C > 0) == (b0 > a0)
            assert (b*(T+1)-a*(C+3) > 0) == (b0 > a0)
            tests += 1
    print(f"Rational comparisons: {tests} tests, {len(ratios)} reduced thresholds.")


def path():
    tests = 0
    possible = list(product((0, 1), (2, 3, 4)))
    for mask in range(1 << len(possible)):
        E = [edge for j, edge in enumerate(possible) if mask >> j & 1]
        def valid(x):
            return all(x[i]+x[j] <= 1 for i, j in E)
        for u in range(5):
            source = [x for x in product((0, 1), repeat=5) if valid(x)]
            Z, M = len(source), sum(x[u] for x in source)
            E.extend([(u, 5), (5, 6)])
            out = [x for x in product((0, 1), repeat=7) if valid(x)]
            S = sum(x[u] == x[5] == 0 for x in out)
            assert (len(out), S) == (3*Z-M, 2*(Z-M))
            assert 2*S-len(out) == Z-3*M
            del E[-2:]
            tests += 1
    print(f"Two-edge path: {tests} marked graphs by direct enumeration.")


if __name__ == '__main__':
    thresholds()
    path()

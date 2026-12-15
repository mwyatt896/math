"""Orbit test described in the manuscript. Run with two row-major matrices.

python3 compare.py 4 15 13 6 2 17 11 8

This implements the proposed criterion. It does not construct a chain of
elementary strong shift equivalences. Trial division and orbit enumeration
are intended for modest integers.
"""
from math import gcd, isqrt
from itertools import product
from collections import deque
import argparse


def normalize(A):
    """Return the larger and smaller eigenvalues and the normal-form label."""
    a, b, c, d = A
    if min(A) <= 0:
        raise ValueError("all four entries must be positive")
    delta = (a - d) ** 2 + 4 * b * c
    root = isqrt(delta)
    if root ** 2 != delta or a * d == b * c:
        raise ValueError("the matrix must have nonzero rational eigenvalues")
    m, t = (a + d + root) // 2, (a + d - root) // 2
    x = gcd(a - t, c)
    u, v = (a - t) // x, c // x
    y = b // u
    assert u * y == b and v * y == d - t
    if t < 0 and min(x, y) < -t:
        raise ValueError("outside the signed sufficient condition on the two factors")
    while u != v:
        # Combine repeated subtractions, retaining both positive coordinates.
        if u > v:
            q = (u - 1) // v
            u, y = u - q * v, y + q * x
        else:
            q = (v - 1) // u
            v, x = v - q * u, x + q * y
        assert u * x + v * y == m - t
    assert u == v == 1 and x + y == m - t
    return m, t, x


def primes(n):
    p = 2
    while p * p <= n:
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        yield n


def test(A, B):
    m, t, x = normalize(A)
    n, u, y = normalize(B)
    if (t < 0) != (u < 0):
        raise ValueError("select two matrices in the same family")
    if (m, t) != (n, u):
        return False, "spectra differ"
    N = m - t
    while gcd(N, t) > 1:
        N //= gcd(N, t)
    info = f"spectrum ({m}, {t}), labels {x}, {y}, modulus {N}"
    if N == 1:
        return True, info
    generators = {-1, *primes(m), *primes(abs(t))}
    todo = deque([x % N])
    factors = {x % N: 1}
    while todo:
        z = todo.popleft()
        if z == y % N:
            return True, f"{info}, multiplier {factors[z]}"
        for g in sorted(generators):
            w = z * g % N
            if w not in factors:
                factors[w] = factors[z] * g % N
                todo.append(w)
    return False, f"{info}, orbit size {len(factors)}"


def check():
    assert test((4, 15, 13, 6), (2, 17, 11, 8))[0]
    assert not test((2, 7, 1, 8), (3, 6, 2, 7))[0]
    count = extended = 0
    for A in product(range(1, 10), repeat=4):
        a, b, c, d = A
        try:
            m, t, x = normalize(A)
        except ValueError:
            continue
        assert m * t == a * d - b * c and m + t == a + d
        B = t + x, m - t - x, x, m - x
        if min(B) == 0:
            assert t < 0 and x in (-t, m)
        else:
            assert normalize(B) == (m, t, x)
        extended += int(t < 0 and a + b != c + d)
        assert test(A, (d, c, b, a))[0]  # vertex permutation
        count += 1
    print("Normal forms and vertex permutations tested", count,
          "including unequal row sums in the signed case", extended)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("entries", nargs=8, type=int)
    args = parser.parse_args()
    try:
        result, details = test(args.entries[:4], args.entries[4:])
    except ValueError as error:
        parser.error(str(error))
    print("ACCEPT" if result else "REJECT", details)

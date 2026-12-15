"""Checks for rectangular boxes with free boundary, over Z/qZ.

The matrices are built over the integers. Every inverse used for coding is
verified to have integral entries *before* reducing modulo q. Python 3.10+.
"""
from fractions import Fraction
from functools import lru_cache
from itertools import product
from random import Random

def eye(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def tr(M):
    return [list(v) for v in zip(*M)]


def mul(A, B):
    C = tr(B)
    assert len(A[0]) == len(B)
    return [[sum(a*b for a, b in zip(row, col)) for col in C] for row in A]


def cols(M, S):
    return [[r[i] for i in S] for r in M]


@lru_cache(None)
def _inv(A):
    n = len(A)
    R = [list(map(Fraction, row)) + v for row, v in zip(A, eye(n))]
    for i in range(n):
        j = next(k for k in range(i, n) if R[k][i])
        R[i], R[j] = R[j], R[i]
        R[i] = [u / R[i][i] for u in R[i]]
        for k in range(n):
            if k != i and R[k][i]:
                R[k] = [v - R[k][i]*u for u, v in zip(R[i], R[k])]
    assert all(u.denominator == 1 for r in R for u in r[n:])
    B = [list(map(int, row[n:])) for row in R]
    assert mul(A, B) == eye(n)
    return B


def inv(M):
    return _inv(tuple(tuple(row) for row in M))


@lru_cache(None)
def cyclic(k, n):
    """Return a matrix with final k columns I and all cyclic bases integral."""
    assert 0 < k <= n
    if n == k:
        return eye(k)
    if n >= 2*k:
        return [a + b for a, b in zip(eye(k), cyclic(k, n-k))]
    r = n-k
    A = cyclic(r, n)
    normal = mul(inv(cols(A, range(r))), A)
    P = cols(normal, range(r, n))
    return [[-u for u in a] + b for a, b in zip(tr(P), eye(k))]


@lru_cache(None)
def band(k, n):
    G = cyclic(k, n)
    H = []
    for i in range(k):
        outside = [j for j in range(n) if not i <= j <= i+n-k]
        row = inv(cols(G, outside+[i]))[-1]
        h = mul([row], G)[0]
        assert h[i] == 1 and abs(h[i+n-k]) == 1
        assert all(h[j] == 0 for j in outside)
        H.append(h)
    # Even for composite q, an integral inverse suffices.
    for i in range(n):
        inv(cols(H, [(i+j) % n for j in range(k)]))
    return H


@lru_cache(None)
def axis(M, L, w):
    """M sites in the eligible interior. Block-diagonal global checks."""
    assert 1 <= L <= M and w > 0
    b = L+w
    H, pivots, blocks = [], [], []
    for start in range(0, M, b):
        n = min(b, M-start)
        k = min(n, L)
        blocks.append((start, n, k, len(H)))
        H.extend([[0]*start + h + [0]*(M-start-n) for h in band(k, n)])
        pivots.extend(range(start, start+k))
    assert len(pivots) == L*(M//b) + min(L, M % b)
    inv(cols(H, pivots))
    # Each marked interval admits a legal cover seeing no later mark.
    for j, (a, n, k, _) in enumerate(blocks):
        s = min(a, M-L)
        assert s <= a <= a+k-1 < s+L
        assert all(c >= s+L+w for c, *_ in blocks[j+1:])
    windows = []
    for s in range(M-L+1):
        F = []
        for start, n, k, off in blocks:
            left = max(start, s)
            right = min(start+n, s+L)
            t = right-left
            if t <= 0:
                continue
            assert t <= k
            if t != k:
                assert left == start or right == start+n
            r = off if left == start else off+k-t
            F.extend(H[r:r+t])
        assert len(F) == L
        assert all(not a or s-w <= i < s+L+w for h in F for i, a in enumerate(h))
        windows.append((F, inv(cols(F, range(s, s+L)))))
    return H, pivots, windows


def encode(p, r, free, q):
    m, n = p[0], r[0]
    H, I, _ = axis(*p)
    G, J, _ = axis(*r)
    values = iter(free)
    X = [[0 if i in I and j in J else next(values) for j in range(n)] for i in range(m)]
    P, R = inv(cols(H, I)), inv(cols(G, J))
    corner = mul(mul(mul(P, H), X), tr(mul(R, G)))
    for i, a in enumerate(I):
        for j, b in enumerate(J):
            X[a][b] = -corner[i][j] % q
    assert all(x % q == 0 for row in mul(mul(H, X), tr(G)) for x in row)
    return X


def check_repair(X, p, r, q):
    m, L, w = p
    n, T, v = r
    count = 0
    for s, (F, P) in enumerate(axis(*p)[2]):
        for u, (B, R) in enumerate(axis(*r)[2]):
            # Use only helpers inside the ring. Outer free sites need no reads.
            Y = [[0]*n for _ in range(m)]
            for i in range(max(0, s-w), min(m, s+L+w)):
                for j in range(max(0, u-v), min(n, u+T+v)):
                    if not (s <= i < s+L and u <= j < u+T):
                        Y[i][j] = X[i][j]
            Z = mul(mul(mul(P, F), Y), tr(mul(R, B)))
            assert all((-Z[i][j]) % q == X[s+i][u+j]
                       for i in range(L) for j in range(T))
            count += 1
    return count


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    for n in range(1, 17):
        for k in range(1, n+1):
            band(k, n)
    print("Band matrices checked through length 16:", sum(range(1, 17)))
    sides = 0
    for L in range(1, 7):
        for w in range(1, 7):
            for M in range(L, 3*(L+w)+1):
                axis(M, L, w)
                sides += 1
    print("Finite one-axis cases checked:", sides)
    small = (3, 2, 1)
    exhaustive = 0
    for free in product(range(2), repeat=5):
        X = encode(small, small, free, 2)
        exhaustive += check_repair(X, small, small, 2)
    print("Small binary interior, all 32 messages, total repairs:", exhaustive)
    rng = Random(20261214)
    pairs = [((12, 3, 2), (12, 3, 2)),
             ((8, 3, 2), (9, 2, 3)),
             ((9, 4, 1), (11, 5, 2)),
             ((13, 3, 2), (7, 2, 2)),
             ((7, 2, 1), (10, 4, 2)),
             ((5, 1, 2), (6, 3, 1))]
    checks = 0
    for p, r in pairs:
        K = p[0]*r[0] - len(axis(*p)[1])*len(axis(*r)[1])
        subtotal = 0
        for q in [2, 3, 4, 6, 10, 256]:
            X = encode(p, r, [rng.randrange(q) for _ in range(K)], q)
            subtotal += check_repair(X, p, r, q)
        print("Axes", p, r, "free interior symbols", K, "repairs", subtotal)
        checks += subtotal
    print("Seeded rectangular repairs:", checks)


if __name__ == "__main__":
    main()

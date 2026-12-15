"""Confirm exact spectral layer masses and weighted supports on small DNFs."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
from math import comb
from random import Random


def walsh(vals):
    a = list(vals)
    stride = 1
    while stride < len(a):
        for start in range(0, len(a), 2 * stride):
            for j in range(start, start + stride):
                a[j], a[j + stride] = a[j] + a[j + stride], a[j] - a[j + stride]
        stride *= 2
    return a


def check():
    trials = 0
    for t, k in ((1, 2), (2, 4), (3, 4), (4, 3)):
        blocks = [((1 << t) - 1) << (t * j) for j in range(k)]
        N = 1 << (t * k)
        signs = [1 if any((x & b) == b for b in blocks) else -1 for x in range(N)]
        layers, counts = Counter(), Counter()
        for s, w in enumerate(walsh(signs)):
            r = sum(bool(s & b) for b in blocks)
            layers[r] += F(w * w, N * N)
            counts[r] += int(w != 0)
        p = F(1, 1 << t)
        assert layers[0] == (1 - 2 * (1 - p) ** k) ** 2
        for r in range(1, k + 1):
            expected = 4 * comb(k, r) * p ** r * (1 - p) ** (2 * k - r)
            assert layers[r] == expected
            assert counts[r] == comb(k, r) * (2 ** t - 1) ** r
            trials += 1
    rng = Random(4241)
    dropped = 0
    for _ in range(100):
        n = rng.randint(5, 9)
        m = rng.randint(2, 7)
        N = 1 << n
        terms = []
        for j in range(m):
            mask = rng.randrange(1, N)
            if j == 0:
                mask = 1
            terms.append((mask, mask & rng.randrange(N), rng.randint(1, 6)))
        h = [sum(w for b, u, w in terms if x & b == u) for x in range(N)]
        theta = F(sum(h) ** 2, N * sum(z * z for z in h))
        kept = [b for b, u, w in terms if F(1, 2 ** b.bit_count()) >= theta / (4 * m)]
        dropped += m - len(kept)
        support = [s for s in range(N) if any((b & s) == s for b in kept)]
        v = walsh([1 if z else -1 for z in h])
        assert len(support) * theta <= 4 * m * m
        assert F(sum(v[s] ** 2 for s in support), N * N) >= theta / 4
    assert dropped > 0
    print("Tribes layers, weighted support tests, discarded subcubes", trials, 100, dropped)


if __name__ == "__main__":
    check()

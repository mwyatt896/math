"""Exact two-state tests for DCXXVIII. No Wilson estimates are sampled."""
from fractions import Fraction as Q


def midpoint(p, s):
    # s is the second eigenvalue of the slab transit. Compute by matrix gluing.
    kernel = [[(1 - s) * (1 - p) + (i == 0) * s,
               (1 - s) * p + (i == 1) * s] for i in (0, 1)]
    def one(i, j):
        terms = [kernel[i][k] * kernel[k][j] for k in (0, 1)]
        return terms[1] / sum(terms)
    assert one(0, 1) == one(1, 0)
    right = one(1, 1) - one(0, 1)
    assert right == s * kernel[1][1] / ((1 + s) * (p + (1 - p) * s**2))
    return max(abs(one(0, 1) - one(0, 0)), abs(right))


def main():
    count = glued = eq = 0
    for j in range(1, 32):
        s = Q(j, 32)
        # Include the critical rare-state probability that gives a_n = 1/2.
        for p in [Q(i, 64) for i in range(1, 33)] + [s**2 / (1 + s**2)]:
            a, b = midpoint(p, s), midpoint(p, s**2)
            assert (a < Q(1, 2)) == ((1 - p) * s**2 < p)
            assert (a == Q(1, 2)) == ((1 - p) * s**2 == p)
            assert a >= s / (1 + s**2)
            count += 1
            if 2 * a**2 < 1:
                assert b <= a**2 / (1 - 2 * a**2)
                glued += 1
            if p == Q(1, 2):
                assert a == s / (1 + s**2)
                assert b == a**2 / (1 - 2 * a**2)
                eq += 1
    print(f"DCXXVIII two-state tests: {count} thresholds, {glued} doubling bounds, {eq} balanced equalities.")


if __name__ == "__main__":
    main()

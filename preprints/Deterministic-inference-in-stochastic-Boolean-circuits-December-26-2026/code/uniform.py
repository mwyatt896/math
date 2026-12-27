"""Finite checks for the uniform restoration bounds. Run with python3 uniform.py."""

from fractions import Fraction as Q
from math import ceil, floor


def ceil_log2(x):
    """Exact ceiling of log2(x) for a rational x >= 1."""
    assert x >= 1
    return ((x.numerator - 1) // x.denominator).bit_length()


def merge(x, levels, alpha, scale):
    """Round each enabled OR probability down on the same dyadic grid."""
    a = int(alpha * scale)
    assert Q(a, scale) == alpha
    y = floor(x * scale)
    for _ in range(levels):
        # F is increasing on [0, 1], so rounding preserves a lower bound.
        y = a * y * (2 * scale - y) // (scale * scale)
    return Q(y, scale)


def check(t):
    u = Q(4, 5) ** t
    scale = 1 << (t + 8)
    alpha = Q(ceil((Q(3, 5) + u) * scale), scale)
    c = Q(floor((Q(1, 3) - 3 * u / 16) * scale), scale)
    assert Q(3, 5) + u <= alpha <= Q(3, 5) + 2 * u < Q(5, 8)
    assert Q(1, 3) - u / 4 < c < Q(1, 3) - u / 8
    assert c + alpha < 1

    eta = delta = u / 32
    trials = 18 * ceil_log2(1 / eta) + 1
    # Hoeffding gives exp(-trials/18), bounded above using e > 2.
    assert trials % 2 and Q(1, 1 << (trials // 18)) <= eta

    for m in (1, 2**t, t * 2**t):
        minimum = 32 * ceil_log2(m / delta)
        k = 1 << (minimum - 1).bit_length()
        depth = k.bit_length() - 1
        assert k // 2 < minimum <= k
        assert m * Q(77, 80) ** k <= delta
        assert alpha ** depth >= Q(1, k)
        assert merge(Q(1, k), 15 * depth, alpha, scale) >= Q(1, 4)

    s = 2 - 1 / alpha
    x = merge(Q(1, 4), t, alpha, scale)
    assert s - Q(1, 3) >= 2 * u and 0 <= s - x < u
    target = Q(1, 3) + u / 2
    assert x >= target
    assert c + eta < Q(1, 3)
    assert c + target * (1 - eta - delta) > Q(2, 3)


if __name__ == "__main__":
    assert Q(21, 20) ** 15 > 2 and Q(77, 80) ** 32 < Q(1, 2)
    for t in range(21, 129):
        check(t)
    print("Uniform restoration passed for t = 21..128 (108 caps, 324 wire counts).")

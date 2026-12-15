"""Compute the full Walsh spectrum of an affine-address lookup over GF(4)."""
from collections import Counter
from itertools import product


def check():
    # Encode the elements 0, 1, u, 1+u by 0, 1, 2, 3, where u² = u+1.
    times = ((0, 0, 0, 0), (0, 1, 2, 3), (0, 2, 3, 1), (0, 3, 1, 2))
    graphs = [sum(1 << (4 * i + (times[a][i] ^ b)) for i in range(4))
              for a, b in product(range(4), repeat=2)]
    assert len(set(graphs)) == 16
    # The low sixteen bits index the data signs, the high four the address.
    values = [1 if (x & mask).bit_count() % 2 == 0 else -1
              for mask in graphs for x in range(1 << 16)]
    N = len(values)
    assert N == 1 << 20
    step = 1
    while step < N:
        for first in range(0, N, 2 * step):
            for j in range(first, first + step):
                a, b = values[j], values[j + step]
                values[j], values[j + step] = a + b, a - b
        step *= 2
    # Verify all nonzero weights and signs, then read off H and I.
    support = {j: v for j, v in enumerate(values) if v}
    target = {g + (u << 16): (N // 16) * (-1) ** ((a & u).bit_count())
              for a, g in enumerate(graphs) for u in range(16)}
    assert support == target
    assert Counter(abs(v) for v in support.values()) == {N // 16: 256}
    assert sum(j.bit_count() * v * v for j, v in support.items()) == 6 * N * N
    print("GF(4) lookup, full truth table", N, "frequencies", len(support),
          "entropy 8 bits, influence 6")


if __name__ == "__main__":
    check()

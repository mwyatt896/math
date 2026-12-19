"""Exact rational tests for the margins used in the disk comparison."""
from fractions import Fraction as Q
from math import prod, isqrt

p = 117223
assert all(p % d for d in range(2, isqrt(p) + 1))
assert prod(1 - Q(289, 100*t) for t in (3, 5, 9, 12)) > Q(1, 200)
assert (Q(16, 13) - 1)**4 > Q(1, 400)
assert Q(1, 200*13000) - Q(1, 10**24) > Q(1, 10**7)
print("Primality and the three rational disk margins pass.")

"""DCXXI checks for normalization, alias cancellation, time split and kernel.
Only standard-library arithmetic. These do not verify the Wilson estimates.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb, factorial


def main():
    # Remove the common d/pi^2. The angular integral of (H3) gives 1/2.
    radial = lambda k: Q(factorial(4+k), 2 * 4**(5+k))
    assert radial(0) == Q(3, 8 * 2**5)
    assert radial(2) / radial(0) == Q(30, 16)
    for n in product(range(-3, 4), repeat=3):
        weight = sum((-1)**(sum(x*y for x, y in zip(w, n)) % 2)
                     for w in product((0, 1), repeat=3))
        assert weight == 8 * all(x % 2 == 0 for x in n)
    # z = exp(-2r). Divide the split inverse by r/S and test rational z.
    for z in (Q(1, 17), Q(1, 2), Q(99, 100), Q(99999, 100000)):
        for j in (1, 2, 5, 31):
            t = z**j
            left = (1+z)/(1-z) + (1+t*t)/(1-t*t) - 2*t*t/(1-t*t)
            assert left == 2/(1-z)
    for l in range(1, 40):
        for k in range(-4*l, 4*l+1):
            num = sum(comb(2*l, i+l) for i in range(-l, l+1)
                      if abs(k-i) <= 2*l)
            assert 0 <= num <= 4**l
            assert (num == 4**l) == (abs(k) <= l)
            assert (num == 0) == (abs(k) > 3*l)
    print("DCXXI exact checks passed: radial constants, 343 alias rows,"
          " 16 time splits, kernel orders 1 to 39.")


if __name__ == "__main__":
    main()

"""Finite tests for Prediction with restricted reads. Python 3.10+, no packages."""

from functools import lru_cache
from itertools import combinations


def parity(a, x):
    return (a & x).bit_count() & 1


def allowed_families():
    """The nonempty down-sets of the eight masks on three coordinates."""
    for indicator in range(1, 256, 2):
        family = frozenset(m for m in range(8) if (indicator >> m) & 1)
        if all((m & subset) in family for m in family for subset in range(8)):
            yield family


def prediction_checks():
    """Optimize each adaptive decoder on each actual message fiber."""
    count = 0
    for family in allowed_families():

        @lru_cache(None)
        def best(a, fiber, used):
            # At a leaf, output the more frequent target bit on this fiber.
            ones = sum(parity(a, x) for x in fiber)
            optimum = max(ones, len(fiber) - ones)
            for bit in (1, 2, 4):
                if (used & bit) or (used | bit) not in family:
                    continue
                left = tuple(x for x in fiber if not x & bit)
                right = tuple(x for x in fiber if x & bit)
                if left and right:
                    optimum = max(optimum, best(a, left, used | bit)
                                  + best(a, right, used | bit))
            return optimum

        for truth_table in range(256):
            fibers = [tuple(x for x in range(8) if (truth_table >> x) & 1 == z)
                      for z in (0, 1)]
            hits = sum(best(a, f, 0) for a in range(8) for f in fibers)
            # P = hits/64, and Theorem 1 gives (2P-1)^2 <= |family|/4
            # for the optimum P, which is at least one half.
            assert 32 <= hits <= 64
            assert 4 * (2 * hits - 64) ** 2 <= len(family) * 64 ** 2
            count += 1
    assert count == 19 * 256
    return count


def two_banks():
    """Any successful larger fiber restricts to a successful eight-point fiber."""
    @lru_cache(None)
    def can_decode(a, fiber, banks):
        if len({parity(a, x) for x in fiber}) <= 1:
            return True
        for bank in banks:
            remaining = tuple(b for b in banks if b != bank)
            for bit in bank:
                if all(can_decode(a, tuple(x for x in fiber if bool(x & bit) == z),
                                  remaining) for z in (False, True)):
                    return True
        return False

    # Exactly these seven masks require more than one raw bit from some bank.
    hard = [a for a in range(16) if (a & 3) == 3 or (a & 12) == 12]
    assert len(hard) == 7
    count = 0
    for fiber in combinations(range(16), 8):
        assert not all(can_decode(a, fiber, ((1, 2), (4, 8))) for a in hard)
        count += 1
    assert count == 12870
    return count


def four_bit_designs():
    """Verify both optimal upper bounds on every source and every request."""
    count = 0
    for x in range(16):
        saved = parity(15, x)
        left, right = parity(3, x), parity(12, x)
        for a in range(16):
            complement = a.bit_count() > 2
            reads = a ^ (15 if complement else 0)
            assert reads.bit_count() <= 2
            answer = parity(reads, x) ^ (saved if complement else 0)
            assert answer == parity(a, x)

            use_left, use_right = (a & 3) == 3, (a & 12) == 12
            reads = a ^ (3 if use_left else 0) ^ (12 if use_right else 0)
            assert (reads & 3).bit_count() <= 1 and (reads & 12).bit_count() <= 1
            answer = parity(reads, x) ^ (left if use_left else 0) ^ (right if use_right else 0)
            assert answer == parity(a, x)
            count += 1
    return count


def syndrome_design():
    """A three-bit bank and a seven-bit bank cover every five-bit syndrome."""
    columns = [1, 2, 3] + [j << 2 for j in range(1, 8)]
    allowed = [a for a in range(1024)
               if (a & 7).bit_count() <= 1 and (a >> 3).bit_count() <= 1]

    def syndrome(a):
        result = 0
        for i, col in enumerate(columns):
            if a & (1 << i):
                result ^= col
        return result

    representative = {syndrome(u): u for u in allowed}
    assert len(allowed) == 32 and set(representative) == set(range(32))
    for a in range(1024):
        assert syndrome(a ^ representative[syndrome(a)]) == 0
    return len(representative)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O or -OO so assertions are checked.")
    print("Encoder and read-family comparisons", prediction_checks())
    print("Eight-point fibers ruled out", two_banks())
    print("Record and mask pairs for both four-bit designs", four_bit_designs())
    print("Syndromes covered by banks of three and seven", syndrome_design())

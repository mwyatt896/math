"""Enumerate minimum records by their inverse truth tables. Python 3.10+."""
from itertools import combinations, product
from math import factorial


def require(condition):
    if not condition:
        raise ValueError("invalid certificate")


def inspect(m):
    # Set the last original bit to zero. Each column is a truth table on
    # stored words. Its bit at position w is the recovered value on word w.
    n = m - 1
    size = 1 << n
    full = (1 << size) - 1
    wires = [sum(((w >> i) & 1) << w for w in range(size)) for i in range(n)]
    literals = [0, full, *wires, *(full ^ x for x in wires)]

    def balanced(table):
        return table.bit_count() == size // 2

    # Each branch of the first probe returns a constant or signed coordinate.
    # Complement each candidate, if needed, to make its value at zero zero.
    columns = set()
    for root, left, right in product(wires, literals, literals):
        f = ((full ^ root) & left) | (root & right)
        if balanced(f):
            columns.add(f ^ full if f & 1 else f)

    def extend(chosen, options, span):
        if len(chosen) == n:
            yield chosen
            return
        for k, f in enumerate(options):
            # Uniform output of the inverse map is equivalent to balance
            # of every nonempty XOR of columns (Fourier inversion).
            added = [x ^ f for x in span]
            if not all(map(balanced, added)):
                continue
            rest = [g for g in options[k + 1:] if (g ^ f) in columns]
            if len(rest) + len(chosen) + 1 >= n:
                yield from extend(chosen + [f], rest, span + added)

    total = stars = 0
    for chosen in extend([], sorted(columns), [0]):
        total += 1
        raw = chosen + [0]
        # The record is a star exactly when some reference produces all
        # the stored wires as its incident differences, in some order.
        stars += any({x ^ y for y in raw if x != y} == set(wires) for x in raw)

    require(stars == m)
    if m == 4:
        u, v, w = wires
        p = ((full ^ w) & u) | (w & v)
        q = ((full ^ w) & v) | (w & u)
        swap = [p, q, w, 0]
        require(all((a ^ b) in columns for a, b in combinations(swap, 2)))
        require(len({tuple((a >> i) & 1 for a in swap) for i in range(size)}) == size)
        require(all({x ^ y for y in swap if x != y} != set(wires) for x in swap))
        require(total > stars)
    else:
        require(total == stars)
    # Undo complementing and sorting the n recovered input columns.
    print(f"m={m}: normalized maps={total}, stars={stars}, "
          f"all labeled maps={total * factorial(n) * size}")


if __name__ == "__main__":
    for objects in range(3, 7):
        inspect(objects)

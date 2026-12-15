"""Finite checks for Witnesses in binary archives with signed edits. Python 3.10+."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, product
from random import Random


def edges(vertices):
    return [x ^ y for x, y in combinations(vertices, 2)]


def star(vertices, center):
    return [x ^ center for x in vertices if x != center]


def basis(columns):
    b = {}
    for x in columns:
        while x:
            p = x.bit_length()
            if p not in b:
                b[p] = x
                break
            x ^= b[p]
    return b


def member(x, b):
    while x:
        p = x.bit_length()
        if p not in b:
            return False
        x ^= b[p]
    return True


def width(order):
    cols = [a for _, a in order]
    r = len(basis(cols))
    return max(len(basis(cols[:j])) + len(basis(cols[j:])) - r
               for j in range(len(cols) + 1))


def schedule(vertices, center, missing, inserted, order):
    """Yield each next record together with the residual core and order AFTER it."""
    w = width(order)
    active = list(vertices)
    aux = list(order)
    for x in inserted:
        aux.remove(('E', x))
        assert width(aux) <= w
        yield x, tuple(active), tuple(aux)
    while active:
        v = active[0]
        # Rebuild the order from the ORIGINAL star, avoiding accumulated losses.
        u = v ^ center
        moved = [('S', x ^ u) if t == 'S' and x != u else (t, x) for t, x in aux]
        assert width(moved) <= w + 1
        keep = [p for p in moved if p[1] & sum(active) == p[1]]
        assert width(keep) <= w + 1
        assert sorted(x for t, x in keep if t == 'S') == sorted(star(active, v))
        for y in active[1:]:
            edge = v ^ y
            if edge in missing:
                continue
            keep.insert(keep.index(('S', edge)) + 1, ('D', edge))
            assert width(keep) <= w + 2
            yield edge, tuple(active), tuple(keep)
        active.pop(0)


@lru_cache(None)
def core_counts(vertices):
    """Compute the complete-core table by exhaustive enumeration on small inputs."""
    c = edges(vertices)
    table = Counter()
    for bits in product((0, 1), repeat=len(c)):
        x = 0
        for a, bit in zip(c, bits):
            if bit:
                x ^= a
        table[x, sum(bits)] += 1
    return table


@lru_cache(None)
def residual_count(vertices, order, b, k):
    """Evaluate one residual coefficient by the signed trellis of family 004."""
    if k < 0:
        return 0
    sums = {(0, 0, 0): 1}
    for i, (kind, x) in enumerate(order):
        suffix = basis(a for _, a in order[i + 1:])
        nxt = defaultdict(int)
        for (y, stars, edits), count in sums.items():
            if member(b ^ y, suffix):
                nxt[y, stars, edits] += count
            if member(b ^ y ^ x, suffix):
                nxt[y ^ x, stars + (kind == 'S'), edits + (kind != 'S')] += (
                    -count if kind == 'D' else count)
        sums = nxt
    core = core_counts(vertices)
    coeff = [0] * (k + 1)
    for (y, stars, edits), signed in sums.items():
        if y == b:
            boundary = sum(vertices[:stars + stars % 2])
            for t in range(edits, k + 1):
                coeff[t] += signed * core[boundary, t - edits]
    for kind, _ in order:
        if kind == 'D':
            for t in range(2, k + 1):
                coeff[t] += coeff[t - 2]
    return coeff[k]


def recover_index(steps, b, k, index):
    bits = []
    for a, vertices, order in steps:
        left = residual_count(vertices, order, b, k)
        assert left >= 0
        if index < left:
            bits.append(0)
        else:
            index -= left
            bits.append(1)
            b ^= a
            k -= 1
    assert b == k == index == 0
    return tuple(bits)


def check_case(vertices, center, missing, inserted, rng, exhaustive):
    order = ([('S', a) for a in star(vertices, center)] +
             [('D', a) for a in sorted(missing)] + [('E', a) for a in inserted])
    rng.shuffle(order)
    steps = list(schedule(vertices, center, missing, inserted, order))
    assert [a for a, _, _ in steps] == inserted + [
        a for a in edges(vertices) if a not in missing]
    if not exhaustive:
        return len(steps)
    seen = Counter()
    for bits in product((0, 1), repeat=len(steps)):
        b = 0
        for bit, (a, _, _) in zip(bits, steps):
            if bit:
                b ^= a
        k = sum(bits)
        assert recover_index(steps, b, k, seen[b, k]) == bits
        seen[b, k] += 1
    for b in range(1 << len(vertices)):
        for k in range(len(steps) + 1):
            assert residual_count(tuple(vertices), tuple(order), b, k) == seen[b, k]
    return sum(seen.values())


def run():
    if not __debug__:
        raise RuntimeError('Checks require enabled assertions.')
    rng = Random(421)
    # Every K4 deletion set, including two equal insertions and one outside the core span.
    vs = [1, 2, 4, 8]
    witnesses = 0
    for mask in range(64):
        deleted = {a for i, a in enumerate(edges(vs)) if mask >> i & 1}
        witnesses += check_case(vs, rng.choice(vs), deleted, [15, 15, 1], rng, True)
    vs = [1, 2, 4, 8, 16]
    witnesses += check_case(vs, 16, {3, 12}, [15], rng, True)
    print('Exhaustive archives:', 65)
    print('Witnesses checked at their exact lexicographic indices:', witnesses)
    prefixes = 0
    for _ in range(100):
        vs = [1 << i for i in range(rng.randint(2, 12))]
        rng.shuffle(vs)
        deleted = {a for a in edges(vs) if rng.randrange(4) == 0}
        inserted = [rng.randrange(1 << len(vs)) for _ in range(rng.randrange(8))]
        prefixes += check_case(vs, rng.choice(vs), deleted, inserted, rng, False)
    print('Additional random archives with fixed seed:', 100)
    print('Additional residual widths checked:', prefixes)


if __name__ == '__main__':
    run()

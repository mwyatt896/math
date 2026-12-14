"""Linear-size 3-CNF reduction with deletion witnesses near the all-zero vector.

build(F, exact=True) accepts m>=2 clauses, each on three distinct variables.
Use signed nonzero integers as literals. Sets denote true variables.
The witness at position j violates only output clause j.

Let k=ceil(sqrt(m)), h=ceil(log2(k)). Pad to k*k cells by repeating clauses.
                       new variables     clauses         radius
width at most 3         2k²+4k-3        6k²+4k-2        2h+6
exactly 3               2k²+4k-2        6k²+4k-1        2h+6

The formulas have linear size. The full list of sparse deletion witnesses
uses O(m log m) variable indices. Run python3 grid.py for the tests.
"""
from dataclasses import dataclass
from itertools import product
from math import isqrt
from random import Random


def true(lit, ones):
    return (abs(lit) in ones) == (lit > 0)


def satisfies(clauses, ones):
    return all(any(true(x, ones) for x in c) for c in clauses)


@dataclass
class Reduction:
    clauses: list
    witnesses: list
    variables: int
    source_variables: int
    active: set
    splits: dict
    priority: list

    def lift(self, ones):
        """Extend the source assignment. The output satisfies iff the input does."""
        return {x for x in ones if 1 <= x <= self.source_variables} | self.active | {
            u for u, first in self.splits.items() if not true(first, ones)
        }


def build(F, exact=True):
    F = tuple(tuple(c) for c in F)
    m = len(F)
    if m < 2 or any(len(c) != 3 or 0 in c or len(set(map(abs, c))) != 3
                    for c in F):
        raise ValueError('Need at least two clauses, each on three variables')
    k = isqrt(m-1) + 1
    h = (k-1).bit_length()
    n = max(abs(lit) for c in F for lit in c)
    last = n

    def new():
        nonlocal last
        last += 1
        return last

    g = new()
    q = new() if exact else None
    a = [new() for _ in range(k)]
    b = [new() for _ in range(k)]
    clauses, witnesses = [], []
    splits = {}

    def add(c, w):
        if exact and len(c) == 2:  # Only the root of the row tree.
            clauses.extend((c + (q,), c + (-q,)))
            witnesses.extend((set(w), w | {q}))
        else:
            clauses.append(c)
            witnesses.append(set(w))

    def route(leaves, root, background):
        # Root requires a leaf unconditionally (rows), or if g=1 (columns).
        # A deleted routing clause permits a path that stops at that node.
        paths = {}

        def visit(start, end, parent, prefix):
            mid = (start + end)//2
            left = leaves[start] if mid == start+1 else new()
            right = leaves[mid] if end == mid+1 else new()
            clause = ((-parent,) if parent else ()) + (left, right)
            add(clause, background | prefix)
            for lo, hi, bit in ((start, mid, left), (mid, end, right)):
                if hi == lo+1:
                    paths[lo] = prefix | {bit}
                else:
                    visit(lo, hi, bit, prefix | {bit})
        visit(0, k, root, set())
        return paths

    rows = route(a, None, set())
    cols = route(b, g, {g} | rows[0])
    # With g=0, the alternating cycle forces all rows and columns active.
    active = set(a + b) | rows[0]
    for i in range(k):
        add((-a[i], b[i], g), rows[i])
        for j in range(k):
            c = F[(i*k+j) % m]
            first, second, third = c
            d, u = new(), new()
            active.add(d)
            splits[u] = first

            # Cycle edge b_i -> a_{i+1} removed. Only cell (i,i) activates.
            if i == j:
                w = rows[i] | {b[i], d}
                if first > 0:
                    w.add(first)
                add((-b[i], a[(i+1) % k], g), w)

            # In the other mode g=1, a selected row and column require
            # this cell, which both demands and forbids its source clause.
            path = {g} | rows[i] | cols[j]
            add((-a[i], -b[j], d), path)
            base = path | {d}
            false_bits = {abs(lit) for lit in c if lit < 0}
            add((-d, first, u), base | false_bits)
            add((-u, second, third), base | false_bits | {u})
            for lit in c:
                only_this = false_bits ^ {abs(lit)}
                add((-d, -g, -lit),
                    base | only_this | (set() if lit == first else {u}))

    assert last-n == 2*k*k + 4*k - 3 + int(exact)
    assert len(clauses) == 6*k*k + 4*k - 2 + int(exact)
    assert len(witnesses) == len(clauses)
    assert max(map(len, witnesses)) <= 2*h + 6
    return Reduction(clauses, witnesses, last, n, active, splits,
                     ([q] if exact else []) + [g] + a)


def extendable(clauses, fixed, priority):
    """Independent DPLL projection test. Priority affects branching order only."""
    known = set(fixed)
    while True:
        changed, free = False, set()
        for c in clauses:
            if any(lit in known for lit in c):
                continue
            left = [lit for lit in c if -lit not in known]
            if not left:
                return False
            if len(left) == 1:
                known.add(left[0])
                changed = True
            else:
                free.update(map(abs, left))
        if changed:
            continue
        if not free:
            return True
        var = next((v for v in priority if v in free), min(free))
        return (extendable(clauses, known | {var}, priority)
                or extendable(clauses, known | {-var}, priority))


def brute_projection(F, g):
    """Test full solution => source solution at every valuation via bitsets."""
    count = 1 << g.variables
    universe = (1 << count) - 1
    masks = {}
    for i in range(1, g.variables+1):
        block = 1 << (i-1)
        masks[i] = (universe // ((1 << block)+1)) << block
        masks[-i] = masks[i] ^ universe

    def truth_table(clauses):
        result = universe
        for c in clauses:
            clause = 0
            for lit in c:
                clause |= masks[lit]
            result &= clause
        return result

    assert not (truth_table(g.clauses) & ~truth_table(F))
    return count


def run():
    rng = Random(7309)
    forms = deletions = restrictions = full = largest = 0

    def check(F, samples, brute=False):
        nonlocal forms, deletions, restrictions, full, largest
        variables = {abs(x) for c in F for x in c}
        for exact in (False, True):
            g = build(F, exact)
            forms += 1
            assert len(set(g.clauses)) == len(g.clauses)
            assert all(len(c) == len(set(map(abs, c))) for c in g.clauses)
            assert all((3 if exact else 2) <= len(c) <= 3 for c in g.clauses)
            for i, w in enumerate(g.witnesses):
                bad = [j for j, c in enumerate(g.clauses)
                       if not any(true(lit, w) for lit in c)]
                assert bad == [i], (F, i, bad, w)
                deletions += 1
                largest = max(largest, len(w))
            for ones in samples:
                target = satisfies(F, ones)
                assert satisfies(g.clauses, g.lift(ones)) == target
                fixed = {x if x in ones else -x for x in variables}
                assert extendable(g.clauses, fixed, g.priority) == target
                restrictions += 1
            if brute:
                full += brute_projection(F, g)

    # Ordered pairs, then every subset of at least two signed clauses on
    # three variables. The full eight-clause set is unsatisfiable.
    pool = list(product((1, -1), (2, -2), (3, -3)))
    assignments = [{i for i in range(1, 4) if mask & (1 << (i-1))}
                   for mask in range(8)]
    for pair in product(pool, repeat=2):
        check(pair, assignments, brute=True)
    for mask in range(256):
        F = [c for i, c in enumerate(pool) if mask & (1 << i)]
        if len(F) >= 2:
            check(F, assignments)

    for m in [rng.randint(2, 26) for _ in range(48)] + [31, 32, 33, 65]:
        n = rng.randint(4, 10)
        F = [tuple(x*rng.choice((-1, 1)) for x in rng.sample(range(1, n+1), 3))
             for _ in range(m)]
        samples = [{x for x in range(1, n+1) if rng.getrandbits(1)}
                   for _ in range(6)]
        check(F, samples)
    print('Grid reductions checked:', forms)
    print('Single-deletion witnesses:', deletions)
    print('Lifts and independent extension checks:', restrictions)
    print('Exhaustively evaluated full assignments:', full)
    print('Largest witness weight in these tests:', largest)


if __name__ == '__main__':
    run()

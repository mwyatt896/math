#!/usr/bin/env python3
"""Exact checks for the strict off-grid positivity reduction.

Run with python3 -B sign_checks.py (Python 3.9+, standard library).
The circuit translator uses dual rails and AND gates. Small test circuits
come from explicit truth tables, but the translator itself processes one
gate at a time. We enumerate actual logical solutions, verify the local
truth tables, and check the full physical wiring by reversing both lifts.
No polynomial-time claim is made for this exhaustive verification code.
"""
from collections import Counter, defaultdict
from itertools import permutations, product

if not __debug__:
    raise RuntimeError("Run without -O. These checks require assertions.")

PERMS = tuple(permutations(range(3)))
GATE = ((0, 2, 2), (1, 1, 1), (1, 2, 0), (2, 0, 2), (2, 1, 2), (2, 2, 1))
WORDS = ((0, 0, 1), (0, 1, 0), (1, 0, 0))


def works(rows, w):
    return all(w[a] + w[b] + w[c] == 1 for a, b, c in rows)


def check_local():
    pins = ((0, 1, 2), (0, 2, 3), (0, 3, 1))
    assert [w for w in product(range(2), repeat=4) if works(pins, w)] == [(1, 0, 0, 0)]
    for x, y in product(range(2), repeat=2):
        gate = ((0, 2, 3), (1, 2, 4), (3, 4, 5))
        ext = [r for r in product(range(2), repeat=4)
               if works(gate, (1-x, 1-y) + r)]
        z = x*y
        assert ext == [(z, x-z, y-z, 1-x-y+2*z)]

    def solutions(pattern):
        rows = [(a, b+3, c+6) for a, b, c in pattern]
        return {w for w in product(range(2), repeat=9) if works(rows, w)}

    flat = {tuple(x for x in word for _ in range(3)) for word in WORDS}
    phases = {word*3 for word in WORDS}
    assert solutions(PERMS) == flat | phases
    assert solutions(GATE) == flat
    for j in range(3):
        assert Counter(row[j] for row in GATE) == {0: 1, 1: 2, 2: 3}
    print("Pins, AND and both nine-bit tables verified by exhaustive enumeration.")


class System:
    """A literal is a variable index. Each input/gate has a unique opposite."""
    def __init__(self):
        self.T, self.F, self.g, self.h = range(4)
        self.n = 4
        self.rows = [(0, 1, 2), (0, 2, 3), (0, 3, 1)]
        self.neg = {self.T: self.F, self.F: self.T}

    def new(self):
        self.n += 1
        return self.n - 1

    def rail(self):
        x, y = self.new(), self.new()
        self.neg[x], self.neg[y] = y, x
        self.rows.append((x, y, self.F))
        return x

    def both(self, x, y):
        z = self.rail()
        p, q, h = self.new(), self.new(), self.new()
        self.rows.extend(((self.neg[x], z, p), (self.neg[y], z, q), (p, q, h)))
        return z

    def either(self, x, y):
        return self.neg[self.both(self.neg[x], self.neg[y])]

    def conjunction(self, terms):
        v = self.T
        for u in terms:
            v = self.both(v, u)
        return v


def example(n, table):
    """Build a small circuit for D, then add the two-bit tag and the switch."""
    f = System()
    s, z0, z1 = (f.rail() for _ in range(3))
    ys = [f.rail() for _ in range(n)]
    d = f.F
    for word, truth in zip(product((0, 1), repeat=n), table):
        if truth:
            term = f.conjunction(y if b else f.neg[y] for y, b in zip(ys, word))
            d = f.either(d, term)
    zero = f.conjunction(f.neg[y] for y in ys)
    tag00 = f.both(f.neg[z0], f.neg[z1])
    tag01 = f.both(f.neg[z0], z1)
    yes = f.either(f.both(tag00, d), f.both(tag01, zero))
    no = f.either(tag00, zero)
    out = f.either(f.both(s, yes), f.both(f.neg[s], no))
    f.rows.append((out, f.F, f.g))
    return f, [s, z0, z1] + ys


def models(rows, n):
    """Enumerate solutions of the actual positive exact-one rows."""
    def search(bits):
        while True:
            old = len(bits)
            branch = None
            for row in rows:
                remaining = 1 - sum(bits.get(i, 0) for i in row)
                free = [i for i in row if i not in bits]
                if not 0 <= remaining <= len(free):
                    return
                if free and remaining in (0, len(free)):
                    for i in free:
                        bits[i] = int(remaining != 0)
                elif free and branch is None:
                    branch = free[0]
            if len(bits) == n:
                w = tuple(bits[i] for i in range(n))
                if works(rows, w):
                    yield w
                return
            if len(bits) == old:
                assert branch is not None
                for b in (0, 1):
                    yield from search({**bits, branch: b})
                return
    yield from search({})


def require_connected(rows, n):
    graph = defaultdict(set)
    for row in rows:
        assert len(set(row)) == 3
        for v in row:
            graph[v].update(row)
    seen = set()
    pending = [0]
    while pending:
        v = pending.pop()
        if v not in seen:
            seen.add(v)
            pending.extend(graph[v] - seen)
    assert seen == set(range(n))


def lift(rows):
    """Apply the six permutations and then the regular degree-three lift."""
    triples = [tuple(3*x+i for x, i in zip(row, order))
               for row in rows for order in PERMS]
    occurrence = [x for row in triples for x in row]
    locations = defaultdict(list)
    for i, x in enumerate(occurrence):
        locations[x].append(i)
    nxt = {}
    for cycle in locations.values():
        assert len(cycle) >= 2
        nxt.update(zip(cycle, cycle[1:] + cycle[:1]))
    ports = [(2*nxt[i], 2*i, 2*i+1) for i in range(len(occurrence))]
    physical = [tuple(ports[3*r+j][k] for j, k in enumerate(code))
                for r in range(len(triples)) for code in GATE]
    return physical, [x for x in occurrence for _ in range(2)]


def reverse(rows, physical, owners, n):
    """Check local patterns, forced equality classes and recovered logical rows."""
    assert len(physical) == len(owners) == 36*len(rows)
    require_connected(physical, len(owners))
    assert len({tuple(sorted(r)) for r in physical}) == len(physical)
    assert Counter(x for row in physical for x in row) == dict.fromkeys(range(len(owners)), 3)
    parent = list(range(len(owners)))

    def find(i):
        while parent[i] != i:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i

    decoded = []
    for start in range(0, len(physical), 6):
        names = {}
        for code, row in zip(GATE, physical[start:start+6]):
            for j, (k, p) in enumerate(zip(code, row)):
                assert names.setdefault((j, k), p) == p
        assert len(set(names.values())) == len(names) == 9
        for j in range(3):
            for k in (1, 2):
                parent[find(names[j, k])] = find(names[j, 0])
        decoded.append(tuple(owners[names[j, 0]] for j in range(3)))
    classes = {}
    for i, owner in enumerate(owners):
        assert classes.setdefault(owner, find(i)) == find(i)
    assert set(classes) == set(range(3*n))
    assert len(set(classes.values())) == len(classes)
    assert len(decoded) == 6*len(rows)
    for r, row in enumerate(rows):
        for j, order in enumerate(PERMS):
            actual = decoded[6*r+j]
            assert tuple(x//3 for x in actual) == row
            assert tuple(x % 3 for x in actual) == order
    # By the exhaustive PERMS table, each logical row is either flat
    # or in one phase. The two classes have disjoint slot patterns on a
    # shared variable, and a phase is determined by any shared variable.
    # Connectivity thus gives exactly the flats and three global phases.


def check(n, table):
    f, inputs = example(n, table)
    require_connected(f.rows, f.n)
    source = list(models(f.rows, f.n))
    actual = Counter(tuple(w[i] for i in inputs) for w in source)
    expected = set()
    for s, a, b in product(range(2), repeat=3):
        for y, d in zip(product((0, 1), repeat=n), table):
            tag = 2*a+b
            accept = ((tag == 0 and d) or (tag == 1 and not any(y))) if s else (
                     tag == 0 or not any(y))
            if accept:
                expected.add((s, a, b) + y)
    assert actual == dict.fromkeys(expected, 1)
    for s in range(2):
        assert (s, 0, 1) + (0,)*n in expected
    i = inputs[0]
    y = sum(table)
    c0, c1 = (sum(w[i] == b for w in source) for b in (0, 1))
    assert (c0, c1) == (2**n+3, y+1)
    physical, owners = lift(f.rows)
    reverse(f.rows, physical, owners, f.n)
    phases = [tuple(int(x % 3 == p) for x in owners) for p in range(3)]
    flats = [tuple(w[x//3] for x in owners) for w in source]
    ws = phases + flats
    size = len(owners)
    assert len(set(ws)) == len(source) + 3
    assert all(works(physical, w) and sum(w)*3 == size for w in ws)
    assert all(sum(col) == 1 for col in zip(*phases))
    logical_counts = [sum(w[j] for w in source) for j in range(f.n)]
    for v, col in enumerate(zip(*ws)):
        a = logical_counts[owners[v]//3]
        assert sum(col) == 1+a
        assert 3*sum(col)-len(ws) == 3*a-len(source)
    target = owners.index(3*i)
    n1 = sum(w[target] for w in ws)
    n0 = len(ws)-n1
    assert (n0, n1) == (2**n+5, y+2)
    gap = 2*n1-n0
    assert gap == 2*y-2**n-1 and gap % 2 == 1
    assert (gap > 0) == (2*y > 2**n)
    return gap, len(ws), size


if __name__ == "__main__":
    check_local()
    for n in (1, 2):
        data = [check(n, table) for table in product(range(2), repeat=2**n)]
        print(f"n={n}: {len(data)} truth tables, {sum(d[1] for d in data)} lifted "
              f"witnesses, {sum(d[2] for d in data)} physical bit labels, "
              f"{sum(d[0]>0 for d in data)} strict positive signs.")
    print("All checks passed.")

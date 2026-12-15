"""Exact common-cluster span checks over Z/(2^h). Run python3 -B clusters.py.

Python 3.10+, standard library. Tables have width two throughout. The routine
enumerates the product of the compressed child lists at each common cluster.
This is polynomial for bounded common-cluster arity, and does not implement
a separate few-layout subroutine for clusters of unbounded arity. The root
samples are actual words, so every nonzero answer carries a checkable witness.
"""
from itertools import product
from random import Random

SEED = 19073
BASIS = ((1, 0), (0, 1))
MUL = (1, 0, 0, 0, 0, 0, 0, 0)
EQUAL = (1, 0, 0, 1, 0, 0, 0, 0)


def combine(t, a, b, q):
    x, y = a
    u, v = b
    p, r, s, z = x*u, x*v, y*u, y*v
    return ((t[0]*p+t[1]*r+t[2]*s+t[3]*z) % q,
            (t[4]*p+t[5]*r+t[6]*s+t[7]*z) % q)


def fold(seq):
    if len(seq) == 1:
        return seq[0]
    i = len(seq)//2
    return fold(seq[:i]), fold(seq[i:])


class Tree:
    """A binary layout with leaf bit labels, bilinear gates and a root readout."""
    def __init__(self, layout, leaves, gate, output):
        self.leaves = leaves
        self.output = output
        self.gates = {}
        self.children = {}

        def visit(v):
            if isinstance(v, int):
                mask = 1 << v
                self.children[mask] = ()
            else:
                a, b = map(visit, v)
                assert a & b == 0
                mask = a | b
                self.children[mask] = a, b
                self.gates[mask] = gate(mask)
            return mask
        self.root = visit(layout)
        assert self.root == (1 << len(leaves))-1

    def value(self, word, q):
        def at(mask):
            if not self.children[mask]:
                return self.leaves[mask.bit_length()-1][int(bool(word & mask))]
            a, b = self.children[mask]
            return combine(self.gates[mask], at(a), at(b), q)
        x, y = at(self.root)
        return (x*self.output[0]+y*self.output[1]) % q


def generators(candidates, q):
    """Pick original rows spanning the same module; never divide by a nonunit."""
    rows = [(word, vectors, [x % q for pair in vectors for x in pair])
            for word, vectors in candidates]
    picked = []
    while rows:
        pivot = q
        for i, (_, _, row) in enumerate(rows):
            for j, x in enumerate(row):
                if x and (x & -x) < pivot:
                    pivot, which, col = x & -x, i, j
                    if pivot == 1:
                        break
            if pivot == 1:
                break
        if pivot == q:
            break
        word, vectors, p = rows.pop(which)
        # The residual pivot differs from this original row by earlier picks.
        picked.append((word, vectors))
        inv = pow(p[col]//pivot, -1, q)
        for _, _, row in rows:
            assert row[col] % pivot == 0
            if row[col]:
                c = (row[col]//pivot)*inv % q
                row[:] = [(x-c*y) % q for x, y in zip(row, p)]
                assert not row[col]
    return picked


def pit(trees, q):
    assert trees and q >= 2 and q & (q-1) == 0
    root = trees[0].root
    assert all(t.root == root for t in trees)
    common = set.intersection(*(set(t.children) for t in trees))
    samples = {}
    max_arity = max_samples = explored = 0
    for node in sorted(common, key=lambda m: (m.bit_count(), m)):
        children = []

        def frontier(v):
            if v in common:
                children.append(v)
            else:
                for child in trees[0].children[v]:
                    frontier(child)
        for child in trees[0].children[node]:
            frontier(child)
        max_arity = max(max_arity, len(children))

        def make():
            if not children:
                i = node.bit_length()-1
                for bit in (0, 1):
                    yield bit << i, tuple(t.leaves[i][bit] for t in trees)
                return
            for combo in product(*(samples[c] for c in children)):
                inputs = dict(zip(children, combo))

                def evaluate(t, j, v):
                    if v in inputs:
                        return inputs[v][1][j]
                    a, b = t.children[v]
                    return combine(t.gates[v], evaluate(t, j, a),
                                   evaluate(t, j, b), q)
                yield sum(w for w, _ in combo), tuple(
                    evaluate(t, j, node) for j, t in enumerate(trees))

        candidates = list(make())
        explored += len(candidates)
        samples[node] = generators(candidates, q)
        max_samples = max(max_samples, len(samples[node]))
    stats = (max_arity, max_samples, explored)
    for word, vecs in samples[root]:
        if sum(t.output[0]*x+t.output[1]*y
               for t, (x, y) in zip(trees, vecs)) % q:
            assert sum(t.value(word, q) for t in trees) % q
            return word, stats
    return None, stats


def bitsum(trees, q, word):
    return sum(t.value(word, q) for t in trees) % q


def exhaustive(trees, q):
    word, stats = pit(trees, q)
    values = [bitsum(trees, q, a) for a in range(trees[0].root+1)]
    assert (word is not None) == any(values)
    if word is not None:
        assert values[word] != 0
    return len(values), int(word is None), stats


def triples(m, a):
    parts = []
    for j in range(m):
        i = 3*j
        if (a & j).bit_count() % 2:
            parts.append((i, (i+1, i+2)))
        else:
            parts.append(((i, i+1), i+2))
    return fold(parts)


def walsh(m):
    # Sum of m characters equals m exactly when the first log2(m) bits are 0.
    # Every pair of distinct layouts disagrees on m/2 disjoint triples.
    assert m > 1 and m & (m-1) == 0
    out = []
    for a in range(m):
        leaves = [((1, 0), (-1 if a >> i & 1 else 1, 0))
                  for i in range(3*m)]
        out.append(Tree(triples(m, a), leaves, lambda _: MUL, (1, 0)))
    for a in range(m):
        for b in range(a):
            assert sum(((a ^ b) & j).bit_count() % 2 for j in range(m)) == m//2
    return out


def matching(t):
    # For each nonzero XOR shift, check equality on its matching and selector.
    n = 1 << t
    out = []
    for a in range(1, n):
        pairs = [(i, i ^ a) for i in range(n) if i < (i ^ a)]
        layout = (fold(pairs), fold(list(range(n, n+t))))
        leaves = [BASIS] * n
        for i in range(t):
            leaves.append(tuple((int(bit == (a >> i & 1)), 0) for bit in (0, 1)))
        out.append(Tree(layout, leaves, lambda s: EQUAL if
                        s.bit_count() == 2 and s < 1 << n else MUL, (1, 0)))
    return out


def main():
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    rng = Random(SEED)
    tests = addresses = zeros = 0
    for q in (2, 4, 8, 16):
        for m in (2, 3):
            for trial in range(8):
                n = 3*m
                trees = []
                for a in range(4):
                    leaves = [tuple(tuple(rng.randrange(q) for _ in range(2))
                                    for _ in range(2)) for _ in range(n)]
                    trees.append(Tree(triples(m, a), leaves,
                                 lambda _: tuple(rng.randrange(q) for _ in range(8)),
                                 (rng.randrange(q), rng.randrange(q))))
                if trial % 3 == 0:
                    # Independent gate-level descriptions with exact additive inverses.
                    for t in tuple(trees):
                        u = Tree(triples(m, trees.index(t)), t.leaves,
                                 lambda v: t.gates[v], tuple(-x for x in t.output))
                        trees.append(u)
                count, vanishes, _ = exhaustive(trees, q)
                tests += 1
                addresses += count
                zeros += vanishes
    print('Random tests, exhaustive addresses, vanishing sums:', tests, addresses, zeros)
    for t in (2, 3):
        trees = matching(t)
        count, vanishes, stats = exhaustive(trees, 8)
        assert not vanishes
        neg = matching(t)
        for u in neg:
            u.output = (-1, 0)
        assert exhaustive(trees + neg, 8)[1]
        print('XOR matchings, trees, exhaustive addresses (both cases):', len(trees), 2*count)
    for m in (4, 16, 64):
        trees = walsh(m)
        for q in (m, 2*m):
            word, stats = pit(trees, q)
            assert (word is None) == (q == m)
            if word is not None:
                assert word % m == 0 and bitsum(trees, q, word) == m
            if m == 4:
                exhaustive(trees, q)
            print('Walsh:', m, 'trees,', 3*m, 'bits, mod', q, 'zero:', word is None,
                  'max arity, max retained, candidates:', stats)


if __name__ == '__main__':
    main()

"""Finite comparisons for both theorems. Python 3.10+, standard library."""
from itertools import product
from random import Random
from layouts import Node, Tree, diagonal, reduce_columns, check as check_layouts
from clusters import main as check_clusters


def words(ids):
    return [dict(zip(ids, x)) for x in product((0, 1), repeat=len(ids))]


def dimension(cols, modulus):
    """Enumerate the full image and its double for a small cut."""
    span = {(0,) * len(cols[0])}
    for c in cols:
        span = {tuple((a + t*b) % modulus for a, b in zip(x, c, strict=True))
                for x in span for t in range(modulus)}
    doubles = {tuple(2*a % modulus for a in x) for x in span}
    d = (len(span)//len(doubles)).bit_length() - 1
    assert len(span) == (1 << d) * len(doubles)
    return d


def verify_compression(table, q, divisor):
    """Small-table variant of Theorem 2.1 with all complementary assignments."""
    assert all(x % divisor == 0 for x in table)

    def val(w):
        return table[4*w[0]+2*w[1]+w[2]]

    def build(ids):
        if len(ids) == 1:
            candidates = words(ids)
        else:
            left, a = build(ids[:1])
            right, b = build(ids[1:])
            candidates = [x | y for x, y in product(a, b)]
        ys = words([j for j in range(3) if j not in ids])

        def column(x):
            return tuple(val(x | y) for y in ys)

        keep, expansion = reduce_columns([column(x) for x in candidates], q)
        allcols = [column(x) for x in words(ids)]
        smaller = [tuple(x//divisor for x in col) for col in allcols]
        assert dimension(allcols, q) == len(keep) == dimension(smaller, q//divisor)
        if len(ids) == 1:
            node = Node(len(keep), bit=ids[0], vectors=tuple(expansion))
        else:
            terms = tuple((k, i, j, c) for (i, j), vector in zip(
                product(range(left.d), range(right.d)), expansion, strict=True)
                for k, c in enumerate(vector) if c)
            node = Node(len(keep), children=(left, right), terms=terms)
        return node, [candidates[i] for i in keep]

    root, sample = build([0, 1, 2])
    g = Tree(root, tuple(val(w) for w in sample))
    quotient = Tree(root, tuple(v//divisor for v in g.weights))
    for w in words([0, 1, 2]):
        assert g.value(w, q) == val(w)
        assert quotient.value(w, q//divisor) == val(w)//divisor


def check_annihilators():
    """Check the separation step of Theorem 3.1 for every two-column list mod 4."""
    q = 4
    pairs = list(product(range(q), repeat=2))
    for cols in product(pairs, repeat=2):
        u, _, pivots = diagonal(cols, q)
        forms = [tuple((q // p) * c % q for c in row)
                 for row, p in zip(u, pivots+[q]*(2-len(pivots)), strict=True)]
        detected = {w for w in pairs if all(
            sum(a*b for a, b in zip(w, f, strict=True)) % q == 0 for f in forms)}
        span = {tuple((i*x+j*y) % q for x, y in zip(*cols, strict=True))
                for i, j in pairs}
        assert detected == span
    print('Annihilator checks modulo 4:', len(pairs)**2)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions must be enabled')
    check_layouts()
    tables = list(product((0, 2), repeat=8))
    for table in tables:
        verify_compression(table, 4, 2)
    rng = Random(417)
    for _ in range(64):
        verify_compression([2*rng.randrange(4) for _ in range(8)], 8, 2)
    print('Compressed three-bit tables: 256 modulo 4, 64 modulo 8')
    check_annihilators()
    check_clusters()

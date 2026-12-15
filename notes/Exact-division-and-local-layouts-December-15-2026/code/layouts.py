"""Exact finite tests for tensor comparison and division. Python 3.10+."""
from dataclasses import dataclass, replace
from itertools import product
from random import Random


def eye(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def mv(matrix, column, q):
    return tuple(sum(a * x for a, x in zip(row, column, strict=True)) % q
                 for row in matrix)


def diagonal(columns, q):
    """Return U, V, nonzero entries of UAV, for A given by columns."""
    a = [list(row) for row in zip(*columns, strict=True)]
    d, n = len(a), len(columns)
    u, v, pivots = eye(d), eye(n), []
    for k in range(min(d, n)):
        p, i, j = min(((a[i][j] & -a[i][j]) or q, i, j)
                      for i in range(k, d) for j in range(k, n))
        if p == q:
            break
        pivots.append(p)
        inv = pow(a[i][j] // p, -1, q)
        for m in (a, u):
            m[k], m[i] = m[i], m[k]
            m[k] = [(inv * x) % q for x in m[k]]
        for m in (a, v):
            for row in m:
                row[k], row[j] = row[j], row[k]
        for i in range(k + 1, d):
            b = a[i][k] // p
            if b:
                for m in (a, u):
                    m[i] = [(x - b * y) % q for x, y in zip(m[i], m[k])]
        for j in range(k + 1, n):
            b = a[k][j] // p
            if b:
                for m in (a, v):
                    for row in m:
                        row[j] = (row[j] - b * row[k]) % q
    return u, v, pivots


def reduce_columns(columns, q):
    """Select actual generators via M/2M and solve for all expansions."""
    if not columns:
        return [], []
    u, _, pivots = diagonal(columns, q)
    chosen, basis = [], {}
    for i, col in enumerate(columns):
        mask = sum(((x // p) % 2) << j
                   for j, (x, p) in enumerate(zip(mv(u, col, q), pivots)))
        while mask:
            j = mask.bit_length() - 1
            if j not in basis:
                chosen.append(i)
                basis[j] = mask
                break
            mask ^= basis[j]
    assert len(chosen) == len(pivots) <= len(columns[0])
    selected = [columns[i] for i in chosen]
    u, v, pivots = diagonal(selected, q)
    expansion = []
    for col in columns:
        rhs = mv(u, col, q)
        coeff = mv(v, [x // p for x, p in zip(rhs, pivots)], q)
        assert (mv(list(zip(*selected)), coeff, q) if selected
                else (0,) * len(col)) == col
        expansion.append(coeff)
    return chosen, expansion


@dataclass(frozen=True)
class Node:
    d: int
    bit: int | None = None
    vectors: tuple = ()
    children: tuple = ()
    terms: tuple = ()  # (output, left, right, coefficient)

    def combine(self, x, y, q):
        out = [0] * self.d
        for k, i, j, a in self.terms:
            out[k] += x[i] * y[j] * a
        return tuple(z % q for z in out)

    def evaluate(self, word, q):
        if self.bit is not None:
            return self.vectors[word[self.bit]]
        return self.combine(*(c.evaluate(word, q) for c in self.children), q)


@dataclass(frozen=True)
class Tree:
    root: Node
    weights: tuple

    def value(self, word, q):
        return mv([self.weights], self.root.evaluate(word, q), q)[0]


def sample(node, q, rules):
    """Return actual samples, their outputs and the coefficient tree."""
    if node.bit is not None:
        candidates = [(((node.bit, b),), node.vectors[b]) for b in (0, 1)]
    else:
        (left, lnode), (right, rnode) = [sample(c, q, rules) for c in node.children]
        candidates = [(a + b, node.combine(x, y, q))
                      for (a, x), (b, y) in product(left, right)]
    indices, expansion = reduce_columns([x for _, x in candidates], q)
    kept = [candidates[i] for i in indices]
    for (a, _), co in zip(candidates, expansion):
        if a not in [b for b, _ in kept]:
            rules.append([(a, 1)] + [(b, -w) for (b, _), w in zip(kept, co) if w])
    if node.bit is not None:
        rebuilt = Node(len(kept), node.bit, tuple(expansion))
    else:
        terms = tuple((k, i, j, w)
                      for (i, j), co in zip(product(range(lnode.d), range(rnode.d)), expansion)
                      for k, w in enumerate(co) if w)
        rebuilt = Node(len(kept), children=(lnode, rnode), terms=terms)
    return kept, rebuilt


def residual(tree, rule, q):
    """Build a weighted direct sum of full pinned copies in one layout."""
    pins = [dict(a) for a, _ in rule]

    def build(v):
        if v.bit is not None:
            vectors = tuple(tuple(x for a in pins for x in v.vectors[a.get(v.bit, b)])
                            for b in (0, 1))
            return Node(v.d * len(rule), v.bit, vectors)
        l, r = v.children
        terms = tuple((k + t * v.d, i + t * l.d, j + t * r.d, w)
                      for t in range(len(rule)) for k, i, j, w in v.terms)
        return Node(v.d * len(rule), children=(build(l), build(r)), terms=terms)
    weights = tuple(u * w % q for _, u in rule for w in tree.weights)
    return Tree(build(tree.root), weights)


def compare(trees, q, trace):
    """Test the sum by recursion alone, without enumerating outside words."""
    trace.append(len(trees))
    rules = []
    kept, _ = sample(trees[0].root, q, rules)

    def nonzero(x):
        return sum(t.value(x, q) for t in trees) % q

    for a, _ in kept:
        if nonzero(dict(a)):
            return dict(a)
    if len(trees) > 1:
        for rule in rules:
            y = compare([residual(t, rule, q) for t in trees[1:]], q, trace)
            if y is not None:
                for a, _ in rule:
                    x = y | dict(a)
                    if nonzero(x):
                        return x
                raise AssertionError("failed to lift residual witness")
    return None


def quotient(tree, q, divisor):
    kept, rebuilt = sample(tree.root, q, [])
    values = [tree.value(dict(a), q) for a, _ in kept]
    assert all(v % divisor == 0 for v in values)
    modulus = q // divisor

    def reduce_node(v):
        return replace(v, vectors=tuple(tuple(x % modulus for x in row) for row in v.vectors),
                       children=tuple(reduce_node(c) for c in v.children),
                       terms=tuple((k, i, j, x % modulus) for k, i, j, x in v.terms))
    return Tree(reduce_node(rebuilt), tuple(v // divisor for v in values))


def make(layout, leaf, terms, weights):
    def visit(t):
        if isinstance(t, int):
            return Node(len(weights), t, leaf(t))
        return Node(len(weights), children=tuple(visit(c) for c in t), terms=terms())
    return Tree(visit(layout), weights)


def check():
    rng = Random(71639)
    layouts = [((0, 1), (2, 3)), ((0, 2), (1, 3)), ((0, 3), (1, 2))]
    words = list(product(range(2), repeat=4))
    for q in (4, 8):
        # Independently verify minimal generator count by enumerating M and 2M.
        vectors = list(product(range(q), repeat=2))
        matrix_count = 0
        for cols in product(vectors, repeat=2):
            chosen, _ = reduce_columns(cols, q)
            span = {mv(list(zip(*cols)), z, q) for z in vectors}
            twice = {(2 * a % q, 2 * b % q) for a, b in span}
            assert len(span) == len(twice) * 2 ** len(chosen)
            matrix_count += 1
        tested = zero = deep = divided = 0

        def verify(trees, force=False):
            nonlocal tested, zero, deep
            trace = []
            x = compare(trees, q, trace)
            direct = {w: sum(t.value(w, q) for t in trees) % q for w in words}
            assert (x is None) == (not any(direct.values()))
            if x is not None:
                assert direct[tuple(x[i] for i in range(4))]
            if force:
                assert 1 in trace
            tested += 1
            zero += (x is None)
            deep += (1 in trace)
            return x

        # Sum is e*x0*x1. For e=q/2 a witness must survive two eliminations.
        for a, b, c in product(range(2), repeat=3):
            for e in (0, q // 2):
                def first(i):
                    return ((1,), (1,))

                def second(i):
                    return ((1,), (1 + int(i == 0),))

                def third(i):
                    return tuple(((2 + x * int(i == 0)) if i == 0 else 1,
                                  x if i in (0, 1) else 1) for x in range(2))

                test = [make(layouts[0], first, lambda: ((0, 0, 0, 1),), (1,)),
                        make(layouts[1], second, lambda: ((0, 0, 0, 1),), (1,)),
                        make(layouts[2], third, lambda: ((0, 0, 0, 1), (1, 1, 1, 1)), (q - 1, e))]
                # Relabel all leaves by the same XOR permutation or reverse layout order.
                shift = a + 2 * b

                def permute(v):
                    if v.bit is not None:
                        return replace(v, bit=v.bit ^ shift)
                    return replace(v, children=tuple(permute(z) for z in v.children))

                test = [replace(t, root=permute(t.root)) for t in test]
                x = verify(test[::-1] if c else test, force=not c)
                assert (x is None) == (e == 0)
                if e:
                    assert x[shift] == x[1 ^ shift] == 1

        def vector():
            return (rng.randrange(q), rng.randrange(q))

        def terms():
            return tuple((k, i, j, rng.randrange(q))
                         for k, i, j in product(range(2), repeat=3))

        for _ in range(40):
            trees = [make(t, lambda i: (vector(), vector()), terms, vector()) for t in layouts]
            verify(trees)
            for tree in trees:
                # Include an intentionally divisible table even when the random output is odd.
                for factor in (1, 2):
                    g = replace(tree, weights=tuple(factor * x % q for x in tree.weights))
                    values = [g.value(w, q) for w in words]
                    for divisor in (1, 2, 4):
                        if divisor < q and all(x % divisor == 0 for x in values):
                            quotient_tree = quotient(g, q, divisor)
                            assert [quotient_tree.value(w, q // divisor) for w in words] == [
                                x // divisor for x in values]
                            divided += 1
        print(f"mod {q}: {matrix_count} matrices, {tested} triples ({zero} zero,"
              f" {deep} reached one tree), {divided} quotient tables")


if __name__ == "__main__":
    check()

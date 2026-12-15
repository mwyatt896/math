"""One-coordinate off-grid test for cubic positive exact-one systems.

Run with Python 3.9+ (standard library only). Repeated clauses are allowed.
The examples use exhaustive enumeration. This is a check of the algebra,
not a polynomial-time evaluator for arbitrary formulas.

For a row of three distinct variables use its multilinear exact-one
indicator. F is the product of rows, and P is its Boolean multilinear
reduction (x_i^2=x_i). At a point with x_i=t and other entries 1/2,

  F = ((2-t)/4)^3 * (3/8)^(n-3),
  2^(n-1) P = (1-t) C_0 + t C_1,

where C_b counts solutions having bit i equal to b. At t=2 the raw
answer is always zero. The canonical answer has sign of 2*C_1-C_0.
When only one branch is viable, that sign identifies it. When both
are viable either bit is safe, and on a dead prefix any answer is fine.

This file independently computes P by multilinear coefficient inversion,
counts solutions, and checks the local boundary interpretation.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from math import prod

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def systems(n):
    triples = list(combinations(range(n), 3))
    deg = [0] * n
    def visit(start, rows):
        left = n - len(rows)
        if any(d + left < 3 for d in deg):
            return
        if not left:
            yield tuple(rows)
            return
        for j in range(start, len(triples)):
            row = triples[j]
            if any(deg[i] == 3 for i in row):
                continue
            for i in row:
                deg[i] += 1
            yield from visit(j, rows + [row])
            for i in row:
                deg[i] -= 1
    yield from visit(0, [])


def gate(a, b, c):
    return a + b + c - 2*(a*b + b*c + a*c) + 3*a*b*c


def solutions(n, rows):
    return [bits for bits in product((0, 1), repeat=n)
            if all(sum(bits[i] for i in row) == 1 for row in rows)]


def canonical(n, rows):
    """Obtain squarefree coefficients by finite differences on the cube."""
    coeff = [prod(gate(*((x >> i) & 1 for i in row)) for row in rows)
             for x in range(1 << n)]
    for i in range(n):
        bit = 1 << i
        for x in range(1 << n):
            if x & bit:
                coeff[x] -= coeff[x ^ bit]
    return [(c, [i for i in range(n) if x >> i & 1])
            for x, c in enumerate(coeff) if c]


def boundary(rows, i):
    """Summarize the residual formula on the at most six neighbors."""
    pairs = [tuple(v for v in row if v != i) for row in rows if i in row]
    remaining = [row for row in rows if i not in row]
    assert len(pairs) == 3
    possible = set()
    for w in solutions(len(rows), remaining):
        if w[i]:
            continue  # The removed bit is unassigned. Count each suffix once.
        if all(w[u]+w[v] == 0 for u, v in pairs):
            possible.add(1)
        if all(w[u]+w[v] == 1 for u, v in pairs):
            possible.add(0)
    return possible


def check(rows):
    n = len(rows)
    ws = solutions(n, rows)
    coeff = canonical(n, rows)
    signs = []
    for i in range(n):
        counts = [sum(w[i] == b for w in ws) for b in (0, 1)]
        z = [Q(1, 2)]*n
        z[i] = Q(2)
        raw = prod(gate(*(z[j] for j in row)) for row in rows)
        reduced = sum(c*prod(z[j] for j in support) for c, support in coeff)
        assert raw == 0
        s = 2*counts[1] - counts[0]
        assert reduced * (1 << (n-1)) == s
        assert boundary(rows, i) == {w[i] for w in ws}
        if ws:
            assert counts[int(s >= 0)] > 0
        signs.append(s)
    for row in rows:
        assert sum(signs[j] for j in row) == 0
        if ws:
            i = next(j for j in row if signs[j] >= 0)
            assert any(w[i] and sum(w) == n//3 for w in ws)
            assert max(sum((i == j) == bool(w[j]) for j in range(n))
                       for w in ws) == 2*n//3+1
    return ws, signs


def main():
    total = queries = sat = 0
    for n in range(3, 7):
        for rows in systems(n):
            ws, _ = check(rows)
            total += 1
            sat += int(bool(ws))
            queries += n
    assert total == 574 and queries == 3417
    print(f"{total} systems, {sat} satisfiable, {queries} marked coordinates passed.")
    f = ((0,1,2), (0,1,3), (0,2,4), (1,4,5), (2,3,5), (3,4,5))
    g = tuple(tuple(1-i if i < 2 else i for i in row) for row in f)
    for rows, expected in [(f, 2), (g, -1)]:
        ws, vals = check(rows)
        assert len(ws) == 1 and vals[0] == expected
        print("Unique solution", ''.join(map(str,ws[0])),
              "raw 0, reduced", Q(vals[0], 32))


if __name__ == "__main__":
    main()

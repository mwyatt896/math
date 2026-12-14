"""Integer potential search for supplied single-clause deletion witnesses.

walk(clauses, witnesses, center) takes nonzero signed literals in clauses.
Assignments are sets of positive variable names. The result is a satisfying
set and its flip sequence, or (None, []) if the criterion does not apply.
The latter gives no information about unsatisfiability.
"""
from itertools import combinations
from random import Random


def walk(clauses, witnesses, center=()):
    clauses = [tuple(c) for c in clauses]
    rows = list(map(set, witnesses))
    center = set(center)
    m = len(clauses)
    if len(rows) != m or any(len(c) > 3 or 0 in c for c in clauses):
        raise ValueError('Supply one deletion witness per width-at-most-3 clause')
    names = sorted({abs(x) for c in clauses for x in c}.union(center, *rows))
    if names and names[0] < 1:
        raise ValueError('Assignments contain positive variable names only')
    n = len(names)
    bit = {v: 1 << j for j, v in enumerate(names)}

    def pack(values):
        return sum(bit[v] for v in values)

    def unpack(x):
        return {v for v in names if x & bit[v]}

    masks = [(pack({t for t in c if t > 0}), pack({-t for t in c if t < 0}))
             for c in clauses]

    def failed(x):
        return (i for i, (pos, neg) in enumerate(masks)
                if not (x & pos) and (x & neg) == neg)

    w = list(map(pack, rows))
    x = pack(center)
    candidate = None
    for i, u in enumerate(w):
        bad = list(failed(u))
        if not bad:
            candidate = u
        elif bad != [i]:
            raise ValueError('Invalid deletion witness at row %d' % i)
    if next(failed(x), None) is None:
        return unpack(x), []
    if candidate is not None:
        return unpack(candidate), []
    if m == 1:
        if not clauses[0]:
            return None, []
        v = abs(clauses[0][0])
        return unpack(x ^ bit[v]), [v]

    popcount = getattr(int, 'bit_count', lambda t: bin(t).count('1'))
    r = max(popcount(x ^ u) for u in w)
    assert r > 0
    b = 2*(r+1)
    scale = b**n
    # V is represented as V*b^n. The score differences use 2*b^n.
    weights = [r**d * b**(n-d) for d in range(n+1)]
    offset = (2 + 3*r)*scale
    num, den = b*b + 2*r*r, 3*r*b  # a = num/den
    assert num > den and (num-den)*3*(r+1) >= den
    assert (num-den)*(2+3*r) == 2*(num - 3*r*r)

    def score(y):
        return 2*sum(weights[popcount(y ^ u)] for u in w) - offset

    gap = score(x)
    if gap <= 0:
        return None, []
    # After every 3(r+1) flips the positive integer gap at least doubles.
    limit = 3*(r+1)*(2*m*scale).bit_length()
    flips = []
    while True:
        j = next(failed(x), None)
        if j is None:
            return unpack(x), flips
        moves = [(score(x ^ bit[v]), v) for v in sorted(set(map(abs, clauses[j])))]
        assert den*sum(s for s, _ in moves) >= len(moves)*num*gap
        best, v = max(moves)
        assert den*best >= num*gap and best > gap
        x ^= bit[v]
        flips.append(v)
        assert len(flips) <= limit
        gap = best


def test():
    # Ground truth by direct literal evaluation, independent of bit packing.
    def sat(F, x):
        return all(any((t > 0) == (abs(t) in x) for t in c) for c in F)

    rng = Random(314159)
    checks = steps = 0
    for s, k, repeats in [(1, 17, 5), (2, 26, 4), (3, 40, 3), (4, 66, 1)]:
        # Each triple requires a choice, with the preferred bit in every
        # row except its own. Independent pair exclusions contribute strict
        # rows at distance s+2. Random reflections and relabeling obscure
        # the preferred literals and start from nonzero centers.
        targets = {1+3*i for i in range(s)}
        pairs = list(combinations(range(3*s+1, 3*s+k+1), 2))
        F = [(i, i+1, i+2) for i in sorted(targets)] + [(-a,-b) for a,b in pairs]
        W = [targets-{i} for i in sorted(targets)] + [targets | {a,b} for a,b in pairs]
        r = s+2
        # 2.72 is an upper bound on e, used solely to check test inputs.
        assert 200*len(F) > 272*(2+3*r)*(1 << r)
        for _ in range(repeats):
            labels = list(range(1, 3*s+k+1))
            rng.shuffle(labels)
            center = {v for v in labels if rng.getrandbits(1)}

            def lit(t):
                v = labels[abs(t)-1]
                return v if (t > 0) != (v in center) else -v

            order = list(range(len(F)))
            rng.shuffle(order)
            f = [tuple(map(lit, F[i])) for i in order]
            w = [center ^ {labels[v-1] for v in W[i]} for i in order]
            assert all(not sat([c], y) for c, y in zip(f, w))
            answer, flips = walk(f, w, center)
            assert answer is not None and sat(f, answer)
            assert len(flips) == s and answer == center ^ set(flips)
            checks += 1
            steps += len(flips)
        print('Strict instance: clauses=%d radius=%d flips=%d trials=%d'
              % (len(F), r, s, repeats))
    # The exact gap test can succeed below the displayed sufficient bound.
    f = [(1,)] + [(-i,) for i in range(2, 31)]
    w = [set()] + [{1,i} for i in range(2, 31)]
    assert walk(f,w) == ({1}, [1])
    assert walk([(1,),(-1,)], [set(),{1}]) == (None, [])
    assert walk([(1,),(2,)], [{2},{1}]) == (None, [])
    assert walk([(1,),(2,)], [{1,2},{1,2}], {1,2}) == ({1,2}, [])
    assert walk([(1,)], [set()]) == ({1}, [1])
    assert walk([()], [set()]) == (None, [])
    assert walk([], []) == (set(), [])
    try:
        walk([(1,),(2,)], [set(), {1}])
    except ValueError:
        pass
    else:
        raise AssertionError('Invalid row accepted')
    print('Strict trials:', checks, 'verified greedy moves:', steps)
    print('Exact threshold, inapplicable cases and boundary tests passed.')


if __name__ == '__main__':
    test()

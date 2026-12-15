"""Finite tests for the additional length-two projection promise.

A kernel representation is used throughout. This independently enumerates
every allowed kernel by extending it one generator at a time. Coefficients
are binary residue digits. Tested with Z/4 and F2[t]/(t^2).
"""
from collections import Counter
import json
from rings import Ring

if not __debug__:
    raise SystemExit("Run without -O")


def test(kind):
    R = Ring(kind, 2, 2, 4)
    # W is the span of the first two coordinates over F_2.
    residue = lambda x: tuple(a % 2 for a in x)
    in_W = lambda v: v[2:] == (0, 0)
    vectors = {residue(x) for x in R.U}
    W = {v for v in vectors if in_W(v)}
    layer = {v: R.shift(v) for v in vectors}
    barred = {layer[v] for v in vectors - W}
    allowed = [x for x in R.U if in_W(residue(x))]
    # Every generator of a legal K has residue in W. A forbidden
    # relation persists under extensions, so pruning loses no legal K.
    kernels = [frozenset([R.zero])]
    seen = set(kernels)
    lines = {x: R.span([x]) for x in allowed}
    for K in kernels:
        for x, L in lines.items():
            if x in K:
                continue
            S = frozenset(R.axpy(a, 1, b) for a in K for b in L)
            if S & barred or S in seen:
                continue
            kernels.append(S)
            seen.add(S)
    assert len(kernels) == 57
    directions = list(R.directions())
    assert len(directions) == 120
    rows = {}
    lengths = Counter()
    for K in kernels:
        U = {v for v in vectors if layer[v] in K}
        assert U <= W
        # Compute D with the actual dot product. Recheck every answer
        # by enumerating image sets without invoking the lifting lemma.
        D = [y for y in R.U if all(R.dot(x, y) == 0 for x in K)]
        assert len(D) * len(K) == len(R.U)
        image = {x: len({R.dot(x, y) for y in D}) for x in directions}
        assert all(c in (1, 2, 4) for c in image.values())
        assert all((image[x] == 1) == (x in K) for x in directions)
        rows[K] = tuple(image[x] for x in directions)

        cache = {}

        def query(x):
            cache[x] = image[x]
            return cache[x]

        learned = {R.zero}
        for v in W - {R.zero}:
            if query(v) < 4:
                learned.add(v)
        assert learned == U
        generators = [layer[v] for v in learned]
        for v in learned - {R.zero}:
            # Test one normalized lift per coset modulo the learned U,
            # including the cached first lift. Continue after successes
            # to check the stated worst-case allowance without shortcuts.
            lifts = sorted(x for x in directions if residue(x) == v)
            covered = set()
            for x in lifts:
                if x in covered:
                    continue
                covered.update(R.axpy(x, 1, layer[u]) for u in learned)
                if query(x) == 1:
                    generators.append(x)
        assert R.span(generators) == K
        assert len(cache) == 3 + (len(learned)-1)*(16//len(learned)-1)
        lengths[len(cache)] += 1

    base = frozenset(layer[v] for v in W)
    covers = set()
    for x in directions:
        if residue(x) not in W:
            continue
        H = R.span(list(base) + [x])
        assert H in seen and len(H) != len(base)
        C = frozenset(i for i, (a,b) in enumerate(zip(rows[base], rows[H])) if a != b)
        assert C
        covers.add(C)
    assert len(covers) == 12 and sum(map(len, covers)) == len(set().union(*covers)) == 24
    assert max(lengths) == 12
    return dict(kind=kind, kernels=len(kernels), lengths=dict(lengths),
                disjoint_witness_sets=len(covers))


if __name__ == "__main__":
    print(json.dumps([test(k) for k in "ZT"], indent=2, sort_keys=True))

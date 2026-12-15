"""Triangle certificate and one-layer decoder for registered Hat tilings.

Use the signed pose convention of local_star.py. A call to decode assumes
that the observed ring comes from a plane tiling. It checks only triangles
touching the hole. On arbitrary inputs a solution need not extend globally.
Run with Python 3.10+ and assertions enabled.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
import json
from pathlib import Path

from local_star import STAR, NEIGHBOURS, enumerate_words, footprint


def add(p, q):
    return p[0] + q[0], p[1] + q[1]


SHIFTS = [tuple(add(d, p) for p in STAR) for d in NEIGHBOURS]
FACES = [(STAR[0], STAR[1 + i], STAR[1 + (i + 1) % 6]) for i in range(6)]
ZERO = (0,) * 7
ALPHABET = frozenset(range(-6, 7))


def prune(words):
    """Use the old dictionary for every direction in a complete round."""
    trace = [len(words)]
    while True:
        live = set(words)
        for sites in SHIFTS:
            pairs = [(STAR.index(p), j) for j, p in enumerate(sites) if p in STAR]
            assert len(pairs) == 4
            right = {tuple(w[j] for _, j in pairs) for w in words}
            live = {w for w in live if tuple(w[i] for i, _ in pairs) in right}
        trace.append(len(live))
        if live == words:
            return live, trace
        words = live


def relations(words):
    return tuple(frozenset((w[0], w[i + 1], w[(i + 1) % 6 + 1]) for w in words)
                 for i in range(6))


def star_join(tables):
    """Build words (c,a1,...,a6) in order, then close the cycle."""
    paths = tables[0]
    for table in tables[1:5]:
        paths = {p + (z,) for p in paths for c, y, z in table
                 if (p[0], p[-1]) == (c, y)}
    return {p for p in paths if (p[0], p[-1], p[1]) in tables[5]}


def extensions(word, words):
    """Join all six shifted stars on every site assigned so far."""
    start = dict(zip(STAR, word))
    partials = [start]
    for sites in SHIFTS:
        choices = [dict(zip(sites, w)) for w in words]
        choices = [d for d in choices if all(d[k] == start[k] for k in d.keys() & start.keys())]
        partials = [{**s, **d} for s in partials for d in choices
                    if all(s[k] == d[k] for k in s.keys() & d.keys())]
        if not partials:
            break
    assert all(len(s) == 19 for s in partials)
    return partials


def covers_center(word):
    sectors = [j for p, c in zip(STAR, word) if c
               for x, y, j in footprint(p, c) if x == y == 0]
    return sorted(sectors) == list(range(6))


@lru_cache(maxsize=1)
def catalogue():
    return relations(prune(enumerate_words())[0])


def verify_certificate():
    words, trace = prune(enumerate_words())
    assert trace == [948, 500, 368, 320, 320]
    assert all(covers_center(w) for w in words)
    print("Synchronous star filtering:", trace)
    tables = relations(words)
    assert all(len(t) == 109 and (0, 0, 0) in t for t in tables)
    print("Oriented triple counts:", [len(t) for t in tables])
    raw = star_join(tables)
    assert words | {ZERO} <= raw
    survivors, trace = prune(raw)
    assert trace == [637, 441, 345, 345]
    print("Synchronous triangle-star filtering:", trace)
    final = words | {ZERO}
    extra = survivors - final
    assert final <= survivors and len(extra) == 24
    assert all(not extensions(w, survivors) for w in extra)
    answer = extensions(ZERO, final)
    assert len(answer) == 1 and set(answer[0].values()) == {0}
    print("No radius-two extension for any of the 24 extra nonzero stars.")
    print("The zero star extends uniquely to 19 zeros after these exclusions.")


def first_layer(hole):
    return {add(p, d) for p in hole for d in NEIGHBOURS} - set(hole)


def touching(hole):
    """List each ordered test with at least one vertex in the hole once."""
    for i, face in enumerate(FACES):
        centers = {(a - u, b - v) for a, b in hole for u, v in face}
        for p in sorted(centers):
            yield i, tuple(add(p, d) for d in face)


def decode(hole, ring):
    """Return the first passing filling, using only first-layer readings."""
    hole = set(hole)
    if set(ring) != first_layer(hole):
        raise ValueError("Supply exactly the first exterior layer")
    if any(type(v) is not int or v not in ALPHABET for v in ring.values()):
        raise ValueError("Use integer symbols from -6 to 6")
    tables = catalogue()
    checks = list(touching(hole))
    # Each search node stores one candidate set per missing site.
    stack = [dict.fromkeys(hole, ALPHABET)]
    while stack:
        domains = stack.pop()
        changed = True
        consistent = True
        while changed and consistent:
            changed = False
            for i, face in checks:
                a, b, c = [domains[p] if p in hole else (ring[p],) for p in face]
                matches = [(x, y, z) for x, y, z in tables[i] if x in a and y in b and z in c]
                if not matches:
                    consistent = False
                    break
                for j, p in enumerate(face):
                    if p in hole:
                        keep = frozenset(t[j] for t in matches)
                        if keep != domains[p]:
                            domains[p] = keep
                            changed = True
        if not consistent:
            continue
        options = [(len(d), p) for p, d in domains.items() if len(d) > 1]
        if not options:
            return {p: next(iter(d)) for p, d in domains.items()}
        _, p = min(options)
        for symbol in sorted(domains[p]):
            stack.append({**domains, p: frozenset([symbol])})
    raise ValueError("No filling passes all incident triangles")


def decode_noisy(hole, readings, errors, omissions):
    """Vote on the original hole. Supply all layers with None at flagged sites."""
    if any(type(n) is not int or n < 0 for n in (errors, omissions)):
        raise ValueError("Error and omission budgets must be nonnegative integers")
    target = sorted(set(hole))
    inside = set(target)
    layers = []
    for _ in range(2 * errors + omissions + 1):
        layer = first_layer(inside)
        layers.append(layer)
        inside.update(layer)
    if set(readings) != inside.difference(target):
        raise ValueError("Supply each exterior site, flagging omissions with None")
    if sum(v is None for v in readings.values()) > omissions:
        raise ValueError("Omission budget exceeded")
    votes = Counter()
    inside = set(target)
    for layer in layers:
        ring = {p: readings[p] for p in layer}
        if None not in ring.values():
            try:
                result = decode(inside, ring)
                vote = tuple(result[p] for p in target)
            except ValueError:
                vote = (0,) * len(target)
            votes[vote] += 1
        inside.update(layer)
    winner, count = votes.most_common(1)[0]
    if 2 * count <= sum(votes.values()):
        raise ValueError("No strict majority")
    return dict(zip(target, winner))


def signed(label):
    return label if label <= 6 else 6 - label


def verify_geometry():
    """Match the reference polygon and the independent centroid representation."""
    from independent import KITES, POSES, shift, turn
    outline = ((0, 0), (-1, -1), (0, -2), (1, -2), (2, -2), (2, -1), (4, -2),
               (5, -1), (4, 0), (3, 0), (2, 2), (0, 3), (0, 2), (-1, 2))
    kite = ((0, 0), (-1, -1), (0, -2), (1, -2))

    def edges(poly):
        return Counter(zip(poly, poly[1:] + poly[:1]))

    boundary = Counter()
    for x, y, j in footprint((0, 0), 1):
        base = (2 * x - 2 * y, 2 * x + 4 * y)
        boundary.update(edges(tuple(add(base, turn(p, j)) for p in kite)))
    reverse = Counter({(b, a): n for (a, b), n in boundary.items()})
    assert boundary - reverse == edges(outline)
    for label, pose in enumerate(POSES, 1):
        cells = footprint((0, 0), signed(label))
        assert {shift(KITES[j], (x, y)) for x, y, j in cells} == set(pose)
    print("Reference boundary and all 12 pose conversions verified.")


def test_decoder():
    from independent import ball
    sample = {(x, y): signed(v) for x, y, v in
              json.loads(Path(__file__).with_name("example.json").read_text())}
    tables = catalogue()
    for i, face in touching(set(ball(7))):
        assert tuple(sample[p] for p in face) in tables[i]
    for radius in range(8):
        hole = set(ball(radius))
        ring = {p: sample[p] for p in first_layer(hole)}
        assert decode(hole, ring) == {p: sample[p] for p in hole}
        print("Triangle decoder recovered", len(hole), "from", len(ring))
    # Check all nonempty subsets of a star. Also verify test generation
    # by a full scan on the enlarged hole, independent of touching().
    total = 0
    for bits in product((False, True), repeat=7):
        hole = {p for p, missing in zip(STAR, bits) if missing}
        if not hole:
            continue
        ring = {p: sample[p] for p in first_layer(hole)}
        expected = {(i, vertices) for p in hole | set(ring) for i, face in enumerate(FACES)
                    for vertices in [tuple(add(p, d) for d in face)] if hole.intersection(vertices)}
        assert set(touching(hole)) == expected
        assert decode(hole, ring) == {p: sample[p] for p in hole}
        total += 1
    print("Nonempty star subsets decoded:", total)
    # On a seven-site hole put one error and one flag in every ordered
    # pair of four layers, including an error in a discarded layer.
    hole = set(ball(1))
    layers = [sorted(set(ball(r + 1)) - set(ball(r))) for r in range(1, 5)]
    for bad, flagged in product(layers, repeat=2):
        readings = {p: sample[p] for layer in layers for p in layer}
        readings[bad[0]] = 0 if readings[bad[0]] else 1
        readings[flagged[-1]] = None
        assert decode_noisy(hole, readings, 1, 1) == {p: sample[p] for p in hole}
    print("Mixed error and flagged omission trials:", len(layers) ** 2)
    for bad in ({}, {p: 7 for p in NEIGHBOURS}, {p: 1 for p in NEIGHBOURS}):
        try:
            decode({(0, 0)}, bad)
        except ValueError:
            pass
        else:
            raise AssertionError("Expected failure for invalid or inconsistent data")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Use Python without -O to run the checks")
    verify_geometry()
    verify_certificate()
    test_decoder()

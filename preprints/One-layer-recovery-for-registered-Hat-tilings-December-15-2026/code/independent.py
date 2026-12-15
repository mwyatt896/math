#!/usr/bin/env python3
"""Independent one-layer check. Python 3.9+, no inputs or dependencies.

Enumerate covers directly on the radius-two ball. No overlaps are
permitted, even outside it. No outside coverage or extension is required.
For each of the six central kites, group words by supplying anchor and
measure all shortest paths between distinct suppliers in the subgraph
induced by disagreements. Counts refer to unordered pairs of words.
"""
from collections import Counter, defaultdict
from itertools import combinations, product


def norm(a, b):
    return max(abs(a), abs(b), abs(a + b))


def ball(r):
    return sorted((p for p in product(range(-r, r+1), repeat=2)
                   if norm(*p) <= r), key=lambda p: norm(*p))


def turn(p, n):
    a, b = p
    for _ in range(n):
        a, b = -b, a + b
    return a, b


def shift(p, site):
    # Index a kite by the sum of its four vertices in fine coordinates.
    # This point divided by four is strictly inside the kite. Translation
    # by the registered vector a*(2,2)+b*(-2,4) contributes four copies.
    a, b = site
    return p[0] + 8*(a-b), p[1] + 8*a + 16*b


# The reference kite has vertices (0,0),(-1,-1),(0,-2),(1,-2).
KITES = [turn((0, -5), i) for i in range(6)]
HAT = KITES[:4] + [shift(KITES[i], (1, 0)) for i in (0, 5)] + [
    shift(KITES[i], (1, -1)) for i in (3, 4)]
# Swapping coordinates reflects across the axis of the first grid vector.
POSES = [tuple(turn(p[::-1] if flip else p, i) for p in HAT)
         for flip in (False, True) for i in range(6)]
SITES = ball(2)
ADJ = [[j for j, (c, d) in enumerate(SITES) if norm(a-c, b-d) == 1]
       for a, b in SITES]


def enumerate_words():
    # Index all possible kites out to distance 4, including overhangs.
    points = [shift(k, s) for s in ball(4) for k in KITES]
    index = {k: i for i, k in enumerate(points)}
    assert len(index) == len(points) == 366
    rows = [[] for _ in range(114)]  # first 19*6 kites must be covered
    anchors = ball(3)
    assert anchors[:19] == SITES
    assert len({frozenset(p) for p in POSES}) == 12
    for i, s in enumerate(anchors):
        for label, pose in enumerate(POSES, 1):
            cells = {index[shift(p, s)] for p in pose}
            assert len(cells) == 8
            mask = sum(1 << c for c in cells)
            for c in cells:
                if c < 114:
                    rows[c].append((i, label, mask))

    words = set()
    labels = [0] * len(anchors)

    def visit(occupied):
        pending = ((1 << 114) - 1) & ~occupied
        if not pending:
            # All tiles anchored inside the target meet it. No selected
            # tile at such a site means the empty symbol there.
            words.add(bytes(labels[:19]))
            return
        best = None
        while pending:
            c = (pending & -pending).bit_length() - 1
            pending &= pending - 1
            choices = [r for r in rows[c] if not (r[2] & occupied)]
            if not choices:
                return
            if best is None or len(choices) < len(best):
                best = choices
                if len(best) == 1:
                    break
        for i, label, mask in best:
            assert not labels[i]  # common anchors force overlap
            labels[i] = label
            visit(occupied | mask)
            labels[i] = 0

    visit(0)
    return words


def distance(x, y, start, end):
    assert x[start] != y[start] and x[end] != y[end]
    queue = [start]
    depth = {start: 0}
    for i in queue:
        for j in ADJ[i]:
            if j not in depth and x[j] != y[j]:
                depth[j] = depth[i] + 1
                if j == end:
                    return depth[j]
                queue.append(j)
    raise AssertionError((x, y, start, end))


def check():
    if not __debug__:
        raise RuntimeError("Run without -O to verify the counts.")
    words = enumerate_words()
    print("Distinct 19-site words", len(words), flush=True)
    assert len(words) == 6408
    for sector, kite in enumerate(KITES):
        suppliers = defaultdict(list)
        candidates = [(i, label) for i, s in enumerate(SITES)
                      for label, pose in enumerate(POSES, 1)
                      if kite in (shift(p, s) for p in pose)]
        assert all(i < 7 for i, _ in candidates)
        for w in words:
            owner, = (i for i, label in candidates if w[i] == label)
            suppliers[owner].append(w)
        counts = Counter()
        for a, b in combinations(suppliers, 2):
            if b in ADJ[a]:
                # Different supplying anchors must both change symbols.
                counts[1] += len(suppliers[a]) * len(suppliers[b])
            else:
                for x, y in product(suppliers[a], suppliers[b]):
                    counts[distance(x, y, a, b)] += 1
        sizes = sorted(map(len, suppliers.values()))
        print("Sector", sector, "group sizes", sizes, "path lengths",
              dict(sorted(counts.items())), flush=True)
        assert sizes == [297, 297, 951, 951, 3912]
        assert counts == {1: 11233647, 2: 641270, 3: 6889, 4: 3784, 6: 1160}
    print("All changed suppliers are connected within radius two.")


if __name__ == "__main__":
    check()

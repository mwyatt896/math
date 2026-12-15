#!/usr/bin/env python3
"""Check recovery of one registered Hat symbol from any five neighbours.

Run with Python 3.9+ and the standard library. No input files are needed.

A symbol is empty or gives one of 12 poses of the Hat anchored at a
triangular-grid vertex. Cover the 42 kites based at the centre and its six
neighbours. Every tile meeting this target is anchored within two steps.
Test disjointness on the ENTIRE footprint of each such tile, including any
overhang, and do not require coverage outside the target. We keep just
the seven anchor symbols. Every plane tiling restricts to a word in this
finite set. The converse is neither assumed nor needed.

Equality of the two projection counts means that the readings determine
the central symbol. Unequal counts exhibit ambiguity for this finite test
only. They give no conclusion about which words extend to the whole plane.
"""

from itertools import combinations

# Fine coordinates in the basis 1, exp(i*pi/3). The registered grid
# has generators A=(2,2), B=(-2,4) in these fine coordinates.
ORIGIN = (0, 0)
NEIGHBOURS = ((1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1))
STAR = (ORIGIN,) + NEIGHBOURS
# Each elementary kite is indexed by its six-valent grid vertex (a,b)
# and a sector j modulo 6. Sector 0 has offsets from this vertex
# (0,0), (-1,-1), (0,-2), (1,-2). Sector j rotates it by j*60 degrees.
# The reference Hat uses four sectors at its anchor and two pairs on
# adjacent vertices. Its two off-centre vertices are A and A-B.
REFERENCE = ((0, 0, (0, 1, 2, 3)),
             (1, 0, (0, 5)),
             (1, -1, (3, 4)))


def footprint(anchor, pose):
    """Pose +k or -k means original or reflected, then k-1 positive turns.

    Reflect across the A-axis (angle 30 degrees in fine coordinates).
    The ray through sector j has angle -120 + 60*j degrees, so its mirror
    has index 5-j. On grid coordinates this reflection interchanges B
    and A-B and fixes A. The empty symbol is 0.
    """
    u, v = anchor
    turns = abs(pose) - 1
    result = set()
    for a, b, sectors in REFERENCE:
        if pose < 0:
            a, b = a + b, -b
            sectors = tuple(5 - j for j in sectors)
        for _ in range(turns):
            a, b = -b, a + b
        for j in sectors:
            result.add((u + a, v + b, (j + turns) % 6))
    return frozenset(result)


def enumerate_words():
    """Branch on an uncovered kite, trying every disjoint placement."""
    target = {(a, b, j) for a, b in STAR for j in range(6)}
    anchors = {(a + c, b + d) for a, b in STAR for c, d in STAR}
    poses = tuple(range(1, 7)) + tuple(range(-1, -7, -1))
    assert len(target) == 42 and len(anchors) == 19
    assert len({footprint(ORIGIN, p) for p in poses}) == 12
    choices = {k: [] for k in target}
    for anchor in sorted(anchors):
        for pose in poses:
            tile = footprint(anchor, pose)
            assert len(tile) == 8
            for kite in target & tile:
                choices[kite].append((anchor, pose, tile))

    # Two placements at the same anchor share at least two of its six
    # sectors, so disjointness already enforces at most one such placement.
    selected = {}
    words = set()

    def search(remaining, used):
        if not remaining:
            # Every tile anchored at a star vertex touches the target.
            # Hence the absence of such a tile is an observed empty symbol.
            words.add(tuple(selected.get(site, 0) for site in STAR))
            return
        best = None
        for kite in remaining:
            options = [row for row in choices[kite] if used.isdisjoint(row[2])]
            if not options:
                return
            if best is None or len(options) < len(best):
                best = options
                if len(best) == 1:
                    break
        for anchor, pose, tile in best:
            assert anchor not in selected
            selected[anchor] = pose
            search(remaining - tile, used | tile)
            del selected[anchor]

    search(target, set())
    return words


def check():
    words = enumerate_words()
    print("Distinct seven-symbol words:", len(words))
    assert len(words) == 948
    print("Read  | omitted neighbours | projections | with centre")
    # Neighbours 1,...,6 run counterclockwise from A.
    for size in (4, 5, 6):
        for indices in combinations(range(1, 7), size):
            omitted = sorted(set(range(1, 7)) - set(indices))
            joint = {(tuple(word[i] for i in indices), word[0]) for word in words}
            counts = len({key for key, _ in joint}), len(joint)
            if size == 4:
                gap = omitted[1] - omitted[0]
                expected = {1: (532, 538), 2: (603, 634), 3: (596, 648)}
                assert counts == expected[min(gap, 6 - gap)]
            elif size == 5:
                assert counts == (778, 778)
            else:
                assert counts == (948, 948)
            print(f"{size:4}  | {str(omitted):18} | {counts[0]:11} | {counts[1]:11}")
    print("Any five neighbours determine the central symbol.")
    print("Each four-neighbour projection is ambiguous in the finite test.")


if __name__ == "__main__":
    check()

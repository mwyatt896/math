#!/usr/bin/env python3
"""Finite certificate for nearest-neighbour connectivity of kite suppliers.

Run `python3 one_layer.py` next to local_star.py with Python 3.9+. All checks use finite
supersets of words occurring in the plane. No extension test relies on
sufficiency for global tilability. Use ordinary mode, not python -O.

For every kite with a changed supplier, the old and new suppliers lie
in the same nearest-neighbour component of the differing symbols. Thus
switching one component preserves exact coverage of every kite. Global
finite-difference rigidity then excludes a finite component. This proves
one-layer uniqueness on arbitrary finite holes, given that rigidity.

First prune seven-site words whose translated neighbours cannot agree
on overlaps. For each remaining unordered pair with agreeing centre,
check paths in the seven-site star. If necessary, complete both stars
independently over their six neighbours, retaining every compatible
assignment on the radius-two ball. Test every pair of completions.
"""
from collections import defaultdict
from itertools import combinations, product
from local_star import STAR, NEIGHBOURS, footprint, enumerate_words

def add(p, q):
    return (p[0] + q[0], p[1] + q[1])

def viable_stars():
    # Any plane tiling provides a compatible star at each neighbour.
    words = enumerate_words()
    print("Initial seven-site words:", len(words))
    assert len(words) == 948
    while True:
        before = len(words)
        for n in NEIGHBOURS:
            overlap = [(i, j) for i, x in enumerate(STAR)
                       for j, y in enumerate(STAR) if x == add(n, y)]
            assert len(overlap) == 4
            rights = {tuple(w[j] for i,j in overlap) for w in words}
            words = {w for w in words if tuple(w[i] for i,j in overlap) in rights}
        print("After directional sweep:", len(words))
        if len(words) == before:
            break
    assert len(words) == 320
    return sorted(words)

def supplier(word):
    # Supplier sites are in STAR, by the footprint range.
    cover = {}
    for site, pose in zip(STAR, word):
        if not pose:
            continue
        for a,b,j in footprint(site, pose):
            if (a,b) == (0,0):
                assert j not in cover
                cover[j] = site
    assert set(cover) == set(range(6))
    return tuple(cover[j] for j in range(6))

def connected(x, y, edges):
    # Every edge must have endpoints in the same component of disagreements.
    diff = {p for p in x if x[p] != y[p]}
    assert x.keys() == y.keys()
    for s, t in edges:
        assert s in diff and t in diff
        reached = {s}
        queue = [s]
        while queue:
            p = queue.pop()
            for n in NEIGHBOURS:
                q = add(p, n)
                if q in diff and q not in reached:
                    reached.add(q)
                    queue.append(q)
        if t not in reached:
            return False
    return True

def extensions(word, words):
    # Cover the radius-two ball by the original star and six shifted stars.
    def search(k, partial):
        if k == 6:
            assert len(partial) == 19
            yield partial
            return
        p = NEIGHBOURS[k]
        sites = [add(p, n) for n in STAR]
        for v in words:
            if all(r not in partial or partial[r] == a for r,a in zip(sites,v)):
                yield from search(k+1, {**partial, **dict(zip(sites,v))})
    return list(search(0, dict(zip(STAR, word))))

def verify():
    if not __debug__:
        raise RuntimeError('Use python3 without -O so all assertions run.')
    words = viable_stars()
    sources = {w: supplier(w) for w in words}
    cache = {}
    count = tested = 0
    for v, w in combinations(words, 2):
        if v[0] != w[0]:
            # Both distinct suppliers are differing sites within a step
            # of the differing centre, so can connect through that centre.
            continue
        edges = [(s,t) for s,t in zip(sources[v], sources[w]) if s != t]
        if connected(dict(zip(STAR,v)), dict(zip(STAR,w)), edges):
            continue
        count += 1
        for word in (v,w):
            if word not in cache:
                cache[word] = extensions(word, words)
        for x,y in product(cache[v], cache[w]):
            tested += 1
            assert connected(x, y, edges), (v, w, x, y, edges)
    print("Unordered pairs requiring radius two:", count)
    print("Extension pairs tested:", tested)
    assert (count, tested) == (24,2376)
    print("Every changed supplier pair connects within radius two.")

if __name__ == "__main__":
    verify()

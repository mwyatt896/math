"""CNF with given solutions for all single-clause deletions.
A formula is a list of tuples of signed ints. A witness is a set of true
variable indices. None denotes no solution. No third-party packages.
"""
from itertools import product, combinations
from random import Random


def holds(clause, true):
    return any((abs(t) in true) == (t > 0) for t in clause)


def sat(clauses, true):
    return all(holds(c, true) for c in clauses)


def encode(source):
    """Return (formula, supplied rows, lift, project) for the radius-two proof."""
    source = [tuple(dict.fromkeys(c)) for c in source]
    if any(0 in c for c in source):
        raise ValueError('Zero is not a literal')
    variables = sorted({abs(l) for c in source for l in c})
    atom = {v: 2*i + 1 for i, v in enumerate(variables)}
    atom.update({-v: x+1 for v, x in list(atom.items())})
    t = [len(atom)+i+1 for i in range(len(source))]
    V = list(atom.values()) + t
    z = len(V)+1
    edges = [(atom[v], atom[-v]) for v in variables]
    edges.extend(combinations(t, 2))
    edges.extend((atom[l], i) for i, c in zip(t, source) for l in c)
    adj = {v: [] for v in V}
    G, rows = [(z, *V)], [set()]
    for x, y in edges:
        adj[x].append(y)
        adj[y].append(x)
        G.append((-x, -y))
        rows.append({x, y})
    for v in V:
        G.append((-v, z, *adj[v]))
        rows.append({v})
    for i, c in zip(t, source):
        G.append((-z, *(atom[l] for l in c), *(j for j in t if j != i)))
        rows.append({i, z})

    def lift(s):
        return {z} | {atom[v if v in s else -v] for v in variables}

    def project(s):
        # Absent signs are completed by false.
        return {v for v in variables if atom[v] in s}
    return G, rows, lift, project


def farthest(rows):
    return max(((a, b) for a in rows for b in rows), key=lambda xy: len(xy[0] ^ xy[1]))


def branch_coordinates(rows):
    """Orient at one endpoint. Greedily select disjoint exterior pairs."""
    if not rows:
        return set(), set(), 0, 0
    a, b = farthest(rows)
    controls = a ^ b
    diameter = len(controls)
    pairs = 0
    for row in rows:
        rest = sorted((row ^ a)-controls)
        while len(rest) >= 2:   # once at most per row if diameter <= 4
            controls.update(rest[-2:])
            del rest[-2:]
            pairs += 1
    return a, controls, diameter, pairs


def solve(G, rows):
    """Exact search. For diameter <=3, at most eight dual-Horn calls."""
    if len(G) != len(rows):
        raise ValueError('Need one row per clause')
    for i, w in enumerate(rows):
        if any(j != i and not holds(c, w) for j, c in enumerate(G)):
            raise ValueError('Invalid row')
        if holds(G[i], w):
            return set(w)
    a, controls, _, _ = branch_coordinates(rows)
    oriented = [tuple(-t if abs(t) in a else t for t in c) for c in G]
    free = {abs(t) for c in oriented for t in c} - controls
    assert all(sum(t < 0 and -t in free for t in set(c)) <= 1 for c in oriented)
    ordered = sorted(controls)
    for bits in product((0, 1), repeat=len(ordered)):
        ones = free | {v for v, b in zip(ordered, bits) if b}
        while True:
            bad = next((c for c in oriented if not holds(c, ones)), None)
            if bad is None:
                return a ^ ones
            change = next((-t for t in bad if t < 0 and -t in free), None)
            if change is None:
                break
            # Every solution below the current upper bound must turn this off.
            ones.remove(change)
    return None


def check():
    rng = Random(121426)
    seen = [0] * 5
    masks = lambda k: [{i+1 for i in range(k) if bits >> i & 1} for bits in range(2**k)]
    # Every subset of the eight possible 3-clauses on three fixed variables.
    pool = list(product((-1, 1), (-2, 2), (-3, 3)))
    yes, no, deletions, projected = 0, 0, 0, 0
    for mask in range(256):
        F = [c for i,c in enumerate(pool) if mask >> i & 1]
        G, rows, lift, project = encode(F)
        for i, w in enumerate(rows):
            assert len(w) <= 2 and [j for j,c in enumerate(G) if not holds(c,w)] == [i]
            deletions += 1
        for x in masks(3):
            assert sat(F, x) == sat(G, lift(x))
        if len(F) <= 3:
            for y in masks(max(G[0])):
                if sat(G,y):
                    assert sat(F, project(y))
                projected += 1
        answer = solve(G, rows)
        truth = any(sat(F,x) for x in masks(3))
        assert (answer is not None) == truth
        if answer is not None:
            assert sat(G,answer) and sat(F,project(answer))
            yes += 1
        else:
            no += 1
    for _ in range(1800):
        n = rng.randint(1,8)
        candidates = masks(n)
        # Each selected row gets a disjunction falsified by just that row
        # among the selected rows. Then greedily remove redundant literals.
        base = rng.choice(candidates)
        near = [w for w in candidates if len(w ^ base) <= 2]
        rows = rng.sample(near, rng.randint(1,min(15,len(near))))
        a, controls, d, q = branch_coordinates(rows)
        seen[d] += 1
        assert len(controls) == d+2*q
        if d <= 3:
            assert q == 0
        clauses = []
        for w in rows:
            c = [i if i not in w else -i for i in range(1,n+1)]
            rng.shuffle(c)
            for lit in c.copy():
                trial = [x for x in c if x != lit]
                if all(holds(trial, v) for v in rows if v != w):
                    c = trial
            clauses.append(tuple(c))
        result = solve(clauses, rows)
        assert (result is not None) == any(sat(clauses,c) for c in candidates)
        if result is not None:
            assert sat(clauses,result)
    print('Source families checked:', yes+no, 'YES:', yes, 'NO:', no)
    print('Radius-two deletion witnesses:',deletions)
    print('Full assignments checked for projection:', projected)
    print('Independent solver tests by diameter 0 to 4:', seen)
    print('All neighborhood checks passed')


if __name__ == '__main__':
    check()

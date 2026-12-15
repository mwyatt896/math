"""Exact finite checks for cubic one-in-three branch bias.

Use python3 -B sign_bias.py (Python >= 3.9, standard library). The script
enumerates small source solutions and independently joins the actual six-row
truth tables in the lifted system. For large amplifiers it certifies fiber
counts via the repeated local relation and connectivity, without listing
exponentially many completions. The three planted solutions are explicit.
This is a check of the reduction and does not implement a SAT predictor.
"""
from collections import Counter, defaultdict
from itertools import permutations, product

if not __debug__:
    raise RuntimeError("Use Python without -O.")

T, F = 0, 1
PINS = [(T, F, 2), (T, 2, 3), (T, 3, F)]
SLOTS = range(3)
PHASE = tuple(permutations(SLOTS))
COPY = ((0, 2, 2), (1, 1, 1), (1, 2, 0),
        (2, 0, 2), (2, 1, 2), (2, 2, 1))


def valid(rows, b):
    return all(b[i]+b[j]+b[k] == 1 for i, j, k in rows)


def connected(rows):
    adj = defaultdict(set)
    for row in rows:
        for v in row:
            adj[v].update(row)
    pending, seen = [rows[0][0]], set()
    while pending:
        v = pending.pop()
        if v not in seen:
            seen.add(v)
            pending.extend(adj[v]-seen)
    return len(seen) == len(adj)


def check_cubic(rows):
    assert all(len(set(row)) == 3 for row in rows)
    assert len(set(tuple(sorted(row)) for row in rows)) == len(rows)
    assert Counter(x for row in rows for x in row) == dict.fromkeys(range(len(rows)), 3)
    assert connected(rows)


def six_table(pattern):
    rows = [(x, 3+y, 6+z) for x, y, z in pattern]
    return {w for w in product(range(2), repeat=9) if valid(rows, w)}


def planted(n, p):
    return tuple(int(v % 3 == p) for v in range(3*n))


def flat(w):
    return tuple(x for x in w for _ in SLOTS)


def check_tables():
    flat_words = {flat(planted(1, p)) for p in SLOTS}
    assert six_table(COPY) == flat_words
    assert six_table(PHASE) == flat_words | {planted(3, p) for p in SLOTS}
    # For each shared pair u,v the three clone values must be identical.
    local = [(0, 3, 4), (1, 3, 4), (2, 3, 4)]
    assert {w for w in product(range(2),repeat=5) if valid(local,w)} == {
        (1,1,1,0,0), (0,0,0,1,0), (0,0,0,0,1)}
    print("Local truth tables passed (2 x 512 and 32 settings).")


def phase_lift(source):
    n = max(max(row) for row in source)+1
    assert connected(source)
    assert set(x for row in source for x in row) == set(range(n))
    solutions = [w for w in product(range(2), repeat=n) if valid(source, w)]
    assert all(w[T] == 1 and w[F] == 0 for w in solutions)
    rows, current = [], [dict()]
    table = six_table(PHASE)
    for row in source:
        names = [3*x+i for x in row for i in SLOTS]
        rows.extend((names[i],names[3+j],names[6+k]) for i,j,k in PHASE)
        options = [dict(zip(names,w)) for w in table]
        current = [{**a, **b} for a in current for b in options
                   if all(a.get(i,val)==val for i,val in b.items())]
    ws = [tuple(a[i] for i in range(3*n)) for a in current]
    phases = [planted(n,p) for p in SLOTS]
    assert sorted(ws) == sorted(phases+[flat(w) for w in solutions])
    assert all(valid(rows,w) for w in ws)
    return rows, ws, phases, len(solutions)


def cubicize(rows):
    # Role index 0 is identified with index 1 of the cyclic successor.
    names = [v for row in rows for v in row]
    groups = defaultdict(list)
    for i,v in enumerate(names):
        groups[v].append(i)
    nxt = {}
    for group in groups.values():
        nxt.update(zip(group, group[1:]+group[:1]))
    ports = [(2*nxt[i],2*i,2*i+1) for i in range(len(names))]
    owners = [v for v in names for _ in range(2)]
    for v,group in groups.items():
        assert connected([ports[i] for i in group])
        assert all(owners[j]==v for i in group for j in ports[i])
    out = [tuple(ports[3*i+j][p] for j,p in enumerate(code))
           for i in range(len(rows)) for code in COPY]
    check_cubic(out)
    return out, owners


def amplifier(clones, start):
    r = len(clones)
    assert r >= 3
    triples, out = [], []
    for j in range(1, r):
        triple = tuple(clones[(j+t)%r] for t in SLOTS)
        triples.append(triple)
        u = start+2*(j-1)
        out.extend((x,u,u+1) for x in triple)
    assert connected(triples) and set(x for row in triples for x in row) == set(clones)
    assert Counter(x for row in triples for x in row)+Counter(clones[:3]) == dict.fromkeys(clones,3)
    return out


def small_amplifiers():
    for length in range(2,6):
        rows = amplifier(list(range(length+1)), length+1)
        counts = Counter(w[0] for w in product(range(2), repeat=3*length+1)
                         if valid(rows,w))
        assert counts=={0:1<<length,1:1}
    print("All local controls of lengths 2 to 5 enumerated.")


def amplify(rows, control, length, phases):
    n = len(rows)
    clones = [control]+list(range(n,n+length))
    endpoints = iter(clones[:3])
    out = [tuple(next(endpoints) if x==control else x for x in row) for row in rows]
    assert next(endpoints,None) is None
    out += amplifier(clones,n+length)
    assert len(out)==n+3*length
    check_cubic(out)
    # Put 10 and 01 on each new pair in the two phases where z=0.
    # The z=1 phase requires 00. All new bits remain covered exactly once.
    free = [p for p,w in enumerate(phases) if not w[control]]
    assert len(free)==2
    expanded = []
    for p,w in enumerate(phases):
        pair = (int(p==free[0]),int(p==free[1]))
        y = w+(w[control],)*length+pair*length
        assert valid(out,y)
        expanded.append(y)
    assert all(sum(col)==1 for col in zip(*expanded))
    return out, expanded


def check_case(source, expected):
    logical, ws, phases, y = phase_lift(source)
    assert y == expected
    base, owner = cubicize(logical)
    assert len(base)==36*len(source)
    lift = lambda w: tuple(w[v] for v in owner)
    assert all(valid(base,lift(w)) for w in ws)
    marked = owner.index(3*T)
    controls = [owner.index(3*F+i) for i in SLOTS]
    for k in (2, 5, len(base)+6):
        rows, cover = base, [lift(w) for w in phases]
        lengths = (2*k,k+1,k+1)
        for v, length in zip(controls,lengths):
            rows, cover = amplify(rows,v,length,cover)
        n = len(rows)
        assert n==len(base)+12*k+6
        assert [w[marked] for w in cover]==[1,0,0]
        assert all(sum(w)==n//3 for w in cover)
        # The local gate check and overlap connectivity show one choice
        # per pair for a true control, two independent choices otherwise.
        counts = [0,0]
        for logical_w in ws:
            w = lift(logical_w)
            free = sum(d for v,d in zip(controls,lengths) if not w[v])
            counts[w[marked]] += 1 << free
        K, scale = 1<<k, 1<<(2*k+2)
        assert counts==[scale*K,scale*(1+K*K*y)]
        c0,c1 = counts
        assert (2*c1-c0>0)==bool(y)
        assert min(c0,c1)*K < c0+c1
        if k==len(base)+6:
            assert n==13*k
            print(f"Y={y}: N0={len(base)}, k={k}, N={n}, three covering "
                  f"solutions, minority fraction < 2^(-{k}).")


if __name__ == "__main__":
    check_tables()
    small_amplifiers()
    check_case(PINS+[(F,2,3)], 0)
    check_case(PINS, 1)
    check_case(PINS+[(F,4,5)], 2)
    check_case(PINS+[(4,5,6),(F,4,7)], 3)
    print("All bias checks passed.")

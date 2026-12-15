"""Smoke test for graph recovery from scrambled lifts in Sections 2 and 5.

Run with python3 -B graph_recovery.py. Standard library, Python 3.9+.
The decoder sees only physical rows and a three-color cover, or just the rows.
Graph comparison and the solution-set oracle use the planted information only
after decoding. The finite tests are not a proof of the general algorithm.
"""
from collections import Counter, defaultdict
from itertools import permutations, product
from random import Random

P = 65537
CODE = ('022', '111', '120', '202', '212', '221')


def plant(n, edges, rng):
    logical = [('T', 'F', 'g'), ('T', 'g', 'h'), ('T', 'h', 'F')]
    logical += [('x%d'%i, 'y%d'%i, 'F') for i in range(n)]
    logical += [('x%d'%i, 'x%d'%j, 'd%d'%k) for k,(i,j) in enumerate(edges)]
    blocks = [list(zip(row, perm)) for row in logical for perm in permutations(range(3))]
    occurrences = defaultdict(list)
    for i, block in enumerate(blocks):
        for v in block:
            occurrences[v].append(i)
    size = 6*len(blocks)
    names = list(range(size))
    rng.shuffle(names)
    meta = [None]*size
    copy = {}
    for v, order in occurrences.items():
        rng.shuffle(order)
        for j,b in enumerate(order):
            a,c = names.pop(), names.pop()
            meta[a] = meta[c] = v
            copy[b,v,1] = copy[order[j-1],v,0] = a
            copy[b,v,2] = c
    rows = []
    for b, block in enumerate(blocks):
        for word in CODE:
            row = [copy[b,v,int(k)] for v,k in zip(block,word)]
            rng.shuffle(row)
            rows.append(tuple(row))
    rng.shuffle(rows)
    colors = list(range(3))
    rng.shuffle(colors)
    cover = [colors[c] for _,c in meta]
    assert len(set(map(frozenset, rows))) == size and not names
    assert set(Counter(v for row in rows for v in row).values()) == {3}
    return rows, cover, [v for v,c in meta]


def forms(rows, pairs=()):
    # Every row has sum one, so subtract the particular solution (1/3,...,1/3).
    # Coordinate forms on the remaining homogeneous space come from a null basis.
    size = len(rows)
    pivots = {}
    constraints = [{v:1 for v in row} for row in rows]
    constraints.extend({u:1,v:-1} for u,v in pairs)
    for a in constraints:
        while a:
            i = min(a)
            if i not in pivots:
                inv = pow(a[i], -1, P)
                pivots[i] = {j:c*inv%P for j,c in a.items()}
                break
            s = a[i]
            for j,c in pivots[i].items():
                t = (a.get(j,0)-s*c)%P
                if t:
                    a[j] = t
                else:
                    a.pop(j,None)
    free = [i for i in range(size) if i not in pivots]
    V = [None]*size
    for i in free:
        V[i] = tuple(int(i==j) for j in free)
    for i in sorted(pivots, reverse=True):
        terms = [(c,V[j]) for j,c in pivots[i].items() if j!=i]
        V[i] = tuple(-sum(c*v[k] for c,v in terms)%P for k in range(len(free)))
    return V


def add(x,y,s=1):
    return tuple((a+s*b)%P for a,b in zip(x,y))


def strengthen(rows):
    V = forms(rows)
    pos = {v:i for i,v in enumerate(V)}
    # For bits over this prime, x+z=2*y forces x=y=z.
    pairs = {(pos[x],pos[y]) for y in pos for x in pos if x!=y
             and tuple((2*b-a)%P for a,b in zip(x,y)) in pos}
    return forms(rows,sorted(pairs)) if pairs else V, len(pairs)


def find_cover(rows, V):
    # Optional variant. One arbitrary fixed coordinate can anchor the first color.
    U = sorted(set(V))
    a = V[0]
    for b in U:
        if b == a: continue
        d = add(b,a,-1)
        A = {u for u in U if add(u,d) in U}
        if 3*len(A)!=len(U): continue
        B = {add(u,d) for u in A}
        for c in U:
            if c==a or c==b: continue
            e = add(c,a,-1)
            C = {add(u,e) for u in A}
            if A|B|C != set(U): continue
            color = [0 if x in A else 1 if x in B else 2 for x in V]
            if all(len({color[i] for i in row})==3 for row in rows):
                return color
    raise ValueError('No phase coloring found')


def recover(rows, V, color):
    means = []
    for c in range(3):
        S = {v for v,i in zip(V,color) if i==c}
        inv = pow(len(S), -1, P)
        means.append(tuple(sum(w)*inv%P for w in zip(*S)))
    centered = [add(v,means[c],-1) for v,c in zip(V,color)]
    idx = {v:i for i,v in enumerate(sorted(set(centered)))}
    group = [idx[v] for v in centered]
    Q = Counter(tuple(sorted(group[i] for i in row)) for row in rows)
    pin, = [r for r in Q if len(set(r))==2]
    assert Q[pin]==108
    F,T = sorted(set(pin),key=pin.count,reverse=True)
    vertices = [tuple(x for x in r if x!=F) for r in Q if r!=pin and F in r]
    owner = {v:i for i,pair in enumerate(vertices) for v in pair}
    assert len(owner)==2*len(vertices)
    edges, roles = [], {F:('zero',),T:('one',)}
    for r in Q:
        if F in r: continue
        x,y = [t for t in r if t in owner]
        d, = [t for t in r if t not in owner]
        i,j = owner[x],owner[y]
        edges.append(tuple(sorted((i,j))))
        roles[d] = ('edge',i,j)
        for t in (x,y): roles[t] = ('x',owner[t])
    for i,pair in enumerate(vertices):
        x,y = sorted(pair,key=lambda v:v not in roles)
        assert y not in roles
        roles[x],roles[y] = ('x',i),('y',i)
    return len(vertices), edges, [roles[k] for k in group]


def canonical(n, edges):
    return min(tuple(sorted(tuple(sorted((p[i],p[j]))) for i,j in edges))
               for p in permutations(range(n)))


def sets(n, edges):
    return (s for s in product((0,1), repeat=n)
            if all(not (s[i] and s[j]) for i,j in edges))


def planted_flats(n, edges, names):
    for s in sets(n, edges):
        value = dict(T=1,F=0,g=0,h=0)
        for i,b in enumerate(s):
            value['x%d'%i], value['y%d'%i] = b, 1-b
        for k,(i,j) in enumerate(edges):
            value['d%d'%k] = 1-s[i]-s[j]
        yield bytes(value[v] for v in names)


def recovered_flats(n, edges, roles):
    for s in sets(n, edges):
        value = {('zero',):0, ('one',):1}
        for i,b in enumerate(s):
            value['x',i], value['y',i] = b, 1-b
        for i,j in edges:
            value['edge',i,j] = value['edge',j,i] = 1-s[i]-s[j]
        yield bytes(value[r] for r in roles)


def main():
    if not __debug__: raise RuntimeError('Run with assertions enabled')
    rng = Random(281569)
    cases = [(0,[]),(1,[]),(4,[]),(3,[(0,2)]),(4,[(0,2),(1,3)]),
             (4,[(0,2),(0,3),(1,2),(1,3)]),
             (6,[(i,j) for i in range(3) for j in range(3,6)])]
    for _ in range(18):
        n = rng.randint(2,7)
        m = rng.randint(1,n-1)
        cases.append((n,[(i,j) for i in range(m) for j in range(m,n)
                         if rng.random()<0.55]))
    trials=flats=ap=largest=0
    for n,E in cases:
        for _ in range(2):
            rows, colors, names = plant(n,E,rng)
            assert len(rows) < P
            V,k = strengthen(rows)
            ap += int(k>0)
            largest = max(largest,len(rows))
            guessed = find_cover(rows,V)
            assert {tuple(c==i for c in colors) for i in range(3)} == {
                    tuple(c==i for c in guessed) for i in range(3)}
            reference = set(planted_flats(n,E,names))
            for C in (colors,guessed):
                m,G,roles = recover(rows,V,C)
                assert n==m and canonical(n,E)==canonical(m,G)
                assert reference==set(recovered_flats(m,G,roles))
                # A flat contributes its bit. Exactly one of the three phases
                # contributes a one, regardless of the recovered slot.
                total = len(reference) + 3
                for j,role in enumerate(roles):
                    one = 1 + sum(f[j] for f in reference)
                    if role[0] in ('zero','x'):
                        assert 2*one <= total
                    else:
                        assert 3*one >= total
            trials += 1
            flats += len(reference)
    print('Scrambled lifts checked:',trials)
    print('Largest physical variable count:',largest)
    print('Trials with nontrivial progression equalities:',ap)
    print('Flat assignments compared in each variant:',flats)
    print('Both cover variants and all coordinate bounds passed.')


if __name__=='__main__':
    main()

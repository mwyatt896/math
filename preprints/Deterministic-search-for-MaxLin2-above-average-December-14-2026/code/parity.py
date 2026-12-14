"""Deterministic search for integer Walsh scores. Python 3.10 or newer.

A mask is an integer, with bit i representing the coefficient of x_i.
An assignment uses the same convention. The elementary algorithm streams
over pairs in a finite field; it does not implement the asymptotic refinement.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from random import Random


def remainder(p, mod):
    while p.bit_length() >= mod.bit_length():
        p ^= mod << (p.bit_length()-mod.bit_length())
    return p


@lru_cache(None)
def modulus(d):
    # Trial division takes 2^(3d/2) poly(d) steps, absorbed by the pair bound.
    assert d > 0
    for f in range((1 << d) + 1, 2 << d, 2):
        if all(remainder(f, g) for g in range(3, 1 << (1+d//2), 2)):
            return f
    raise ArithmeticError('No irreducible polynomial')


def times(u, v, mod):
    mask = 1 << (mod.bit_length()-1)
    answer = 0
    while v:
        if v & 1:
            answer ^= u
        u <<= 1
        if u & mask:
            u ^= mod
        v >>= 1
    return answer


def evaluations(n, d):
    """Return the n columns 1,b,...,b^(n-1) of each map P_b."""
    mod = modulus(d)
    for b in range(1 << d):
        columns = []
        power = 1
        for _ in range(n):
            columns.append(power)
            power = times(power, b, mod)
        yield columns


def domain(n, support_bound, depth):
    """Enumerate all promised candidates, allowing duplicate assignments."""
    if n == 0:
        yield 0
        return
    d = max(1, ((n-1)*(support_bound+1) << depth).bit_length())
    for columns in evaluations(n,d):
        rows = [sum(((col>>j)&1) << i for i,col in enumerate(columns))
                for j in range(d)]
        x = 0
        yield x
        for i in range(1,1 << d):
            # Gray-code enumeration of linear combinations of the rows.
            x ^= rows[(i & -i).bit_length()-1]
            yield x


def score(coeff, x):
    return sum(-c if (x&s).bit_count()%2 else c for s,c in coeff.items())


def solve(n, coeff, target, *, always_field=False):
    """Return x with score >= target, or None if impossible."""
    if not (type(n) is int and n >= 0 and type(target) is int and all(
            type(s) is int and s >= 0 and s.bit_length() <= n and type(c) is int
            for s,c in coeff.items())):
        raise ValueError('Expected integer coefficients and n-bit masks')
    K = target-coeff.get(0,0)
    active = {s:c for s,c in coeff.items() if s and c}
    if K <= 0:
        # Conditional expectation, with low bits already decided.
        x = 0
        for i in range(n):
            part = {s:c for s,c in active.items() if s.bit_length()==i+1}
            if score(part,x)<0:
                x ^= 1 << i
        return x
    if sum(map(abs,active.values())) < K:
        return None
    if not always_field and K >= n:
        candidates = range(1<<n)
    else:
        candidates = domain(n,len(active),K)
    return next((x for x in candidates if score(active,x)>=K), None)


def maxlin(n, equations, k, **opts):
    """Each row is (nonzero mask, RHS bit, positive integer weight)."""
    if not (type(n) is int and n >= 0 and type(k) is int and k >= 0):
        raise ValueError('Expected nonnegative integer n and k')
    c = defaultdict(int)
    for row, bit, w in equations:
        if not (type(row) is int and row > 0 and row.bit_length() <= n and
                type(bit) in (bool,int) and bit in (0,1) and type(w) is int and w>0):
            raise ValueError('Bad equation')
        c[row] += w if bit == 0 else -w
    return solve(n,c,2*k,**opts)


def _few_clauses(F):
    """Conditional expectations scaled by 2^width. No parity expansion."""
    incident = defaultdict(list)
    for j, clause in enumerate(F):
        for lit in clause:
            incident[abs(lit)].append((j, lit > 0))
    # Start with one unit per clause. Fixing one of its variables either
    # zeroes the conditional loss or doubles it. Choose the lower sum.
    loss = [1] * len(F)
    x = 0
    for v, occurrences in incident.items():
        saved = [0, 0]
        for j, sign in occurrences:
            saved[sign] += loss[j]
        bit = saved[1] > saved[0]
        if bit:
            x |= 1 << (v - 1)
        for j, sign in occurrences:
            loss[j] = 0 if bit == sign else 2 * loss[j]
    assert not any(loss)
    return x


def width_cnf(n, F, *, always_field=False):
    """Solve an exact-width CNF with distinct, signed one-based variables."""
    if type(n) is not int or n < 0:
        raise ValueError('Expected a nonnegative integer variable count')
    try:
        F = [tuple(clause) for clause in F]
    except TypeError as e:
        raise ValueError('Expected an iterable of clauses') from e
    if not F:
        return 0
    width = len(F[0])
    for clause in F:
        if (len(clause) != width or
                any(type(l) is not int or not 1 <= abs(l) <= n for l in clause) or
                len({abs(l) for l in clause}) != width):
            raise ValueError('Bad exact-width clause')
    if width == 0:
        return None
    if len(F) < (1 << width):
        return _few_clauses(F)
    c = defaultdict(int)
    for clause in F:
        terms = {0:1}
        for lit in clause:
            b = 1 << (abs(lit)-1)
            terms.update({s|b: (a if lit>0 else -a) for s,a in terms.items()})
        for s, a in terms.items():
            if s:
                c[s] -= a
    return solve(n,c,len(F)-(1<<width)+1,always_field=always_field)


def rank(rows):
    pivots = {}
    for v in rows:
        while v:
            i = v.bit_length()
            if i not in pivots:
                pivots[i] = v
                break
            v ^= pivots[i]
    return len(pivots)


def test():
    rng = Random(1729)
    yes = no = 0
    for _ in range(420):
        n = rng.randint(1,7)
        f = [(rng.randrange(1,1<<n),rng.randrange(2),rng.randrange(1,5))
             for _ in range(rng.randint(1,9))]
        k = rng.randint(1,2)
        answer = maxlin(n,f,k,always_field=True)

        def valid(x):
            satw = sum(w for s,b,w in f if (x&s).bit_count()%2 == b)
            return 2*satw >= sum(w for _,_,w in f) + 2*k
        truth = any(valid(x) for x in range(1<<n))
        assert (answer is not None)==truth and (not truth or valid(answer))
        yes += truth
        no += not truth
    print('Weighted parity comparisons:', yes+no, 'YES:',yes,'NO:',no)
    # A negative example needing actual candidate enumeration, no easy norm test.
    lo = (1 << 15) - 1
    hi = lo << 15
    f = [(lo,0,1), (hi,0,1), (lo ^ hi,1,1)]
    assert lo ^ hi == (1 << 30) - 1
    assert maxlin(30,f,1) is None
    print('Negative 30-variable example with a rank-two obstruction passed')
    pool = list(product((1,-1),(2,-2),(3,-3)))
    for mask in range(256):
        F = [c for i,c in enumerate(pool) if mask>>i & 1]
        x = width_cnf(3,F,always_field=True)
        def sat(a):
            return all(any((a>>(abs(l)-1)&1)==(l>0) for l in c) for c in F)
        assert (x is not None)==any(sat(a) for a in range(8))
        assert x is None or sat(x)
    print('Exact-width CNF comparisons: 256')
    # Expanding even one of these clauses into 2^128 terms would be infeasible.
    wide = [tuple(i if (i+j) % 3 else -i for i in range(1,129))
            for j in range(3)] + [tuple(range(1,129)), tuple(range(-1,-129,-1))]
    x = width_cnf(128, wide)
    assert all(any((x >> (abs(l)-1) & 1) == (l > 0) for l in c) for c in wide)
    assert width_cnf(0, []) == 0 and width_cnf(0, [()]) is None
    for bad in [[(1, -1)], [(1,2), (1,)], [(0,)], [(4,)], [(2.0,)], [(True,)]]:
        try:
            width_cnf(3, bad)
        except ValueError:
            continue
        raise AssertionError('Accepted an invalid exact-width formula')
    print('Width-128 conditional search, empty cases and input validation passed')
    # Algebraic check independent of solve: arbitrary subspaces and outsiders.
    for _ in range(200):
        n = rng.randint(2,13)
        U = [rng.randrange(1,1<<n) for _ in range(rng.randint(0,3))]
        out = [s for s in rng.sample(range(1<<n),min(5,1<<n)) if rank(U+[s])>rank(U)]
        d = ((n-1)*(1+len(out)) << rank(U)).bit_length()
        for cols in evaluations(n,d):
            def image(v):
                ans = 0
                for i,b in enumerate(cols):
                    if v>>i&1:
                        ans ^= b
                return ans
            V = list(map(image,U))
            if rank(V)==rank(U) and all(rank(V+[image(s)])>rank(U) for s in out):
                break
        else:
            raise AssertionError('No separating evaluation')
    print('Simultaneous rank and outside-frequency tests: 200')


if __name__ == '__main__':
    test()

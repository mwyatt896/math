"""Rank or cancellation, with an explicit free read-once decision DAG.

All probabilities use exact arithmetic. Requires Python 3.10+, standard library.
Run python3 quadratic.py for finite tests. Input dimension m counts explicitly
available independent fair bits; bit 0 is least significant in integer masks.

phase = Phase(constant=0, linear=0, edges=()) represents a binary polynomial.
linear is an integer bit set, edges is a tuple of pairs of bit indices.
Repeated edge terms cancel and diagonal terms are folded into the linear part.

dag = [ (bit, child0, child1), ..., 0, 1 ] has root at index zero. A terminal
is the integer 0 or 1. Child indices are strictly larger than the parent index.
All entries must be reachable. Each root-to-sink path must be read-once even
when the path is considered syntactically. A constant DAG is [0] or [1].

estimate(m, phase, dag, delta) estimates E[(-1)^(phase+dag)] to error <= delta.
selector(m, phases, branches, delta) estimates Pr[branches[z](X)=1], where the
j-th bit of z is phases[j](X). Branches are an explicit table in index order.
Its verdict presupposes the LOW <= 1/3 or HIGH >= 2/3 promise.

The cost is polynomial in m, explicit description size, 1/delta and the bit
length of delta. There is no algorithm here for finding such a representation
of an arbitrary circuit.
"""
from dataclasses import dataclass
from fractions import Fraction as F
from itertools import product
from random import Random


@dataclass(frozen=True)
class Phase:
    constant: int = 0
    linear: int = 0
    edges: tuple = ()


@dataclass(frozen=True)
class Estimate:
    value: F
    error: F
    cutoff: int
    nodes: int
    pruned: int
    max_states: int


@dataclass(frozen=True)
class Vote:
    value: F
    error: F
    verdict: str
    correlations: int
    pruned: int


def _bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length()-1
        mask ^= bit


def _check_dimension(m):
    if not isinstance(m, int) or m < 0:
        raise ValueError("m must be a nonnegative integer")


def _coefficients(m, phase):
    c, a = phase.constant, phase.linear
    if c not in (0, 1) or not isinstance(a, int) or not 0 <= a < 1 << m:
        raise ValueError("invalid phase constant or linear mask")
    rows = [0]*m
    for i,j in phase.edges:
        if not (0 <= i < m and 0 <= j < m):
            raise ValueError("phase index outside the input")
        if i == j:
            a ^= 1 << i
        else:
            rows[i] ^= 1 << j
            rows[j] ^= 1 << i
    return c, a, rows


def _complete(m, dag):
    """Return nodes in reverse topological order, each with its seen mask."""
    if not dag:
        raise ValueError("empty DAG")
    full = (1 << m)-1
    seen = [None]*len(dag)
    seen[0] = 0
    for v,node in enumerate(dag):
        if seen[v] is None:
            raise ValueError("unreachable node")
        if isinstance(node, int):
            if node not in (0,1):
                raise ValueError("bad terminal")
            seen[v] = full
            continue
        i,lo,hi = node
        if not 0 <= i < m or (seen[v] >> i) & 1:
            raise ValueError("invalid query or syntactic reread")
        after = seen[v] | (1 << i)
        for w in (lo,hi):
            if not v < w < len(dag):
                raise ValueError("wrong topological order")
            seen[w] = (seen[w] or 0) | after

    # Insert dummy tests on each incoming edge to equalize seen sets.
    # Traversal order of the added bits is increasing. The root terminal
    # case needs a dummy chain from the empty set as well.
    new = []
    where = {}
    def pad(target, start):
        end = new[target][0]
        if start & ~end:
            raise ArithmeticError("internal seen-set inconsistency")
        for i in reversed(list(_bits(end ^ start))):
            end ^= 1 << i
            new.append((end,(i,target,target)))
            target = len(new)-1
        return target
    for v in reversed(range(len(dag))):
        node = dag[v]
        if not isinstance(node,int):
            i,lo,hi = node
            after = seen[v] | 1 << i
            node = i,pad(where[lo],after),pad(where[hi],after)
        where[v] = len(new)
        new.append((seen[v],node))
    if pad(where[0],0) != len(new)-1:
        raise ArithmeticError("internal root inconsistency")
    return new


def _rank(rows, seen, stop):
    """Binary elimination of the graph matrix from seen to unseen bits."""
    pivots = {}
    for i in _bits(seen):
        row = rows[i] & ~seen
        while row:
            j = row.bit_length()-1
            if j not in pivots:
                pivots[j] = row
                if len(pivots) >= stop:
                    return stop
                break
            row ^= pivots[j]
    return len(pivots)


def _forward(m, q, nodes, delta):
    c, linear, rows = q
    # Smallest R with 2^R * delta^2 >= S'. No floating-point logarithm.
    num = len(nodes)*delta.denominator**2
    den = delta.numerator**2
    R = ((num-1)//den).bit_length()
    full = (1 << m)-1
    # Table values are signed counts of seen assignments. Every completed
    # path makes exactly m tests, so division by 2^m can wait until the end.
    tables = [{} for _ in nodes]
    tables[-1][0] = (-1)**c
    total = pruned = peak = 0
    for v in reversed(range(len(nodes))):
        seen,node = nodes[v]
        data = tables[v]
        tables[v] = None
        if not data:
            continue
        peak = max(peak,len(data))
        if _rank(rows,seen,R) >= R:
            # Every prefix reaching this vertex has avoided all earlier
            # rank cuts. These stopping events are disjoint over vertices.
            pruned += 1
            continue
        if len(data) >= (1 << R):
            raise ArithmeticError("more masks than the cross rank allows")
        if isinstance(node,int):
            total += (-1)**node * data.get(0,0)
            continue
        i,lo,hi = node
        unseen = full ^ (seen | (1 << i))
        for mask,count in data.items():
            for bit,w in ((0,lo),(1,hi)):
                k = (mask ^ (rows[i] if bit else 0)) & unseen
                change = bit and (((mask ^ linear) >> i) & 1)
                dst = tables[w]
                updated = dst.get(k,0) + (-count if change else count)
                if updated:
                    dst[k] = updated
                else:
                    dst.pop(k,None)
    return Estimate(F(total,1 << m),delta if pruned else F(0),
                    R,len(nodes),pruned,peak)


def estimate(m, phase, dag, delta=F(1,8)):
    _check_dimension(m)
    delta = F(delta)
    if not 0 < delta < 1:
        raise ValueError("require 0 < delta < 1")
    return _forward(m,_coefficients(m,phase),_complete(m,dag),delta)


def selector(m, phases, branches, delta=F(1,8)):
    _check_dimension(m)
    delta = F(delta)
    M = 1 << len(phases)
    if not 0 < delta < F(1,6) or len(branches) != M:
        raise ValueError("require 0 < delta < 1/6 and a full selector table")
    nodes = [_complete(m,h) for h in branches]
    primitives = [_coefficients(m,p) for p in phases]
    signed = err = F(0)
    pruned = 0
    for mask in range(M):
        c = a = 0
        rows = [0]*m
        for i in _bits(mask):
            d,b,t = primitives[i]
            c ^= d
            a ^= b
            for j in range(m):
                rows[j] ^= t[j]
        for z,dag in enumerate(nodes):
            est = _forward(m,(c,a,rows),dag,2*delta/M)
            signed += (-1)**((mask & z).bit_count()) * est.value
            err += est.error
            pruned += est.pruned
    p = F(1,2) - signed/(2*M)
    return Vote(p,err/(2*M),"HIGH" if p>F(1,2) else "LOW",M*M,pruned)


# Independent truth-table calculations are only used by the tests.
def _eval_phase(q,x):
    return (q.constant+(q.linear & x).bit_count()+
            sum(((x >> i)&1)*((x >> j)&1) for i,j in q.edges)) % 2


def _eval_dag(dag,x):
    v = 0
    while not isinstance(dag[v],int):
        i,lo,hi = dag[v]
        v = hi if (x >> i)&1 else lo
    return dag[v]


def _tests():
    if not __debug__:
        raise SystemExit("Tests require assertions; run without -O")
    # Asymmetric reconvergence. One path reads bit 1, one bit 2;
    # they join before the test of bit 3. Some paths end early.
    dag = [(0,1,2),(1,3,4),(2,5,3),(3,4,5),0,1]
    chains = [dag,[0],[1],[(2,1,2),0,1]]
    count = 0
    for coeff in range(1 << 11):
        edges = [(i,j) for i in range(4) for j in range(i+1,4)]
        q = Phase(coeff & 1,(coeff >> 1)&15,
                  tuple(e for k,e in enumerate(edges) if coeff >> (5+k)&1))
        for h in chains:
            ref = F(sum((-1)**(_eval_phase(q,x)^_eval_dag(h,x))
                        for x in range(16)),16)
            obs = estimate(4,q,h)
            assert not obs.pruned and obs.value==ref
            count += 1
    print(f"All {count} comparisons on four-bit phases and test DAGs matched.")
    # Adaptive complete paths with different orders.
    alt = [(0,1,2),(1,3,4),(2,5,6),(2,7,8),(2,8,7),(1,7,8),(1,8,7),0,1]
    rng = Random(112358)
    for _ in range(96):
        phases = [Phase(rng.randrange(2),rng.randrange(32),
                        tuple((rng.randrange(5),rng.randrange(5))
                              for j in range(rng.randrange(18)))) for i in range(2)]
        hs = [rng.choice(chains+[alt]) for j in range(4)]
        vote = selector(5,phases,hs)
        exact = F(sum(_eval_dag(hs[_eval_phase(phases[0],x)
                                     + 2*_eval_phase(phases[1],x)],x)
                      for x in range(32)),32)
        assert vote.value == exact and not vote.error
        if exact<=F(1,3) or exact>=F(2,3):
            assert (vote.verdict=="HIGH")==(exact>=F(2,3))
    print("96 overlapping selector comparisons matched exhaustive evaluation.")
    try:
        estimate(4,Phase(),[(0,1,2),(1,2,3),(1,3,4),0,1])
    except ValueError as e:
        assert "reread" in str(e)
    else:
        raise AssertionError("reread was not refused")
    print("Syntactic reread rejected.")

    # Orthogonal rows. The blocked order creates rank k, whereas the
    # interleaved order never has rank greater than one.
    k = 48
    q = Phase(edges=tuple((i,k+i) for i in range(k)))
    a = estimate(2*k,q,[0],F(1,4))
    assert a.pruned and abs(a.value-F(1,2**k))<=a.error
    print("96 bits, blocked pairs:",a)
    r = Phase(edges=tuple((2*i,2*i+1) for i in range(k)))
    b = estimate(2*k,r,[0],F(1,4))
    assert not b.pruned and b.value==F(1,2**k)
    print("96 bits, interleaved pairs:",b)
    # Independent selector with one quadratic and two constant branches.
    vote = selector(2*k,[q],[[0],[1]])
    assert vote.pruned and abs(vote.value-(1-F(1,2**k))/2)<=vote.error
    print("Balanced selector (outside promise), approximation verified.")
    # Two disjoint products, table computes AND or NAND. Both Fourier
    # estimates lose small signed tails; both promised outputs survive.
    k = 16
    u = Phase(edges=tuple((i,k+i) for i in range(k)))
    v = Phase(edges=tuple((2*k+i,3*k+i) for i in range(k)))
    exact = ((1-F(1,2**k))/2)**2
    for flip in [0,1]:
        vote = selector(4*k,[u,v],[[flip],[flip],[flip],[1-flip]],F(4,25))
        truth = exact if not flip else 1-exact
        assert vote.pruned and abs(vote.value-truth)<=vote.error<=F(4,25)
        assert (vote.verdict=="HIGH")==bool(flip)
        print(("NAND" if flip else "AND"),"after rank truncation:",vote)
    print("All checks passed.")


if __name__=="__main__":
    _tests()

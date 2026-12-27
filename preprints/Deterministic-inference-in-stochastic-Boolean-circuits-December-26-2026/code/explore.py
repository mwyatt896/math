"""Finite stochastic DAG checks for the activity threshold. Python 3.10+.

A gate is (parents, law). Parents are earlier gate indices, at most two.
law[u] is the probability of one when parent j has value (u>>j)&1.
Different gates draw private coins independently. Repeated references to
one gate share the same draw. The last gate is the output.
solve() returns an exact interval and verdict under the 1/3 vs 2/3 promise.
The brute-force oracle and transcript check are small finite tests only.
"""
from collections import defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, product

ZERO, ONE = Q(0), Q(1)


@lru_cache(None)
def rules(law):
    """Split by a fresh uniform threshold. Bit i of a mask gives row i."""
    if len(law) not in (1, 2, 4) or not all(
            isinstance(x, (int, Q)) and 0 <= x <= 1 for x in law):
        raise ValueError('Expected one, two or four rational probabilities.')
    cut = sorted({ZERO, ONE, *map(Q, law)})
    all_on = (1 << len(law)) - 1
    plan = []
    for lower, upper in zip(cut, cut[1:]):
        mask = sum(1 << row for row, p in enumerate(law) if p >= upper)
        plan.append((mask not in (0, all_on), mask, upper-lower))
    return tuple(plan)


@lru_cache(None)
def inflate(law, p):
    """Promote some constant outcomes to active, retaining their masks.

    An active gate requests ALL its parents, even if the particular rule
    is constant. An active source requests none.
    """
    rho = Q(max(law)) - min(law)
    if not rho <= p < 1:
        raise ValueError('Inflation requires activity <= p < 1.')
    promote = (p-rho)/(1-rho)
    result = []
    for active, mask, weight in rules(law):
        if active:
            result.append((True, mask, weight))
        else:
            if promote:
                result.append((True, mask, weight*promote))
            result.append((False, mask, weight*(1-promote)))
    return tuple(result)


def prepare(gates, activity=None):
    if not gates:
        raise ValueError('Empty circuit')
    parents, plans = [], []
    for v, (pred, law) in enumerate(gates):
        if len(pred) > 2 or len(law) != 1 << len(pred):
            raise ValueError('Inconsistent fan-in')
        if any(not isinstance(u, int) or not 0 <= u < v for u in pred):
            raise ValueError('Topological order required')
        parents.append(tuple(pred))
        law = tuple(law)
        plans.append(rules(law) if activity is None else inflate(law, Q(activity)))
    return tuple(parents), tuple(plans)


def update(pending, seen, pred):
    """A previously requested node, pending or processed, never enters twice."""
    fresh = tuple(v for v in dict.fromkeys(pred) if v not in seen)
    return pending+fresh, seen.union(fresh), len(fresh)


def terminal(parents, fixed):
    values = {}
    for v in sorted(fixed):
        active, table = fixed[v]
        row = (sum(values[u] << j for j, u in enumerate(parents[v]))
               if active else 0)
        values[v] = (table >> row) & 1
    return values[len(parents)-1]


def intervals(gates, limit=None, activity=None):
    """Yield an interval for every exposure budget through limit.

    A branch resolves once all pending gates have been exposed. Unknown
    mass is placed only in the upper bound. activity enables promotion.
    """
    pred, plans = prepare(gates, activity)
    n = len(gates)
    limit = n if limit is None else min(n, limit)
    if not isinstance(limit, int) or limit < 0:
        raise ValueError('Nonnegative budget required')
    resolved = [[ZERO, ZERO] for _ in range(limit+1)]
    root = n-1
    stack = [((root,), frozenset([root]), {}, ONE)]
    while stack:
        pending, seen, fixed, mass = stack.pop()
        t = len(fixed)
        if not pending:
            resolved[t][terminal(pred, fixed)] += mass
            continue
        if t == limit:
            continue
        v = pending[0]
        for active, mask, weight in plans[v]:
            queue, known, _ = update(pending[1:], seen, pred[v] if active else ())
            stack.append((queue, known, fixed | {v: (active, mask)}, mass*weight))
    lo, hi = ZERO, ONE
    for fail, success in resolved:
        lo += success
        hi -= fail
        yield lo, hi


def solve(gates, budget):
    """A verdict outside the promise has no specification."""
    lo, hi = list(intervals(gates, budget))[-1]
    verdict = ('HIGH' if 3*lo > 1 else 'LOW' if 3*hi < 2 else 'ABSTAIN')
    return lo, hi, verdict


def forward_oracle(gates):
    """Independent finite oracle using the product of conditional laws."""
    if len(gates) > 12:
        raise ValueError('Small-instance test only')
    mass = [ZERO, ZERO]
    for bits in product((0, 1), repeat=len(gates)):
        w = ONE
        for v, (parents, law) in enumerate(gates):
            u = sum(bits[a] << i for i, a in enumerate(parents))
            x = Q(law[u])
            w *= x if bits[v] else 1-x
        mass[bits[-1]] += w
    assert sum(mass) == 1
    return mass[1]


def exposure_law(parents, p):
    """Law of number of exposures T and total loss of branching D.

    D sums 2 minus newly requested parents on active exposures, including
    active sources, unary gates and repeated or previously visited parents.
    """
    root = len(parents)-1
    law = defaultdict(Q)
    stack = [((root,), frozenset([root]), 0, 0, 0, ONE)]
    while stack:
        pending, seen, t, d, a, mass = stack.pop()
        assert len(pending) == 1 + 2*a - t - d
        if not pending:
            assert len(seen) == t and (t-a)-a == 1-d
            law[t,d] += mass
            continue
        v, rest = pending[0], pending[1:]
        stack.append((rest, seen, t+1, d, a, mass*(1-p)))
        new, known, count = update(rest, seen, parents[v])
        stack.append((new, known, t+1, d+2-count, a+1, mass*p))
    assert sum(law.values()) == 1
    return dict(law)


def parameters(n):
    h = (2*(n+1)-1).bit_length()  # ceiling of log2(2(n+1))
    b = Q(8,25)**h
    p = Q(3,5) + b/1000
    return h, b, p, (1-p)/p


def tilt_check(parents):
    h, b, p, q = parameters(len(parents))
    actual = exposure_law(parents, p)
    tilted = exposure_law(parents, 1-p)
    assert actual.keys() == tilted.keys()
    for (t, d), mass in actual.items():
        assert mass == q**(1-d)*tilted[t,d]
    return len(actual)


def test_thresholds():
    # All binary-parent tables on this grid, including nonmonotone rules.
    total = 0
    for rows in (1, 2, 4):
        for law in product((ZERO, Q(1,5), Q(2,5), Q(3,5), ONE), repeat=rows):
            rho = max(law)-min(law)
            checks = [(rho, rules(law))]
            if rho <= Q(3,5):
                p = parameters(5)[2]
                checks.append((p, inflate(law,p)))
            for activity, plan in checks:
                assert sum(w for _, _, w in plan) == 1
                assert sum(w for a, _, w in plan if a) == activity
                recovered = tuple(sum((w for _, mask, w in plan if mask>>u & 1),
                                      ZERO) for u in range(rows))
                assert recovered == law
                total += 1
    return total


def test_shared_inputs():
    # A reused fair input is not an independent pair. The two intermediate
    # conditional draws below depend on the SAME input.
    fair = ((), (Q(1,2),))
    and_law = (ZERO, ZERO, ZERO, ONE)
    same = [fair, ((0,0), and_law)]
    separate = [fair, fair, ((0,1), and_law)]
    shared = [fair, ((0,), (Q(1,5),Q(4,5))),
              ((0,), (Q(3,4),Q(1,4))), ((1,2), and_law)]
    for g, value in [(same,Q(1,2)), (separate,Q(1,4)), (shared,Q(7,40))]:
        assert forward_oracle(g) == value
        assert solve(g,len(g))[:2] == (value,value)
        tilt_check(tuple(v[0] for v in g))
    # A fully activity-bounded version of the final gate.
    softened = shared[:-1]+[((1,2), (ZERO,ZERO,ZERO,Q(1,2)))]
    p = parameters(len(softened))[2]
    assert forward_oracle(softened) == Q(7,80)
    assert list(intervals(softened, activity=p))[-1] == (Q(7,80),Q(7,80))
    assert solve(softened,len(softened))[2] == 'LOW'
    print('Shared AND = 1/2, separate AND = 1/4, conditional AND = 7/40, '
          'softened conditional AND = 7/80')


def test_all_graphs():
    # All topologically ordered graphs with distinct parents through five
    # vertices. Parent indices are sorted. One nontrivial kernel per vertex
    # exercises each graph. This exhausts graph shapes, not all real kernels.
    local = {
        0: [(Q(1,2),), (Q(1,4),)],
        1: [(Q(1,5),Q(4,5)), (Q(2,3),Q(1,6))],
        2: [(Q(1,5),Q(1,5),Q(1,5),Q(4,5)),
            (Q(1,8),Q(1,2),Q(5,8),Q(1,4))]
    }
    graphs = buckets = budgets = 0
    for n in range(1,6):
        choices = [[group for d in range(3) for group in combinations(range(v),d)]
                   for v in range(n)]
        for parents in product(*choices):
            gates = [(pred,local[len(pred)][(v+sum(pred))%2])
                     for v,pred in enumerate(parents)]
            exact = forward_oracle(gates)
            previous = (ZERO,ONE)
            for lo,hi in intervals(gates):
                assert previous[0] <= lo <= exact <= hi <= previous[1]
                if 3*lo>1:
                    assert 3*exact>1
                if 3*hi<2:
                    assert 3*exact<2
                previous = lo,hi
                budgets += 1
            assert previous == (exact,exact)
            buckets += tilt_check(parents)
            graphs += 1
    assert graphs == 683
    print(f'{graphs} ordered graph shapes, {budgets} exact budget intervals, '
          f'{buckets} (T,D) likelihood ratios')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O')
    print(f'{test_thresholds()} threshold and promoted rule table checks')
    test_shared_inputs()
    test_all_graphs()
    print('All exploration checks passed.')

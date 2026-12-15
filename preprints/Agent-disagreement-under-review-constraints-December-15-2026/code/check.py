"""Run all checks from any working directory. Python 3.10+, standard library."""
from fractions import Fraction as F
from itertools import combinations_with_replacement, product
from math import comb
from pathlib import Path
import subprocess
import sys
import unittest

from route_audit import audit
from tree import Node, leaf_laws, solve, two_stage

ROOT = Path(__file__).resolve().parent


def previously_published():
    suite = unittest.defaultTestLoader.discover(str(ROOT))
    result = unittest.TestResult()
    suite.run(result)
    if not result.wasSuccessful():
        raise RuntimeError(result.errors + result.failures)
    assert result.testsRun == 10
    for command, expected in [
        (["benchmark.py"], "results.csv"),
        (["route_audit.py", "example.json"], "example-output.json"),
        (["split_review.py"], "split-review.csv"),
    ]:
        actual = subprocess.check_output(
            [sys.executable, "-B", *command], text=True, cwd=ROOT
        )
        assert actual == (ROOT / expected).read_text(encoding="utf-8")
    print("Public benchmark: 10 tests, 3 recorded outputs reproduced")


def bound(k, s, eps, rho):
    delta = min(eps, rho)
    a = 1 + (min(k, s + 1) - 1) * delta
    b = 1 + (min(k, s) - 1) * delta / rho
    return a, b


def row_rank(rows):
    """Exact Gaussian elimination on a small panel."""
    a = [[F(x) for x in row.values()] for row in rows]
    rank = 0
    for column in range(len(a[0])):
        pivot = next((i for i in range(rank,len(a)) if a[i][column]), None)
        if pivot is None:
            continue
        a[rank], a[pivot] = a[pivot], a[rank]
        for i in range(rank + 1,len(a)):
            multiple = a[i][column] / a[rank][column]
            a[i] = [x - multiple*y for x,y in zip(a[i],a[rank])]
        rank += 1
    return rank


def grid():
    # Every feasible panel on the quarter grid with two review queues.
    names = ["routine", "A", "B"]
    tested = 0
    cells = 0
    for rho in (F(i, 4) for i in range(1, 5)):
        rows = [dict(zip(names, (1-F(i+j,4), F(i,4), F(j,4))))
                for i in range(5) for j in range(5-i) if F(i+j,4) <= rho]
        for k in (2, 3, 4):
            maxima = {(r, j): F(0) for r in range(1, k+1) for j in range(5)}
            for panel in combinations_with_replacement(rows, k):
                data = audit(names, {str(i): r for i, r in enumerate(panel)},
                             [{"group": names[1:], "limit": rho}], "routine")
                eps = data["pairwise_tv"]
                val = data["coverage_factor"]
                rank = row_rank(panel)
                a, b = bound(rank, 2, eps, rho)
                assert val <= max(a, b)
                for row in panel:
                    assert row["routine"] <= a * data["covered"]["routine"]
                    for choice in names[1:]:
                        assert row[choice] <= max(a, b) * data["covered"][choice]
                for r,j in maxima:
                    if rank <= r and eps <= F(j,4):
                        maxima[r,j] = max(maxima[r,j], val)
                tested += 1
            for (r,j), best in maxima.items():
                assert best == max(bound(r, 2, F(j,4), rho))
                cells += 1
    print(f"Sharp bound: {tested} panel/cap pairs, {cells} parameter cells")


def spikes():
    tested = 0
    for k, s, rho, eps in product(range(1, 9), range(1, 9),
                                 (F(1,100), F(1,2), F(1)),
                                 (F(0), F(1,200), F(1,100), F(1,3), F(1))):
        delta = min(eps, rho)
        labels = [str(i) for i in range(s+1)]
        values = []
        for queues_only in (False, True):
            panel = {}
            for i in range(k):
                row = dict.fromkeys(labels, F(0))
                if queues_only:
                    row["0"] = 1-rho
                    row["1"] = rho-delta
                    peak = 1+i%s
                else:
                    row["0"] = 1-delta
                    peak = i%(s+1)
                row[str(peak)] += delta
                panel[str(i)] = row
            r = audit(labels, panel, [{"group": labels[1:], "limit": rho}], "0")
            assert r["pairwise_tv"] <= eps
            values.append(r["coverage_factor"])
        assert max(values) == max(bound(k,s,eps,rho))
        tested += 1
    print(f"Two extremal constructions: {tested} parameter choices")


def trees():
    def leaf_check(tree):
        sol = solve(tree)
        leaves = list(leaf_laws(tree, sol))
        assert sum(q for _, q in leaves) == 1
        assert all(p <= sol[0] * q for p,q in leaves)
        assert max(p/q for p,q in leaves if p) == sol[0]
        return sol[0], leaves

    for cap, optimal in [(F(1), F(3,2)), (F(3,5), F(5,3))]:
        instance = two_stage(cap)
        assert leaf_check(instance)[0] == optimal
        assert solve(instance, myopic=True)[0] == 2
        print(f"Two-stage example: cap {cap}, local 2, optimal {optimal}")

    # Independent lower bound from leaf masses. With only a root cap,
    # the sum of all leaf envelopes and the second subtree sum divided
    # by the cap must both be covered, including on zero-mass branches.
    pairs = [(1-lo, hi) for lo,hi in combinations_with_replacement(
        (F(0), F(1,2), F(1)), 2)]
    total = 0
    for top, left, right, cap in product(pairs,pairs,pairs,(F(1,4),F(1,2),F(1))):
        t = Node(top, (Node(left,(None,None)), Node(right,(None,None))), (((1,),cap),))
        val, leaves = leaf_check(t)
        envelopes = [p for p,_ in leaves]
        assert val == max(sum(envelopes), sum(envelopes[2:])/cap)
        assert val <= solve(t, myopic=True)[0]
        total += 1
    print(f"Two-level trees with root cap: {total} exact checks")

    for k, rho, depth in product((2,3,4), (F(1,100), F(1,3)), range(1,5)):
        t = None
        for _ in range(depth):
            t = Node((1-rho,) + (rho,)*k, (t,)*(k+1),
                     ((tuple(range(1,k+1)),rho),))
        val, leaves = leaf_check(t)
        assert val == k**depth
        for top, bot in leaves:
            assert top/bot in {k**b for b in range(depth+1)}
    print("Repeated disjoint review queues: 24 full trees")


def paired_outcomes():
    """Compare policies directly with equation (9), including ties."""
    tested = 0
    for only_a, only_b, both in product(range(11), repeat=3):
        neither = 10 - only_a - only_b - both
        if neither < 0:
            continue
        outcomes = [(1, 0)] * only_a + [(0, 1)] * only_b
        outcomes += [(1, 1)] * both + [(0, 0)] * neither
        for rho in (F(1, 100), F(1, 10), F(1)):
            average = rho * sum(7*a + b for a, b in outcomes) / 80
            split = rho * sum(a + b for a, b in outcomes) / 20
            change = split - average
            assert change == F(3, 8) * rho * F(only_b - only_a, 10)
            if rho == F(1, 100) and (only_a, only_b) in [(1, 3), (3, 1)]:
                assert 100000 * change == (75 if only_b == 3 else -75)
            tested += 1
    assert tested == 858
    print(f"Paired outcome comparisons: {tested} exact checks")


def tail():
    t = sum(F(comb(100,i)*99**(100-i),100**100) for i in range(5,101))
    assert F(3432,10**6) < t < F(3433,10**6)
    print(f"100 decisions, 1% review, Pr(N > 4) = {float(t):.10f}")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    previously_published()
    grid()
    spikes()
    trees()
    tail()
    paired_outcomes()

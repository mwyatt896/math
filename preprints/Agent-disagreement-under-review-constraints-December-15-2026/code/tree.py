"""Finite action trees with a common fallback and positive local caps.

Exact rational arithmetic. Each node stores action maxima in child order.
Child zero is the fallback. A leaf is None. No actions are executed.
"""
from dataclasses import dataclass
from fractions import Fraction as F
from typing import Optional


@dataclass(frozen=True)
class Node:
    maxima: tuple[F, ...]
    children: tuple[Optional["Node"], ...]
    caps: tuple[tuple[tuple[int, ...], F], ...] = ()


def solve(node, *, myopic=False):
    """Return (true worst path ratio, local probabilities, child solutions)."""
    if node is None:
        return F(1), (), ()
    assert len(node.maxima) == len(node.children)
    assert all(0 <= x <= 1 for x in node.maxima) and sum(node.maxima) >= 1
    below = tuple(solve(child, myopic=myopic) for child in node.children)
    weights = tuple(F(m) * (1 if myopic else sol[0])
                    for m, sol in zip(node.maxima, below))
    value = sum(weights)
    for group, cap in node.caps:
        assert group and len(set(group)) == len(group)
        assert all(0 < a < len(weights) for a in group) and 0 < cap <= 1
        value = max(value, sum(weights[a] for a in group) / cap)
    q = [w / value for w in weights]
    q[0] += 1 - sum(q)
    assert sum(q) == 1 and min(q) >= 0
    for group, cap in node.caps:
        assert sum(q[a] for a in group) <= cap
    actual = max(m * sol[0] / p for m, sol, p in zip(node.maxima, below, q) if m)
    if not myopic:
        assert value == actual
    return actual, tuple(q), below


def leaf_laws(node, solution, envelope=F(1), routed=F(1)):
    """Yield the switching envelope and the router mass at each leaf."""
    if node is None:
        yield envelope, routed
        return
    _, q, subtrees = solution
    for i, child in enumerate(node.children):
        yield from leaf_laws(child, subtrees[i], envelope * node.maxima[i], routed * q[i])


def two_stage(cap=F(1)):
    split = Node((F(1), F(1)), (None, None))
    return Node((F(1, 2), F(1, 2)), (None, split), (((1,), cap),))

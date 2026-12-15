"""Exact audit of finite, declared next-action distributions. No actions run."""
from fractions import Fraction as F
from itertools import combinations
from math import log
import argparse
import json
from pathlib import Path


def _prob(x):
    if isinstance(x, bool):
        raise ValueError("Boolean probability")
    try:
        p = F(str(x))
    except (ValueError, ZeroDivisionError) as e:
        raise ValueError("Invalid probability") from e
    if not 0 <= p <= 1:
        raise ValueError("Probability outside [0,1]")
    return p


def _names(xs):
    if (not isinstance(xs, (list, tuple)) or
            not all(isinstance(x, str) and x for x in xs) or len(set(xs)) != len(xs)):
        raise ValueError("Use an array of distinct nonempty action names")
    return tuple(xs)


def audit(actions, proposals, caps=(), fallback=None):
    """Use only post-permission, normalized proposals. Reject unknown keys.
    Each cap bounds proposal mass on a group. A common fallback outside
    all capped groups receives leftover mass. No permission is granted.
    """
    actions = _names(actions)
    if not actions or not isinstance(proposals, dict) or not proposals:
        raise ValueError("Need a shared menu and at least one policy")
    rows = []
    for agent, row in proposals.items():
        if not isinstance(agent, str) or not agent or not isinstance(row, dict) or set(row) != set(actions):
            raise ValueError("Each policy must list exactly the allowed actions, including zeros")
        p = {a: _prob(row[a]) for a in actions}
        if sum(p.values()) != 1:
            raise ValueError("Probabilities must sum to one exactly")
        rows.append(p)
    M = {a: max(p[a] for p in rows) for a in actions}
    Z = sum(M.values())
    eps = max((sum(abs(p[a]-q[a]) for a in actions)/2
               for p, q in combinations(rows, 2)), default=F(0))
    K = Z
    if not isinstance(caps, (tuple, list)):
        raise ValueError("Caps must be a list")
    if caps and fallback not in actions:
        raise ValueError("Specify an allowed fallback outside every cap")
    for cap in caps:
        if not isinstance(cap, dict) or set(cap) != {"group", "limit"}:
            raise ValueError("A cap needs a group and limit")
        group = _names(cap["group"])
        if not group or not set(group) <= set(actions) or fallback in group:
            raise ValueError("Invalid cap group or fallback")
        rho = _prob(cap["limit"])
        total = sum(M[a] for a in group)
        if rho == 0 and total:
            raise ValueError("No finite coverage factor under this zero cap")
        if rho:
            K = max(K, total/rho)
    pooled = {a: M[a]/Z for a in actions}
    routed = {a: M[a]/K for a in actions}
    if caps:
        routed[fallback] += 1-sum(routed.values())
    mean = {a: sum(p[a] for p in rows)/len(rows) for a in actions}
    return dict(pairwise_tv=eps, Z=Z, diameter_upper=1+(min(len(actions),len(rows))-1)*eps,
                normalized_max=pooled, mean=mean, mean_factor=max(M[a]/mean[a] for a in actions if M[a]),
                covered=routed, coverage_factor=K)


def path(events):
    """Audit one ordered sequence of decisions. No claim about omitted branches."""
    total, results = F(1), []
    for event in events:
        report = audit(**event)
        total *= report["coverage_factor"]
        results.append(report)
    return dict(steps=results, factor_bound=total, log_bound_nats=log(total.numerator)-log(total.denominator))


def _unique(pairs):
    d = {}
    for k,v in pairs:
        if k in d:
            raise ValueError("Repeated key: " + k)
        d[k]=v
    return d


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("trace", type=Path, help="JSON array of decisions")
    opts = parser.parse_args()
    events = json.loads(opts.trace.read_text(encoding="utf-8"), parse_float=str, object_pairs_hook=_unique)
    if not isinstance(events,list):
        parser.error("Expected a JSON array")
    print(json.dumps(path(events), default=str, indent=2, sort_keys=True))


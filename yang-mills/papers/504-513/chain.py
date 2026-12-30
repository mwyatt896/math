"""Enumerate finite adaptive experiments. H^2 is the full squared root distance.

Given a latent field H, the cells are independent biased coins. A decision
tree can inspect any unused cell. The reference coins are independent of H.
The tests concern the probability argument, not a Wilson score estimate.
"""
import numpy as np

if not __debug__:
    raise RuntimeError("Enable assertions.")

rng = np.random.default_rng(504)
tol = 3e-12


def h2(p, q):
    return ((np.sqrt(p) - np.sqrt(q)) ** 2).sum(axis=-1)


def words(n):
    return np.indices((2,) * n).reshape(n, -1).T


def policy(n, r):
    """Level t has an address for each of the 2**t preceding reply words."""
    levels = []
    for t in range(r):
        scores = rng.random((2**t, n))
        prefixes = np.arange(2**t)
        for j, old in enumerate(levels):
            scores[prefixes, old[prefixes >> (t-j)]] = -1
        levels.append(scores.argmax(axis=1))
    return levels


def run_tree(p, q, levels):
    # p[state, address] and q[address] are probabilities of reply one.
    r, n = len(levels), len(q)
    field = words(n)
    law = np.where(field, p[:, None, :], 1-p[:, None, :]).prod(axis=2)
    leaf = np.zeros(len(field), dtype=int)
    for level in levels:
        leaf = 2*leaf + field[np.arange(len(field)), level[leaf]]
    # Independent check of the physical transcript by drawing every cell first.
    physical = np.array([np.bincount(leaf, row, minlength=2**r) for row in law])

    y = words(r)
    addresses = np.column_stack([level[np.arange(len(y)) >> (r-t)]
                                 for t, level in enumerate(levels)])
    assert np.all(np.diff(np.sort(addresses, axis=1), axis=1) > 0)
    a, b = p[:, addresses], q[addresses]
    reference_steps = np.where(y, b, 1-b)
    ref = reference_steps.prod(axis=1)
    M = np.cumprod(np.where(y, a, 1-a) / reference_steps, axis=2)
    np.testing.assert_allclose(ref*M[:, :, -1], physical, atol=tol, rtol=tol)
    np.testing.assert_allclose(ref.sum(), 1, atol=tol)

    # Charge the crossing step and stop before the next step.
    before = np.concatenate([np.ones_like(M[:, :, :1]), M[:, :, :-1]], axis=2)
    active = np.maximum.accumulate(before, axis=2) < 4
    stop = active.sum(axis=2, keepdims=True) - 1
    stopped = np.take_along_axis(M, stop, axis=2)[:, :, 0]
    np.testing.assert_allclose(stopped @ ref, 1, atol=tol, rtol=tol)
    local = (np.sqrt(a)-np.sqrt(b))**2 + (np.sqrt(1-a)-np.sqrt(1-b))**2
    charge = local.sum(axis=2) @ ref
    exact = (active*np.sqrt(before)*local).sum(axis=2) @ ref
    hs = h2(ref*stopped, ref)
    np.testing.assert_allclose(hs, exact, atol=tol, rtol=tol)
    assert np.all(hs <= 2*charge + tol)
    assert np.all(h2(physical, ref) <= 5*hs + tol)
    return physical, ref, charge, np.any(stop < r-1)


def check_caps(physical, ref, charge, pi, refresh):
    # Given H, sample both caps independently from the same reversible row.
    K = (1-refresh)*np.eye(len(pi)) + refresh*pi[None, :]
    u = rng.normal(size=len(pi)) if refresh else np.eye(len(pi))[0]
    u -= pi @ u
    u /= np.sqrt(pi @ (u*u))
    pos, neg = K @ np.maximum(u, 0), K @ np.maximum(-u, 0)
    weights = pi * np.array([np.ones(len(pi)), pos, neg, (pos+neg)**2])
    laws = weights @ physical
    masses = weights.sum(axis=1)
    assert abs(masses[1]-masses[2]) < tol and max(masses) <= 1+tol
    errors = h2(laws, masses[:, None]*ref)
    assert np.all(errors <= 10*(weights @ charge) + tol)
    base, plus, minus, pair = laws
    assert np.all((plus+minus)**2 <= base*pair + tol)
    light = pair <= 4*base
    captured = (plus-minus)**2/base
    bound = np.where(light, 4*(np.sqrt(plus)-np.sqrt(minus))**2,
                     4*(np.sqrt(pair)-np.sqrt(masses[3]*base))**2)
    assert np.all(captured <= bound + tol)
    assert captured.sum() <= 32*max(errors) + tol
    return np.any(~light)


# A reference-only sum with constant one fails. On reply one the next
# address has a different bias; on reply zero the two laws agree there.
physical, ref, cost, hit = run_tree(np.array([[9/16, .5, .75]]),
                                   np.array([1/16, .5, .25]),
                                   [np.array([0]), np.array([1, 2])])
excess = float((h2(physical, ref) - cost)[0])
assert hit and excess > 0 and abs(excess - (2-np.sqrt(3))/8) < tol

cases = early = tails = 0
for r in (2, 4, 6, 8):
    for strength in (.001, .05, .4, .99):
        for refresh in (0, .01, .3, .9, 1):
            n = 9
            pi = np.array([.002, .098, .3, .6])
            q = rng.uniform(.03, .97, n)
            p = (1-strength)*q + strength*rng.beta(.3, .3, size=(len(pi), n))
            physical, ref, cost, hit = run_tree(p, q, policy(n, r))
            tails += int(check_caps(physical, ref, cost, pi, refresh))
            early += int(hit)
            cases += 1
assert early and tails
print(f"{cases} adaptive trees, {early} with early crossings, {4*cases} tilted laws")
print(f"{cases} two-cap bounds, {tails} with a heavy tail, naive sum excess {excess:.9f}")

#!/usr/bin/env python3
"""CDLXV checks. Python 3 and NumPy. No simulation of a continuum field.
Tests exact discrete sums (in floating point) and deterministic inequalities.
Run python blocking.py. Fixed randomness is used only for algebraic tests.
"""
from itertools import combinations, product
import numpy as np

rng = np.random.default_rng(452463)


def endpoint():
    # Two paths of four bonds joining exterior spins; one path is frustrated.
    # Fix a binary wall field, condition both replicas on the same value.
    # Sum over all 256 configurations and all 65536 ordered pairs per field.
    k = np.array([[.82, -.71, 1.23, .91], [.55, .72, .31, .96]])
    path = np.array([[0, 2, 3, 4, 1], [0, 5, 6, 7, 1]])
    states = np.array(list(product((-1., 1.), repeat=8)))
    spins = states[:, path]
    score = (k * spins[:, :, :-1] * spins[:, :, 1:]).sum(axis=(1, 2))
    diff = spins[:, None] - spins[None, :]
    # Exact interaction of swaps, orientation chosen to be the sampled pair.
    j = .5 * k * diff[..., :-1] * diff[..., 1:]
    rc = np.prod(np.tanh(j), axis=-1)
    rho = np.tanh(np.arctanh(rc).sum(axis=-1))
    assert np.max(abs(rho) - abs(rc).sum(axis=-1)) < 1.e-13
    mean_tv = mean_bound = mean_sum = 0.
    joint = np.zeros((2, 2))
    for sign in (-1., 1.):
        p = np.exp(score + sign*(1.2*states[:, 0] + 1.4*states[:, 1]))
        p /= p.sum()
        xy = p.reshape(2, 2, -1).sum(axis=-1)
        joint += xy/2
        tv = .5 * abs(xy - np.outer(xy.sum(axis=1), xy.sum(axis=0))).sum()
        pair = np.outer(p, p)
        bound = (pair * abs(rho)).sum()
        union = (pair * abs(rc).sum(axis=-1)).sum()
        assert tv <= bound + 1.e-13 and bound <= union + 1.e-13
        # Independent recovery of the centered endpoint product from swap signs.
        c = states[:, 0] @ (p * states[:, 1]) - (p @ states[:, 0]) * (p @ states[:, 1])
        from_swap = .5 * (pair * rho * diff[:, :, 0, 0] * diff[:, :, 0, -1]).sum()
        assert abs(c - from_swap) < 1.e-13
        mean_tv += tv/2
        mean_bound += bound/2
        mean_sum += union/2
    raw_tv = .5 * abs(joint - np.outer(joint.sum(axis=1), joint.sum(axis=0))).sum()
    assert raw_tv > 10*mean_bound
    print('Discrete benchmark, 131072 ordered pairs')
    print('TV given walls %.9g <= sign bound %.9g <= chain sum %.9g' %
          (mean_tv, mean_bound, mean_sum))
    print('TV with walls forgotten %.9g' % raw_tv)


def su2(scale=1.):
    q = rng.normal(size=4)
    if scale != 1.:
        q[0] = 1.
        q[1:] *= scale
    a, b, c, d = q / np.linalg.norm(q)
    return np.array([[a+1j*b, c+1j*d], [-c+1j*d, a-1j*b]])


eye = np.eye(2, dtype=complex)


def plus(x, i):
    return tuple(x[j]+(j == i) for j in range(3))


def adj(u):
    return u.conjugate().T


def cost(u):
    return np.sum(abs(eye-u)**2)/4


def row(h, shape, scale):
    vertices = list(product(*(range(i+1) for i in shape)))
    edges = [(x, i) for x in vertices for i in range(3) if x[i]<shape[i]]
    faces = [(x, i, j) for x in vertices for i, j in combinations(range(3), 2)
             if x[i] < shape[i] and x[j] < shape[j]]

    def wall(x, i):
        return any(x[j] in (0, shape[j]) for j in range(3) if i != j)

    def spatial(u, f):
        x, i, j = f
        return cost(u[x, i] @ u[plus(x, i), j] @
                    adj(u[plus(x, j), i]) @ adj(u[x, j]))

    def fix(u):
        g = {x: eye for x in vertices}
        for x in vertices:
            if all(0 < t < l for t, l in zip(x, shape)):
                y = (x[0]-1, x[1], x[2])
                g[x] = g[y] @ u[y, 0]
        return {(x, i): g[x] @ u[x, i] @ adj(g[plus(x, i)]) for x, i in edges}

    us = [{e: su2(scale) for e in edges} for _ in range(2)]
    for e in edges:
        if wall(*e):
            us[1][e] = us[0][e]
    a, b = map(fix, us)
    vf = {f: (spatial(a, f), spatial(b, f)) for f in faces}
    assert max(abs(spatial(u, f) - vf[f][r])
               for r, u in enumerate(us) for f in faces) < 1.e-11
    counts = dict.fromkeys(faces, 0)
    delta = 0.
    for x, i in edges:
        z = cost(adj(a[x, i]) @ b[x, i])
        delta += z
        fill = []
        if not wall(x, i):
            if i != 0:
                fill = [((r, x[1], x[2]), 0, i) for r in range(x[0])]
            elif x[0] == shape[0]-1:
                fill = [((r, s, x[2]), 0, 1)
                        for r in range(shape[0]) for s in range(x[1])]
        for f in fill:
            counts[f] += 1
        assert len(fill) <= 4*h*h
        assert np.sqrt(z) <= sum(np.sqrt(vf[f]).sum() for f in fill) + 1.e-11
    assert max(counts.values()) <= 4*h
    spatial_sum = sum(map(sum, vf.values()))
    assert delta <= 32*h**3*spatial_sum + 1.e-11
    # Effective starting links absorb both temporal connectors.
    starting = [{e: su2(scale) for e in edges} for _ in range(2)]
    for e in edges:
        if wall(*e):
            starting[1][e] = starting[0][e]

    def bond(rows):
        return sum(cost(u[e] @ adj(v[e])) for u, v in zip(starting, rows) for e in edges)
    s = bond((a, b))
    t = bond((b, a))
    assert t <= 2*s + 4*delta + 1.e-11
    assert abs(t-s) <= 130*h**3*(s+spatial_sum) + 1.e-11
    assert len(edges)+len(faces) <= 90*h**3
    return len(edges)


def sweep():
    # Independently sum over all threshold intervals of the two signed sweeps.
    n = 31
    p = rng.uniform(.1, 1, n)
    p /= p.sum()
    f = rng.uniform(-.9, .9, n)
    f -= p @ f
    readings = np.vstack((f, f + rng.normal(0, 1.e-4, (7, n))))
    z = abs(readings-f).max(axis=0)
    iv = ip = 0.
    for sign in (-1, 1):
        levels = np.unique(np.r_[0., np.maximum(0., sign*readings.ravel()), 2.])
        for a, b in zip(levels[:-1], levels[1:]):
            events = (sign*readings > (a+b)/2)
            prob = events[0] @ p
            iv += (b*b-a*a)*prob*(1-prob)
            ip += (b*b-a*a)*(np.any(events != events[0], axis=0) @ p)
    phi = readings * abs(readings)
    assert abs(ip - np.ptp(phi, axis=0) @ p) < 1.e-12
    assert iv >= .5*(f*f @ p) - 1.e-12
    assert ip <= 4*((abs(f)+z)*z @ p) + 1.e-12


if __name__ == '__main__':
    endpoint()
    total = sum(row(h, shape, s) for h, shape in (
        (2, (2, 2, 2)), (2, (3, 4, 2)), (3, (6, 6, 6)), (4, (8, 5, 7)))
                for s in (1., .01, 1.e-5))
    print('SU(2) row, strip and bond inequalities on', total, 'spatial links')
    for _ in range(12):
        sweep()
    print('12 signed threshold sweeps checked')

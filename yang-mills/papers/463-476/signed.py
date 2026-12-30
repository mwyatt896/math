"""Finite checks for CDLXVII. Requires Python 3 and NumPy.

All real/imaginary signed scores use every binary event. Integration is
piecewise exact up to floating-point errors, via all line crossings.
"""
from itertools import product
import numpy as np

rng = np.random.default_rng(467)
tol = 2e-10


def envelope(gain, cost):
    """Integral of max_A gain(A)-t cost(A), for t in [0,2]."""
    dc = cost[:, None] - cost[None, :]
    dg = gain[:, None] - gain[None, :]
    crossings = dg[dc != 0] / dc[dc != 0]
    knots = np.unique(np.r_[0., crossings[(0 < crossings) & (crossings < 2)], 2.])
    middle = (knots[:-1] + knots[1:]) / 2
    top = np.max(gain[:, None] - cost[:, None] * middle, axis=0)
    return np.diff(knots) @ top


def check(m, joint, f):
    """The joint law is a weighted mixture of stationary couplings."""
    n = len(m)
    events = np.array(list(product((0., 1.), repeat=n)))
    c0 = events @ m
    c1 = 2 * c0 - ((events @ joint) * events).sum(axis=1)
    gain = events @ (m * f)

    def score(c):
        return 2 * sum(envelope(sign * v, c)
                       for v in (gain.real, gain.imag) for sign in (-1, 1))

    V = m @ abs(f)**2
    E = (joint * abs(f[:, None] - f[None, :])**2).sum()
    r0, r1 = score(c0), score(c1)
    assert abs(r0 - V) <= tol
    assert V / 2 - tol <= r1 <= V + tol
    assert E / 8 - tol <= V - r1 <= np.sqrt(V * E) + tol
    delta, z = 1 - r1 / V, E / V
    assert delta**2 - tol <= z <= 8 * delta + tol
    f_next = .75 * f + .25 * (joint @ f) / m
    ratio = m @ abs(f_next)**2 / V
    assert (1 - z / 8)**2 - tol <= ratio <= 1 - 3 * z / 16 + tol
    assert 3 * delta**2 / 32 - tol <= -.5 * np.log(ratio) <= 2 * np.log(2) * delta + tol
    return delta


def rand_joint(m):
    # Preserve both marginals, without imposing reversibility.
    base = np.outer(m, m)
    noise = rng.normal(size=base.shape)
    noise -= noise.mean(axis=0, keepdims=True)
    noise -= noise.mean(axis=1, keepdims=True)
    noisy = base + .9 * noise / np.max(abs(noise) / base)
    d = rng.random()
    J = d * np.diag(m) + (1 - d) * noisy
    assert np.all(J > 0)
    for axis in (0, 1):
        assert np.max(abs(J.sum(axis=axis) - m)) < tol
    return J


def exercise(n, j):
    m = rng.dirichlet(np.ones(n) * 2)
    J = rand_joint(m)
    F = rng.normal(size=n) + 1j * rng.normal(size=n)
    F -= m @ F
    F /= np.max(abs(F))
    P = J / m[:, None]
    Lj = np.linalg.matrix_power(.75 * np.eye(n) + .25 * P, j)
    G = P @ Lj @ (F - P @ F)
    H = P @ Lj @ F
    for a in map(np.array, product((0., 1.), repeat=n)):
        signed = (J * (a[None, :] - a[:, None]) * H[None, :]).sum()
        assert abs((m * a) @ G - signed) <= tol
    check(m, J, G)
    mixed = J / 4
    for _ in range(3):
        B = rand_joint(m)
        mixed += (B + B.T) / 8
    check(m, mixed, F)


def chain(t):
    return np.array([[1+t, 1-t], [1-t, 1+t]]) / 2


def spectator(lam, k):
    m = np.full(4, .25)
    J = np.kron(chain(lam), chain(k)) / 4
    B = np.array([1., 1., -1., -1.])
    D = np.array([1., -1., 1., -1.])
    deficit = lambda x: (1-x) / (3-x)
    assert abs(check(m, J, B) - deficit(lam)) < tol
    if k > lam:
        eps = 1e-5
        # Divide the prediction by the amplitude of the second signal.
        scale = (1-eps) * lam * (1-lam) / (eps * k * (1-k))
        j = int(np.ceil(np.log(scale / 1e-12) / np.log((3+k)/(3+lam))))
        f = D + scale * ((3+lam)/(3+k))**j * B
        assert abs(check(m, J, f) - deficit(k)) < tol


if __name__ == '__main__':
    for n in range(3, 7):
        for j in range(18):
            exercise(n, j)
    print('72 stationary signed-flip tests and 144 score comparisons passed.')
    for lam in (.1, .3, .7, .9, .99):
        for k in (.1, .3, .7, .9, .99, .99999):
            spectator(lam, k)
    print('30 spectator cases and 15 late-horizon mixtures passed.')

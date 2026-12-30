"""Short bridge checks for CDX. Uses Python 3 and NumPy with assertions enabled.

All numerical claims about the three-state transfer and thresholds are decided
by rational inequalities. Random matrix diagnostics use floating point.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
import numpy as np

if not __debug__:
    raise RuntimeError('Enable assertions.')


def pos(A):
    assert A.shape == (2, 2) and A[0, 1] == A[1, 0]
    return A[0, 0] > 0 and A[0, 0]*A[1, 1] > A[1, 0]**2


def inverse(A):
    assert pos(A)
    return np.array([[A[1, 1], -A[1, 0]], [-A[0, 1], A[0, 0]]]) / (
        A[0, 0]*A[1, 1] - A[0, 1]**2)


def var(p):
    return np.diag(p[:2])-np.outer(p[:2], p[:2])


def enclose(label, pairs, lo, hi):
    assert all(pos(D) and pos(hi*D-N) for N, D in pairs)
    # Strict lower bound from a negative diagonal or determinant.
    def violates(A):
        return min(A[0, 0], A[1, 1]) < 0 or A[0, 0]*A[1, 1] < A[0, 1]**2
    assert any(violates(lo*D-N) for N, D in pairs)
    print('%s in (%.7f, %.7f)' % (label, float(lo), float(hi)))


def exact():
    m, u = 14, F(42, 100)
    a = 1-u
    K = np.array([[F(17, 2), F(5, 2), F(5)],
                  [F(5, 2), F(1355, 38), F(1)],
                  [F(5), F(1), F(50, 3)]]) - np.eye(3, dtype=int)
    vec = np.array([F(4), F(38), F(3)])
    assert np.all(K > 0) and np.all(K@vec == 35*vec)
    assert pos(K[:2, :2]) and sum(
        K[0, i]*(K[1, (i+1) % 3]*K[2, (i+2) % 3] -
                 K[1, (i+2) % 3]*K[2, (i+1) % 3]) for i in range(3)) > 0
    H = [np.linalg.matrix_power(K, i) for i in range(23)]
    # T[b,z,x] predicts the reading of x given its neighbors b,z.
    T = K[:, None, :]*K[None, :, :]/H[2][:, :, None]
    assert np.all(T.sum(axis=2) == 1)
    S = T[:, :2, :2] - T[:, 2:3, :2]  # quotient by constants

    @lru_cache(None)
    def prob(b, c, n, j):
        p = H[j][b] * (H[n-j][:, c] if c >= 0 else vec)
        return p / sum(p)

    @lru_cache(None)
    def D(b, c, n):
        p = prob(b, c, n, 2)
        A = sum(p[z]*var(T[b, z]) for z in range(3))
        assert np.all(A+S[b].T@var(p)@S[b] == var(prob(b, c, n, 1)))
        return A

    def avg(b, c, n, expr):
        p = prob(b, c, n, 1)
        return sum(p[x]*expr(x, c, n-1) for x in range(3))

    @lru_cache(None)
    def E(b, c, n):
        B = S[b].T@avg(b, c, n, D)@S[b]
        V = var(prob(b, c, n, 1))
        G = D(b, c, n)
        Btrue = S[b].T@avg(b, c, n, lambda x, y, r: var(prob(x, y, r, 1)))@S[b]
        assert np.all(Btrue == G-G@inverse(V)@G)
        return B

    def W(b, c, n, r):
        G, B = D(b, c, n), E(b, c, n)
        if r == 0:
            return G+B/a**2
        if r == 1:
            return G@inverse(G-B/a)@G
        s = a+r*u
        return G+B/(s*a)+r/(s*a)*B@inverse(s*a*G-r*B)@B

    for n, lo in [(12, 40345), (13, 39379)]:
        pairs = []
        for b, c in product(range(3), repeat=2):
            V = var(prob(b, c, n, 1))
            pairs.append((V-D(b, c, n), V))
        enclose('Startup U%d' % n, pairs, F(lo, 100000), F(lo+1, 100000))
    for r, endpoints, lo in [(0, [-1], 420784), (0, range(3), 420839),
                             (1, range(3), 419746)]:
        pairs = []
        for b, c in product(range(3), endpoints):
            Wavg = avg(b, c, m, lambda x, y, n: W(x, y, n, r))
            pairs.append((S[b].T@Wavg@S[b], D(b, c, m)))
        enclose('Perron old' if -1 in endpoints else ('Schur' if r else 'Old'),
                pairs, F(lo, 1000000), F(lo+1, 1000000))
    for n in range(m, 23):
        for b, c in product(range(3), repeat=2):
            assert pos(D(b, c, n)-a*var(prob(b, c, n, 1)))
            Wavg = avg(b, c, n, lambda x, y, j: W(x, y, j, 1))
            assert pos(u*D(b, c, n)-S[b].T@Wavg@S[b])

    # Direct independent comparison at an intermediate interpolation parameter.
    for b, c in product(range(3), repeat=2):
        r = F(2, 3)
        G, B = D(b, c, m-1), E(b, c, m-1)
        s = a+r*u
        J = inverse(s*a*inverse(B)+(1-r)*inverse(G))
        assert np.all(W(b, c, m-1, r) == G@inverse(G-J)@G)
        assert pos(W(b, c, m-1, r)-var(prob(b, c, m-1, 1)))
    print('Rational checks of conditional variances, interpolation and lengths 14 to 22 passed.')


def margin():
    t, eta, a, eps = F(445, 1000), F(38, 100000), F(55, 100), F(1, 1000)
    step = t+(1/a**2+t)*eta
    # Rational upper bounds for sqrt, exp and sinh.
    r = F(668151, 1000000)
    assert r*r > step
    ext = (r/(1-eps)+eps/a/(1-eps**2/6))**2
    assert ext < F(44976, 100000)
    print('Projection price <= %.10f, after the pin extension <= %.10f' % (float(step), float(ext)))


def numeric():
    rng = np.random.default_rng(410)
    count = 0
    for d in (3, 4, 8):
        for rep in range(60):
            m = d-1
            P = np.linalg.qr(rng.normal(size=(d, m)))[0]
            T = rng.normal(size=(d, d))
            T /= 1.2*np.linalg.norm(T, ord=2)
            B = rng.normal(size=(d, d))
            W = B.T@B
            w = np.linalg.norm(W, ord=2)
            A1 = np.eye(d)-T.T@T
            L = np.linalg.inv(np.linalg.cholesky(A1))
            eta = np.linalg.norm((np.eye(d)-P@P.T)@T@L.T, ord=2)**2
            r2 = np.linalg.eigvalsh(L@T.T@W@T@L.T)[-1]
            for t in (.1, .42, 1., 8.):
                M = W+t*np.eye(d)
                C = P.T@M@P
                H = P.T@M@T@T.T@M@P
                D = np.linalg.inv(np.linalg.cholesky(C))
                eigen = np.linalg.eigvalsh(D@H@D.T)[-1]
                proj = P@np.linalg.solve(C, P.T@M)
                direct = np.linalg.eigvalsh(T.T@proj.T@M@proj@T)[-1]
                assert abs(direct-eigen) < 1.e-9
                err = (np.eye(d)-proj)@T@L.T
                assert np.linalg.eigvalsh(err.T@M@err)[-1] <= (w+t)*eta+1.e-9
                if eigen <= t:
                    assert r2 <= t+(w+t)*eta+1.e-9
                count += 1
    print('%d noncommuting matrix checks of the downstream projection passed.' % count)


if __name__ == '__main__':
    exact()
    margin()
    numeric()

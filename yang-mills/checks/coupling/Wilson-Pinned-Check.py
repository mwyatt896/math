"""Rational checks for the SU(2) Wilson strip estimates, §§788–790.

Run with Python 3.9 or newer, using python3 Wilson-Pinned-Check.py.
No third-party packages or data files are needed. Allow about 10–30 seconds.

This is a reconstruction of two rows of the Dec 19 research note
"Yang–Mills 767–790 · Pinned gaps and the physical transfer matrix".
It adapts the earlier Wilson-731-766-Checks.py continued fractions,
comparison matrix and interval subdivision to the later estimates.

The row at 0.613 uses 1,024 subdivisions per field and the row at 0.600
uses 512. Each cell uses a positive-vector spectral bound followed by a
positive-definiteness check on the same rounded matrix. Subdivision
identifies permutations of field intervals. A failure raises AssertionError.

The calculations check sufficient numerical inequalities. They assume the
sphere and ball estimates, conditional correlation bounds, heat-bath
comparison and physical transfer argument in the notes. They cannot check
those analytic statements or establish a continuum gap.

The scale U represents 1 in the integer calculations. cap, mul and root
round upwards. Only printed diagnostics use floating point. The last table
stores b in thousandths, N as a count, g3, c4, slope, gamma in hundred
thousandths and the strict physical energy floor in ten thousandths.
"""

from fractions import Fraction as F
from functools import cache, lru_cache
from itertools import combinations
from math import factorial, isqrt

def up(x, n=10 ** 10):
    return F(-(-x * n // 1), n)

def down(x, n=10 ** 10):
    return F(x * n // 1, n)

@lru_cache(None)
def vs(t):
    """Enclose v4(t) using both endpoints of a continued-fraction tail."""
    s = t * t
    l, h = (F(0), F(1, 30))
    for j in range(28, 3, -2):
        l, h = (1 / (j + s * h), 1 / (j + s * l))
    return (l, h)

def high(t):
    return vs(t)[1]

def low(t):
    return vs(t)[0]

def w(t, upper):
    if not t:
        return F(1, 96)
    v = vs(t)[int(upper)]
    return (4 * v + t * t * v * v - 1) / (2 * t * t)


U = 10 ** 11

def cap(x):
    return -(-x * U // 1)

def mul(x, y):
    return (x * y + U - 1) // U

def root(x):
    return isqrt(x * U) + 1


def v6_ceil(t):
    v = F(0)
    for d0 in range(30, 5, -2):
        v = 1 / (d0 + t * t * v)
    return up(v, 10 ** 15)

def check_pivots(A, threshold):
    """Verify threshold I - A is positive definite by exact Schur elimination."""
    k = len(A)
    R = [[F(threshold * (i == j) - A[i][j]) for j in range(k)] for i in range(k)]
    assert R == [list(row) for row in zip(*R)]
    for i in range(k):
        assert R[i][i] > 0
        for j in range(i + 1, k):
            for h in range(i + 1, k):
                R[j][h] -= R[j][i] * R[i][h] / R[i][i]

def cert(b, N, g3, c4, slope, gamma):
    """Check one row in §790, including both sizes of face and the temporal inequality."""
    B = 5 * b
    u = up(B * high(B))
    y = up(b * u)
    assert B <= F(16, 5) and B + y <= F(7, 2) and (B + b <= F(3678, 1000))
    assert (B + b) * v6_ceil(B + b) < F(1, 2)
    assert 1 - 5 / (6 + (B + b) ** 2 / 8) < F(4, 9)
    assert c4 + 25 * slope <= min(g3, 1 - b / 4)
    g3 = cap(g3)

    def data(l, r, X, p, q):
        """Upper bounds for the single and iterated secant errors in §789."""
        e = up((r * q) ** 2 * (2 * w(max(0, l - q), True) + w(l + p, True)) / 3, 10 ** 13)
        f = down((l * q) ** 2 * w(r + X, False), 10 ** 13)
        v = down(low(B + y))
        assert 0 <= f <= e and (1 - v) * e >= 3 * v * f
        return (e, e * (1 - v) + e ** 2 / 8 - 3 * v * f)

    def global_bounds(X):
        allpairs = [data(B * i / 400, B * (i + 1) / 400, X, p, q) for i in range(400) for p, q in [(0, F(19, 20) * X), (F(19, 20) * X, X)]]
        return [max(z) for z in zip(*allpairs)]
    E, D = global_bounds(b)
    Ey, _ = global_bounds(y)

    @cache
    def loc(i):
        l, r = (i[0] * B / N, i[1] * B / N)
        e, d = data(l, r, b, 0, b)
        e2, _ = data(l, r, y, 0, y)
        return (min(E, e), min(D, d), min(Ey, e2))
    m = [cap(x * B / N * high(x * B / N)) for x in range(N + 1)]

    def forth(x):
        return root(root(cap(x)))

    def primary(i, H):
        """First fourth-root bound of §788 on one field interval."""
        l, r = (i * B / N, (i + 1) * B / N)
        M = (B + H) * v6_ceil(B + H)
        z = min(H, 3 * r * M / 2)
        L = max(0, l - H)
        R = r + H
        th = max(0, l * l - 2 * r * M * z + 2 * z * z / 3 - L * L) / (R ** 2 - L ** 2)
        assert 0 <= th <= 1
        J = max(0, 4 * l * l * H * H - (4 * r * H / 3 + H ** 2 + r * r - l * l) ** 2) if l >= H else 0
        Q = w(R, False)
        assert Q >= 0
        return forth((1 - th) * high(L) ** 2 + th * high(R) ** 2 - 3 * Q ** 2 * J)
    pr = {}
    for k in (2, 3, 4):
        H = b * u ** (k - 2)
        arr = [primary(i, H) for i in range(N)]
        for i in range(N - 2, -1, -1):
            arr[i] = max(arr[i], arr[i + 1])
        pr[k] = arr

    @cache
    def angle(i, j, k):
        """Improve the suffix estimate with the opposite field endpoint."""
        a = i * B / N
        H = b * u ** (k - 2)
        mu = (j * B / N + H) * v6_ceil(j * B / N + H)
        assert mu <= F(1, 2)
        L = max(0, a - H)
        R = a + H
        z = min(H, 3 * a * mu / 2)
        th = max(0, a * a - 2 * a * mu * z + 2 * z * z / 3 - L * L) / (R * R - L * L)
        return min(pr[k][i], forth((1 - th) * high(L) ** 2 + th * high(R) ** 2))

    @cache
    def c(i, j, ls=()):
        """Upper bound on the correlation after integrating the sites in ls."""
        k = len(ls) + 2
        a = mul(cap(b), mul(angle(i[0], j[1], k), angle(j[0], i[1], k)))
        for l in ls:
            a = mul(a, m[l[1]])
        if k == 2:
            return a
        if k == 3:
            return a + cap(loc(ls[0])[0] / 2)
        p, q = (loc(ls[0]), loc(ls[1]))
        return a + cap(min(p[1] + q[2], q[1] + p[2]) / 2)
    # Handle triples first so their bound can be used for quadruples.
    for k in (3, 4):

        def check(L, t):
            """Form the rounded comparison matrix and test a positive vector and exact pivots."""
            I = range(k)
            g = g3 if k == 3 else cap(c4 + slope * (25 - F(25 * min((a[0] for a in L)) ** 2, N ** 2)))
            gprev = U - max((c(x, y) for x, y in combinations(L, 2))) if k == 3 else g3
            X = [[0] * k for _ in I]
            W = [[0] * k for _ in I]
            V = [[0] * k for _ in I]
            P = [[0] * k for _ in I]
            for i, j in combinations(I, 2):
                X[i][j] = X[j][i] = c(L[i], L[j], tuple((L[z] for z in I if z != i and z != j)))
                P[i][j] = P[j][i] = c(L[i], L[j])
            for i in I:
                for j in I:
                    if i == j:
                        continue
                    rest = [z for z in I if z != i and z != j]
                    if k == 3:
                        W[i][j] = mul(X[i][rest[0]], X[i][rest[0]])
                    else:

                        def choice(l, h):
                            r = mul(X[i][l], X[i][l])
                            t = c(L[i], L[h], (L[j],))
                            return r + mul(U - r, mul(t, t))
                        W[i][j] = min(choice(*rest), choice(*rest[::-1]))
                    V[i][j] = W[i][j] + mul(U - W[i][j], mul(P[i][j], P[i][j]))
            D = []
            for i in I:
                mv = min(V[i][:i] + V[i][i + 1:])
                assert sum(P[i]) <= U
                D.append(mul(t, t) + mul(U + 2 * t, mv) + sum((mul(P[i][j], V[i][j] - mv) for j in I)))
            A = [[D[i] if i == j else mul(mul(t, t) + 2 * t + mul(P[i][j], P[i][j]), X[i][j]) + mul(U - P[i][j] ** 2 // U, root(mul(W[i][j], W[j][i]))) for j in I] for i in I]
            for _ in range(8):
                D = [sum((a * y for a, y in zip(row, D))) for row in A]
            M = max((sum((a * y for a, y in zip(row, D))) // D[i] + 1 for i, row in enumerate(A)))
            assert all((x > 0 for x in D))
            threshold = (U - g + t) ** 2 * (k * gprev - (k - 1) * g) // (U * gprev)
            if threshold > M:
                check_pivots(A, threshold)
            return (threshold - M, L)
        # Subdivide a longest interval on each cell whose comparison fails.
        queue = [((0, N),) * k]
        seen = set(queue)
        verified = []
        while queue:
            L = queue.pop()
            first_shift = (260, 335) if b == F(613, 1000) else (240, 350)
            result = check(L, cap(F(first_shift[k - 3], 1000)))
            if result[0] <= 0 and max((r - l for l, r in L)) <= 4:
                for shift in range(120, 601, 30):
                    result = check(L, cap(F(shift, 1000)))
                    if result[0] > 0:
                        break
            if result[0] > 0:
                verified.append(result)
                continue
            size = max((r - l for l, r in L))
            if size == 1:
                raise AssertionError((b, k, result))
            i = next((i for i, (l, r) in enumerate(L) if r - l == size))
            l, r = L[i]
            for interval in [(l, (r + l) // 2), ((r + l) // 2, r)]:
                child = tuple(sorted(L[:i] + (interval,) + L[i + 1:]))
                if child not in seen:
                    seen.add(child)
                    queue.append(child)
        print(f'beta {float(b):.3f} | {k} sites | {len(verified)} accepted cells | minimum scaled slack {min(verified)[0]} / {U}', flush=True)
    # Use opposite endpoints to bound the spatial gain and temporal cost.
    margins = []
    for j in range(N):
        t = 1 + F(5 * (j + 1), N)
        margins.append(4 * c4 - 3 + slope * (96 - 2 * t * t - 4 * t) - 2 * b * F(pr[2][j], U) ** 2)
    print(f'Minimum margin {float(min(margins)):.12g} | target {float(gamma):.5f}', flush=True)
    assert min(margins) >= gamma

def cosh_hi(x):
    """Bound the omitted series by a geometric tail starting after degree 24."""
    terms = [x ** (2 * i) / factorial(2 * i) for i in range(13)]
    return sum(terms) + terms[-1] * x * x / (25 * 26 - x * x)

def main():
    if not __debug__:
        raise SystemExit('Run with assertions enabled. Remove -O and PYTHONOPTIMIZE.')
    for b0, N, g0, c0, s0, r0, gap in [(613, 1024, 83102, 81478, 57, 43, 529), (600, 512, 83400, 81800, 60, 2165, 3776)]:
        b = F(b0, 1000)
        cert(b, N, F(g0, 100000), F(c0, 100000), F(s0, 100000), F(r0, 100000))
        assert cosh_hi(F(gap, 10000)) < 1 + 2 * F(r0, 100000) / b
        print('Rational checks passed at', b, 'energy >', gap / 10000)


if __name__ == '__main__':
    main()

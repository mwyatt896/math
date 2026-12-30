"""Run with Python 3.9+ and NumPy. No other files are needed or created.

Three-state control for the exterior-weighted Schur inequalities. The
certificates use only integer and rational arithmetic. The separate dense
matrix checks are numerical. This is a toy transfer, not a Wilson estimate.
Printed state labels start at 1. N is the number of pinned intervals.
"""

from fractions import Fraction as R
from itertools import product
from math import acosh, ceil, exp, isqrt

import numpy as np


K = ((25, 5, 5), (5, 2, 5), (5, 5, 17))
V = ((5, 0), (1, 1), (1, 4))
STATES = range(3)
L = [[sum(K[a][x] * K[x][c] for x in STATES) for c in STATES] for a in STATES]
T = R(49, 100)
S = 1 + T
G = R(5, 1000)
COSH = R(103, 100)
PRICE = (7, 10, 8)
GRID = 10**10


def check(ok, name):
    if not ok:
        raise AssertionError(name)


def bracket(z):
    """Rational enclosure for the nonnegative square root."""
    lower = R(isqrt(int(z * GRID**2)), GRID)
    upper = lower + R(1, GRID)
    check(lower**2 <= z < upper**2, "square root enclosure")
    return lower, upper


def bridge_mean(row, u, v):
    return sum(R(K[u][c] * K[c][v], L[u][v]) * row[c] for c in STATES)


def worst_mean(row):
    return max(bridge_mean(row, u, v) for u, v in product(STATES, repeat=2))


def fmt(row):
    return "(" + ", ".join(f"{float(x):.9f}" for x in row) + ")"


def exact_checks():
    check(0 < G <= 1 - 2 * T and COSH >= 1, "input parameters")
    for a, c in product(STATES, repeat=2):
        check(K[a][c] == sum(x*y for x, y in zip(V[a], V[c])) > 0, "Gram")
    check(K[0][0] * K[1][1] > K[0][1]**2, "rank at least two")
    # D is an invertible left/right diagonal scaling of rank-two K.
    # Its unit top singular value leaves rho^2 = sum D_xy^2 - 1.
    z = [[sum(R(K[x][y]**2 * K[a][x] * K[c][y], L[x][c] * L[a][y])
              for x, y in product(STATES, repeat=2)) - 1
          for c in STATES] for a in STATES]
    bounds = [[bracket(p) for p in row] for row in z]
    lo, hi = ([[p[k] for p in row] for row in bounds] for k in (0, 1))
    check(max(map(max, hi)) < 1, "strict correlation")
    check(max(map(max, lo)) > R(5636, 10000), "worst exterior fails")
    # At the limiting s=1.5 with no exponential weight the unpriced
    # test already fails, so it fails for all smaller s and larger C.
    plain = bridge_mean([1 / (R(3, 2) - r) for r in lo[1]], 2, 2)
    check(plain > R(10168, 10000), "unweighted failure")
    print("Exact rational certificates (decimal displays rounded)")
    print(f"rho* in [{max(map(max, lo))}, {max(map(max, hi))})")
    print(f"unweighted s=1.5, C=1 at (a,u,v)=(2,3,3), lower {float(plain):.9f}")

    for scale, expected_step in ((R(1), 9), (COSH, 36)):
        def operator(q, root):
            # Positive numerator and exact denominator. The upper and
            # lower maps enclose F_s coordinatewise for nonnegative q.
            out = []
            for a in STATES:
                row = []
                for c in STATES:
                    den = S**2 - scale**2 * z[a][c]
                    check(den > 0, "interior Schur denominator")
                    row.append((S*q[a] + scale*root[a][c]*q[c]) / den)
                out.append(worst_mean(row))
            return out

        ratios = [x / q for x, q in zip(operator(PRICE, hi), PRICE)]
        check(max(ratios) < 1, "weighted ring or pinned interior")
        d = 1 - G - T
        pin = []
        for a in STATES:
            den = [2 - G - scale**2 * z[a][c] / d for c in STATES]
            check(min(den) > 0, "pinned Schur denominator")
            pin.append(worst_mean([1 / p for p in den]))
        check(max(pin) < 1, "pinned edge")
        print(f"C={scale}, F(q)/q upper {fmt(ratios)}, pin upper {fmt(pin)}")
        # Directed grid rounding keeps the rational iterations small.
        # Check the first successful k from the constant input as well.
        low = high = [R(1)] * 3
        for step in range(1, expected_step + 1):
            low = [R(int(GRID*x), GRID) for x in operator(low, lo)]
            high = [R(ceil(GRID*x), GRID) for x in operator(high, hi)]
            if step < expected_step:
                check(max(low) > 1, "earlier iteration undecided")
        check(max(high) < 1, "iteration upper bound")
        print(f"  first k={expected_step} with max F^k(1)<1, upper {fmt(high)}")


def whiten(matrix):
    """Columns span the positive subspace, normalized in the matrix metric."""
    eig, basis = np.linalg.eigh(matrix)
    keep = eig > 1e-10
    check(eig[0] > -1e-10, "metric is PSD")
    return basis[:, keep] / np.sqrt(eig[keep])


def numerical_bridge(n, left, right):
    # Work in Euclidean coordinates sqrt(pi)*f. Each P_j is a direct sum
    # of orthogonal rank-one projections on configurations off j.
    states = np.array(list(product(STATES, repeat=n-1)))
    size = len(states)
    full = np.column_stack((np.full(size, left), states, np.full(size, right)))
    transfer = np.array(K, dtype=float)
    mass = transfer[full[:, :-1], full[:, 1:]].prod(axis=1)
    vac = np.sqrt(mass / mass.sum())
    kappa = acosh(float(COSH))
    A = np.zeros((size, size))
    B = np.zeros_like(A)
    for j in range(n-1):
        blocks = np.arange(size).reshape((3,) * (n-1)).swapaxes(j, -1).reshape(-1, 3)
        vals = vac[blocks]
        vals = vals / np.linalg.norm(vals, axis=1, keepdims=True)
        Q = np.eye(size)
        Q[blocks[:, :, None], blocks[:, None, :]] -= vals[:, :, None] * vals[:, None, :]
        A += Q
        B += exp(2*kappa*j) * Q
        if j == 0:
            first = Q
        if j == n-2:
            last = Q

    eig, basis = np.linalg.eigh(A)
    check(abs(eig[0]) < 1e-10 and eig[1] > float(G), "gap")
    check(np.linalg.norm(A @ vac) < 1e-10, "vacuum")
    W = whiten(B)
    check(W.shape[1] == size - 1, "weighted rank")
    H = (B @ A + A @ B) / 2
    weighted = np.linalg.eigvalsh(W.T @ H @ W)[0]
    residual = np.linalg.eigvalsh(H - float(G)*B)[0]
    check(weighted > float(G) and residual > -1e-10, "weighted pin inequality")

    # All endpoint observables modulo constants, tested simultaneously.
    def features(j):
        F = vac[:, None] * np.eye(3)[states[:, j], :2]
        return F - np.outer(vac, vac @ F)

    F, J = features(0), features(-1)
    U = basis[:, 1:] @ ((basis[:, 1:].T @ F) / eig[1:, None])
    cov = F.T @ J
    residual_u = np.linalg.norm(A @ U - F)
    residual_cov = np.linalg.norm(cov - (last @ U).T @ (last @ J))
    check(max(residual_u, residual_cov) < 1e-10, "Poisson and covariance residuals")
    X, Y = first @ F, last @ J
    WF, WJ = whiten(X.T @ X), whiten(Y.T @ Y)
    check(WF.shape == WJ.shape == (2, 2), "endpoint rank")
    norm = np.linalg.norm(WF.T @ cov @ WJ, ord=2)
    ratio = 2*float(G)*exp(kappa*(n-2)) * norm
    check(ratio <= 1 + 1e-10, "covariance bound for all endpoint tests")
    print(f"{n} {left+1} {right+1}  {eig[1]:.8f}  {weighted:.8f}  "
          f"{residual:+.2e}  {residual_u:.2e}  {residual_cov:.2e}  {ratio:.8f}")


if __name__ == "__main__":
    exact_checks()
    print("NumPy pinned checks")
    print("N L R  A_gap       weighted    min(H-gB)  solve_err  cov_err  cov/bound")
    for N in (5, 6):
        for a, c in ((0, 0), (1, 2), (2, 2)):
            numerical_bridge(N, a, c)

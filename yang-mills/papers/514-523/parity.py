"""Checks of the spatial reflection recursion. Run python3 -B parity.py.

Finite rings with separated hidden intervals have a common exterior. These
tests check identities and constants, not the Wilson comparison or a gap.
"""

from itertools import product
import numpy as np
from numpy.linalg import matrix_power as power

tol = 3e-10


def check(x, y):
    np.testing.assert_allclose(x, y, rtol=tol, atol=tol)


def ring(rng, N, D, w, mix):
    # The hidden observable depends on the first and last interior sites.
    L = N * D
    B = rng.uniform(0.1, 1, (5, 5))
    P = B @ B.T
    P = (1 - mix) * np.eye(len(P)) + mix * P / np.linalg.eigvalsh(P)[-1]
    lam, U = np.linalg.eigh(P)
    Z = np.trace(power(P, L))
    bridge, middle = power(P, w), power(P, w - 2)
    f = rng.normal(size=P.shape) + 1j * rng.normal(size=P.shape)
    f -= np.trace((middle * f) @ power(P, L - w + 2)) / Z
    q = 2 * np.pi * np.arange(1, N) / N
    sine = np.sin(q / 2)
    spectra = {}
    for sign in (1, -1, 0):
        g = (f + sign * f.T) / 2 if sign else f
        A = P @ (middle * g) @ P
        # Conditional mean at fixed boundary sites equals A / bridge.
        d = np.trace((abs(A)**2 / bridge) @ power(P, L - w)) / Z
        c = [d]
        a = U.T @ A @ U
        for n in range(1, N):
            l, r = n * D - w, (N - n) * D - w
            c.append(np.trace(A.conj() @ power(P, l) @ A @ power(P, r)) / Z)
            if sign:
                check(c[-1], sign * ((lam**r) @ abs(a)**2 @ (lam**l)) / Z)
        spectrum = np.fft.fft(c)
        check(spectrum.imag, 0)
        S = spectra[sign] = spectrum.real
        assert S.min() >= -tol
        if not sign:
            check(d, spectra[1].mean() + spectra[-1].mean())
            assert np.all(S[1:] <= (2 + 1 / sine) * d + tol)
            continue
        m = N // 2
        b = sign * np.real(c[1:m+1])
        assert min(b) >= -tol and np.all(np.diff(b) <= tol) and b[0] <= d + tol
        if sign < 0:
            assert S.max() <= 2 * d + tol and S[0] <= d + tol
        else:
            rhs = d - b[-1]
            for j in range(1, m):
                rhs += (b[j-1] - b[j]) * (np.sin((j + 0.5) * q) / sine - 1)
            check(S[1:], rhs)
            assert S.max() <= S[0] + tol and np.all(S[1:] <= d / sine + tol)
    return spectra


def grid(rng, shape):
    # Sum three product covariance arrays, each with the same axis parities.
    factors = [[ring(rng, n, 5 + i, 3 + i, x) for i, n in enumerate(shape)]
               for x in (0.006, 0.06, 0.5)]
    count = 0
    for signs in product((-1, 1), repeat=len(shape)):
        C = 0
        for row in factors:
            c = 1.0
            for r, s in zip(row, signs):
                c = np.multiply.outer(c, np.fft.ifft(r[s]).real)
            C += c
        S = np.fft.fftn(C).real
        # Pin even axes at zero frequency. Average out odd axes.
        test = S[tuple(0 if s > 0 else slice(None) for s in signs)]
        assert S.max() <= 2**signs.count(-1) * test.mean() + tol
        if max(signs) < 0:
            assert S.max() <= 2**len(shape) * C.flat[0] + tol
        count += S.size
    return count


if __name__ == "__main__":
    rng = np.random.default_rng(514)
    shapes = [(2,), (7, 4), (3, 8, 5), (10, 13, 12)]
    count = sum(grid(rng, shape) for shape in shapes)
    n = sum(sum(v - 1 for v in shape) for shape in shapes)
    print("Signed transfer identities:", 6*n, "nonzero frequency checks per parity:", 3*n)
    print("Grid modes across parity patterns:", count)

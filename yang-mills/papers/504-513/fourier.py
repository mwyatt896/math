"""Finite algebra checks for the spatial Fourier comparison.

Run with python3 -B fourier.py. These finite positive transfers test trace
orientations, finite differences, and Fourier normalization. They do not
simulate the Wilson measure or establish any scaling estimate.
"""

import numpy as np
from numpy.linalg import eigh, matrix_power


def close(x, y):
    np.testing.assert_allclose(x, y, rtol=2e-10, atol=2e-11)


def trial(rng, N, D, w, case):
    # A ring has N observation locations at pitch D. Two readings are
    # functions of the endpoints of width-w intervals, generally asymmetric.
    L = N * D
    B = rng.uniform(0.01, 1.0, (7, 7))
    P = B @ B.T
    P /= np.linalg.eigvalsh(P)[-1]
    if case == 0:
        P = np.full_like(P, 1.0 / len(P))
    elif case % 2:
        # Keep several appreciable eigenvalues over the length of the ring.
        delta = 4.0 / L
        P = (1.0 - delta) * np.eye(len(P)) + delta * P
    lam, V = eigh(P)
    assert lam[0] >= -1e-13
    lam = np.maximum(lam, 0.0)
    Z = np.trace(matrix_power(P, L))
    close(Z, (lam**L).sum())
    short = matrix_power(P, w)
    remaining = matrix_power(P, L - w)
    tail = matrix_power(P, L - 2 * w)
    weights = lam ** (L - 2 * w)

    def insertion():
        f = rng.normal(size=P.shape)
        f -= np.trace((f * short) @ remaining) / Z
        f /= np.sqrt(np.trace((f**2 * short) @ remaining) / Z)
        A = f * short
        if w:
            assert np.max(np.abs(A - A.T)) > 1e-8
        a = V.T @ A @ V
        # Different reflected products correspond to the two trace weights.
        row = np.sum(a**2 * weights[:, None]) / Z
        col = np.sum(a**2 * weights[None, :]) / Z
        close(row, np.trace(A @ A.T @ tail) / Z)
        close(col, np.trace(A.T @ A @ tail) / Z)
        assert max(row, col) <= 1.0 + 1e-11
        return A, a

    A, a = insertion()
    H, h = insertion()
    coeff = a * h.T / Z
    for weight in (weights[:, None], weights[None, :]):
        assert np.sum(np.abs(coeff) * weight) <= 1.0 + 1e-11

    # Compute each value in the original basis, independently of the
    # eigenvalue-ratio formula used below. Keep the autocorrelation too.
    x, y = lam[:, None], lam[None, :]
    cross = []
    auto = [1.0]
    for n in range(1, N):
        left, right = n * D - w, (N - n) * D - w
        B1, B2 = matrix_power(P, left), matrix_power(P, right)
        c = np.trace(A @ B1 @ H @ B2) / Z
        close(c, np.sum(coeff * y**left * x**right))
        cross.append(c)
        auto.append(np.trace(A @ B1 @ A @ B2) / Z)
    assert np.min(np.fft.fft(auto).real) >= -1e-10
    close(np.fft.fft(auto).imag, 0.0)

    big = np.maximum(x, y)
    ratio = np.divide(np.minimum(x, y), big, out=np.zeros_like(big), where=big > 0)
    z = ratio**D
    count = 0
    for m in (1, 2, 4, 6):
        for n, actual in enumerate(np.diff(cross, n=m), 1):
            backward = N - n - m
            # The power difference is forward on x >= y. The other
            # orientation runs backwards and has the opposite odd sign.
            factor = np.where(
                x >= y,
                ratio ** (n * D - w) * (z - 1.0) ** m,
                ratio ** (backward * D - w) * (1.0 - z) ** m,
            )
            close(actual, np.sum(coeff * big ** (L - 2 * w) * factor))
            t = min(n, backward) - w / D
            envelope = (t / (t + m)) ** t * (m / (t + m)) ** m
            assert np.max(np.abs(factor)) <= envelope + 1e-12
            assert abs(actual) <= 2.0 * envelope + 2e-11
            count += 1
    return count, np.asarray(auto)


def check_grid(arrays):
    # A product of independent finite rings gives a positive covariance
    # with known normalization and nontrivial periodic wrap-around.
    C = arrays[0]
    for a in arrays[1:]:
        C = np.multiply.outer(C, a)
    delta = np.zeros_like(C)
    delta.flat[0] = 1.0
    spectrum = np.fft.fftn(C)
    assert spectrum.real.min() > -1e-9
    close(spectrum.imag, 0.0)
    close(spectrum.real.mean(), 1.0)
    q = np.fft.fftn(C - delta)
    close(q, spectrum - 1.0)
    m = C.ndim + 1
    mixed = C - delta
    multiplier = np.ones_like(spectrum)
    for axis, n in enumerate(C.shape):
        for _ in range(m):
            mixed = np.roll(mixed, -1, axis=axis) - mixed
        freqs = np.exp(2j * np.pi * np.fft.fftfreq(n)) - 1.0
        shape = [1] * C.ndim
        shape[axis] = n
        multiplier *= freqs.reshape(shape) ** m
    transformed = np.fft.fftn(mixed)
    assert np.max(np.abs(transformed - multiplier * q)) < 2e-9
    assert np.max(np.abs(multiplier * q)) <= np.abs(mixed).sum() + 2e-9
    return C.size


def main():
    rng = np.random.default_rng(712493)
    trials = differences = modes = 0
    arrays = []
    for N in (16, 23, 41):
        for D, w in ((3, 0), (3, 2), (11, 8)):
            for case in range(10):
                num, auto = trial(rng, N, D, w, case)
                differences += num
                trials += 1
        arrays.append(auto)
        modes += check_grid(arrays)
    print("Positive transfer pairs:", trials, "reflected trace identities:", 4 * trials)
    print("Signed finite differences:", differences, "periodic Fourier modes:", modes)


if __name__ == "__main__":
    main()

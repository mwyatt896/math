#!/usr/bin/env python3
"""Run with Python 3 and NumPy. Deterministic checks, not Wilson evidence.

On the circle the fine kernel is diagonal in a finite real Fourier basis.
Uniform grids integrate the kernel products exactly (up to roundoff).
Conditional scores, ratios and normalized features are not polynomials.
Their grid averages are quadrature checks, repeated at two resolutions.
The bridge calculations themselves are exact for the grid Markov chain.
"""
import os

for key in ("OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS", "OMP_NUM_THREADS"):
    os.environ[key] = "1"

import numpy as np


def close(a, b, atol=4e-13):
    np.testing.assert_allclose(a, b, rtol=2e-10, atol=atol)


def le(a, b):
    excess = np.max(np.asarray(a) - np.asarray(b))
    if not np.isfinite(excess) or excess > 2e-12:
        raise AssertionError(f"inequality failed by {excess:.5g}")


def coefficients(r, N):
    """Endpoint inverse on a path, diagonal inverse on a circle."""
    assert 0 < r < 0.5 and N >= 5
    alpha = np.arccosh(0.5 / r)
    c = np.sinh(alpha) / (r * np.sinh(N * alpha))
    d = 1 / (np.tanh(alpha) * np.tanh(N * alpha / 2))
    path = np.eye(N - 1, k=1) + np.eye(N - 1, k=-1)
    cycle = np.eye(N, k=1) + np.eye(N, k=-1)
    cycle[0, -1] = cycle[-1, 0] = 1
    close(c, np.linalg.inv(np.eye(N - 1) - r * path)[0, -1], 1e-22)
    close(d, np.linalg.inv(np.eye(N) - r * cycle)[0, 0])
    return c, d


def angle(K, factor=None):
    """Largest three-interval bridge correlation on the given finite grid."""
    m = len(K)
    K2 = K @ K / m
    # Left and right diagonal factors for every ordered endpoint pair.
    L = np.sqrt(K[:, None, :] / K2[None, :, :] / m)
    R = L.swapaxes(0, 1)
    if factor is None:
        D = L[..., :, None] * K * R[..., None, :]
    else:
        # K = factor @ factor.T. Thin QR keeps the nonzero singular values.
        A = np.linalg.qr(L[..., None] * factor, mode="r")
        B = np.linalg.qr(R[..., None] * factor, mode="r")
        D = A @ B.swapaxes(-1, -2)
    s = np.linalg.svd(D, compute_uv=False)
    close(s[..., 0], 1)
    return np.max(s[..., 1])


def circle(m, b, N, eig):
    t = 2 * np.pi * np.arange(m) / m
    U = np.column_stack([np.ones(m), np.sqrt(2) * np.cos(t),
                         np.sqrt(2) * np.sin(t), np.sqrt(2) * np.cos(2*t),
                         np.sqrt(2) * np.sin(2*t)])
    dU = U[:, [0, 2, 1, 4, 3]] * np.array([0, -1, 1, -2, 2])
    close(U.T @ U / m, np.eye(5))
    p = np.array([1., *eig])

    def kernel(s, left=U, right=U):
        return (left * p**s) @ right.T

    F = kernel(1)
    assert F.min() > 0 and F.max() < 2
    K, K2, H, W = [kernel(b*j) for j in (1, 2, N, N-2)]
    close(np.linalg.matrix_power(F/m, b*N)*m, H)
    # |K-1| <= r by Cauchy-Schwarz within each harmonic. The likelihood
    # ratio range between any conditional rows is at most ((1+r)/(1-r))².
    # Their TV distance is at most r. Both prediction directions therefore
    # contract oscillation by r, bounding the second singular value by r.
    r = 2 * (max(eig[:2])**b + max(eig[2:])**b)
    rho = angle(K, U * p**(b/2))
    le(rho, r)
    c, d = coefficients(r, N)
    S = kernel(b, dU) / K
    if b > 1:
        # Conditional expectation of the first fine-step force.
        fine_score = kernel(1, dU) / F
        close((fine_score * F) @ kernel(b-1) / (m*K), S)
    # eta[x,z,u] is the bridge law of X_1=u given X_0=x, X_2=z.
    eta = K[:, None, :] * K[None, :, :] / (m * K2[..., None])
    close(eta.sum(axis=2), 1)
    pred = (eta * S[:, None, :]).sum(axis=2)
    close(pred, kernel(2*b, dU) / K2)
    V = (eta * (S[:, None, :] - pred[..., None])**2).sum(axis=2)
    T = ((K2 * V) @ W) / (m * H)  # E[V(x,X_2) | x,y]
    # Independent pinned covariance from the joint law of X_1 and X_{N-1}.
    cov = np.empty_like(H)
    for x in range(m):
        J = K[x, :, None] * W * K[:, None, :] / (m*m*H[x, :, None, None])
        close(J.sum(axis=(1, 2)), 1)
        a = (J * S[x, :, None]).sum(axis=(1, 2))
        z = (J * S[:, None, :]).sum(axis=(1, 2))
        cov[x] = (J * (S[x] - a[:, None])[:, :, None]
                  * (S - z[:, None])[:, None, :]).sum(axis=(1, 2))
    dH = kernel(b*N, dU)
    mixed = kernel(b*N, dU, dU)/H - dH*dH.T/H**2
    close(cov, mixed)
    le(abs(mixed), c * np.sqrt(T * T.T))
    # Spectral square root, including odd N. Rows are in Euclidean coordinates.
    a = H.diagonal()
    Z = a.mean()
    close(Z, (p**(b*N)).sum())
    q = a / (m * Z)
    Phi = kernel(b*N/2) / np.sqrt(m * a[:, None])
    dPhi = (kernel(b*N/2, dU) / np.sqrt(m * a[:, None])
            - (dH.diagonal() / a)[:, None] * Phi)
    G = Phi @ Phi.T
    close(G, H / np.sqrt(a[:, None] * a))
    close(Phi.T @ (q[:, None]*Phi), H / (m*Z))
    close(q @ (G**2) @ q, (p**(2*b*N)).sum()/Z**2)
    speed2 = (dPhi**2).sum(axis=1)
    close(speed2, mixed.diagonal())
    Vbar = q @ T.diagonal()
    close(Vbar, np.sum(K2 * W.T * V) / (m*m*Z))
    # Independent conditional resampling given both neighboring anchors.
    cond_var = 1 - np.sum(K2 * W.T * ((eta @ Phi)**2).sum(axis=2))/(m*m*Z)
    var = 1 - q @ G @ q
    C = ((1+r)/(1-r))**2  # Haar Poincare by the conditional density ratio
    le(1 - 1/Z, var)
    le(var, d * cond_var)
    le(cond_var, C * (q @ speed2))
    le(q @ speed2, c * Vbar)
    # Finite replacement inequality, without derivatives.
    L = np.ptp(np.log(K)[:, None, :] - np.log(K)[None, :, :], axis=-1)
    le(1-G**2, c*np.sinh(L/2)**2)
    return np.array([rho, 1 - 1/Z, d*C*c*Vbar, Vbar,
                     np.max(abs(cov-mixed)), np.max(abs(speed2-mixed.diagonal()))])


def controls():
    """The path constant is exact on Mehler kernels and the sign angle is sharp."""
    count = 0
    for p in (0.08, 0.25, 0.57, 0.85, 0.97):
        K = 1 + p*np.outer([-1., 1.], [-1., 1.])
        r = p/(1+p*p)
        close(angle(K), r)
        for N in (5, 6, 11, 19):
            c, d = coefficients(r, N)
            q = p**N
            adj = np.eye(N-1, k=1) + np.eye(N-1, k=-1)
            precision = ((1+p*p)*np.eye(N-1) - p*adj)/(1-p*p)
            cov = (p/(1-p*p))**2 * np.linalg.inv(precision)[0, -1]
            D = (1-p*p)/(1+p*p)
            V = p*p/(1-p**4)
            close(cov, c*V, 1e-30)
            close(cov, q/(1-q*q), 1e-30)
            close(d*D*c*V, q/(1-q)**2, 1e-30)
            le(q, d*D*c*V)
            # Sign kernel flip and product multiplicity, evaluated stably.
            one_minus_g = 2*q/(1+q)
            le(one_minus_g*(2-one_minus_g), c*np.sinh(np.log((1+p)/(1-p)))**2)
            dim = max(1, int(1/q))
            impurity = -np.expm1(-dim * np.log1p(q))
            le(impurity, dim * one_minus_g/2)
            count += 1
    return count


if __name__ == "__main__":
    families = [(1, (.180, .180, .036, .036)),
                (1, (.197, .122, .026, .016)),
                (2, (.382, .267, .062, .025)),
                (3, (.409, .319, .048, .034))]
    print("b  N  rho_grid  impurity      bound         mean_V        max_identity_error")
    for b, eig in families:
        for N in (5, 6, 8):
            lo, hi = [circle(m, b, N, eig) for m in (32, 64)]
            close(lo[1:4], hi[1:4], 2e-10)
            print(f"{b}  {N}  {hi[0]:.6f}  {hi[1]:.6e}  {hi[2]:.6e}"
                  f"  {hi[3]:.6e}  {hi[4:].max():.2e}")
    print(f"Passed 24 circle grids and {controls()} paired Gaussian/sign controls.")

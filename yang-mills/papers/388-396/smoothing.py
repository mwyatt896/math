"""Finite tests of the midpoint Fisher identity and of spatial block capture.

Python 3 and NumPy. The circle uses deterministic periodic quadrature.
The Gaussian examples are control models, not interacting Wilson estimates.
"""
import numpy as np
from numpy.testing import assert_allclose

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def midpoint():
    n, beta, a = 40, 1.3, 0.4
    x = 2 * np.pi * np.arange(n) / n
    dx = x[:, None] - x[None, :]
    c = np.cos(2*x)
    T = np.exp(beta*np.cos(dx) + a/2*(c[:, None]+c[None, :])) / n
    dT = T * (-beta*np.sin(dx) - a*np.sin(2*x)[:, None])
    K = lambda j: np.linalg.matrix_power(T, j)
    def score(j):
        return (dT @ K(j-1)) / K(j)
    for b in [1, 2, 3, 4]:
        P = 5*b + 1
        Z = np.trace(K(P))
        for t in [0., .6]:
            v = (1 + t*np.sin(x))[:, None, None]
            dv = (t*np.cos(x))[:, None, None]
            def fisher(r):
                mass = K(r)[:, :, None] * K(r)[:, None, :] * K(P-2*r)[None, :, :] / Z
                assert_allclose(mass.sum(), 1.)
                s = score(r)
                g = dv + v*(s[:, :, None]+s[:, None, :])
                if t == 0 and r == 1:
                    h = beta*np.cos(dx)
                    minus_hess = h[:, :, None]+h[:, None, :]+4*a*c[:, None, None]
                    assert_allclose(np.sum(mass*g*g), np.sum(mass*minus_hess), atol=1.e-12)
                prob = mass.sum(axis=(1, 2))
                conditional_mean = (mass*g).sum(axis=(1, 2))/prob
                variance = (mass*(g-conditional_mean[:, None, None])**2).sum(axis=(1, 2))/prob
                return np.sum(mass*g*g), variance
            mass = K(b)[:, :, None]*K(b)[None, :, :]*K(P-2*b)[:, None, :]/Z
            sq = mass*(v*(score(b)[:, :, None]-score(2*b)[:, None, :]))**2
            loss = np.sum(sq)
            (f1, c1), (fb, cb), (f2, c2) = (fisher(j) for j in [1, b, 2*b])
            assert f1 + 1e-12 >= fb
            assert np.min(c1-cb) >= -1.e-12
            assert_allclose(cb-c2, 2*sq.sum(axis=(1, 2))/mass.sum(axis=(1, 2)), atol=2.e-12)
            assert_allclose(fb-f2, 2*loss, atol=2.e-12)
    print("Midpoint score identity: 8 circle cases including nonconstant velocity")


def spatial(b, step, N=5):
    M = N*b
    k = 2*np.pi*np.arange(M)/M
    sine = np.zeros(M)
    sine[:b] = np.sqrt(2/(b+1))*np.sin(np.pi*np.arange(1,b+1)/(b+1))
    a = np.abs(np.fft.fft(sine, norm='ortho'))**2
    bump = a[:, None, None]*a[None, :, None]*a[None, None, :]
    assert_allclose(bump.sum(), 1.)
    h = 1 - np.cos(step*k)
    if step:
        # Link lengths one and two with the same mass 1/b.
        th = np.arccosh(1+.5/b**2+h[:, None, None]+h[None, :, None]+h[None, None, :])
    else:
        th = np.full_like(bump, np.arccosh(1+.5/b**2))
    # D = (b/2) I. All quantities are computed in the original full Fourier space.
    f = (b/2)*np.sinh(th)/np.sinh(2*b*th)
    g = b*np.sinh(th)/np.tanh(b*th)
    assert_allclose(g-b*np.sinh(th)/np.tanh(2*b*th), 2*f, atol=3.e-14)
    J = f.sum()/N**3
    capture = (bump*f).sum()/J
    # The conditional Fisher of (Y_{-b},Y_b) given Y_0 subtracts the
    # one-site ring precision from the two-sided midpoint precision.
    marginal = b*np.sinh(th)*np.tanh(N*b*th/2)
    channel = g-marginal
    assert channel.min() >= -1.e-13 and channel.max() < 2.
    assert np.min(channel-2*f) >= -1.e-13
    fisher = (bump*channel).sum()
    if step == 0:
        assert_allclose(capture, b**(-3.))
    else:
        assert 0 < capture <= 1 and 0 < fisher < 2
    print(f"{step:4d} {b:4d} {J:13.7f} {capture:12.7f} {fisher:12.7f}")


def transport():
    # Every sign connection on this torus obeys the analytical energy bound.
    rng = np.random.default_rng(388)
    M = 4
    sites = np.arange(M**3).reshape((M,)*3)
    i = sites.ravel()
    v = (np.indices(sites.shape)[0].ravel() % 2 == 0).astype(float)
    v /= np.linalg.norm(v)
    for _ in range(12):
        A = 6*np.eye(len(i))
        for axis in range(3):
            j = np.roll(sites, -1, axis=axis).ravel()
            signs = rng.choice([-1.,1.], size=len(i))
            A[i,j] -= signs
            A[j,i] -= signs
        ev, U = np.linalg.eigh(A)
        assert ev[0] >= -1e-12 and ev[-1] <= 12+1.e-12
        assert v@A@v >= 2-1.e-12
        assert np.sum((v@U[:,ev>=1])**2) >= 1/11-1.e-12
    print("Parity vector: 12 transported energy and high frequency mass checks")


if __name__ == '__main__':
    midpoint()
    print("step    b       J/N^3     captured      Fisher")
    for step in [1, 2, 0]:
        for b in [2, 4, 8, 16]:
            spatial(b, step)
    transport()

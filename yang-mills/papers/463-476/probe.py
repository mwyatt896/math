"""Deterministic checks of P9, P11 and the Gaussian spectral expansion.

These finite identities and quadratures do not test the Wilson scaling
estimate P8, the passage to infinite volume, or the physical gap.
Run with Python 3, NumPy and SciPy. No files are read or written.
"""
import numpy as np
from itertools import combinations, product
from scipy.special import roots_legendre, roots_genlaguerre, gamma

rng = np.random.default_rng(471472)
pi = np.pi


def close(a, b, rtol=3e-11, atol=2e-12):
    np.testing.assert_allclose(a, b, rtol=rtol, atol=atol)


def projector(m):
    # Matrix of m wedge from one-forms to two-forms ordered 12,13,...,34.
    W = np.zeros((6, 4), dtype=complex)
    for k, (i, j) in enumerate(combinations(range(4), 2)):
        W[k, j], W[k, i] = m[i], -m[j]
    q = np.vdot(m, m).real
    P = W @ W.conj().T / q
    close(P, W @ np.linalg.pinv(W))
    close(P @ P, P)
    close(P, P.conj().T)
    close(P.trace(), 3)
    close(P[0, 0], (abs(m[0])**2 + abs(m[1])**2) / q)
    return P


def symbols():
    for _ in range(64):
        xi = rng.uniform(-pi, pi, 4)
        target = projector(xi)
        for r in (1, 11, 10**7):
            m = r * np.expm1(1j * xi / r)
            P = projector(m)
            if r == 10**7:
                close(P, target, atol=8e-7)
    # Compare the discrete filtered magnetic component with direct differences.
    a = rng.normal(size=(5, 6, 13, 7))
    f, r = a.copy(), 11
    for _ in range(8):
        f = np.roll(f, -1, axis=2) - f
    p3 = 2*pi*np.fft.fftfreq(a.shape[2])[None, None, :, None]
    left = np.fft.fftn(r**6 * f)
    right = r**2 * (r * np.expm1(1j*p3))**8 * (np.fft.fftn(a) / r**4)
    assert np.linalg.norm(left - right) < 3e-14 * np.linalg.norm(left)
    print("256 projection matrices and eighth-difference Fourier multiplier passed.")


def quadrature(n, left, right):
    x, w = roots_legendre(n)
    return left + (right-left)*(1+x)/2, w*(right-left)/2


# Smooth compact radial bump in space and even bump in time.
def bump(u):
    return np.exp(-1 / (1-(u/.85)**2))


u, w = quadrature(220, -.85, .85)
theta = w*bump(u)
s, w = quadrature(160, 0, .85)
psi = 4*pi*s*s*w*bump(s)


def spatial(k):
    return np.sinc(k[:, None]*s/pi) @ psi


def laplace(k):
    # e^{-k} is absorbed into each one-sided transform.
    return np.exp(k[:, None]*(u-1)) @ theta


def time_inversion():
    # Independent Fourier inversion, compared with the kernel in P11.
    omega, weights = quadrature(540, 0, 160)
    theta_hat = np.cos(omega[:, None]*u) @ theta
    for k, t in product((.35, 1., 2.25, 4.5), (0., .25, 1.5)):
        direct = np.sum(weights * theta_hat**2 * np.cos((2+t)*omega)
                        / (k*k+omega**2))/pi
        expected = laplace(np.array([k]))[0]**2*np.exp(-t*k)/(2*k)
        assert direct > 0
        close(direct, expected, rtol=1e-7, atol=1e-12)
    print("12 separated time-frequency inversions passed.")


def series(D, V, C):
    """Compare the positive expansion with a cancellation-safe determinant."""
    y = (C / (1+V))**2
    assert 0 < y < 1
    A = (1+V)**(-float(D))
    wanted = A * np.expm1(-.5*D*np.log1p(-y))
    term = 1.
    total = 0.
    for j in range(1, 10000):
        term *= (D/2+j-1)*y/j
        total += term
        # D>=2, so all later ratios are at most the next one.
        ratio = (D/2+j)*y/(j+1)
        if ratio < 1 and term*ratio/(1-ratio) < 1e-14*total:
            break
    else:
        raise AssertionError("Binomial series did not converge")
    close(A*total, wanted, rtol=1e-12, atol=0)
    return wanted


def covariance():
    # Finite positive quadrature with a radial cutoff. This is deliberately
    # not a claim of a certified numerical continuum value for V or C.
    k, wk = quadrature(120, 0, 16)
    # Angular integral of cos^16(theta)*sin^2(theta), divided by 2(2pi)^3.
    ang = 4*pi*(1/17-1/19)/(2*(2*pi)**3)
    a = wk*ang*k**19*spatial(k)**2
    diff = abs(u[:, None] - u)
    outer = np.outer(theta, theta)
    V = a @ np.array([np.sum(outer*np.exp(-p*diff)) for p in k])
    mass = a*laplace(k)**2
    times = np.arange(15)/4
    C = np.exp(-times[:, None]*k) @ mass
    assert V > C[0] > 0 and np.all(np.diff(C) < 0) and C[-1] > 0
    # Rescale the spatial profile to variance one for numerical conditioning.
    C = C/V
    for D in (3, 8, 14, 24, 52, 78, 133, 248):
        D0 = np.array([series(D, 1., c) for c in C])
        assert np.all(np.diff(D0) < 0)
        i = np.arange(7)
        H = D0[i[:, None]+i] / D0[0]
        assert np.linalg.eigvalsh(H).min() > -2e-13
        # Also exercise larger ratios than those of the magnetic profile.
        for rho in (.01, .7, .9999):
            series(D, 2., 2.*rho)
    print("Positive separated magnetic covariance, 144 series comparisons "
          "and 8 spectral Hankel checks passed.")

    # Radial rescaling x=t*k. Check the long-time constant using a second
    # quadrature with the weight x^19 exp(-x).
    x, wx = roots_genlaguerre(60, 19)
    limit = ang*gamma(20)*(psi.sum()*theta.sum())**2
    errs = []
    for t in (1e3, 1e4, 1e5):
        scaled = ang*wx @ (spatial(x/t)*laplace(x/t))**2
        errs.append(abs(scaled/limit-1))
        # Use V=1, dividing C and its asymptotic coefficient by the original V.
        D0 = series(3, 1., (scaled/V)*t**(-20))
        close(D0*t**40, (3/64)*(limit/V)**2, rtol=100/t, atol=0)
    assert errs[0] > errs[1] > errs[2] and errs[-1] < 5e-4
    print("Radial t^20 C(t) and t^40 D_0(t) asymptotic checks passed.")


def convolution():
    # Small symmetric atomic quadrature. Enumerate actual energy-momentum
    # convolutions up through the fourth particle and compare transforms.
    pos = rng.normal(size=(4, 3))
    momenta = np.concatenate([pos, -pos])
    energies = np.linalg.norm(momenta, axis=1)
    k = energies
    mass = (momenta[:, 2]**16 * np.sum(momenta[:, :2]**2, axis=1)
            * (spatial(k)*laplace(k))**2 / (2*k))
    assert np.all(mass > 0)
    mass *= .65/mass.sum()
    D, V = 3, 1.
    for count in (2, 4):
        indices = np.array(list(product(range(len(k)), repeat=count)))
        total_p = momenta[indices].sum(axis=1)
        total_e = energies[indices].sum(axis=1)
        total_w = mass[indices].prod(axis=1)
        assert np.all(total_e >= np.linalg.norm(total_p, axis=1)-1e-12)
        coeff = (D/2 if count == 2 else D/2*(D/2+1)/2)/(1+V)**(D+count)
        for j in (0, 1, 2):
            y = rng.normal(size=3)
            C = mass @ np.exp(-j*k + 1j*(momenta @ y))
            actual = total_w @ np.exp(-j*total_e + 1j*(total_p @ y))
            close(C.imag, 0)
            close(coeff*actual, coeff*C.real**count, atol=1e-16)
    print("6 explicit energy-momentum convolution checks passed.")


def su2(small=False):
    a, b, c, d = rng.normal(size=4)
    if small:
        a = 35.
    q = np.array([[a+1j*b, c+1j*d], [-c+1j*d, a-1j*b]])
    return q/np.sqrt(a*a+b*b+c*c+d*d)


def trunks():
    # Time-first paths, magnetic plaquettes, links in a small log chart.
    sites = list(product(range(4), range(4), range(2), range(10)))
    unit = np.eye(4, dtype=int)
    step = lambda x, i: tuple(np.array(x)+unit[i])
    links = {(x, i): su2(True) for x in sites for i in range(4)}
    g = {x: su2() for x in sites}
    gauged = {(x, i): g[x] @ U @ g[step(x, i)].conj().T
              for (x, i), U in links.items() if step(x, i) in g}
    def path(L, a, b):
        x, P = a, np.eye(2)
        for i in (3, 0, 1, 2):
            while x[i] < b[i]:
                P = P @ L[x, i]
                x = step(x, i)
        assert x == b
        return P

    origin = (0, 0, 0, 0)
    for n in (1, 2, 3, 4):
        root = (0, 0, 0, n)
        faces = list(product(range(3), range(3), range(2), range(n+1, n+5)))
        coeff = rng.normal(size=len(faces))

        def reading(L, start):
            Y = np.zeros((2, 2), complex)
            for x, c in zip(faces, coeff):
                U = (L[x, 0] @ L[step(x, 0), 1] @ L[step(x, 1), 0].conj().T
                     @ L[x, 1].conj().T)
                angle = np.arccos(U.trace().real/2)
                assert 0 < angle < 1
                logU = (U-U.conj().T)*angle/(2*np.sin(angle))
                P = path(L, start, x)
                Y += c*(P @ logU @ P.conj().T)
            return Y
        Y = reading(links, origin)
        trunk = path(links, origin, root)
        close(Y, trunk @ reading(links, root) @ trunk.conj().T)
        close(reading(gauged, origin), g[origin] @ Y @ g[origin].conj().T)
        changed = dict(links)
        for t in range(n):
            changed[(0, 0, 0, t), 3] = su2()
        invariant = lambda y: np.exp(-np.linalg.norm(y)**2/4)
        close(invariant(Y), invariant(reading(changed, origin)))
    print("4 SU(2) time trunks passed gauge covariance and trunk replacement.")


if __name__ == '__main__':
    symbols()
    time_inversion()
    covariance()
    convolution()
    trunks()

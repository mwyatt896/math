"""Four stationary slices and the nonlinear endpoint correction.

Run python nonlinear.py with NumPy and SciPy. These are finite numerical
checks. No Wilson estimate or continuum result is assumed or proved.
"""
import numpy as np
from scipy.linalg import eigvalsh

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def maximum_ratio(lhs, rhs):
    # Fix f(last)=0 to remove the constant kernel.
    return eigvalsh(lhs[:-1, :-1], rhs[:-1, :-1])[-1]


def audit(raw):
    n = len(raw)
    assert np.all(raw > 0) and np.allclose(raw, raw.T)
    ev, vec = np.linalg.eigh(raw)
    assert ev[0] > 0
    v = np.abs(vec[:, -1])
    p = ev[-2] / ev[-1]
    k = raw * v[None, :] / (v[:, None] * ev[-1])
    assert np.allclose(k.sum(axis=1), 1)
    # Enumerate the actual four-time stationary law. Fit regressions by
    # weighted least squares, independent of the rational spectral formula.
    a, x, y, c = np.indices((n,)*4).reshape(4, -1)
    weight = v[a]**2 * k[a, x] * k[x, y] * k[y, c]
    assert np.isclose(weight.sum(), 1)
    root = np.sqrt(weight)[:, None]
    eye = np.eye(n)
    features = root * np.column_stack((eye[x], eye[y]))
    endpoint = a*n+c
    additive = root * np.column_stack((eye[a], eye[c, :-1]))
    full = root * np.eye(n*n)[endpoint]

    def regression(design):
        return design @ np.linalg.lstsq(design, features, rcond=None)[0]

    lfit = regression(additive)
    pfit = regression(full)
    ax, ay = np.hsplit(features-lfit, 2)
    cx, cy = np.hsplit(features-pfit, 2)
    nx, ny = np.hsplit(pfit-lfit, 2)
    np.testing.assert_allclose(nx.T @ cy, 0, atol=2.e-13)
    np.testing.assert_allclose(ax.T @ ay, cx.T @ cy + nx.T @ ny, atol=2.e-13)

    # Check the closed-form projection on every basis function.
    k2 = k @ k
    inverse = np.linalg.inv(np.eye(n)+k2+k2@k2)
    h = (k+k@k2) @ inverse
    j = k2 @ inverse
    np.testing.assert_allclose(lfit[:, :n], root*(h[a]+j[c]), atol=3.e-12)

    angles = np.empty(n*n)
    for ind in range(n*n):
        joint = weight[endpoint == ind].reshape(n, n)
        norm = np.sqrt(joint.sum(1)[:, None]*joint.sum(0)[None, :])
        singular = np.linalg.svd(joint/norm, compute_uv=False)
        assert abs(singular[0]-1) < 1.e-12
        angles[ind] = singular[1]
    conditional = cx.T @ cx
    weighted = cx.T @ (angles[endpoint, None]*cx)
    nonlinear = nx.T @ nx
    total = ax.T @ ax
    np.testing.assert_allclose(conditional+nonlinear, total, atol=1.e-13)
    r = maximum_ratio(weighted, conditional)
    d = maximum_ratio(nonlinear, total)
    bound = r + (1-r)*d
    # Keep the signed cross term for a second, sharper certificate.
    signed = maximum_ratio(weighted+(nx.T@ny+ny.T@nx)/2, total)
    sharp = p/(1+p*p)
    assert sharp <= signed+2.e-9 and signed <= bound+2.e-9
    f = vec[:, -2]/v
    np.testing.assert_allclose((ax@f)@(ay@f), sharp*np.linalg.norm(ax@f)**2,
                               rtol=2.e-8, atol=2.e-14)
    np.testing.assert_allclose(np.linalg.norm(ax@f)**2,
                               (1-p**4)/(1+p**2+p**4), atol=2.e-13)
    return p, angles.max(), r, d, bound, signed, conditional, weighted, nonlinear, total


def main():
    # Sharp fair signs and generic reversible positive definite transfers.
    for p in (.1, .6, .95):
        result = audit(np.array([[1+p, 1-p], [1-p, 1+p]]))
        assert abs(result[4]-p/(1+p*p)) < 1.e-12
    rng = np.random.default_rng(380)
    for n in range(2, 7):
        for _ in range(12):
            m = rng.lognormal(0., .8, (n, n))
            audit(m@m.T + np.eye(n))
    print("Static regression verified on 3 signs and 60 positive finite transfers.")
    binary = audit(np.array([[2., 1.], [1., 8.]]))
    assert abs(binary[1]-.6) < 1.e-12 and binary[4] < .227
    print("Binary control   p, max rho, r, d, bound, signed")
    print("                 "+"  ".join(f"{x:.10f}" for x in binary[:6]))

    print("Rare-intermediate control   t, p, r, d(odd), bound, signed")
    f = np.array([1., -1., 0.])
    for t in (.1, .01, .001, .0001):
        k = np.array([[1., t**4, t], [t**4, 1., t], [t, t, 3*t**2]])
        p, _, r, _, bound, signed, conditional, weighted, nonlinear, total = audit(k)
        d_odd = (f@nonlinear@f)/(f@total@f)
        print("  ".join(f"{x:.10f}" for x in (t, p, r, d_odd, bound, signed)))
    # The last sample approaches the two quadratic forms on f(o)=0.
    np.testing.assert_allclose(conditional[:2, :2]/t**2, .75*np.eye(2), atol=2.e-6)
    np.testing.assert_allclose(weighted[:2, :2]/t**2, .25*np.eye(2), atol=2.e-6)
    assert p > .9999999 and abs(r-1/3) < 1.e-6 and abs(d_odd-7/16) < 1.e-6
    print("All checks passed.")


if __name__ == "__main__":
    main()

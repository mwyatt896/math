"""Numerical checks for a gauge-invariant hidden mode on disjoint SU(2) faces.

The proof uses smooth cutoffs and exact Haar integrals. This check discretizes
the radial variable and uses a split Gauss-Legendre rule. It does not simulate
a Wilson trajectory. Python 3 plus NumPy.
"""
import numpy as np
from numpy.polynomial.legendre import leggauss

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")
p = 1 / 8


def radial(n=48):
    # Haar on SU(2) has angle density 2 sin^2(theta) / pi.
    x, h = leggauss(n)
    angles = np.concatenate([(x + 2*i + 1)*np.pi/6 for i in range(3)])
    t = np.cos(angles)
    haar = np.tile(h, 3)*np.sin(angles)**2/3
    assert abs(haar.sum()-1) < 1.e-13
    w = np.zeros_like(t)
    far = np.abs(t) > .5
    w[far] = np.exp(-1 / (4*t[far]**2 - 1))
    w /= haar @ w
    f = np.sign(t)
    df = np.zeros_like(t)
    # phi(t) = tanh(2t / (1-4t^2)) on the central interval.
    r = 2*t[~far]
    f[~far] = np.tanh(r/(1-r*r))
    df[~far] = 2*(1+r*r)/(1-r*r)**2*(1-f[~far]**2)
    # All four links vary independently in the product metric.
    return haar, w, f, 4*(1-t*t)*df**2


def paid_price(b, N=5, n=48):
    haar, w, phi, gradient2 = radial(n)
    delta = (2.*b)**(-9)
    prob = haar*(delta + (1-delta)*w)
    sigma2 = prob @ (phi*phi)
    f = phi/np.sqrt(sigma2)
    assert p**(1/b) < sigma2+1.e-15
    mat = np.outer(f, f)
    K = 1+p*mat
    S = 1+p**(1/b)*mat
    np.testing.assert_allclose(np.linalg.matrix_power(S*prob,b), K*prob,
                               atol=3.e-13)
    # Verify the bridge angle using the normalized joint, then the exact
    # two rank-one factors of its independence defect at other endpoints.
    def factor(a, c):
        return prob @ ((1+a*f)*(f-a)**2/(1+p*c*f))
    for u in np.linspace(-1,1,9):
        for v in np.linspace(-1,1,9):
            a, c = p*np.array([u,v])/np.sqrt(sigma2)
            rho = p*np.sqrt(factor(a,c)*factor(c,a))/(1+p*a*c)
            assert rho <= p+1.e-14
            if u == v == 0 or (u == 1 and abs(v) == 1):
                joint = np.outer(prob*(1+a*f),prob*(1+c*f))*K
                R = joint/np.sqrt(np.outer(joint.sum(1),joint.sum(0)))
                vals = np.linalg.svd(R,compute_uv=False)
                np.testing.assert_allclose(vals[:3], [1,rho,0], atol=3.e-14)
    # Integrate V with joint law of X_0, X_2 under periodic boundary.
    K2 = 1+p*p*mat
    score = p*f[None,:]/K
    avg = ((K*score*prob)@K)/K2
    var = ((K*score**2*prob)@K)/K2 - avg**2
    pair = np.outer(prob,prob)*K2*(1+p**(N-2)*mat)/(1+p**N)
    assert abs(pair.sum()-1) < 1.e-13
    bare = np.sum(pair*var*gradient2[:,None])/sigma2
    paid = bare/delta
    assert 0.01 < paid < 1
    count = (N*b//3)**3
    return count, bare*count, paid, count*np.log1p(p**N)


if __name__ == '__main__':
    print(" b  active    bare sum    price per face / C    log Z")
    for b in [1, 2, 4, 8, 16, 32, 64]:
        count, bare, paid, logz = paid_price(b)
        ref = paid_price(b,n=64)[2]
        np.testing.assert_allclose(paid,ref,rtol=1.e-7)
        print(f"{b:2d} {count:7d}   {bare:.5e}   {paid:.9f}    {logz:.8f}")

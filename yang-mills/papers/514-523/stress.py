"""Adversarial checks for the collective Wilson test.

Test two comparison models with hidden signals. Neither uses the Wilson
action. Use a fair binary probe under the untilted law. This has the same
first and second tilted moments as the SU(2) fundamental trace because both
have zero mean, unit second moment and zero third moment. For the exponential
test only the binary law is used. Run with python3 -B ym514_stress.py.
"""

from itertools import product
from math import comb, exp, sqrt, sinh

import numpy as np


def close(x, y):
    np.testing.assert_allclose(x, y, rtol=2e-10, atol=3e-11)


def local(n, J):
    # A finite periodic one-dimensional spatial row. At n=2 the ring
    # has two parallel bonds between opposite sites.
    x = np.array(list(product([-1, 1], repeat=n)))
    d = np.sum(x != np.roll(x, 1, axis=1), axis=1)
    D = np.sum(x[:, None] != x[None, :], axis=2)
    T = np.exp(-J * ((d[:, None] + d[None, :]) / 2 + D))
    Q = np.ones((1, 1))
    for _ in range(n):
        Q = np.kron(Q, np.array([[1, exp(-J)], [exp(-J), 1]]))
    a = np.exp(-J * d / 2)
    close(T, a[:, None] * Q * a[None, :])
    assert np.min(np.linalg.eigvalsh(T)) >= -1e-10
    # Work in the spin-flip even sector to avoid numerical splitting
    # of a nearly degenerate leading pair.
    m = len(x) // 2
    U = (np.eye(2*m)[:, :m] + np.eye(2*m)[:, ::-1][:, :m]) / sqrt(2)
    lam, P = np.linalg.eigh(U.T @ T @ U)
    v = np.abs(U @ P[:, -1])
    close(T @ v, lam[-1] * v)
    joint = v[:, None] * (T / lam[-1]) * v[None, :]
    close(joint.sum(axis=1), v*v)
    assert joint[d > 0].sum() <= 2**n * exp(-J/2) + 1e-12
    assert joint[D > 0].sum() <= 2**n * exp(-J) + 1e-12
    avg = x.mean(axis=1)
    checks = 0
    for h in (3, 7):
        # Enumerate all binary observations explicitly for each spin row.
        obs = np.prod((1 + x[:, None]*x[None, :]/h)/2, axis=2)
        A = sqrt(n) * avg
        mu = obs @ A
        close(obs.sum(axis=1), 1)
        close(mu, A/h)
        close((v*v) @ (obs @ (A*A)), 1 - h**-2 + n/h**2*((v*avg)@(v*avg)))
        for s in (1, 2, 5, 20):
            power = np.linalg.matrix_power(T / lam[-1], s)
            corr = (avg*v) @ power @ (avg*v)
            assert corr >= 1 - 2**n*(exp(-J/2) + 2*s*exp(-J)) - 1e-10
            close((mu*v) @ power @ (mu*v), n/h**2*corr)
            checks += 1
    return checks


def hidden(n, h, p, rho):
    # Independent check by summing the distribution of the count of +1s.
    x = np.array([-1., 0., 1.])
    pi = np.array([p/2, 1-p, p/2])
    K = rho*np.eye(3) + (1-rho)*pi[None, :]
    A = (2*np.arange(n+1)-n)/sqrt(n)
    prob = (1+x/h)/2
    laws = np.array([[comb(n, j)*q**j*(1-q)**(n-j)
                      for j in range(n+1)] for q in prob])
    weights = pi @ laws
    close(weights @ A, 0)
    C0 = weights @ (A*A)
    close(C0, 1+(n-1)*p/h**2)
    for s in (1, 3, 10):
        m = laws @ A
        close((pi*m) @ np.linalg.matrix_power(K, s) @ m, n*p/h**2*rho**s)
    for c in (.1, .5, 1.):
        t = c/sqrt(n)
        symmetric = ((weights @ np.exp(t*A))*(weights @ np.exp(-t*A))-1)/t**2
        assert C0-1e-9 <= symmetric <= (sinh(c)/c)**2*C0+1e-9
    return 3


def replica(n, h, p, rho):
    # Compare the two-source determinant with a direct transfer computation
    # on two statistically independent copies of the count.
    x = np.array([-1., 0., 1.])
    pi = np.array([p/2, 1-p, p/2])
    K = rho*np.eye(3) + (1-rho)*pi[None, :]
    A = (2*np.arange(n+1)-n)/sqrt(n)
    prob = (1+x/h)/2
    laws = np.array([[comb(n, j)*q**j*(1-q)**(n-j)
                      for j in range(n+1)] for q in prob])
    weights = pi @ laws
    V = weights @ (A*A)
    out = 0
    for c in (.25, .5, 1.):
        t = c/sqrt(n)
        a = np.exp(t*A)
        b = np.exp(-t*A)
        g = np.sinh(t*(A[:,None]-A[None,:]))/(sqrt(2)*t)
        D0 = (weights @ (g*g) @ weights)
        factor = sinh(2*c)/(2*c)
        for s in (0, 1, 5, 32):
            if s == 0:
                joint = np.diag(weights)
            else:
                joint = laws.T @ (pi[:, None]*np.linalg.matrix_power(K, s)) @ laws
            C = A @ joint @ A
            D = ((a @ joint @ a)*(b @ joint @ b)
                 - (a @ joint @ b)*(b @ joint @ a))/(4*t*t)
            close(D, np.sum(g*(joint @ g @ joint.T)))
            assert abs(sqrt(max(D,0))-sqrt(max(C,0))) <= (factor-1)*sqrt(V)+1e-9
            loss = 1-C/V
            R = (weights @ (a*a)-a @ joint @ a)/(weights @ (a*a)-(weights @ a)**2)
            assert exp(-4*c)*loss-1e-9 <= R <= exp(4*c)*loss+1e-9
            assert loss/factor**2-1e-9 <= 1-D/D0 <= np.cosh(2*c)**2*loss+1e-9
            out += 1
    return out


if __name__ == '__main__':
    a = sum(local(n, J) for n in (2, 4, 6) for J in (.5, 1., 2., 6., 4*n))
    b = sum(hidden(n,h,p,rho) for n in (2,5,16,49,80)
            for h in (3,9) for p in (1.,.3,exp(-h)) for rho in (.1,.99))
    print(f"Local spin rows: {a} lag checks. Shared signals: {b} lag and {b} symmetric-source checks.")
    d = sum(replica(n,h,p,rho) for n in (2,5,16,49)
            for h in (3,9) for p in (1.,.3,exp(-h)) for rho in (.1,.99))
    print(f"Replica determinants and normalized source losses: {d} checks.")

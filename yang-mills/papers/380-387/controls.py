"""Four finite controls. Run python controls.py with NumPy and mpmath installed.

Numerical checks of examples, not proofs or Wilson simulations. The tensor
products are evaluated by factorization, with small dense controls as checks.
"""
import math
import numpy as np
import mpmath as mp

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def close(x, y, tol=2e-11):
    np.testing.assert_allclose(x, y, atol=tol, rtol=tol)


def bridge(P, a, c):
    """Unnormalized two-site joint probabilities given endpoints a,c."""
    J = P[a, :, None] * P * P[None, :, c]
    D = J / np.sqrt(J.sum(axis=1)[:, None] * J.sum(axis=0)[None, :])
    s = np.linalg.svd(D, compute_uv=False)
    close(s[0], 1)
    return J, s


def three_state(p):
    eps = .001
    pi = np.array([eps, (1-eps)/2, (1-eps)/2])
    z = np.array([0, 1, -1]) / math.sqrt(1-eps)
    P = (1 + p * np.outer(z, z)) * pi
    assert np.min(P) > 0
    close(P.sum(axis=1), 1)
    S = P * np.sqrt(pi[:, None] / pi[None, :])
    close(S, S.T)
    close(np.linalg.eigvalsh(S), [0, p, 1])
    for a, c in np.ndindex(3, 3):
        _, s = bridge(P, a, c)
        close(s[2], 0)
        if a == c == 0:
            close(s[1], p)
        else:
            assert s[1] < p
    return P


def matching_moments():
    # A neutral exterior attains every maximum. Check dense tensorization.
    P = np.kron(three_state(.4), three_state(.6))
    s = np.array([bridge(P, a, c)[1] for a, c in np.ndindex(9, 9)])
    close(s[:, 1].max(), .6)
    for k in range(1, 5):
        close((s[:, 1:]**(2*k)).sum(1).max(),
              (1+.4**(2*k))*(1+.6**(2*k))-1)

    # Match log(1+sup T_k) for k=1,...,q by adjusting the squared nuisance
    # parameters. Report relative errors on T_k itself to avoid overflow.
    with mp.workdps(80):
        lo, hi = mp.mpf('.4'), mp.mpf('.6')
        for q in range(1, 5):
            n = 10**q
            x = tuple(mp.mpf('.14') * j/q for j in range(1, q+1))

            def moment(p, nuisance, k):
                return (mp.log1p(p**(2*k)) +
                        n * mp.fsum(mp.log1p(t**k) for t in nuisance))

            def residual(*y):
                return tuple((moment(hi, y, k)-moment(lo, x, k))/n
                             for k in range(1, q+1))

            root = mp.findroot(residual, x, tol=mp.mpf('1e-70'))
            y = tuple(root) if isinstance(root, mp.matrix) else (root,)
            for t in x+y:
                assert 0 < t < lo**2
                three_state(float(mp.sqrt(t)))

            def error(k):
                lhs = mp.expm1(moment(lo, x, k))
                rhs = mp.expm1(moment(hi, y, k))
                return abs(rhs/lhs - 1)

            e = max(error(k) for k in range(1, q+1))
            assert e < mp.mpf('1e-60')
            assert error(q+1) > mp.mpf('1e-6')
            print(f"Matched q={q} factors={n*q+1} angles=.4/.6 "
                  f"max relative trace error={float(e):.2e}")


def rare_sector(p, eps):
    # State 0 is rare. Sum over all 16 stationary four-site paths.
    pi = np.array([eps, 1-eps])
    P = p*np.eye(2) + (1-p)*pi
    f = (np.array([1., 0.])-eps) / math.sqrt(eps*(1-eps))
    close(P@f, p*f, 1e-10)
    W = H = W_rho = D = C = 0.
    rho = np.empty((2, 2))
    for a, c in np.ndindex(2, 2):
        J, s = bridge(P, a, c)
        rho[a, c] = s[1]
        prob = pi[a] * J.sum()
        J = J / J.sum()
        U = f[:, None] - (2*f[a] + f[c])/3
        V = f[None, :] - (f[a] + 2*f[c])/3
        u, v = (J*U).sum(), (J*V).sum()
        w = (J*((U-u)**2+(V-v)**2)).sum()/2
        W += prob*w
        W_rho += prob*w*s[1]
        H += prob*(u*u+v*v)/2
        D += prob*(J*U**2).sum()
        C += prob*(J*U*V).sum()
    close(D, W+H)
    close(9*D, 2*(1-p)*(7+p-2*p*p))
    close(9*(D-2*C), 6*(1-p)**3)
    assert C <= W_rho+H+1e-12
    return rho[0, 0], (W_rho+H)/D


def check_rare():
    for p in (.9, .6, .2, .1, .01, .001, 1.e-6):
        angle, weighted = rare_sector(p, 1e-34)
        close(angle, 1/(1+p))
        assert angle > .5
        if p <= .1:
            assert weighted < .5
        if p in (.1, 1.e-6):
            print(f"Rare p={p:g} RR angle={angle:.9f} weighted={weighted:.9f}")
    close(weighted, 5/14, 2e-6)


def gaussian_bridge():
    # Times 0 and L are pinned, so the precision has L-1 free rows.
    # Correlations are independent of the chosen pinned values.
    cases = 0
    for b in (1, 2, 5, 13, 32):
        L = 3*b
        for kappa in (0., .1/b, 1/b, 2/b, .23):
            A = np.diag(np.ones(L-2), 1)
            Q = 2*math.cosh(kappa)*np.eye(L-1) - A - A.T
            G = np.linalg.inv(Q)
            std = np.sqrt(G.diagonal())
            corr = G / np.outer(std, std)
            prod = 1.
            for t in range(b, 2*b):
                r = corr[t-1, t]
                if kappa:
                    sh = lambda j: math.sinh(j*kappa)
                    c = sh(t)*sh(L-t-1)/(sh(1)*sh(L))
                else:
                    c = t*(L-t-1)/L
                close(c, r*r/(1-r*r))
                prod *= math.sqrt(c/(1+c))
            close(prod, corr[b-1, 2*b-1])
            close(prod, 1/(2*math.cosh(b*kappa)))
            cases += 1
    print(f"Gaussian pinned bridges={cases} products and adjacent costs passed")


def repeated_signs():
    # One stride per time step. The half-period cost grows while full-period
    # purity tends to one for d=floor(exp(3N/4)), p=exp(-1).
    p = math.exp(-1)
    K = (np.ones((2, 2)) + p*np.array([[1., -1.], [-1., 1.]]))/2
    _, s = bridge(K, 0, 1)
    close(s[1], p/(1+p*p))
    tensor = np.kron(np.kron(K, K), K)
    close(bridge(tensor, 1, 6)[1][1], s[1])
    for t in (2, 3, 6, 12):
        close(np.trace(np.linalg.matrix_power(tensor, t)), (1+p**t)**3)
    with mp.workdps(90):
        last_R, last_G = 0, 0
        for N in (8, 16, 32, 64, 128):
            d = int(mp.floor(mp.exp(mp.mpf(3)*N/4)))
            logZ = lambda t: d*mp.log1p(mp.exp(-t))
            R = mp.exp(logZ(2*N)-2*logZ(N))
            G = 2*logZ(N//2) - logZ(N)
            assert last_R < R < 1 and last_G < G/N
            last_R, last_G = R, G/N
            if N in (8, 32, 128):
                print(f"Signs N={N} 1-R={float(1-R):.6g} G/N={float(G/N):.6g}")
        close(float((1-R)/(2*mp.exp(-N/4))), 1)
        close(float(G/(2*mp.exp(N/4))), 1)


if __name__ == '__main__':
    matching_moments()
    check_rare()
    gaussian_bridge()
    repeated_signs()
    print("All four finite controls passed.")

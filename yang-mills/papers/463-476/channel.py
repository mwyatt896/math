"""Independent numerical checks for CDLXVIII. Run with Python 3 and NumPy.

Finite channels, Gaussian quadrature and a single SU(2) angular integral.
These tests do not simulate a continuum theory or prove uniform asymptotics.
"""
from itertools import product
import numpy as np
from numpy.polynomial.hermite import hermgauss
from numpy.polynomial.legendre import leggauss

xi, w = hermgauss(100)
xi *= np.sqrt(2)
w /= np.sqrt(np.pi)
nodes, weights = leggauss(48)


def moments(t, p, likelihood):
    """Hidden label i, true signal y=+/-1 with P(+1 | i) = likelihood[i]."""
    alpha = p * (1 - p)
    prior = np.array([1 - p, p])
    ans = np.zeros(5)
    for i, sign in product((0, 1), (-1, 1)):
        l = likelihood if sign > 0 else 1 - likelihood
        z = sign * t + np.sqrt(t) * xi
        plus = likelihood[:, None] * np.exp(z)
        minus = (1 - likelihood[:, None]) * np.exp(-z)
        m = (plus - minus) / (plus + minus)
        posterior = prior[:, None] * (plus + minus)
        posterior /= posterior.sum(axis=0)
        r, v = posterior[i], posterior[1 - i]
        u = v / (1 - prior[i])
        tilt = (1 - prior[i]) ** 2 / alpha
        Jdot = r * (1 - r / 2) * (m[1] - m[0]) ** 2
        ans += prior[i] * l[i] * (np.array([
            r * v / alpha, tilt * u, tilt * u**2,
            -tilt * np.log(u), tilt * Jdot]) @ w)
    return ans


def channel_checks():
    errors = []
    for p, beta, t in product((.001, .15, .5, .92), (.1, .5, 1.4), (.05, .35, .8)):
        likelihood = 1 / (1 + np.exp(2 * beta * np.array([1, -1])))
        S, first, second, logcost, _ = moments(t, p, likelihood)
        integrated = t / 2 * sum(weight * moments(t * (x+1) / 2, p, likelihood)[4]
                                  for x, weight in zip(nodes, weights))
        errors.extend((abs(S-first), abs(S-second), abs(logcost-integrated)))
        # Direct conditional variance after the noiseless observation.
        exact = sum(L.prod() / (L @ [1-p, p]) for L in (likelihood, 1-likelihood))
        assert exact - 1e-12 <= S <= (2*np.exp(8*beta**2/t)-1)*exact + 1e-12
    assert max(errors) < 1e-9
    print("CDLXVIII L7, log-cost identity and precision comparison: 36 channels, "
          "max identity residual %.2g" % max(errors))


def su2_check():
    # Fixed conjugating frame on SU(2), D proportional to sin(theta)^2.
    # For several staples test the contour inequality *before* absorbing
    # the root distortion into unspecified group constants.
    theta = 2*np.pi*np.arange(4096)/4096
    trials = 0
    for beta, scale, angle in product((1., 4., 16.), (1., 5.9), (0., .3, 1.4)):
        score = scale*np.cos(theta-angle)
        base = np.exp(beta*(score-scale))
        density = np.sin(theta)**2*base
        for m in (2, 4, 8, 16, 32, 64):
            t = min(m/(1+beta), 1)/12
            wall = np.mean(np.abs(np.sin(theta-1j*t))**2 * base) / density.mean()
            for j in range(1, 6):
                actual = abs(np.mean(np.exp(-1j*m*j*theta)*density)) / density.mean()
                bound = wall*np.exp(-m*j*t+6*beta*t**2)
                assert actual <= bound+1e-12
                trials += 1
    print("CDLXVIII L10: %d SU(2) angular contour comparisons passed" % trials)


def bit_checks():
    # Arbitrary function of N0=3 signs, all nonconstant truth tables.
    signs = np.array(list(product((-1., 1.), repeat=3)))
    labels = ((np.arange(1, 255)[:, None] >> np.arange(8)) & 1)
    rng = np.random.default_rng(463)
    for delta in (.02, .12, .35):
        exteriors = rng.uniform(-delta, delta, size=(32, 3))
        law = np.prod((1 + exteriors[:, None, :] * signs) / 2, axis=-1)
        prob = law @ labels.T
        p = prob.mean(axis=0)
        phi = np.mean(prob*(1-prob), axis=0)
        assert np.all(phi / (p*(1-p)) >= 2/(1+np.exp(12*delta**2/(1-delta))))
        parity = (law @ signs.prod(axis=-1))*np.sign(exteriors[:, 0])
        assert np.max(abs(parity)) <= delta**3 + 1e-14
    print("CDLXVIII L11-L12: 762 truth-table comparisons and parity tests passed")



def folding_checks():
    # L13. For SU(2), m >= 3 annihilates the nonconstant Haar density
    # frequencies. Diagnose the worst inverse mass in a finite grid of
    # Wilson staples. This check does not fit or certify universal constants.
    maximum, minimum, trials = -np.inf, np.inf, 0
    for m in (3, 4, 8, 16, 32, 64):
        grid = 2*np.pi*(np.arange(m)[:,None]+np.arange(256)/256)/m
        D = 2*np.sin(grid)**2
        assert np.max(np.abs(D.mean(axis=0)-1)) < 2e-14
        for beta, phase in product((1., 4., 16., 64.), (0., .7, 2.)):
            density = D*np.exp(6*beta*(np.cos(grid-phase)-1))
            folded = density.mean(axis=0)/density.mean()
            assert np.all(folded>0) and abs(folded.mean()-1) < 1e-13
            normalized = np.log(folded)/(1+beta/m**2)
            maximum = max(maximum, normalized.max())
            minimum = min(minimum, normalized.min())
            trials += 1
    print("CDLXVIII L13: %d folds, sampled log densities/(1+beta/m^2) in"
          " [%.4g, %.4g]" % (trials,minimum,maximum))


if __name__ == "__main__":
    channel_checks()
    su2_check()
    bit_checks()

    folding_checks()

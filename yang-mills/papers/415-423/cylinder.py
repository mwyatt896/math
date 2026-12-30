"""CDXIX. Exact envelope arithmetic and independent SU(2) quadrature diagnostics."""
from fractions import Fraction as Q
from math import ceil, exp, log, pi
import numpy as np
from scipy.special import ive

if not __debug__:
    raise RuntimeError("Enable assertions to run the cylinder checks")

# All ratios after removing x or x^2 are bounded at x=1/16.
x = Q(1, 16)
assert 4 / (1-x)**3 < 5
assert 5 / (1-5*x) < 8
assert 10 + 25*x*x < 11
assert 11 / (1-11*x*x) < 12
assert 4*8**2 + 4*2*8 + 4*10 == 360
assert 360 + 16*12 == 552

# Exact Chebyshev margins for the empirical threshold with q=1/2.
# A bound on the difference from the unpinned mean is 2*delta/(1-delta).
for k in range(9, 17):
    q = Q(1, 2)
    d = 5*q**(3*k)
    margin = (q**(2*k+1) - q**(2*k+2))/2 - 2*d/(1-d)
    assert margin > 0
    D = 2**(6*k)
    errors = 2 / (D * margin**2)
    assert errors < Q(1, 1000)
    z = Q(9,11)
    assert (1-errors)**2-z > Q(17,100)
    assert 552*q**(2*k) < Q(1,400)
print("Cylinder rational constants and 8 worst-boundary margins passed")


def stride(beta, faces, n):
    """Haar quadrature exact on character products below degree 2n."""
    th = np.arange(1, n+1)*pi/(n+1)
    weights = 2*np.sin(th)**2/(n+1)
    orders = np.arange(1, n+1)
    char = np.sin(np.outer(th, orders))/np.sin(th)[:, None]
    assert np.max(abs(char.T@(weights[:,None]*char)-np.eye(n))) < 1e-12
    a = (ive(orders, beta)/ive(1, beta))**faces
    P = ((char*a)@char.T)*weights
    assert np.max(abs(P.sum(1)-1)) < 1e-12 and P.min() > 0
    f = np.cos(th)
    assert np.max(abs(P@f-a[1]*f)) < 1e-12
    assert np.max(a[1:] - a[1]**np.arange(1,n)) < 1e-12
    return P, f, a[1]


def ring_test(P, f, q, copies):
    """Integrate the trial score on an actual cyclic path and each outer pin pair."""
    k = ceil(log(1/16)/log(q))
    w = 3
    m = w+k
    H = m+4*k
    N = H+4
    z = .8
    assert (q**k <= 1/16) and (q*q < z)
    A = [np.eye(len(f))]
    for j in range(N):
        A.append(A[-1]@P)
    if copies == 1:
        # W5 innovation in the first nonconstant mode.
        g = f
        coeff = np.array([-q, 1+q, -1])/(1+q)
    else:
        # A nonlinear joint reading involving both circles, W padded to one.
        g = np.tanh(2*f)
        coeff = np.array([1., -1., 0.])
    prob = np.trace(A[N])
    # Each summand inserts diag(g) on column t of the path from 0 to m.
    raw = sum(c*((A[t]*g)@A[m-t]) for t,c in enumerate(coeff,1))
    U_B = raw / A[m]
    s_num = sum(c*np.diag((A[t-1]*g)@A[N-t+1]) for t,c in enumerate(coeff,1))
    s = s_num / np.diag(A[N])
    assert np.max(abs(s)) <= 2.0000001 and abs(s_num.sum()) < 1e-11
    us = sum(c*((((P*s)@A[t-1])*g)@A[m-t]) for t,c in enumerate(coeff,1))
    LB = U_B**2*A[m]-z*(2*us-(P*s**2)@A[m-1])
    inner = np.trace(LB@A[N-m])/prob
    optimal = np.trace((U_B**2*A[m])@A[N-m])/prob - z*(s_num@s)/prob
    assert abs(inner-optimal)<1e-12
    outside = (A[2*k]@LB@A[2*k]) / A[H]
    mu = A[H]*A[N-H].T/prob
    assert abs(mu.sum()-1)<1e-11 and abs((mu*outside).sum()-inner)<1e-12
    cost = (mu*np.maximum(0,outside)).sum()
    assert cost < 552*q**(2*k)
    assert (mu*(outside-inner)**2).sum()**.5 < 192*q**(2*k)
    if copies == 1:
        lower = (1-q)**4*q**(2*k)/4
        assert inner > lower*.9999 and inner < 1.03*lower
    print("D=%d, k=%d, signed %.8g, positive %.8g" % (copies,k,inner,cost))
    return inner


P, f, q = stride(16., 6, 32)
val = ring_test(P, f, q, 1)
P, f, q = stride(16., 6, 16)
assert abs(ring_test(P,f,q,1)-val) < 1e-12
P, f, q = stride(16., 6, 9)
ring_test(np.kron(P,P), np.kron(f,f), q, 2)

# Convergence of the first four multipliers under weak-coupling refinement.
for tau in (.25,.5,1.):
    last = 10.
    for b in (8,64,512,4096):
        beta = 3*b/tau
        error = max(abs((ive(j+1,beta)/ive(1,beta))**(3*b)
                        - exp(-tau*j*(j+2)/2)) for j in range(1,5))
        assert error < last
        last = error
    assert last < 3e-5
print("SU(2) weak-coupling multiplier checks passed")


"""Exact constants and finite geometric-series checks for DLXX."""
from fractions import Fraction as F
from math import factorial

# Normalize d = 1 and discard pi^(-2) for one momentum,
# pi^(-4) after the angular spatial integral.
C0 = [[F(3 + int(i == j), 10) for j in range(3)] for i in range(3)]
assert all(sum(row) == 1 for row in C0)
assert F(1, 192 * 4) == F(1, 768)  # H3 and H5
assert F(factorial(4), 192) == F(1, 8)  # positive-time rest amplitude
summed = sum(map(sum, C0)) / 192
assert summed * factorial(3) == F(3, 32)  # integrated rest amplitude
radial = F(1, 3) - F(2, 5) + F(1, 7)
assert radial == F(8, 105)
space = summed * radial / 2
assert space == F(1, 1680)
assert space * factorial(7) == 3
# Fejer variance for c_0 = 2/(1-lambda), c_m = -lambda^(m-1), m>=1.
# The zero-frequency sum saturates the H1 sign inequality.
nchecks = 0
for a in range(1, 14):
    lam = F(a, 14)
    for N in range(1, 33):
        c0 = 2/(1-lam)
        finite = c0 - 2*sum((1-F(m,N))*lam**(m-1) for m in range(1,N))
        assert finite == 2*(1-lam**N)/(N*(1-lam)**2) > 0
        # Trace of the rank-one sampled exponential kernel with u0=1.
        trace = lam**(2*N) / (N*(1-lam**2))
        head = sum(lam**(2*m) for m in range(N, 2*N))/N
        assert trace == head + lam**(2*N)*trace
        nchecks += 1
for t in range(2, 66):
    e = F(1,t**3)
    mass = e / t**4
    assert t**5*mass/(t*e) == 1
    assert t**5*mass/(t*e)**2 == t**2
print('DLXX: constants 1/768, 1/8, 3/32, 1/1680 and 3 checked.')
print(f'{nchecks} exact variance and Hankel trace identities, 64 inverse-moment examples.')
# H7: triangular kernels as integrals of positive-time rank-one terms.
# For integer limits evaluate the length by exact midpoint quadrature.
triangles = 0
for s in range(1, 25):
    for u in range(s+1):
        for v in range(s+1):
            value = sum(2*u < 2*r+1 and 2*v < 2*s-2*r-1 for r in range(s))
            assert value == max(0,s-u-v)
            triangles += 1
print(f'{triangles} exact triangular-kernel factorizations.')

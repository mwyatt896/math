"""Rational arithmetic for the c=8i check, conditional on scale -288i."""
from fractions import Fraction as Q
from math import factorial as fac

assert __debug__
def W(n):
    return 1930*n*n + 549*n + 45

def term(n):
    return Q(fac(6*n)*W(n), fac(n)**6*8**(6*n))

for n in range(3):  # quadratic identities
    m = 6*n+1
    assert 1-Q(78,8)*m+Q(965,128)*m*(m+1) == Q(9,64)*W(n)
    assert 4*W(n)-W(n+1) == 5790*(n-1)**2+9367*(n-1)+1233
assert 4*Q(6,8)**6 < 1
assert term(0) == 45
assert 6 < term(1) == Q(28395,4096) < 7
assert 0 < term(2) == Q(4145889825,4294967296) < 1
assert 38 < 45-term(1) < 45-term(1)+term(2) < 40

# Strip off i from the oriented period and -i from its supplied multiplier.
prefactor = (-4)*Q(9,64)*Q(-1,8)
assert prefactor == Q(9,128)
lower, upper = prefactor*9*38, prefactor*Q(100,9)*40
step = Q(6**4,288)
assert 5*step < lower < 6*step < upper < 7*step
R = 6*step
assert R == 27 and R/prefactor == 384
assert 288*R == 7776 and Q(288*R,6**4) == 6

Y = Q(6,-8**6-6**6)
pair = Q(965,2)**2*Y
square = -288**2*pair
assert Y == -Q(3,154400) and pair == -Q(579,128)
assert square == 375192 and 6*square == 2251152
print("Pairing",pair,"primitive square",square)
print("Under the signed hypothesis, n =",288*R,"quotient 6, pi^2 S =",R/prefactor)

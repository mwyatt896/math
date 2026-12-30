"""DCXXXVI. Exact bounds on the temporal refinement constants."""
from fractions import Fraction as Q
from math import factorial

def exponential_interval(x, m=26):
    assert 0 < x < m
    lo = sum(x**j/factorial(j) for j in range(m+1))
    return lo, lo+x**(m+1)/factorial(m+1)/(1-x/(m+2))

z0,z1=exponential_interval(Q(1,4))
t0,t1=exponential_interval(Q(9,8))
r=Q(52,100)
assert (t1-1)/(t1+1)<r and r*z1<1
q=Q(12,64)*(4*(z1-1)/(1-r*z1)+4*(1-1/z1)/(1-r/z0))
assert q<Q(93,100)
u=(z1/Q(7,100))**2/exponential_interval(Q(7))[0]
assert u<Q(31,100)
# The CDLVII.1 upper threshold 64 atanh(1/88) is below 64/87
# by integration, and log(3) < 11/10.
assert exponential_interval(Q(11,10))[0]>3 and Q(64,87)<Q(10,11)
print("Wilson column test. Rational enclosures give q < 0.93, c_(14b) > 0.69.")
print("At g ell = 1/64 the CDLVII.1 stride inequalities are incompatible.")

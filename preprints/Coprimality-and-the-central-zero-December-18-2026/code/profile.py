"""Exact checks of constants, not of the asymptotic estimates."""
from fractions import Fraction as Q
from math import factorial
assert __debug__

# E.643. Gamma(-3/2) = (4/3) sqrt(pi).
log_factor = 3 / Q(4,3)**2
assert log_factor == Q(27,16)
# Integrate the square against t^3 exp(-t) / Gamma(4).
a = {-1:Q(35,4), 0:-8, 1:1}
limit = sum(x*y*factorial(3+j+k) for j,x in a.items() for k,y in a.items()) / factorial(3)
assert limit == Q(115,32)
print("Fourth moment, log coefficient and finite limit", log_factor,limit)

"""Exact finite-dimensional controls for Slow1248. No Wilson data."""
from fractions import Fraction as F
from math import factorial
from itertools import product

# T=diag(s,r) on the centered space. Project onto the line (1,u).
cases=0
for i,j,k,m in product(range(6,13),range(6),range(1,5),[1,2,5,12]):
    s,h,u=F(i,12),F(j,12),F(k,16)
    p=1/(1+u*u)
    e2=s*s*(1-p)
    assert 4*e2<1
    t=s**(2*m)
    Z=t*p*p+h**(2*m)*p*(1-p)
    g=1-Z/p
    assert (1-4*e2)*t <= 1-g
    if s==1: assert g<=4*e2
    cases+=1
print(cases, "two-mode projection controls, including hidden fixed modes")
# For omitted degree d and beta_t=b integer, e^b < 3^b.
checks=0
for b in [1,2,3,5,9,12]:
    for d in range(101):
        assert F(b**d,factorial(d+1))<=3**b
        checks+=1
print(checks, "one-link factorial sanity checks")
for a in [2,4,8,16,32,64]:
    # Unit physical blocks of m=a steps, mesh 1/a.
    # Exact T=1−1/a^2 tends to one even at the physical block.
    s=1-F(1,a*a)
    assert 1-s**(2*a)<=F(2,a)
print("mesh test: positive fixed-lattice losses can vanish at fixed time")


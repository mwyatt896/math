"""Exact S³ zonal moment checks for the angular Taylor estimate."""
from fractions import Fraction as Q
from math import comb, factorial
def moment(n):
    if n%2: return Q(0)
    k=n//2
    return Q(comb(2*k,k),4**k*(k+1))
def term(j,p):
    # U_j(cos t)/(j+1) is the normalized degree-j zonal harmonic.
    return sum((-1)**i*comb(j-i,i)*2**(j-2*i)*moment(j-2*i+p)
               for i in range(j//2+1))/((j+1)*factorial(p))
count=0
for j in range(33):
    for p in range(49):
        a=term(j,p)
        assert a>=0
        if p<j or (p-j)%2: assert a==0
        if p==j: assert a==Q(1,2**j*factorial(j+1))
        count+=1
print(count, 'exact angular Taylor coefficients checked, degrees 0 through 32')

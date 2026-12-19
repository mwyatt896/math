"""E.640-643 finite algebra only. The analytic limiting arguments are in the text."""
from fractions import Fraction as F
from math import comb, gcd, factorial
assert __debug__

def primes(n):
    return [p for p in range(2,n+1) if n%p==0 and
            not any(p%k==0 for k in range(2,p))]

# Verify the exact polynomial over the common divisors for a signed test vector.
N=42
x=[0]+[(-1)**(m//3)*(m**2+3*m+5) for m in range(1,N+1)]
L={m:primes(m) for m in range(1,N+1)}
def projection(a):
    return sum(x[a::a])
for j in range(5):
    lhs=sum(comb(len(L[gcd(i,k)]),j)*x[i]*x[k]
            for i in range(1,N+1) for k in range(1,N+1))
    rhs=sum(projection(a)**2 for a in range(1,N+1)
            if len(L[a])==j and all(a%(p*p) for p in L[a]))
    assert lhs==rhs
print("E.640 signed common-divisor coefficient identity verified")

def binom(a,n):
    z=F(1)
    for k in range(n):z*=(a-k)/(k+1)
    return z

def powers(a,n):
    return [(-1)**k*binom(a,k) for k in range(n+1)]

# Check the exact gamma integral of two polynomial parts after removing exp(-2r).
for d in (2,4):
    for j in (0,1,2):
        eta=F(d+j)-F(1,2)
        for n in (1,5,9):
            h=powers(eta,n)
            B=[h[n-i]/factorial(i) for i in range(n+1)]
            for a in (1,2,3):
                lhs=sum(B[i]*B[k]*F(factorial(i+k+a-1),factorial(a-1)*2**(i+k+a))
                        for i in range(n+1) for k in range(n+1))
                rhs=sum(h[n-i]*h[n-k]*F(comb(i+k,i)*comb(i+k+a-1,i+k),2**(i+k+a))
                        for i in range(n+1) for k in range(n+1))
                assert lhs==rhs>0
            # The same constant -log(2)h[n]^2 is dropped on both sides.
            lhs=sum(B[i]*B[k]*F(factorial(i+k-1),2**(i+k))
                    for i in range(n+1) for k in range(n+1) if i+k)
            rhs=sum(h[n-i]*h[n-k]*F(comb(i+k,i),(i+k)*2**(i+k))
                    for i in range(n+1) for k in range(n+1) if i+k)
            assert lhs==rhs
    print("E.642 exact gamma and logarithm identities, d =",d)

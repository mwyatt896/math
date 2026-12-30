"""Finite checks of DXX. Standard library only. No physical measure is simulated."""
from fractions import Fraction as Q
from math import comb, factorial
from functools import lru_cache


def normal(k, v):
    if k % 2:
        return Q(0)
    j = k // 2
    return v**j * Q(factorial(k), factorial(j) * 2**j)


def response_check(m, v, q, c, max_degree):
    # Y=m+X, X centered Gaussian of variance v, D=c*d/dX.
    # A(P)=tau P + DP, tau=m+(1-c/v)X, L=c-q.
    # Recursing Phi after removing i^n at frequency degree n.
    @lru_cache(None)
    def coefficient(n, k):
        if n < 0:
            return Q(0)
        if n == 0:
            return normal(k, v)
        total = m * coefficient(n - 1, k)
        total += (1 - c/v) * coefficient(n - 1, k + 1)
        if k:
            total += c * k * coefficient(n - 1, k - 1)
        total += (c - q) * coefficient(n - 2, k)
        return total / n
    for n in range(max_degree + 1):
        expected = sum(comb(n,k) * m**(n-k) * normal(k,v-q)
                       for k in range(0,n+1,2)) / factorial(n)
        assert coefficient(n, 0) == expected
    return max_degree + 1


def node_check(J):
    # Strip t^(d/2) from the common density factor. This tests all dimensions.
    t = [Q(1,4)+Q(j,2*J) for j in range(J+1)]
    w = [(-1)**j*comb(J,j)/(1-x) for j,x in enumerate(t)]
    count = 0
    # All polynomials in the ideal of (1-t) through degree J.
    for l in range(1, J+1):
        for k in range(J+1-l):
            assert sum(z*(1-x)**l*x**k for z,x in zip(w,t)) == 0
            count += 1
    # Next degree need not cancel.
    assert sum(z*(1-x)**(J+1) for z,x in zip(w,t)) != 0
    # Direct Gaussian derivative and variance test for an even dimension d=4.
    c = [z/x**2 for z,x in zip(w,t)]
    rates = [1/x - 1 for x in t]  # q*=1
    for k in range(1,J+1):
        assert sum(z*r**k/(1+r)**(2+k) for z,r in zip(c,rates)) == 0
        count += 1
    mean = sum(z/(1+r)**2 for z,r in zip(c,rates))
    second = sum(z*y/(1+r+s)**2 for z,r in zip(c,rates) for y,s in zip(c,rates))
    assert second > mean**2
    return count


if __name__ == '__main__':
    n = sum(response_check(m,v,q,c,16) for m in (Q(0),Q(3,7))
            for v in (Q(4,5),Q(8,3)) for q in (Q(3,4),Q(1),Q(5,2))
            for c in (Q(0),Q(3,5),v,q))
    k = sum(node_check(J) for J in range(1,17))
    print(f'DXX: {n} exact Gaussian recursion coefficients, {k} filter cancellations, '
          '16 first uncancelled terms and 16 positive variances.')

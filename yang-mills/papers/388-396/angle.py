"""Exact rational controls for the one-sided conditional variance recursion.

Run with Python 3.9+; no modules outside the standard library.  The controls
are reversible finite transfers. No tuned four-dimensional estimate is used.
"""
from fractions import Fraction as F
from itertools import product


def check(condition):
    if not condition:
        raise AssertionError("conditional variance control failed")


def model(epsilon, p):
    pi = [epsilon, 1-epsilon]

    def K(n, i, j):
        return (i == j)*p**n + (1-p**n)*pi[j]

    def eta(n, a, b, skip=1):
        # Squared conditional correlation X1, X_{1+skip} given X0=a,Xn=b.
        j = [[K(1,a,x)*K(skip,x,y)*K(n-1-skip,y,b)
              for y in range(2)] for x in range(2)]
        check(sum(map(sum, j)) == K(n,a,b))
        return ((j[0][0]*j[1][1]-j[1][0]*j[0][1])**2 /
                (sum(j[0])*sum(j[1])*sum(row[0] for row in j)*
                 sum(row[1] for row in j)))

    def ratio(n, a, b):
        # In a binary state space all f modulo constants are proportional.
        # Therefore the scalar variance-weighted and operator tests agree.
        def weight(c):
            return (K(2,0,c)*K(2,1,c)*K(n-3,c,b)/K(3,a,c))
        return sum(eta(3,a,c)*weight(c) for c in range(2))/(weight(0)+weight(1))

    def worst(fn, n):
        return max(fn(n,i,j) for i,j in product(range(2), repeat=2))

    return K, eta, ratio, worst


def main():
    p = F(1,10)
    K, eta, ratio, worst = model(F(1,1000), p)
    mass = K(1,0,0)**2/K(2,0,0)
    check(mass > F(926,1000) and eta(3,0,0) > F(834,1000)**2)
    check(mass > F(3,2)-F(834,1000))   # diagonal contribution rules out all q
    print(f"Rare control p=.1 eps=.001, squared angle {float(eta(3,0,0)):.9f}, "
          f"rare return mass {float(mass):.9f}")
    x = F(4,25)
    m = 6
    z = x/(1-x)
    check(worst(eta,m-1) < F(152,1000) < x)
    check(worst(ratio,m) < F(83,1000) < x*(1-x))
    print(f"startup {float(worst(eta,m-1)):.9f}, variance ratio "
          f"{float(worst(ratio,m)):.9f}, allowed {float(x*(1-x)):.9f}")
    # Freeze a,c to all rare at the two pins. At least one rare X3 among
    # d-1 unused factors makes the scalar maximum pay the large angle.
    prob = K(3,0,0)*K(m-3,0,0)/K(m,0,0)
    d = 128
    lower = eta(3,0,0)*(1-(1-prob)**(d-1))
    check(lower > F(1,4))
    print(f"Scalar price in {d} factors >= {float(lower):.9f}")
    for n in range(m, 23):
        check(worst(ratio,n) <= worst(ratio,m))
        check(worst(eta,n) * (1-worst(eta,n-1)) <= worst(ratio,n))
        check(worst(eta,n) <= x)
        for a,b in product(range(2),repeat=2):
            check(eta(n,a,b,n-2) <= z**(n-m+2))
        # On the ring H(X0)=1_{X0=rare} spans all readings modulo constants.
        if n >= 3*(m-2):
            Z = K(n,0,0)+K(n,1,1)
            var = K(n,0,0)*K(n,1,1)/Z**2
            residual = sum(K(1,i,0)*K(1,0,j)*K(1,i,1)*K(1,1,j)*K(n-2,j,i)
                           / K(2,i,j) for i,j in product(range(2), repeat=2))/Z
            delta = z**2  # arcs of at least 4
            check((1-2*x)*(1-(delta/(1-delta))**2)*var <= residual)
    print("Conditional recursion, endpoint decay, ring residual through N=22 passed.")
    # Sharp sign case of the recursion and the stationary rate.
    for p0 in (F(1,10), F(1,2), F(99,100)):
        _, sign, rsign, sup = model(F(1,2), p0)
        for n in range(4,15):
            check(sup(rsign,n) == p0**2/(1+p0**2)**2)
            check(sup(sign,n)*(1-sup(sign,n-1)) == sup(rsign,n))
    print("Symmetric binary transfers attain the recursion.")
    K, eta, ratio, worst = model(F(1,10**80),p)
    check(worst(eta,5) > F(9,10))
    check(worst(ratio,6) < F(91,1000))
    check(eta(30,0,0,28) > F(89,100)**2)
    print(f"Failure without startup, eps=1e-80, R6 {float(worst(ratio,6)):.9f}, "
          f"eta5^2 {float(worst(eta,5)):.9f}, endpoint corr^2 N=30 "
          f"{float(eta(30,0,0,28)):.9f}")


if __name__ == '__main__':
    main()

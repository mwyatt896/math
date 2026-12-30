"""Audit the compact trace, free quotient spacing and older precision proof."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import comb, prod

assert __debug__, "Use assertions."

# Normalize lambda_5 = 1. This enumerates all product-one representatives.
shifts = Counter()
for middle in product(range(6), repeat=4):
    exponents = (-sum(middle) % 6, *middle, 0)
    shifts[tuple((exponents[j] - exponents[j+1]) % 6 for j in (0,2,4))] += 1
order = sum(shifts.values())
assert order == 1296 and len(shifts) == 108 and set(shifts.values()) == {12}
assert all(sum(t) % 2 == 0 for t in shifts)
counts = Counter(t.count(0) for t in shifts)
assert [counts[j] for j in range(4)] == [62, 39, 6, 1]
primitive = Q(sum(counts[j]*a for j,a in enumerate((0,1,-4,21))),108) - Q(1,6)
assert primitive == Q(1,6)

# Ordered contractions, on the affine chart x_m=1.
def contract(indices, wedge, sign=1):
    wedge = list(wedge)
    for i in indices:
        sign *= (-1)**wedge.index(i)
        wedge.remove(i)
    return sign, wedge

def trace_sign(m):
    return (-1)**(m*(m-1)//2)

for m in range(6):
    sign, I = contract([m], range(6))
    a, U = contract(I[:3], I, sign)
    b, V = contract(I[2:], I, sign)
    d, W = contract([I[2]], I, sign)
    assert V + U == W and len(U)*len(V) % 2 == 0
    assert a*b == (-1)**m * d and (-1)**m * a*b*d == 1

# Plane, chart x_5=y_2=1. The period is -zeta^{-9}/6^3.
c, I = contract([5,0,2,4], range(6))
assert c == 1 and I == [1,3] and trace_sign(2) == -1
via_plane = -Q(1,6**6) / primitive
via_cup = -trace_sign(5)*Q(6,6**6)
assert via_plane == via_cup == -Q(1,6**5)

# Expand (c*d/dc+1)^5 in the basis c^j (d/dc)^j.
pf = [1]
for _ in range(5):
    out = [0]*(len(pf)+1)
    for j, coefficient in enumerate(pf):
        out[j] += (j+1)*coefficient
        out[j+1] += coefficient
    pf = out
assert pf == [1,31,90,65,15,1]
assert pf[-2]*Q(2,5) == 6
norm = 532**2 * via_cup / (1-Q(10,6)**6)
assert norm == Q(57,32)
print("Compact trace", via_cup, "transported square", norm)

# The interval proving the quotient spacing uses no numerical value of pi.
def weight(n):
    return 532*n*n + 126*n + 9

for n in range(3): # identities of quadratics
    assert 1 - Q(84*(6*n+1),10) + Q(532*(6*n+1)*(6*n+2),100) == Q(9,25)*weight(n)
    assert 4*weight(n)-weight(n+1) == 1596*(n-1)**2 + 2506*(n-1) + 279
assert Q(720*weight(1),10**6) < Q(1,2)
assert 4*Q(6,10)**6 < Q(1,5)
assert (1+Q(10,3)/8)**2 > 2
interval_lo = Q(18,125)*9*weight(0)
interval_hi = Q(18,125)*Q(100,9)*(weight(0)+Q(5,8))
N = 576 # independent hypothesis Pi Sigma = -N xi / (2 pi i)^2
step = Q(order,N)
hits = [j for j in range(1, 1 + int(interval_hi/step)) if interval_lo < j*step < interval_hi]
assert step == Q(9,4) and hits == [6]
period = step*hits[0]
assert period == Q(27,2) and period*Q(125,18) == Q(375,4)
assert N*period == 7776 and N*N*norm == 590976 and 6*N*N*norm == 3545856
print("Under the signed hypothesis, quotient intersection", hits[0], "full", N*period, "R", period)

# Upper degrees from the appendix, with no cancellation.
u, H, cubic, C1 = 1, 6*1+4*5, 12, 8
D1 = max(2*(u+2*cubic), u+4*cubic, 4*cubic)
L1 = max(2*(u+2*cubic), u+4*cubic)
J1 = 6*cubic+3*u
ell1, y1 = max(L1,u+D1), max(J1+1,2*u+2*C1+3*H)
ell2, y2 = max(21,19)+6*6, max(1+27,9+3+3*7)+6*8
assert (ell1,y1,ell2,y2) == (51,96,57,81)
p = 6+max(ell1,ell2)
w = 1 + p + 6 + max(y1,y2)
assert w == 166 and 9*(2*w)**2 == 992016
B = 2**4 * 9**2 * (6+w)**10
assert B < 10**26
kmax = 171*B*B//16

# Independent positive-series bounds. The fallback assumes proportionality only.
def b(m):
    return Q(1, m*m*comb(2*m,m))

M = 290
pi2_lo = 18*sum(b(m) for m in range(1,M+1))
pi2_hi = pi2_lo + 24*b(M+1)
assert 9 < pi2_lo < pi2_hi < Q(100,9)
a = Q(weight(0))
partial = Q(0)
for n in range(140):
    partial += a
    a *= Q(prod(range(6*n+1,6*n+7))*weight(n+1), 10**6*(n+1)**6*weight(n))
low = Q(18,125)*pi2_lo*partial
high = Q(18,125)*pi2_hi*(partial+Q(5,4)*a)
assert 1 < low < high
err = max(abs(z*z-Q(729,4)) for z in (low,high))
assert err < Q(1,10**150) < Q(1,16*kmax)
assert Q(1,10**150) < Q(1,64*(171*10**100//16))
print("Fallback: |n| <=",B,"and R^2 agrees with 729/4 within 10^-150.")

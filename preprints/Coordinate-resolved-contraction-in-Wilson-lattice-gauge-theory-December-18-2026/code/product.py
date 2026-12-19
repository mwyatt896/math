"""DCXLI. Exact checks of the Bernoulli comparison and constants."""
from fractions import Fraction as Q
from itertools import product

def matrix(p, s):
    return [[s * int(a == b) + (1-s) * (p if b else 1-p)
             for b in (0, 1)] for a in (0, 1)]

def bridge(P, x, z):
    B = [[P[x][a] * P[a][b] * P[b][z] for b in (0, 1)] for a in (0, 1)]
    det = B[0][0]*B[1][1] - B[0][1]*B[1][0]
    return det**2/(sum(B[0])*sum(B[1])*sum(row[0] for row in B)*sum(row[1] for row in B))

def diag(p, s):
    return s*(s+(1-s)*p)/((1+s)*(s*s+(1-s*s)*p))

bits = list(product((0, 1), repeat=2))
pairs = 0
for a, b in product(range(1, 10), range(1, 20)):
    p, s = Q(a, 20), Q(b, 20)
    P = matrix(p, s)
    R = [diag(1-p,s), diag(p,s)]
    assert 0 < R[0] < R[1] < 1
    for i, j in bits:
        assert bridge(P, i, j) == R[i]*R[j]
        pairs += 1
    assert 1-2*R[1] == (1-s)*(p-(1-p)*s*s)/((1+s)*(p+(1-p)*s*s))

P = matrix(Q(1,50), Q(3,20))
lo = [[Q(1738,1000),Q(1479,1000)], [Q(1479,1000),Q(963,1000)]]
hi = [[Q(1739,1000),Q(1480,1000)], [Q(1480,1000),Q(965,1000)]]
for i,j in bits:
    assert (1-hi[i][j]/2)**2 < bridge(P,i,j) < (1-lo[i][j]/2)**2
for x, y, v in product((0,1), repeat=3):
    w = [P[y][z]*P[z][v] for z in (0,1)]
    assert sum(w[z]/(lo[x][z]+2-Q(108,100)) for z in (0,1)) < sum(w)/2
q = P[1][0]**14
assert q == Q(833,1000)**14
assert (1-q)/Q(1967,1000)+q/Q(2482,1000) > Q(5002,10000)
print(f"DCXLI: {pairs} exact bridge identities, one-copy success and all-depth failure from 14 copies.")

"""DCXLIV. Rational certificates for all recursion depths."""
from fractions import Fraction as Q
from itertools import product
from math import isqrt, prod

D = (0, 1)
s, p = Q(27, 200), Q(1, 200)
P = [[s * (i == j) + (1-s) * (1-p, p)[j] for j in D] for i in D]
B = [[P[i][1]*P[1][j]/sum(P[i][a]*P[a][j] for a in D)
      for j in D] for i in D]
h = [B[i][1]-B[i][0] for i in D]
lo = [[Q('1.76197'), Q('1.41603')], [Q('1.41603'), Q('.56732')]]
hi = [[v+Q(1, 10**5) for v in row] for row in lo]
for i, j in product(D, repeat=2):
    # direct check via squared normalized determinant
    a,b,c,d=[P[i][u]*P[u][v]*P[v][j] for u,v in product(D,repeat=2)]
    assert (a*d-b*c)**2/((a+b)*(c+d)*(a+c)*(b+d)) == h[i]*h[j]
    assert (1-hi[i][j]/2)**2 < h[i]*h[j] < (1-lo[i][j]/2)**2

def ratio(x, y, v, z, f, bounds):
    path = (y,)+z+(v,)
    value = bounds[x][z[0]]
    for i, j in enumerate(z):
        b = B[path[i]][path[i+2]]
        flipped = z[:i]+(1-j,)+z[i+1:]
        value += 2*(b if j == 0 else 1-b)*(1-f[flipped]/f[z])
    return value

upper = dict(zip(product(D,repeat=3),[100,142,316,411,228,423,561,816]))
worst = max(ratio(1,1,1,z,upper,hi) for z in upper)
assert worst < Q('.987')
A = [Q(x,1000) for x in [2098,3159,2550,1360]]
C = [Q(x,1000) for x in [775,683,971]]
lower = {z: prod(a**i for a,i in zip(A,z))*
         prod(c**(i*j) for c,i,j in zip(C,z,z[1:]))
         for z in product(D, repeat=4)}

def minimum(x, y, v):
    """Two consecutive states per message, pair factors only."""
    c = [Q(1)] + C + [Q(1)]
    message = {(y,j): lo[x][j] for j in D}
    for i in range(4):
        next_message = {}
        for (a,j), prior in message.items():
            for k in (D if i<3 else (v,)):
                b = B[a][k]
                t = A[i]*c[i]**a*c[i+1]**k
                value = prior + 2*(1-(1-b+b*t)/t**j)
                if (j,k) not in next_message or next_message[j,k]>value:
                    next_message[j,k] = value
        message = next_message
    return min(message.values())

for x,y,v in product(D, repeat=3):
    val = minimum(x,y,v)
    assert val == min(ratio(x,y,v,z,lower,lo) for z in lower)
    assert val > Q('1.029')

paths = [(tuple(map(int,format(i,'06b'))),Q(w,10**4))
         for i,w in zip([16,21,40,42,48,52],[1706,554,2370,1648,1674,2048])]
assert sum(w for _,w in paths)==1

def dual(r, t):
    """Upper bound for the best worst-state ratio from singleton factors."""
    val = sum(w*hi[1][z[0]] for z,w in paths)
    for i in range(r):
        u, d = Q(0), Q(0)
        for z,weight in paths:
            a = z[i-1] if i else 1
            c = t[z[i]] if i==r-1 else z[i+1]
            b = (1-c)*B[a][0]+c*B[a][1]
            if z[i] == 0:
                u += weight*b
            else:
                d += weight*(1-b)
        root_lo = Q(isqrt(int(10**16*u*d)),10**8)
        assert root_lo**2 <= u*d < (root_lo+Q(1,10**8))**2
        val += 2*(u+d-2*root_lo)
    return val

for r, bound in enumerate(['.773','.856','.924','.966','.997'],1):
    assert dual(r, (1,1)) < Q(bound)
for j,k in product(D, repeat=2):
    assert dual(6,(j*P[0][1],k*P[1][1])) < Q('.997')
print('DCXLIV. Depth 3 fails, adjacent pairs pass at depth 4.')
print('DCXLIV. Nine rational dual bounds exclude singleton certificates at all depths.')

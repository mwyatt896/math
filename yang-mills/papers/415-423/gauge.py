"""CDXXI. Exact finite checks of the transfer and link comparisons.
Floating-point Bessel ratios below are diagnostics. No continuum inference.
"""
from fractions import Fraction as F
from itertools import combinations, product
from scipy.special import ive

if not __debug__:
    raise RuntimeError("Enable assertions")

# Two adjacent Z/2 squares. The unobserved temporal edge signs determine
# the change of each spatial holonomy by their product around that square.
# t=1/2, sigma=1/4 and beta=2 log 3 give rational plaquette factors.
q, a, r, s = F(1,81), F(1,3), F(1,9), F(1,729)
C = (1+a)/(1+s)
conv = ((1+q*a)/(1+a), (q+a)/(1+a))
assert conv[0] >= 1/C and conv[1] >= r/C
assert 0 <= conv[0]-conv[1] <= 1-q
assert conv[0]+conv[1] == 1+q
I = range(4)
cycles = (15, 120)  # share exactly one edge
def layer(mask, replacement):
    masses = [F(0)]*4
    for z in range(128):
        change = sum((((z & face).bit_count() % 2) << j)
                     for j, face in enumerate(cycles))
        w = q**((z & ~mask).bit_count())
        nhit = (z & mask).bit_count()
        w *= replacement[1]**nhit * replacement[0]**(mask.bit_count()-nhit)
        masses[change] += w
    return [[masses[x ^ y]*q**y.bit_count() for y in I] for x in I]
def trace(mats):
    # Three layers, all end slices summed on the ring
    A,B,D = mats
    return sum(A[i][j]*B[j][k]*D[k][i] for i,j,k in product(I,repeat=3))
old = trace([layer(0,conv)] * 3)
for mask in range(0,128,7):
    masks = [mask, (13*mask+31)%128, (5*mask+25)%128]
    n = sum(m.bit_count() for m in masks)
    wide = trace([layer(m,conv) for m in masks])
    soft = trace([layer(m,(F(1),r)) for m in masks])
    assert old < soft <= C**n * wide <= C**n * old
print("19 exact inhomogeneous transfer comparisons on adjacent Z/2 squares")

# A cyclic fourth-root subgroup, unitary trace in dimension one.
# Quarter-turn action V=1. u=1/4 and beta=log 3.
V = [0,1,2,1]
for staples in product(range(4),repeat=6):
    W = [F(1,3)**sum(V[(g+h)%4] for h in staples) for g in range(4)]
    good = (-staples[0])%4
    assert (W[(good+1)%4]+W[(good-1)%4])/2 >= F(1,3)**6*W[good]
    assert sum(W)-W[good] >= F(1,3)**6*W[good]
print("4096 exact six-staple rotations at a single link")

# Count neighbors by shared links, including period three.
for m in (3,4,5):
    def shift(x,i):
        return tuple((v+(j==i))%m for j,v in enumerate(x))
    incid = {}
    faces = []
    for x in product(range(m),repeat=4):
        for i,j in combinations(range(4),2):
            fac = ((x,i), (shift(x,i),j), (shift(x,j),i), (x,j))
            for edge in fac:
                incid.setdefault(edge,set()).add(len(faces))
            faces.append(fac)
    assert all(len(S)==6 for S in incid.values())
    assert all(len(set().union(*(incid[e] for e in P)))==21 for P in faces)
print("Four-dimensional face adjacency checked at periods 3, 4, 5")

count = 0
for b,t in product((0.25,1,5,20,100,500),(.125,.5,.75)):
    for n in range(1,41):
        x,y = 2*ive(n,b)/b, 2*ive(n,b*(1-t))/(b*(1-t))
        assert x > 0 and y > 0 and y/x <= (1-t)**(-1.5) * (1+1e-11)
        count += 1
print("%d fundamental SU(2) action Fourier ratio diagnostics" % count)

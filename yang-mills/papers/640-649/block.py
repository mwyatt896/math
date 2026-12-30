"""DCXLVI. Rational checks for the two parameter choices and matrix tests of the sweep."""
from fractions import Fraction as Q
from itertools import product
from math import factorial
import numpy as np


def exp_upper(x, degree=16):
    # Tail uses geometric majorization from the first omitted term.
    assert 0 <= x < degree + 2 and isinstance(x, Q)
    s = sum(x**k / factorial(k) for k in range(degree + 1))
    return s + x**(degree + 1) / factorial(degree + 1) / (1 - x / (degree + 2))


def check_energy(delta, C, target):
    t = exp_upper(target)
    assert delta > ((t - 1/t) * C / 2)**2


# Wilson row
m, rho = Q(1, 2000), Q(".465")
assert exp_upper(1 + 8*m) < (1+rho)/(1-rho)
z = 48*m
assert 1-2*rho-z == Q(".046") and 2*rho+z == Q(".954")
check_energy(1-2*rho-z, 2*rho+z, Q(".2"))

# Re-establish the free two-state pair and depth-one inputs by exact arithmetic.
p, s = Q(1, 50), Q(3, 20)
R = range(2)
P = [[s*(i==j)+(1-s)*[1-p,p][j] for j in R] for i in R]
lo = [[Q("1.738"), Q("1.479")], [Q("1.479"), Q(".963")]]
for x, y in product(R, repeat=2):
    a,b,c,d = [P[x][i]*P[i][j]*P[j][y] for i,j in product(R, repeat=2)]
    corr2 = (a*d-b*c)**2/((a+b)*(c+d)*(a+c)*(b+d))
    assert corr2 < (1-lo[x][y]/2)**2
    if x == y == 1:
        assert corr2 > (1-Q(".965")/2)**2
    for v in R:
        w = [P[y][j]*P[j][v] for j in R]
        assert sum(w[i]/(lo[x][i]+2-Q("1.08")) for i in R) < sum(w)/2
        if y == 1:
            assert w[1]/sum(w) >= Q(".167")/Q("1.15")
z = Q(".005")
delta = Q("1.08")/exp_upper(6*z)-1-z
assert delta > Q(".042")
check_energy(delta, 2+z, Q(".1"))
assert Q(".965") * exp_upper(4*z) < Q(".985")
assert Q(".167")/Q("1.15")/exp_upper(2*z) > Q(".14")
assert Q(".985") + Q("1.015")*Q(".86")**30 < 1
print("DCXLVI rational Wilson and tilted binary bounds, including d >= 30 obstruction.")


# A 256-state ring test in square-root density coordinates. These short
# rings check the projection algebra independently of any long-ring limits.
def matrix_check(M, n, columns):
    N = n*M
    X = np.array(list(product(R, repeat=N*columns))).reshape(-1,columns,N)
    w = np.prod(np.array(P,float)[X,np.roll(X,-1,axis=2)],axis=(1,2))
    if columns == 2:  # One horizontal edge.
        w *= np.exp(.005*(X[:,0,:] == X[:,1,:]).sum(axis=1))
    v = np.sqrt(w/w.sum())
    I = np.eye(len(v))
    def projection(kept):
        labels = X[:,kept] @ (2**np.arange(kept.sum()))
        block = np.equal.outer(labels,labels).astype(float)
        return block*np.outer(v,v)/(block @ (v*v))[:,None]
    projections = []
    parity = []
    for b in R:
        mask = np.zeros((columns,N),bool)
        mask[:,b*n::2*n] = True
        parity.append(projection(mask))
        for i in range(b,M,2):
            for e in range(columns):
                kept = np.ones((columns,N),bool)
                kept[e,(i*n+np.arange(1-n,n))%N] = False
                projections.append(projection(kept))
    H = sum(I-B for B in projections)
    gap = np.linalg.eigvalsh(H)[1]
    assert gap > 0
    angles = np.zeros((len(projections),len(projections)))
    sweep = I
    for i,B in enumerate(projections):
        sweep = B @ sweep
        for j in range(i):
            c = np.linalg.svd(B@projections[j], compute_uv=False)
            angles[i,j] = angles[j,i] = max(c[c < 1-1e-10],default=0.)
    C = max(angles.sum(axis=1))
    assert np.linalg.eigvalsh(C*C*(I-sweep.T@sweep)-sweep.T@H@sweep)[0] > -1e-9
    assert np.max(abs(parity[0]@(sweep-I)@parity[1])) < 1e-9
    corr = np.linalg.norm(parity[0]@parity[1]-np.outer(v,v),ord=2)
    assert corr <= C/np.sqrt(C*C+gap) + 1e-9


for args in [(4,1,2),(4,2,1),(8,1,1)]:
    matrix_check(*args)
print("DCXLVI three finite sweep checks at 256 states, with overlap and interaction tests.")

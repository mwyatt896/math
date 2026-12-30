"""Independent integer and finite-sum checks of XXV, DXCVII."""
from itertools import product, permutations
from math import factorial, prod, sin, cos, pi, exp, sinh, cosh
from cmath import exp as cexp

axes = range(4)
vertices = list(product(range(2), repeat=4))
edges = [(i, v) for i in axes for v in vertices if v[i] == 0]
edge_id = {e: k for k, e in enumerate(edges)}
planes = [(0, 3), (1, 2), (1, 3), (2, 0), (2, 3), (0, 1)]
cyclic = [(planes[i], planes[i+1]) for i in range(0, 6, 2)]


def traverse(start, order):
    v = list(start)
    for i in order:
        sign = 1 - 2*v[i]
        v[i] = 0
        yield edge_id[i, tuple(v)], sign
        v[i] = (sign+1)//2


def paths(v, w):
    steps = [i for i in axes if v[i] != w[i]]
    H = [0]*32   # 24 times the mean
    for order in permutations(steps):
        for e, sign in traverse(v, order):
            H[e] += sign*(24//factorial(len(steps)))
    return [(e, a) for e, a in enumerate(H) if a]


def shape_check():
    H = {(v, w): paths(v, w) for v in vertices for w in vertices}
    T = [[0]*32 for _ in edges]
    for t in product(range(3), repeat=4):
        def weight(v, skip):
            return prod((t[i] if v[i] else 2-t[i]) for i in axes if i not in skip)
        p = {v: weight(v, ()) for v in vertices}  # denominator 16
        d = {v: [(2*v[i]-1)*weight(v, (i,)) for i in axes] for v in vertices}  # 8
        A = [[0]*32 for _ in axes]
        F = {ij: [0]*32 for ij in planes}
        for (v, w), Hvw in H.items():
            for i in axes:
                n = p[v]*d[w][i]
                if n:
                    for e, a in Hvw:
                        A[i][e] += n*a
            for i, j in planes:
                n = d[v][i]*d[w][j] - d[v][j]*d[w][i]
                if n:
                    for e, a in Hvw:
                        F[i, j][e] += n*a
        for i in axes:
            for e, (j, v) in enumerate(edges):
                assert A[i][e] == (i == j)*weight(v, (i,))*(16*8*24//8)
        for i, j in planes:
            f = [0]*32
            for v in vertices:
                if v[i] == v[j] == 0:
                    for e, sign in traverse(v, (i, j, i, j)):
                        f[e] += sign*weight(v, (i, j))*(8*8*24//4)
            assert f == F[i, j]
        # Tensor Simpson rule. The verified F entries are multilinear.
        mult = prod((1, 4, 1)[x] for x in t)
        for ij, kl in cyclic:
            for a, x in enumerate(F[ij]):
                if x:
                    for b, y in enumerate(F[kl]):
                        T[a][b] += mult*x*y
    V = [[0]*32 for _ in edges]
    for v in vertices:
        sign = (-1)**sum(v)
        for ij, kl in cyclic:
            for a, x in traverse(v, ij+ij):
                for b, y in traverse(v, kl+kl):
                    V[a][b] += sign*x*y
    assert T == [[x * ((8*8*24)**2*6**4//16) for x in row] for row in V]
    print("DXCVII exact checks passed. 256 path averages, 81 interpolation nodes, "
          "10368 connection and 15552 curvature coefficients, 1024 ordered charge coefficients.")


def wave_check():
    # Direct face sums, including the half-cell shifts, with no Fourier factorization.
    def sheet(h, ij, k):
        steps = [range(h) if i in ij else (0, h) for i in axes]
        return sum(cexp(1j*sum(k[i]*(x[i]+.5*(i in ij)) for i in axes))
                   for x in product(*steps))/(4*h*h)
    maxerr = 0
    count = 0
    for h in (1, 2, 3, 5, 8):
        k = (.17, -.31, .63, .21j)
        for m in ((0, 0, 0), (1, -1, 2), (0, 0, 1)):
            l = tuple(2*pi*m[i]/h - k[i] for i in range(3)) + (.29j,)
            def s(z):
                return sin(h*z)/(2*h*sin(z/2))
            for (a, _), (j, r) in cyclic:
                for u, v in ((k, l), (l, k)):
                    w, y = u[3].imag, v[3].imag
                    rad = exp(-h*(w+y)/2)*sinh(h*w/2)*cosh(h*y/2)/(h*sinh(w/2))
                    err = abs(sheet(h, (a, 3), u)*sheet(h, (j, r), v)
                              - s(u[a])*s(v[j])*s(v[r])*rad)
                    maxerr = max(maxerr, err)
                    count += 1
            if m == (0, 0, 0):
                l = l[:3] + (k[3],)
                ratio = sum(exp(-2*r*.21) for r in range(h))/h
                ratio *= prod(sin(h*z)/(h*sin(z)) for z in k[:3])
                for ij, kl in cyclic:
                    err = abs(sheet(h, ij, k)*sheet(h, kl, l)
                              - ratio*sheet(1, ij, k)*sheet(1, kl, l))
                    maxerr = max(maxerr, err)
                    count += 1
    assert maxerr < 1e-12
    print(f"DXCVII wave checks passed. {count} direct mixed coefficients, error below 1e-12.")


if __name__ == "__main__":
    shape_check()
    wave_check()

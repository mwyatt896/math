"""DXCVIII. Tests for ordinary Gaussian color pairings and cutoff supports.

The first calculation uses a discrete law matching moments through degree four.
The second is a numerical check of an operator identity on a small periodic
lattice. Neither calculation certifies the Wilson estimates.
"""
from itertools import combinations, product
from math import prod
import numpy as np


def color_test():
    # Independent coordinates with weights 1,4,1 at -1,0,1 have variance
    # 1/3 and fourth moment 1/3. Keep integer arithmetic until comparison.
    rows = ((2, 1, -1), (1, -1, 3), (1, 2, 1), (3, 0, 2))
    pairs = list(product(range(2), repeat=2))
    names = [(0, 1, 2, 3), (0, 0, 2, 3), (0, 1, 2, 2), (0, 0, 2, 2)]
    total = 0
    for i, j, k, l in names:
        left = [0]*4
        right = [0]*4
        mixed = [[0]*4 for _ in pairs]
        mass = 0
        for a in product((-1, 0, 1), repeat=6):
            weight = prod(4 if x == 0 else 1 for x in a)
            mass += weight
            X = [[sum(v*w for v, w in zip(row, a[3*c:3*c+3]))
                  for c in range(2)] for row in rows]
            Y = [X[i][u]*X[j][v] for u, v in pairs]
            Z = [X[k][u]*X[l][v] for u, v in pairs]
            for t, y in enumerate(Y):
                left[t] += y*weight
                right[t] += Z[t]*weight
                for s, z in enumerate(Z):
                    mixed[t][s] += weight*y*z

        def dot(q, r):
            return sum(u*v for u, v in zip(rows[q], rows[r]))
        for t, (u, v) in enumerate(pairs):
            for s, (x, y) in enumerate(pairs):
                target = ((u == x and v == y)*dot(i, k)*dot(j, l)
                          +(u == y and v == x)*dot(i, l)*dot(j, k))
                assert 9*(mass*mixed[t][s]-left[t]*right[s]) == mass**2*target
                total += 1
    return total


def support_test():
    # On an even four-torus P(k)=d(k)d(k)^*/Delta(k), zero at k=0.
    # Perturb delta sources by Delta times arbitrary disjoint local arrays.
    N = 12
    shape = (N,)*4
    coords = np.moveaxis(np.indices(shape), 0, -1)
    xi = np.exp((2j*np.pi/N)*coords)-1
    lap = np.sum(abs(xi)**2, axis=-1)
    inv = np.divide(1., lap, out=np.zeros_like(lap), where=lap > 0)
    planes = tuple(combinations(range(4), 2))
    d = np.zeros(shape+(6, 4), dtype=np.complex128)
    for a, (i, j) in enumerate(planes):
        d[..., a, j] = xi[..., i]
        d[..., a, i] = -xi[..., j]
    proj = (d @ d.conj().swapaxes(-1, -2))*inv[..., None, None]
    assert np.max(abs(proj @ proj - proj)) < 1e-12

    def field(origin, seed):
        rng = np.random.default_rng(seed)
        src = np.zeros(shape)
        src[origin] = 1
        local = np.zeros(shape)
        local[tuple(slice(i-1, i+2) for i in origin)] = rng.normal(size=(3,)*4)/20
        return np.fft.fftn(src), np.fft.fftn(src)-lap*np.fft.fftn(local)

    def pair(L, R):
        return np.einsum('...,...ij,...->ij', L.conj(), proj, R, optimize=True)/N**4
    discrepancy = []
    for v in [(7,2,2,2), (7,3,2,2), (6,7,2,2), (7,6,7,4)]:
        s, a = field((2,2,2,2), 31)
        t, b = field(v, 44)
        assert np.max(abs(pair(s,t))) > 1e-8
        discrepancy.extend(abs(pair(s,t)-pair(a,b)).ravel())
    # Positive control. For overlapping supports cancellation need not hold.
    assert np.max(abs(pair(s,s) - pair(a,a))) > 1e-4
    assert max(discrepancy) < 1e-12
    return len(discrepancy)


if __name__ == '__main__':
    print(f'DXCVIII: {color_test()} exact centered color contractions, '
          f'{support_test()} numerical disjoint cutoff pairings at tolerance 1e-12, '
          'overlap control passed.')

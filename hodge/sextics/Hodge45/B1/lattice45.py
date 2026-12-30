"""Run normally with Python 3.8+ to verify the integer arithmetic in Lattice45.md."""
from fractions import Fraction as F
from math import comb, gcd
from functools import reduce


def det(A):
    if not A:
        return 1
    return sum((-1)**i * x * det([row[:i]+row[i+1:] for row in A[1:]])
               for i, x in enumerate(A[0]))


def transpose(A):
    return list(map(list, zip(*A)))


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def apply(A, v):
    return [dot(row, v) for row in A]


def product(A, B):
    return [[dot(row, col) for col in transpose(B)] for row in A]


def main():
    coeff = [0]*6
    for j in range(7):
        coeff[j % 6] += (-1)**j * comb(6, j)
    assert coeff == [2, -6, 15, -20, 15, -6]
    assert F(sum((-1)**i * n for i, n in enumerate(coeff)), 6**5)*486 == 4
    M = [[coeff[(i-j) % 6] for j in range(5)] for i in range(5)]
    assert det(M) == 7776
    A = [[795,1248,891,-96,-453],
         [1248,2496,2592,1248,-96],
         [891,2592,3483,2592,891],
         [-96,1248,2592,2496,1248],
         [-453,-96,891,1248,795]]
    assert product(M, A) == [[2592*(i == j) for j in range(5)] for i in range(5)]
    assert [A[i][i] % 2 for i in range(5)] == [1,0,1,0,1]
    B = [[2,0,-1,0,-1],[0,1,0,0,0],[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,1]]
    raw = product(transpose(B), product(A,B))
    assert all(x % 12 == 0 for row in raw for x in row)
    K = [[x//2 for x in row] for row in raw]
    assert det(K) == 2**17 * 3**15
    assert K == [[1590,1248,96,-96,-1248],[1248,1248,672,624,-672],
                 [96,672,1248,1344,624],[-96,624,1344,1248,672],
                 [-1248,-672,624,672,1248]]
    assert [r for r in range(6) if (6 * 795//2 + r*r) % 6 == 0] == [3]
    print("det M =", det(M), "det K =", det(K))
    for name, v, q, norm in [
            ("beta", [3,-2,2,-2,2], [2,-2,2,-2,2], 486),
            ("candidate", [443,-546,546,-280,60], [280,-546,546,-280,60], 174150)]:
        Kv = apply(K, v)
        assert apply(B, v) == q
        assert reduce(gcd, v) == 1 and reduce(gcd, Kv) == 162
        assert dot(v, Kv) == norm
        assert [x % 2 for x in v] == [1,0,0,0,0] and (norm//162) % 2 == 1
        print(name, "q =", q + [-sum(q)], "Kv =", Kv, "norm =", norm,
              "pairing with projected generator =", norm//162)
    assert 3*240**2 < 174150 < 2*296**2
    assert 280*295 == 82600 < 10**40
    assert 26*280+13*(-546)-3*60 == 2
    assert [x for x in range(241,296) if x % 140 == 0] == [280]
    print("All arithmetic checks passed. H650 enclosure is a separate input.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable assertions.")
    main()

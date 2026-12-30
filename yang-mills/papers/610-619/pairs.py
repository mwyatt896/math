"""Finite diagnostics for DCXVII.B (C6)-(C8). Run with assertions enabled."""
from itertools import combinations, product
import numpy as np


def check_pairs():
    # Columns are binary lift indices. Reversing lexicographic order
    # complements the three bits. Rows are relative classes.
    Q = np.array(list(product([0, 1], repeat=3)))
    C = (-1) ** (Q @ Q.T)
    assert np.array_equal(Q[::-1], 1-Q)
    assert np.array_equal(C @ C.T, 8*np.eye(8))
    v = np.pi*np.array([.94, .897, 1.09])
    lifts = v[None, :] - 2*np.pi*Q
    r = np.linalg.norm(lifts, axis=1)
    assert max(r) < 1.95*np.pi
    # At this point all eight diagonal rows are active at a = 1.95 pi.
    f = -np.expm1(-r) / r
    g = (1+np.exp(-r)) / 2
    h = r*f/g
    S = np.prod(np.sinc(lifts / (2*np.pi)), axis=1)
    F = 1 / f / g / S
    assert np.allclose(F, r/S * (1/h + 1 + h/4), atol=1.e-11, rtol=0)

    A = (C*h)[:, :4]+(C*h)[:, ::-1][:, :4]
    Z = C @ F
    smallest = np.inf
    count = 0
    for q in combinations(range(8), 5):
        q = np.array(q)
        for signs in product([-1, 1], repeat=5):
            mat = np.column_stack((A[q], Z[q]*signs))
            smallest = min(smallest, np.linalg.svd(mat, compute_uv=False)[-1])
            count += 1
    assert count == 1792
    assert smallest > 1.e-6

    U = h*(F+F[::-1])/(h+h[::-1])
    even = Q.sum(1) % 2 == 0
    residual = np.max(np.abs((C @ (U-F))[even]))
    triple = np.max(np.abs(f*g[::-1]*U[::-1]/r[::-1] - f[::-1]*g*U/r))
    assert residual < 1.e-11 and triple < 1.e-11
    pairs = (Z[None, :] + (1-2*(Q.sum(1) % 2))[:, None]*(C@U)[None, :])/64
    assert np.sum(np.abs(pairs) > 1.e-10) == 48
    assert np.max(np.abs(pairs[~even][:, even])) < 1.e-11
    print("DCXVII.B four-column span checks", count,
          "minimum augmented singular value %.6g" % smallest)
    print("DCXVII.B 48 pairs, cancellation and triple residuals below 1e-11")


if __name__ == "__main__":
    check_pairs()


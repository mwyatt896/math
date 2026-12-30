"""Finite algebra checks for shifted reflections and strip fillings.

Run with python3 -B reflection.py. These tests do not evaluate a Wilson
integral or establish its moment bounds. Axis 3 is the time direction.
"""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import accumulate, product

import numpy as np


def move(x, j, n):
    return x[:j] + (x[j] + n,) + x[j + 1:]


def mirror(x, j, plane):
    """Reflect a vertex in a vertex plane."""
    return move(x, j, 2 * (plane - x[j]))


def mirror_face(x, j, plane):
    # A positive j-step is based one site below the reflected vertex.
    return move(mirror(x, j, plane), j, -1)


def odd_split():
    count = 0
    for length, j, side in product((1, 2, 3, 5, 11, 32), range(3), (-1, 1)):
        for a in range(2 * length + 1):
            base = (-3, 0, 2, -5)
            x = move(base, j, (a if side > 0 else -a - 1) - base[j])
            y = move(x, j, side * length)
            t = Fraction(side * (2 * x[j] + 1), 2 * length)
            first = {x: (1 + t)**2, y: -t * (1 + t)}
            second = {x: 1 - first[x], y: -first[y]}
            assert first[x] + second[x] == 1
            assert first[y] + second[y] == 0
            for plane, piece in ((0, first), (-side * length, second)):
                odd = dict(piece)
                for z, weight in piece.items():
                    assert side * (2 * z[j] + 1 - 2 * plane) > 0
                    reflected = mirror_face(z, j, plane)
                    assert reflected not in odd
                    odd[reflected] = -weight
                assert sum(odd.values()) == 0
                for d in range(4):
                    assert sum(w * z[d] for z, w in odd.items()) == 0
                count += 1
    print("Exact odd extensions with zero mass and four zero first moments", count)


rng = np.random.default_rng(504021)


@lru_cache(None)
def link(x, j):
    """One random SU(2) matrix per positive lattice link."""
    q = rng.normal(size=4)
    a, b, c, d = q / np.linalg.norm(q)
    return np.array([[a + 1j*b, c + 1j*d], [-c + 1j*d, a - 1j*b]])


def transport(x, steps, reflect=None):
    u = np.eye(2, dtype=complex)
    for axis, sign in steps:
        y = move(x, axis, sign)
        # Pull the whole directed edge back, including its two endpoints.
        left, right = (x, y) if reflect is None else (reflect(x), reflect(y))
        if left[axis] < right[axis]:
            u = u @ link(left, axis)
        else:
            u = u @ link(right, axis).conj().T
        x = y
    return u


def path(root, x, order):
    for axis in order:
        delta = x[axis] - root[axis]
        for _ in range(abs(delta)):
            yield axis, (1 if delta > 0 else -1)


def based_face(root, x, order, axes, reflect=None):
    i, j = axes
    p = transport(root, path(root, x, order), reflect)
    face = transport(x, ((i, 1), (j, 1), (i, -1), (j, -1)), reflect)
    return p @ face @ p.conj().T


def su2_log(u):
    skew = (u - u.conj().T) / 2
    sine = np.linalg.norm(skew) / np.sqrt(2)
    assert sine > 1e-9
    return skew * (np.arctan2(sine, u.trace().real / 2) / sine)


def reflected_paths():
    count = temporal = 0
    wrong_order_detected = False
    for j, i in product(range(3), range(4)):
        if i == j:
            continue
        others = tuple(d for d in range(4) if d != j)
        for side, length, offset in product((-1, 1), (1, 4), (0, 1, 3)):
            base = (-2, 3, -1, -4)
            x = move(base, j, (offset if side > 0 else -offset-1) - base[j])
            for plane in (0, -side * length):
                root = move((0, 0, 0, 0), j, plane)
                def reflect(z):
                    return mirror(z, j, plane)
                for z, axes, order in product(
                        (x, move(x, j, side * length)),
                        ((i, j), (j, i)), (others + (j,), others[::-1] + (j,))):
                    other = mirror_face(z, j, plane)
                    left = based_face(root, z, order, axes, reflect)
                    right = based_face(root, other, order, axes)
                    assert np.linalg.norm(left - right.conj().T) < 2e-12
                    assert np.linalg.norm(su2_log(left) + su2_log(right)) < 2e-11
                    count += 1
                    temporal += int(i == 3)
                    # Negative control on a shifted temporal face. A path
                    # ending in the wrong direction generally leaves a rotation.
                    if plane and i == 3 and not wrong_order_detected:
                        wrong = (j,) + others
                        a = based_face(root, z, wrong, axes, reflect)
                        b = based_face(root, other, wrong, axes)
                        wrong_order_detected = np.linalg.norm(a - b.conj().T) > 0.1
    assert wrong_order_detected
    print("Reflected SU(2) based faces and logarithms", count, "including temporal", temporal)


def strip_fillings():
    count = chords = total_area = 0
    zero = (0,) * 4
    for k, h in ((1, 1), (2, 3), (4, 2)):
        cuts = [tuple(accumulate((h + (q + j) % (h + 1) for q in range(k)),
                                 initial=0)) for j in range(4)]
        for order in ((0, 1, 2, 3), (3, 1, 0, 2)):
            for v in product(range(k + 1), repeat=4):
                x = tuple(cuts[d][v[d]] for d in range(4))
                for rank, j in enumerate(order):
                    if v[j] == k:
                        continue
                    m = cuts[j][v[j]+1] - x[j]
                    y = move(x, j, m)
                    current = Counter()
                    for target, sign in ((x, 1), (y, -1)):
                        z = zero
                        for axis, step in path(zero, target, order):
                            assert step == 1
                            current[z, axis] += sign
                            z = move(z, axis, 1)
                        assert z == target
                    for a in range(m):
                        current[move(x, j, a), j] += 1

                    later = order[rank+1:]
                    p = tuple(0 if d in later else x[d] for d in range(4))
                    boundary, faces = Counter(), set()
                    for d in later:
                        for _ in range(x[d]):
                            for a in range(m):
                                z = move(p, j, a)
                                faces.add((z, d, j))
                                boundary[z, d] += 1
                                boundary[move(z, d, 1), j] += 1
                                boundary[move(z, j, 1), d] -= 1
                                boundary[z, j] -= 1
                            p = move(p, d, 1)
                    assert p == x
                    assert len(faces) == m * sum(x[d] for d in later) <= 12 * k * h**2
                    assert all(boundary[e] == current[e] for e in boundary.keys() | current.keys())
                    count += 1
                    chords += int(bool(faces))
                    total_area += len(faces)
    print("Strip boundaries", count, "including chords", chords, "total fine area", total_area)


if __name__ == "__main__":
    odd_split()
    reflected_paths()
    strip_fillings()

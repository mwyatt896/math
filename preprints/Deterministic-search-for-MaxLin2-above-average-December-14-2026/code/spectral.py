"""A four-bit MaxLin2 instance, its spectrum and two quotient maps.

Python 3.10+ with no dependencies. An integer represents a binary vector.
A positive coefficient rewards even parity, a negative one odd parity.
The absolute coefficient is the weight. Total weight is 10, so k = 2
above average asks for satisfied weight at least 7, or score at least 4.
"""


def dot(a, b):
    return (a & b).bit_count() % 2


def character(x, v):
    return 1 - 2 * dot(x, v)


def spectrum(weights, vertices):
    """Check each character against the matrix A[v,w] = weights[v XOR w]."""
    values = []
    for x in vertices:
        score = sum(c * character(x, s) for s, c in weights.items())
        for v in vertices:
            applied = sum(weights.get(v ^ w, 0) * character(x, w) for w in vertices)
            assert applied == score * character(x, v)
        values.append(score)
    return values


def main():
    # The first two parities together contradict the third.
    weights = {0b0011: 3, 0b0101: -2, 0b0110: 1, 0b1001: -2, 0b1110: 2}
    threshold = 4
    scores = spectrum(weights, range(16))
    assert max(scores) == 8
    print("Full matrix (16 vertices), largest eigenvalue:", max(scores))

    # The principal submatrix on U = span(0011, 0101) has a character
    # eigenvector of eigenvalue 4. Its eigenvalue equals a conditional mean.
    U = (0, 3, 5, 6)
    x_star = scores.index(max(scores))
    fiber = [x for x in range(16) if all(dot(x ^ x_star, u) == 0 for u in U)]
    witness = sum(weights.get(u, 0) * character(x_star, u) for u in U)
    assert witness == threshold
    assert sum(scores[x] for x in fiber) == witness * len(fiber)
    for v in U:
        applied = sum(weights.get(v ^ w, 0) * character(x_star, w) for w in U)
        assert applied == witness * character(x_star, v)
    print("Subgroup (4 vertices), certified eigenvalue:", witness)

    # Both maps are injective on U. The first merges the two outside masks
    # with each other. The second merges each with a mask inside U.
    for label, rows, expected in [("Separating", (3, 5, 8), 4), ("Colliding", (4, 10), 2)]:
        def project(s):
            return sum(dot(row, s) << i for i, row in enumerate(rows))

        image = {project(u) for u in U}
        assert len(image) == len(U)
        quotient = {}
        for s, c in weights.items():
            t = project(s)
            quotient[t] = quotient.get(t, 0) + c
        preserved = all(quotient.get(project(u), 0) == weights.get(u, 0) for u in U)
        assert preserved == (label == "Separating")

        values = spectrum(quotient, range(1 << len(rows)))
        for y, value in enumerate(values):
            # Lift y to x = P^T y. Every quotient score is attainable.
            x = 0
            for i, row in enumerate(rows):
                if (y >> i) & 1:
                    x ^= row
            assert scores[x] == value
        assert max(values) == expected
        print(f"{label} map ({len(values)} vertices), largest eigenvalue: {max(values)}")


if __name__ == "__main__":
    main()

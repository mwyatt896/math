"""Exact three-bit random access experiment from the bounded-storage note.

Only the sample index can influence the early hint. The stream is independent
and uniform. The observer can inspect the whole stream but retain just one
additional bit, chosen after seeing the hint. No external dependencies.
"""

from fractions import Fraction
from itertools import product

WORDS = tuple(product((0, 1), repeat=3))


def decoder_hits(encoding):
    """Numbers of correct guesses among the eight words, for each query.

    For each retained bit and index, the decoder chooses the more frequent
    answer in that bucket. This optimizes over all 64 deterministic decoders.
    """
    buckets = [[x for x, tag in zip(WORDS, encoding) if tag == z] for z in (0, 1)]
    return tuple(
        sum(max(sum(x[i] == b for x in group) for b in (0, 1)) for group in buckets)
        for i in range(3)
    )


HITS = tuple(decoder_hits(e) for e in product((0, 1), repeat=len(WORDS)))


def score(hits, weights):
    return sum(h * w for h, w in zip(hits, weights))


def best(weights):
    """Maximize the weighted number of hits before normalizing."""
    return max(score(hits, weights) for hits in HITS)


def with_hints(*rows):
    """Each row contains joint integer weights for one hint and indices 1, 2, 3."""
    return Fraction(sum(best(row) for row in rows), 8 * sum(map(sum, rows)))


def main():
    # No hint, or a partition of the three equiprobable queries.
    uniform = (1, 1, 1)
    copy = decoder_hits([x[0] for x in WORDS])
    majority = decoder_hits([int(sum(x) >= 2) for x in WORDS])
    assert copy == (8, 4, 4)
    assert majority == (6, 6, 6)
    results = (
        Fraction(score(copy, uniform), 24),
        with_hints(uniform),
        with_hints((1, 0, 0), (0, 1, 1)),
        with_hints((1, 0, 0), (0, 1, 0), (0, 0, 1)),
    )
    assert results == (Fraction(2, 3), Fraction(3, 4), Fraction(5, 6), 1)

    # Check the formula independently of how the hint was generated.
    checked = 0
    for weights in product(range(13), repeat=3):
        total = sum(weights)
        if 0 < total <= 12:
            assert best(weights) == max(6 * total, 4 * (total + max(weights)))
            checked += 1

    print("One-bit encoders per hint:", len(HITS))
    print("Copy the first bit, no hint:", results[0])
    print("Optimal, no hint:", results[1])
    print("Optimal, first position versus the other two:", results[2])
    print("Optimal, exact position known before storage:", results[3])
    print("Integer weight triples checked:", checked)


if __name__ == "__main__":
    main()

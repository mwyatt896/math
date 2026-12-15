"""Compare two routing rules at the same probability of optional review.

Every agent puts 1% on exactly one of two review queues. Vary how many
prefer queue B. No classifier, language model, or real queue is involved.
"""

import csv
import sys
from fractions import Fraction

from route_audit import audit

REVIEW = Fraction(1, 100)


def split_case(votes_for_b, agents=8):
    """Return routing probabilities for a panel split between A and B."""
    if not 0 <= votes_for_b <= agents or agents < 1:
        raise ValueError("Expected a nonempty panel and a valid vote count")
    proposals = {}
    for i in range(agents):
        proposals[str(i)] = {
            "routine": 1 - REVIEW,
            "review_a": REVIEW if i >= votes_for_b else 0,
            "review_b": REVIEW if i < votes_for_b else 0,
        }
    return audit(
        actions=["routine", "review_a", "review_b"],
        proposals=proposals,
        caps=[{"group": ["review_a", "review_b"], "limit": REVIEW}],
        fallback="routine",
    )


def comparison(out):
    writer = csv.writer(out, lineterminator="\n")
    writer.writerow([
        "votes_a", "votes_b", "mean_a", "mean_b", "capped_a",
        "capped_b", "mean_factor", "capped_factor",
    ])
    for b in range(9):
        report = split_case(b)
        mean = report["mean"]
        capped = report["covered"]
        writer.writerow([
            8 - b, b, mean["review_a"], mean["review_b"],
            capped["review_a"], capped["review_b"],
            report["mean_factor"], report["coverage_factor"],
        ])


if __name__ == "__main__":
    comparison(sys.stdout)

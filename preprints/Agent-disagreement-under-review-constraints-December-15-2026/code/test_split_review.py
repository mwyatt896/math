"""Matched-budget controls for the eight-agent example."""

import unittest
from fractions import Fraction

from split_review import REVIEW, split_case


class SplitReviewTests(unittest.TestCase):
    def test_every_panel_split(self):
        for b in range(9):
            with self.subTest(votes_for_b=b):
                report = split_case(b)
                expected = Fraction(b, 8) * REVIEW
                self.assertEqual(report["mean"]["review_b"], expected)
                for key in ("mean", "covered"):
                    policy = report[key]
                    self.assertEqual(policy["review_a"] + policy["review_b"], REVIEW)
                    self.assertEqual(policy["routine"], 1 - REVIEW)

                if 0 < b < 8:
                    self.assertEqual(report["covered"]["review_b"], REVIEW / 2)
                    self.assertEqual(report["coverage_factor"], 2)
                    self.assertEqual(report["mean_factor"], Fraction(8, min(b, 8 - b)))
                else:
                    self.assertEqual(report["covered"], report["mean"])
                    self.assertEqual(report["coverage_factor"], 1)

    def test_seven_to_one_tradeoff(self):
        report = split_case(1)
        q, mean = report["covered"], report["mean"]
        self.assertEqual(q["review_b"], 4 * mean["review_b"])
        self.assertEqual(q["review_a"], Fraction(4, 7) * mean["review_a"])
        self.assertEqual(q["review_b"] - mean["review_b"], mean["review_a"] - q["review_a"])

    def test_invalid_panel(self):
        for b, agents in [(-1, 8), (9, 8), (0, 0)]:
            with self.assertRaises(ValueError):
                split_case(b, agents)


if __name__ == "__main__":
    unittest.main()

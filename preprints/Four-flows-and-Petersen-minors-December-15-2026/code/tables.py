"""Verify the positive two-bit witnesses transcribed into the flow paper."""
from itertools import combinations
from pathlib import Path
import re
import sys


def verify_flow_tables(tex_file):
    text = Path(tex_file).read_text(encoding="utf-8")
    tables = [chunk.split(r"\end{tabular}")[0] for chunk in text.split(r"\begin{tabular}")[1:]]
    assert len(tables) == 2

    def rows(tabular):
        for line in tabular.splitlines():
            words = re.findall(r"\\\(([ABC]+)\\\)", line)
            if words:
                yield [tuple(ord(ch)-64 for ch in word) for word in words]

    def word(letters):
        return tuple(ord(ch)-64 for ch in letters)

    seen = set()
    for tips, joining, chord, ring in rows(tables[0]):
        external = tuple(ring[i-1] ^ ring[i] for i in range(8))
        assert external[1::2] == tips
        assert external[0::4] == joining
        assert external[2::4] == chord * 2
        assert (joining[0] ^ joining[1]) == (tips[0] ^ tips[1] ^ tips[2] ^ tips[3])
        seen.add(tips)
    required = {"AAAA", "ABAB", "BABB", "ABBB", "AAAB", "AABA", "CABB", "ACBB"}
    assert seen == {word(s) for s in required}

    covered = set()
    double = 0
    for tips, outer, spokes, *edge in rows(tables[1]):
        a, b, c, d, e, f = outer  # 01,07,34,45,56,67
        h, i, j, k = spokes       # 18,58,39,79
        assert (a ^ h, c ^ j, e ^ f, a ^ b, c ^ d) == tips
        assert d ^ e ^ i == b ^ f ^ k == 0
        assert h ^ i ^ j ^ k == 0
        assert set(tips) == {1, 2, 3}
        positions = tuple(n for n, x in enumerate(tips) if tips.count(x) == 3)
        assert len(positions) == 3
        covered.add(positions)
        if tips[-1] != tips[-2]:
            assert edge == [(h ^ i,)] == [(j ^ k,)]
            double += 1
    assert covered == set(combinations(range(5), 3)) and double == 7
    print("Flow tables: ring witnesses, five-tip patterns, two-vertex witnesses",
          len(seen), len(covered), double)


if __name__ == "__main__":
    verify_flow_tables(sys.argv[1] if len(sys.argv) > 1 else "main.tex")

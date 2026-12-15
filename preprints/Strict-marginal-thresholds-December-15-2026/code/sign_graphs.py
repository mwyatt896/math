#!/usr/bin/env python3
"""Exact independent-set counts from one-bit sign queries on bipartite graphs.

Run with Python 3.9+ and no external packages.  Do not use -O.

At a marked vertex p, the oracle answers whether 2*C1 > C0, where Cb
counts independent sets with membership bit p equal to b.  Empty set and
{p} are explicit witnesses for the two branches.  The parsimonious cubic
encoding preserves the counts at any copy of the positive membership bit.
The code queries graphs directly, without expanding their cubic encodings.

count_from_signs is the reduction.  simulated_sign computes true counts by
exponential recursion for testing.  No polynomial-time sign solver is assumed
to be implemented here.  All comparisons and checks use integer arithmetic.
"""
from functools import lru_cache


if not __debug__:
    raise RuntimeError("Assertions must be enabled.")


class Graph:
    # Each edge joins vertices with different colors, numbered from zero.
    def __init__(self, color, edges):
        self.color, self.edges = color, edges
        assert all(x in (0, 1) for x in self.color)
        assert all(0 <= u < v < len(self.color) and self.color[u] != self.color[v]
                   for u, v in self.edges)
        assert len(set(self.edges)) == len(self.edges)

    def prefix(self, size):
        return Graph(self.color[:size], tuple(e for e in self.edges if e[1] < size))


def stars_for_threshold(n, D, j):
    """Approximate T = 2/(1+(j+1/2)/D) from below by L = prod(1+2^-k).

    At each k the invariant is 1 <= T/L <= 1+2^-k.  Skipping a factor
    proves the upper bound directly.  Taking the factor uses
    1+2^(-(k-1)) <= (1+2^-k)^2.  Every factor uses a fresh star.
    """
    assert 0 <= j < D <= 1 << n
    a, b = 4*D, 2*D + 2*j + 1  # T = a/b
    P, Q = 1, 1                 # L = P/Q
    ks = []
    for k in range(1, n+4):
        d = 1 << k
        if b * P * (d+1) <= a * Q * d:
            P *= d+1
            Q *= d
            ks.append(k)
        assert b * P <= a * Q and a * Q * d <= b * P * (d+1)
    # j/D < theta <= 2/L-1 < (j+1)/D.  No equality at a count ratio.
    assert j * P < D * (2*Q-P) < (j+1) * P
    assert (2*j+1) * P <= 2*D * (2*Q-P)
    return tuple(ks)


def query_graph(g, ks):
    """Mark p adjacent to the last original vertex v and to each star root."""
    p = len(g.color)
    v = p-1
    colors = list(g.color) + [1-g.color[v]]
    edges = list(g.edges) + [(v, p)]
    for k in ks:
        root = len(colors)
        colors.append(g.color[v])
        edges.append((p, root))
        for _ in range(k):
            edges.append((root, len(colors)))
            colors.append(colors[p])
    return Graph(tuple(colors), tuple(edges)), p


def count_from_signs(g, positive):
    """Count independent sets Z(g) via O(n^2) calls to a single-bit oracle.

    Add vertices in their given order.  D is the count for the previous
    prefix. Let u be the number of sets on the new prefix containing v.
    On the query graph, p=1 excludes v and forces all star roots out.
        C1 = D * prod(2^k), C0 = (D+u) * prod(1+2^k).
    Then 2*C1 > C0 iff u/D < 2/L - 1 iff u <= j.
    """
    D = 1
    for n in range(1, len(g.color)+1):
        prefix = g.prefix(n)
        low, high = 1, D  # {v} is allowed and deleting v is injective.
        while low < high:
            j = (low+high)//2
            ks = stars_for_threshold(n, D, j)
            h, p = query_graph(prefix, ks)
            if positive(h, p):
                high = j
            else:
                low = j+1
        D += low
    return D


def simulated_sign(g, p):
    """Test oracle. Recursively count on the actual marked graph, no formula."""
    adjacency = [0]*len(g.color)
    for i, j in g.edges:
        adjacency[i] |= 1 << j
        adjacency[j] |= 1 << i

    @lru_cache(None)
    def count(mask):
        if not mask:
            return 1
        first = mask & -mask
        i = first.bit_length()-1
        rest = mask ^ first
        return count(rest) + count(rest & ~adjacency[i])

    others = ((1 << len(g.color))-1) ^ (1 << p)
    C0 = count(others)
    C1 = count(others & ~adjacency[p])
    assert C1 > 0 and C0 > 0 and 2*C1 != C0
    return 2*C1 > C0


def brute_count(g):
    return sum(all(not (bits >> i & 1 and bits >> j & 1) for i, j in g.edges)
               for bits in range(1 << len(g.color)))


def check_stars():
    comparisons = 0
    for D in range(1, 257):
        for j in range(D):
            stars_for_threshold((D-1).bit_length(), D, j)
            comparisons += 1
    print(f"Exact threshold intervals checked: {comparisons} (all D from 1 to 256).")
    calls = 0
    largest = 0

    def oracle(h, p):
        nonlocal calls, largest
        calls += 1
        largest = max(largest, len(h.color))
        return simulated_sign(h, p)

    pairs = tuple((u, v) for u in range(3) for v in range(3, 6))
    for bits in range(1 << len(pairs)):
        g = Graph((0,0,0,1,1,1), tuple(e for i, e in enumerate(pairs) if bits >> i & 1))
        start = calls
        assert count_from_signs(g, oracle) == brute_count(g)
        assert calls - start <= 15  # sum of n-1 for n=1,...,6
    print("All 512 labeled bipartite graphs on fixed parts of size 3+3 passed.")
    print(f"Simulated sign calls: {calls}. Largest query graph: {largest} vertices.")


# A poset is represented by the bit mask of each principal ideal, with
# a natural labeling (y <= x implies y is no larger than x as an integer).
ONE = (1,)


def down(P, mask):
    """The union of the principal ideals of elements in mask."""
    res = 0
    for i, predecessors in enumerate(P):
        if mask >> i & 1:
            res |= predecessors
    return res


def ideals(P):
    return tuple(mask for mask in range(1 << len(P)) if down(P, mask) == mask)


def disjoint(P, Q):
    return P + tuple(row << len(P) for row in Q)


def ordinal(P, Q):
    below = (1 << len(P))-1
    return P + tuple((row << len(P)) | below for row in Q)


def sum_poset(P, Q):
    # The separator distinguishes the two choices, including empty ideals.
    return ordinal(ordinal(P, ONE), Q)


def small_posets(n):
    """Every poset on 0 through n-1 with this prescribed linear extension."""
    if not n:
        yield ()
        return
    for P in small_posets(n-1):
        for subset in ideals(P):
            yield P + (subset | (1 << (n-1)),)


def support_counts(R, p):
    """Exact counts on the k-clone blowup by enumerating occupied groups.

    A nonempty twin group has W choices. Requiring one specified twin to
    occur gives (W+1)/2 choices for its group. Each support includes at most
    one side of each matched pair. Use masks to scan every permitted pair
    of left and right supports, including the empty set.
    """
    h = len(R)
    k = 2*h + 4
    W = (1 << k)-1
    weights = [W**size for size in range(h+1)]
    full = (1 << h)-1
    C = C1 = leading_C = leading_C1 = 0
    max_left = set()
    for left in range(1 << h):
        allowed = full ^ down(R, left)
        right = allowed
        includes = left >> p & 1
        while True:
            assert not (left & right)
            size = bin(left | right).count("1")
            all_choices = weights[size]
            fixed = ((W+1)//2)*weights[size-1] if includes else 0
            C += all_choices
            C1 += fixed
            if size == h:
                assert right == full ^ left
                max_left.add(left)
                leading_C += all_choices
                leading_C1 += fixed
            if not right:
                break
            right = (right-1) & allowed
    assert max_left == set(ideals(R))
    return W, C, C1, leading_C, leading_C1


def check_poset_pair(P, Q):
    """One sign query tests whether Q has strictly more ideals than P.

    Avoid ties even when the original ideal counts agree.  Replace A by
    2A+1 and B by 2B.  The separator s is the element whose left-side
    twin is tested. All counts in the leading-term test use the scaled A,B.
    """
    original_A, original_B = len(ideals(P)), len(ideals(Q))
    P = ordinal(disjoint(P, ONE), ONE)
    Q = disjoint(Q, ONE)
    A, B = len(ideals(P)), len(ideals(Q))
    assert A == 2*original_A + 1 and B == 2*original_B and A != B

    p = len(P)
    R = sum_poset(P, disjoint(Q, ONE))
    h = len(R)
    sets = ideals(R)
    assert sum(not (s >> p & 1) for s in sets) == A
    assert sum(s >> p & 1 for s in sets) == 2*B
    W, C, C1, leading_C, leading_C1 = support_counts(R, p)
    assert leading_C == (A + 2*B)*W**h
    assert leading_C1 == B*(W+1)*W**(h-1)
    lead = (B-A)*W**h + 3*B*W**(h-1)
    assert lead == 3*leading_C1 - leading_C
    error = 3*C1 - C - lead
    assert abs(error) <= 2*4**h*W**(h-1)
    assert W > 3*B + 2*4**h
    assert 0 < C1 < C and 3*C1 != C
    assert (3*C1 > C) == (original_B > original_A)
    return h


def check_posets():
    ps = [P for n in range(4) for P in small_posets(n)]
    assert len(ps) == 11
    total = tied = 0
    largest = 0
    for P in ps:
        for Q in ps:
            A, B = len(ideals(P)), len(ideals(Q))
            assert len(ideals(disjoint(P, Q))) == A * B
            assert len(ideals(disjoint(P, ONE))) == 2 * A
            assert len(ideals(ordinal(P, Q))) == A + B - 1
            assert len(ideals(sum_poset(P, Q))) == A + B
            largest = max(largest, check_poset_pair(P, Q))
            total += 1
            tied += int(A == B)
    print(f"Poset arithmetic and clone sign comparisons: {total} pairs, "
          f"including {tied} original ties. Largest h: {largest}.")
    print(f"Largest bipartite clone graph: {2*largest*(2*largest+4)} vertices.")


if __name__ == "__main__":
    check_posets()
    check_stars()

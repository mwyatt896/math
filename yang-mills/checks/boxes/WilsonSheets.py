"""Exact check of the sign averaging algebra for nonuniform positive weights."""
from fractions import Fraction as Q
from itertools import product
from math import prod
for n in range(1,9):
    pairs=[(Q(i+1,i+2),Q(2*i+3,i+1)) for i in range(n)]
    even=odd=0
    for bits in product(range(2),repeat=n):
        w=prod(p[b] for p,b in zip(pairs,bits))
        even+=w
        odd+=(-1)**sum(bits)*w
    assert even==prod(a+b for a,b in pairs)
    assert odd==prod(a-b for a,b in pairs)
    c=max(abs(a-b)/(a+b) for a,b in pairs)
    assert abs(odd)<=c**n*even
print("Exact sheet expansions passed for 1 through 8 sheets")

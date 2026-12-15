"""Recompute all five statistical distances in the wallet companion, without simulation.
The source is uniform on 8 words. All 64 two-row binary masks are equiprobable.
At each observed hint the relay can choose any Boolean storage function.
Python 3.9+ without -O.
"""
from collections import defaultdict,Counter
from fractions import Fraction
from itertools import product
if not __debug__:
    raise RuntimeError('assertions required')

masks=list(product(range(8),repeat=2))


def scaled_tv(a,b,f):
    # Actual raw counts at (z,k) are n[z,k], ideal counts are n[z]/4.
    # Multiply TV for a fixed mask by 2*8*4 = 64 to remain integral.
    n=[[0]*4 for _ in (0,1)]
    for x in range(8):
        z=(f>>x)&1
        k=2*(bin(a&x).count('1')%2)+(bin(b&x).count('1')%2)
        n[z][k]+=1
    return sum(abs(4*v-sum(row)) for row in n for v in row)


table={m:[scaled_tv(*m,f) for f in range(256)] for m in masks}


def exact(hint):
    buckets=defaultdict(list)
    for a,b in masks:
        buckets[hint(a,b)].append((a,b))
    best=0
    maxcounts=0
    for bucket in buckets.values():
        best+=max(sum(table[m][f] for m in bucket) for f in range(256))
        for selector in (lambda a,b:a,lambda a,b:b,lambda a,b:a^b):
            maxcounts+=max(Counter(selector(*m) for m in bucket).values())
    return Fraction(best,64*len(masks)),Fraction(maxcounts,len(masks))


for label,hint,top,concentration in (
    ("none",lambda a,b:0,"369/1024","3/8"),
    ("one coordinate",lambda a,b:a&1,"385/1024","1/2"),
    ("one row",lambda a,b:a,"9/16","5/4"),
    ("row sum",lambda a,b:a^b,"9/16","5/4"),
    ("both rows",lambda a,b:(a,b),"75/128","3")):
    distance,gamma=exact(hint)
    assert (distance,gamma)==(Fraction(top),Fraction(concentration))
    print(label,distance,gamma)

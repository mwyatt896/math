"""Check index-only leakage and small dense two-row mask experiments exactly."""
from collections import Counter,defaultdict
from fractions import Fraction as Q
from itertools import product
if not __debug__:
    raise RuntimeError("Enable assertions to run the checks.")
X=range(8)
def bit(x,i):return (x>>i)&1
def parity(x):return x.bit_count()%2
def best(J):
    return max(Q(sum(max(sum(bit(x,i)==pred and bit(enc,x)==z for x in X)
                       for pred in [0,1]) for i in J for z in [0,1]),8*len(J))
               for enc in range(256))
assert [sum(Q(len(J),3)*best(J) for J in parts) for parts in
        [[[0,1,2]],[[0],[1,2]],[[0],[1],[2]]]]==[Q(3,4),Q(5,6),1]

def dist4(a,b,enc):
    # Return total absolute discrepancy in units of 1/(4*8), before halving.
    row=Counter((bit(enc,x),parity(x&a),parity(x&b)) for x in X)
    return sum(abs(4*row[z,i,j]-sum(bit(enc,x)==z for x in X))
               for z,i,j in product(range(2),repeat=3))

dist={(a,b):[dist4(a,b,e) for e in range(256)] for a,b in product(X,repeat=2)}
for title,hint in [('none',lambda a,b:0),('low bit',lambda a,b:a%2),
                   ('one row',lambda a,b:a),('XOR',lambda a,b:a^b),
                   ('both rows',lambda a,b:(a,b))]:
    blocks=defaultdict(list)
    for a,b in dist:blocks[hint(a,b)].append((a,b))
    tv=gamma=grouped=0
    for block in blocks.values():
        # An encoder can depend on the hint but not on the remaining mask.
        tv+=max(sum(dist[p][e] for p in block) for e in range(256))
        counts = Counter(c for a, b in block for c in (a, b, a ^ b))
        grouped += counts[0] + max(counts[c] for c in range(1, 8))
        for u in [lambda a,b:a,lambda a,b:b,lambda a,b:a^b]:
            gamma+=max(Counter(u(a,b) for a,b in block).values())
    tv=Q(tv,64*64)
    gamma=Q(gamma,64)
    grouped = Q(grouped, 64)
    expected = {"none": Q(3, 4), "low bit": Q(7, 8), "one row": Q(3, 2),
                "XOR": Q(3, 2), "both rows": Q(27, 16)}
    assert grouped == expected[title]
    assert 4 * tv * tv <= grouped <= 2 * gamma
    if title in ['one row','XOR','both rows']: assert tv>=Q(1,2)
    print(title, 'maximum TV',tv,'grouped',grouped,'separate',2*gamma)


# Small case of the field construction with k=2, d=3, using t^3 + t + 1.
def multiply(s, u):
    result = 0
    while u:
        if u & 1:
            result ^= s
        u >>= 1
        s <<= 1
        if s & 8:
            s ^= 0b1011
    return result


for ell in range(4):
    buckets = defaultdict(list)
    for seed in range(8):
        buckets[seed % (2**ell)].append(seed)
    for block in buckets.values():
        masks = [(u, multiply(seed, u)) for seed in block for u in range(1, 4)]
        assert len(set(masks)) == len(masks)
        assert Q(max(Counter(masks).values()), len(block)) == Q(2**ell, 8)

p = Q(1, 2**142)
assert (2**16 - 1) * p / 4 < Q(1, 2**128)
assert 2**16 * (2**128 - 1) * p / 4 == 1 - Q(1, 2**128)
print("Finite-field mask counts and parameter example passed")

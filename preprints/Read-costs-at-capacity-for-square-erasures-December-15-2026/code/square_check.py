"""Independent checks of adaptive read costs. Uses only Python 3.10+.

For w=1 a block is encoded as X_ij = a_i + c_j over F2, c_0=0. Its
2b-1 input bits are independent. To infer a missing value, its coefficient
vector must be in the span of the queried coefficient vectors. This also
applies at an adaptive leaf, since translating any word there by a codeword
zero on its probes leaves the transcript unchanged. We search by blocks.
These examples check implementations and do not prove the theorem.
"""
from math import gcd
from itertools import product, combinations
from collections import Counter
if not __debug__:
    raise RuntimeError("assertions required")


def reduces_to_zero(vec, basis):
    for k in sorted(basis, reverse=True):
        if (vec >> k) & 1:
            vec ^= basis[k]
    return vec == 0


def enough(queries, targets):
    pivots={}
    for v in queries:
        while v:
            p = v.bit_length()-1
            if p not in pivots:
                pivots[p]=v
                break
            v ^= pivots[p]
    return all(reduces_to_zero(v,pivots) for v in targets)


def box(x,y,L,w,N):
    return {((x+i)%N,(y+j)%N) for i,j in product(range(-w,L+w),repeat=2)}


def solve(L):
    b=L+1
    N=2*b
    blocks=[box(x,y,b,0,N) for x,y in product((0,b),repeat=2)]
    def vec(p):
        i,j=(u%b for u in p)
        return (1<<i) ^ ((1<<(b+j-1)) if j else 0)
    matrix=[]
    for x in range(b):
        row=[]
        for y in range(b):
            E=box(x,y,L,0,N)
            R=box(x,y,L,1,N)-E
            count=0
            for block in blocks:
                wanted=list(map(vec,E&block))
                data=list(map(vec,R&block))
                if wanted:
                    count+=next(k for k in range(len(data)+1)
                                if any(enough(q,wanted) for q in combinations(data,k)))
            # Each interval crosses a seam exactly for starts 2 through b-1.
            p, r = 1 + (x >= 2), 1 + (y >= 2)
            assert count == L * (p + r) + p * r
            row.append(count)
        matrix.append(row)
    h=L-1
    low=b*b-L*L
    for line in matrix+list(zip(*matrix)):
        assert min(line)>=low
        assert sum(x>low for x in line)*(2+h)>=b*h
    print("L =",L,"w = 1, minimum read distributions per period",sorted(Counter(x for row in matrix for x in row).items()))


def test_groups(L,w):
    b=L+w
    N=2*b
    blocks=[box(x,y,b,0,N) for x,y in product((0,b),repeat=2)]
    group={}
    for block in blocks:
        for i,j in product(range(L),repeat=2):
            members={p for p in block if p[0]%L==i and p[1]%L==j}
            for p in members:
                group[p]=members
    for x,y in product(range(b),repeat=2):
        E=box(x,y,L,0,N)
        D=set().union(*(group[p]-{p} for p in E))
        assert all(len(group[p] & E) == 1 for p in E)
        assert D<=box(x,y,L,w,N)-E and len(D)==b*b-L*L
    return b*b


def run_count():
    # Check the combinatorial bound by exhaustive enumeration of short binary cycles.
    checked=0
    for b in range(3,9):
        N=2*b
        for L in range(2,b):
            w=b-L
            h=L-gcd(L,w)
            if not h:
                continue
            for mask in range(1<<N):
                xs=[i for i in range(N) if (mask>>i)&1]
                # Only a mask that violates the claimed bound could be a counterexample.
                if (N-len(xs))*(w+1+h)>=N*h:
                    continue
                cuts=[i for i in range(len(xs)) if (xs[i]-xs[i-1])%N>h]
                # Such a mask must wrap around or include a chain that spans > w.
                if not cuts:
                    # A chain that winds once violates the span constraint.
                    assert len(xs) >= 2
                    assert all((p-xs[i-1]) % N <= h for i,p in enumerate(xs))
                else:
                    starts=cuts+[cuts[0]+len(xs)]
                    ys=xs+[x+N for x in xs]
                    assert any(ys[j-1]-ys[i]>w for i,j in zip(starts,starts[1:]))
                checked+=1
    print("Over-dense cyclic patterns rejected",checked)


if __name__ == "__main__":
    for L in range(1, 6):
        solve(L)
    cases = sum(test_groups(L, k*L) for L in range(1, 6) for k in (1, 2, 3))
    print("Divisible examples, offsets checked", cases)
    run_count()

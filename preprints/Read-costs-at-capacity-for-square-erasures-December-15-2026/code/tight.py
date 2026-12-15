"""Finite illustrations of the tight-start frequency theorem. Standard library, Python 3.10+.
Tests the planar expansion inequality and the contained-square example.
The universal upper bound is the mathematical argument in the note.
"""
from itertools import product

def expansion():
    # One byte per row leaves enough room for all four shifts.
    n = 0
    for mask in range(1, 1 << 16):
        shape = sum(((mask >> (4*r)) & 15) << (8*r) for r in range(4))
        size = shape.bit_count()
        for a in range(1, 5):
            horizontal = 0
            for i in range(a + 1):
                horizontal |= shape << i
            enlarged = 0
            for j in range(a + 1):
                enlarged |= horizontal << (8*j)
            delta = enlarged.bit_count() - size - a*a
            assert delta >= 0 and delta**2 >= 4*a*a*size
            n += 1
    print("Planar expansion tests:", n)

def repair():
    # H = [[1,0,1],[0,1,1]], arithmetic modulo 2. Solve H X H^t=0.
    cells = set(product(range(3), repeat=2))
    decoders = {}
    for i,j in product(range(2), repeat=2):
        erased = {(i+r,j+s) for r,s in product(range(2),repeat=2)}
        read = sorted(cells - erased)
        assert len(read) == 5
        assert all(i-1 <= r <= i+2 and j-1 <= s <= j+2 for r,s in read)
        table = {}
        for bits in product((0,1),repeat=5):
            x = dict(zip(sorted((r,s) for r,s in cells if max(r,s)==2),bits))
            for r,s in product(range(2),repeat=2):
                x[r,s] = x[r,2] ^ x[2,s] ^ x[2,2]
            key = tuple(x[t] for t in read)
            assert key not in table
            table[key] = tuple(x[t] for t in sorted(erased))
        assert len(table)==32
        decoders[i,j]=table
    assert len(decoders)==4
    print("Contained starts per 3-by-3 period:",len(decoders),"of 9")
    print("Unique five-read recoveries checked:",sum(map(len,decoders.values())))

if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Keep assertions enabled")
    expansion()
    repair()

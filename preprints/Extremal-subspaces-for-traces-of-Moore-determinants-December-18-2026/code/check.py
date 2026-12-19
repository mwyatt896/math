"""Exact checks in the boundary case c=3, h=11 and of the cut ranges."""
from itertools import combinations
if not __debug__:
    raise RuntimeError('Enable assertions.')


def rem(a, b):
    while a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length() - b.bit_length())
    return a


def gcd(a, b):
    while b:
        a, b = b, rem(a, b)
    return a


def mul(a, b):
    out = 0
    while b:
        if b & 1:
            out ^= a
        a, b = rem(a << 1, modulus), b >> 1
    return out


def frob(a, n):
    for _ in range(n):
        a = mul(a, a)
    return a


def independent(values):
    pivots = {}
    for elem in values:
        v = elem
        while v:
            i = v.bit_length()
            if i not in pivots:
                pivots[i] = v
                yield elem
                break
            v ^= pivots[i]


def trace(a):
    t = 0
    for _ in range(22):
        t ^= a
        a = mul(a, a)
    assert t in (0, 1)
    return t


def products(basis):
    for a,b,c in combinations(basis, 3):
        value = 1
        for v in (a,b,c,a^b,b^c,a^c,a^b^c):
            value = mul(value,v)
        # Expand the Moore determinant independently by its last row.
        det = 0
        for x,y,z in ((a,b,c),(b,c,a),(c,a,b)):
            det ^= mul(frob(z,2),mul(x,mul(y,y)) ^ mul(y,mul(x,x)))
        assert value == det and value
        yield value


for modulus in range((1 << 22)+1,1 << 23,2):
    if frob(2,22)==2 and all(gcd(frob(2,i)^2,modulus)==1 for i in (2,11)):
        break
else:
    raise AssertionError('No irreducible polynomial')
power_basis = [1<<i for i in range(22)]
H = list(independent(a ^ frob(a,11) for a in power_basis))
assert len(H)==11 and all(frob(x,11)==x for x in H)
scaled = [mul(2,x) for x in H]
values = list(products(scaled))
assert len(values)==165 and len(list(independent(values)))==11
assert all(trace(x)==0 for x in products(H))
scale = 1
for i in range(7):
    scale = mul(scale,2)
inverse = 1
for i in range(1,22):
    inverse = mul(inverse,frob(scale,i))
assert mul(inverse,scale)==1 and all(trace(mul(inverse,x))==0 for x in values)
extended = scaled + [next(a for a in power_basis if len(list(independent(scaled+[a])))==12)]
assert len(list(independent(products(extended))))==22
print('Binary field modulus',hex(modulus),'/ 165 triples / product ranks 11 and 22')
for c in range(3,21):
    for h in range(4*c-1,4*c+9):
        removed=set()
        for q in range(2*c,h-2*c+3):
            assert q+2*c-2<=h and h+2*c-q<=h
            for i in range(q-c+2,q):
                J=set(range(q-c+2,q+1))-{i}
                assert q in J and len(J)==c-2
                # Only the block starting at q-c+1 can contain both endpoints.
                assert J|{q-c+1,i}==set(range(q-c+1,q+1))
                removed.update((i,h+2-i))
        assert removed==set(range(c+2,h-c+1))
print('Cut endpoints checked for 180 parameter pairs.')

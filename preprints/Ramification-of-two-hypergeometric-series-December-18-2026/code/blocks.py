"""Finite rational identities needed in the all-level seven-adic argument.
Uses only the Python standard library. Run with assertions enabled.
"""
from fractions import Fraction
from math import comb
assert __debug__


def val(c):
    if not c:
        return float('inf')
    a, b = c.numerator, c.denominator
    v = 0
    while a % 7 == 0:
        a //= 7
        v += 1
    while b % 7 == 0:
        b //= 7
        v -= 1
    return v


def blocks(s):
    # r indexes powers of Y up to multiplication by an integral power of U=Y^D/7.
    D = 7**s
    r0 = (D-1)//3
    rows = [[Fraction(0)]*7 for _ in range(D)]
    b = Fraction(1)
    for a in range(7*D):
        j,r = divmod(a,D)
        rows[r][j] = b * 7**(2*s+j)
        # X=Y, v(Y)=1/D. The global normalizing exponent -r0 is outside.
        assert D*val(rows[r][j])+r-r0 >= 0
        b *= (6*a+3)**5
        for k in range(4,9):
            b /= 6*a+k
    return rows


def check(s):
    D=7**s
    r0=(D-1)//3
    h=D//7
    # Evaluate Y^(r-r0) times the kth Taylor coefficient in U at U=1-7/Y^h.
    # Keep formal powers of Y. No relation between Y and U is used here.
    for k, residue in enumerate((1,3,1)):
        total={}
        for r,row in enumerate(blocks(s)):
            poly={}
            for j in range(k,7):
                for v in range(j-k+1):
                    exp=r-r0-h*v
                    c=row[j]*comb(j,k)*comb(j-k,v)*(-7)**v
                    poly[exp]=poly.get(exp,0)+c
                    total[exp]=total.get(exp,0)+c
            # Each individual residue group has weighted valuation > 1-k.
            assert all(val(c)*D+e > (1-k)*D for e,c in poly.items())
        # The total has valuation 2-k and the leading coefficient as claimed.
        total[0]-=7**(2-k)*residue
        assert all(val(c)*D+e > (2-k)*D for e,c in total.items())
    print('Verified s =',s,'by exact rational arithmetic.')


if __name__=='__main__':
    check(1)
    check(2)
    assert all((a*a+3*a+1)%7 for a in range(7))

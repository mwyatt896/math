"""Finite parts of the proof. Run from any directory with Python 3.10+."""
from fractions import Fraction
from math import isqrt, prod
from pathlib import Path
import runpy

if not __debug__:
    raise RuntimeError("Enable assertions.")


def terms(k, p, last):
    a = Fraction(1)
    for i in range(last+1):
        yield a
        a *= Fraction(p*(6*i+k)**5, prod(range(6*i+k+1,6*i+k+6)))


def residue(a, m):
    return a.numerator * pow(a.denominator, -1, m) % m


# At p=7 these are the coefficients of F_k(7Y).
assert [residue(x,49) for x in terms(2,7,4)] == [1,48,7,0,0]
assert [residue(x,343) for x in terms(3,7,4)] == [1,250,148,189,0]
assert all((a*a+5*a+5)%7 for a in range(7))
print('Base annulus at seven passed.')
count=0
for p in range(13,500,6):
    if any(p%i==0 for i in range(2,isqrt(p)+1)):
        continue
    m=(p-1)//6
    D=prod(6*i+3 for i in range(m))
    E=prod(6*i+2 for i in range(m))
    assert (E-(-4)**m*D)%p==0
    a=Fraction(1)
    B=[]
    for i in range(2*m+2):
        B.append(a)
        a*=Fraction((6*i+3)**5,prod(range(6*i+4,6*i+9)))
    assert residue(p*B[m],p)==(-2*D**6)%p
    assert residue(p*p*B[2*m],p)==D**12%p
    R=[B[j*m+1]/B[j*m] for j in range(3)]
    assert residue(R[0]-2*R[1]+R[2],p)==residue(Fraction(7,576),p)!=0
    count+=1
print(count,'primes checked for the repeated root and first correction.')
for name in ('blocks.py','direct.py'):
    runpy.run_path(str(Path(__file__).with_name(name)), run_name='__main__')

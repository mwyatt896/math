"""Arithmetic checks for the prescribed cone test; no geometry is encoded here."""
from math import comb
def codim(d,p,l):
    # Cone inside a codimension-l linear space of projective dimension 2p+1-l.
    a=2*p+2-l
    return comb(d+a-1,a-1)-comb(d+a-l-1,a-l-1)-a*l-l*(a-l)
def plane_square(d,p):
    return sum(comb(p+1,j)*(-d)**(p-j) for j in range(p+1))
for d in range(2,25):
    for p in range(2,11):
        assert d*plane_square(d,p)-1==(1-d)**(p+1) * -1 # (1−d)^(p+1) appears with minus sign
        for l in range(1,p+1):
            a=1
            for j in range(l): a=-(d-1)*a
            assert a==(1-d)**l
            assert plane_square(d,p)-sum(comb(p+1-l,j)*(-d)**(p-l-j) for j in range(p-l+1))*(1-d)**l == (1-(1-d)**l)//d
print('primitive plane intersection ratio and scalar pass d=2..24, p=2..10')
for p in range(2,6):
 d=2*p+2
 plane_cost=comb(d+p,p)
 c=[codim(d,p,l) for l in range(1,p+1)]
 print('p,d, fixed-plane cost, cone lower bounds',p,d,plane_cost,c)
 assert min(c)>plane_cost
assert [codim(6,2,j) for j in (1,2)]==[117,65]
assert plane_square(6,2)==21

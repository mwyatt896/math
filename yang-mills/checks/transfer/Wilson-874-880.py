"""Rational bounds for collections of straight holonomies on cubic tori."""
from fractions import Fraction as F
k=F(781,1000)
assert 2*k*k+k>2
def tail(x):
    return (1+x)/(1-x)**3-1
for L in [16,24,32,40,48,64]:
    u=tail(k**L)
    assert u<1
    bound=6*L*L*tail(k**(2*L))/(1-u)
    print(L,6*L*L,float(u),float(bound),float(max(0,1-bound)))
for L in [4,6,8,10]:
    yz=[(y,z) for z in range(L) for y in (range(L) if z%2==0 else reversed(range(L)))]
    path=[(x,y,z) for i,(y,z) in enumerate(yz) for x in (range(L) if i%2==0 else reversed(range(L)))]
    assert len(set(path))==L**3
    assert all(sum(min(abs(x-y),L-abs(x-y)) for x,y in zip(a,b))==1 for a,b in zip(path,path[1:]+path[:1]))
    assert tail(F(1,4)**(L**3)) < 5*F(1,4)**(L**3)

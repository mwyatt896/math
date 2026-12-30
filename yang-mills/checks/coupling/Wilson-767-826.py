"""Rational upper enclosures. Run with assertions enabled."""
from fractions import Fraction as F
from math import factorial
def root(x,n):
    lo,hi=F(0),F(2)
    assert hi**n>x>0
    for _ in range(60):
        mid=(lo+hi)/2
        if mid**n<=x: lo=mid
        else: hi=mid
    return lo
for d,limit in [(10,900),(12,2465),(15,8024),(20,31232)]:
    z=F(d,100)
    a,b=2*z-z*z/2,5*z-z*z/2
    assert 2*a<=b<=3*a
    P=(1-a)**2*(1-b+2*a)
    # v = numerator / pi^2. K = 1/(180 pi^2).
    numerator=(10*z-z*z)**6/(720*625*F(22360679774,10**10)*16*P)
    t=root(180*numerator,6)
    factor=sum(6*(-6*t)**i/((6+i)*factorial(i)) for i in range(11))
    q=20**4*numerator/F(31415926535,10**10)**2*factor
    def cost(c):
        return 2*c*q/(1-c+root((1-c)**2+4*c*q,2))
    total=4*cost(F(3,4))+2*cost(F(1,4))
    print(5-float(z),float(total))
    assert total<F(limit,100000)
s,a=F(49,100),F(1,4)
sigma=s-F(5221,100000)/s
b=1/(1/s+(a/s)**2/(sigma-a))
x=b/a-1
print(float(sigma),float(b),float(x-x*x/2))
assert x-x*x/2+x**3/3-x**4/4>F(214329,10**8)

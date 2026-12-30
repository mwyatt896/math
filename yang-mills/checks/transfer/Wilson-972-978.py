from fractions import Fraction as F
from math import log,exp,sqrt
def upper(t):
    x=F(0)
    for d in range(20,3,-2):
        x=1/(d+t*t*x)
    return x
M=max(F(i+1,1000)*upper(F(max(i-1000,0),1000)) for i in range(5000))
K=6*upper(F(6))
assert M<F(823,1000) and K<F(763,1000)
L=F(823*763,10**6)
q=L**2/(3-L**2)
lam=-log(float(1-2*L**2/3))
print(float(M),float(K),float(L),float(q),lam,1/lam)
# Positive terms of -log(1-x), geometric upper tail.
x=2*L**2/3
assert sum(x**i/i for i in range(1,21))+x**21/(21*(1-x))<F(305005,1000000)
def Z(t):
    a=s=1.
    for i in range(1,40):
        a*=t*t/(4*i*(i+1))
        s+=a
    return s
# Axial and orthogonal side fields under a tilted spatial reference
from itertools import product
n=0
for h in range(-4,5):
    for aa,bb in product(range(-6,7),repeat=2):
        for u,v in product((0,1),repeat=2):
            def z(c,d):
                return Z(sqrt((h+(1-u)*c+(1-v)*d)**2+(u*c+v*d)**2))
            a,b=aa/10,bb/10
            ratio=z(a,b)*Z(h)/(z(a,0)*z(0,b))
            assert abs(ratio-1)<float(q)
            n+=1
print(n,'tilt comparisons')

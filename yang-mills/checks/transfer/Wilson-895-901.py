"""Rational checks for the two-sided inequality and orthogonal score tests.
These controls do not simulate the Wilson law."""
from fractions import Fraction as F
from itertools import product
grid=[F(i,25) for i in range(1,25)]
for a,b in product(grid,repeat=2):
    # sharp k allowed by the two-sided constraint
    k=1/(a/(1-a)+1/(1-b))
    assert 0<k<1
    assert (a+b)/2 <= (1-k)/(1+k)
    assert a*b <= ((1-k)/(1+k))**2
    assert (a*b==((1-k)/(1+k))**2)==(a==b)
    assert ((1-k)/(1+k))**2 < (1-k)**2
print('576 rational pairs passed')
# Standard Gaussian AR(1), correlation t. X standardized, f=X, u=Z/t.
# The conditional operator on X has precision (1+t^2)/(1-t^2).
for t in grid:
    a=t*t
    inward=a/(1-a); outward=1+inward
    k=(1-a)/(1+a)
    assert inward+outward==1/k
    assert (1/a-1)*inward==1 and (1-a)*outward==1
    assert a*a==((1-k)/(1+k))**2
print('24 Gaussian equality checks passed')
# Discrete exponential tilt p_x(z) proportional to w_z exp(x z) at x=0.
for i,j in product(range(1,6),repeat=2):
    wt=[F(v,i+j+1) for v in [i,1,j]]
    def avg(x):return sum(a*b for a,b in zip(x,wt))
    def center(x):return [a-avg(x) for a in x]
    def dot(x,y):return avg([a*b for a,b in zip(x,y)])
    s=center([-1,0,1]); v=dot(s,s)
    t=center([a*a for a in s])
    r=[a-b*dot(t,s)/v for a,b in zip(t,s)]
    u=center([2,-3,4])
    assert dot(s,r)==0 and dot(r,r)>0
    assert dot(u,s)**2/v + dot(u,r)**2/dot(r,r)==dot(u,u)
print('25 score projection checks passed')

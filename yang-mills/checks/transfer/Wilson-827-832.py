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
def prob(z):
    r=5-z
    numerator=100*z**6/(720*root(r/4,2)*2)*(1-F(13,14)*z/5)
    t=root(180*numerator,6)
    factor=sum(6*(-6*t)**i/((6+i)*factorial(i)) for i in range(25))
    return min(F(1),20**4*numerator/F(31415926535,10**10)**2*factor)
def loss(levels):
    def cost(c):
        lo,hi=F(0),c
        for _ in range(42):
            m=(lo+hi)/2
            ex=1/(1+m)
            prev=0
            for p,w in levels:
                ex+=p*(1/(1+m-c*w)-1/(1+m-c*prev))
                prev=w
            if ex<=1: hi=m
            else: lo=m
        return hi
    return 4*cost(F(3,4))+2*cost(F(1,4))
for i in [100,125,130,135,140,150,200,300]:
    p=prob(F(i,1000))
    print(i,float(p),float(loss([(p,1)])))
print('mixed',float(loss([(prob(F(15,100)),F(1,2)),(prob(F(125,1000)),1)])))
for i,upper in [(100,588),(125,1833),(135,2676),(150,4429),(200,15618),(300,63083)]:
    assert loss([(prob(F(i,1000)),1)])<F(upper,100000)
assert loss([(prob(F(15,100)),F(1,2)),(prob(F(125,1000)),1)])<F(2401,100000)

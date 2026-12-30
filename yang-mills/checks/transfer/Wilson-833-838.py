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
def prob(z):
    n=32
    h=[F(1)]+[F(0)]*n
    for k in range(1,5):
        d=z*(F(131,20)+6*(1-z/2)/k)
        a=[F(1)]
        for j in range(1,n+1): a.append(-a[-1]*d*(j+F(1,2))/j)
        h=[sum(a[l]*h[j-l] for l in range(j+1)) for j in range(n+1)]
    avg=sum(h[j]*720/factorial(j+6) for j in range(n+1))
    pi=F(31415926535,10**10)
    return min(F(1),F(1974,100)**4*5*F(223606798,10**8)*4/pi**2*z**6/720*avg)
for i in [100,125,135,140,150,200,300]:
    p=prob(F(i,1000))
    print(i,float(p),float(loss([(p,1)])))
def expUpper(t):
    return sum(t**i/factorial(i) for i in range(15))+2*t**15/factorial(15)
assert expUpper(F(122,1000))<1+F(1,8)+F(1,192)
print('mixed',float(loss([(prob(F(15,100)),F(1,2)),(prob(F(125,1000)),1)])))
assert expUpper(F(1))**6 < F(1974,100)*sum(F(9**j,factorial(j)*factorial(j+1)) for j in range(8))
for t,lo,hi in [(1,240,241),(4,650,660),(6,760,770)]:
    w=[F(t*t,4)**j/(factorial(j)*factorial(j+1)) for j in range(31)]
    a=sum(2*j*w[j]/t for j in range(31))
    assert F(lo,1000)*(sum(w)+w[-1])<a and a+100*w[-1]<F(hi,1000)*sum(w)
for i,upper in [(100,538),(125,1671),(140,2905),(150,4031),(200,14295),(300,59269)]:
    assert loss([(prob(F(i,1000)),1)])<F(upper,100000)
assert loss([(prob(F(15,100)),F(1,2)),(prob(F(125,1000)),1)])<F(2186,100000)
assert F(24,100)**2/(1+F(24,100)*F(5,2)/6)>F(5236,100000)
# Independently reproduce the sixfold moment bound of 749.
a=[F(1)]+[F(0)]*49
for _ in range(6):
    a=[sum(a[j-i]/(factorial(i)*factorial(i+1)) for i in range(j+1)) for j in range(50)]
moment=sum(a[j]**2*factorial(j)*factorial(j+1)/4**j for j in range(50))
tail=F(324**50,factorial(50)*factorial(51))/(1-F(324,51*52))
assert moment+tail<2062<sum(F(212*36,1000)**j/factorial(j) for j in range(50))
print('moment',float(moment),'all checks passed')

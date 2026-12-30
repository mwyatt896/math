from fractions import Fraction as Q
from math import isqrt,acosh
def ceilroot(x):
    p=10**10
    return Q(isqrt(x.numerator*p*p//x.denominator)+1,p)
def F(t):
    return t*(48+t*t)/(192+12*t*t)
def certificate(b):
    A=F(6*b)
    for _ in range(4):
        A=F(b*ceilroot(26+10*A))
        A=Q(1+int(A*10**10),10**10)
    h=Q(24,5)
    B=F(b*ceilroot(h*h+1+2*h*A))
    c=F((h-1)*b)/(h-1)
    m=max(B*B+b/4*(1-B*B),A*A+c*(1-A*A))
    a=1-1/(4+6*b*b)
    u=(m-a)/(1-m)
    s=3*(1-Q(289,1000)*b)/(2*b)
    assert -1<u<0 and m*m<a<1 and s>1
    d=(1+u-s+ceilroot((s-1-u)**2+4*(s*m-u)))/2
    z=s+d
    assert d>0 and s*(z-1-u+m)<=(z-1)*(z-u)
    cost=2*b+12*b*d
    assert cost<3
    return [A,m,a,u,s,d,cost]
assert 12*289**2>10**6
for n in range(1,393):
    b=Q(n,1000)
    vals=certificate(b)
    if n in [300,350,354,380,390,392]:
        print(n,[round(float(x),9) for x in vals],acosh(float(1+(3-vals[-1])/(2*b))))
A,m,a,u,s,d,C=vals
z=s+d
for i in range(-500,501):
    x=Q(i,500)
    poly=1/(z-u)+(x-u)/(z-u)**2+(x-u)**2/((z-u)**2*(z-1))
    assert poly-1/(z-x)==(x-u)**2*(1-x)/((z-u)**2*(z-1)*(z-x))>=0
print('392 cost checks and 1001 exact resolvent identities')
# Rigorous lower rounding for inverse hyperbolic cosines, via upper cosh bounds
for n,lower in [(300,1724),(350,1184),(354,1129),(380,658),(390,316),(392,182)]:
    b=Q(n,1000)
    t=Q(lower,1000)
    term=total=Q(1)
    for j in range(1,13):
        term*=t*t/((2*j-1)*(2*j))
        total+=term
    ratio=t*t/(25*26)
    assert total+term*ratio/(1-ratio)<1+(3-certificate(b)[-1])/(2*b)
print('6 lower gap roundings certified')

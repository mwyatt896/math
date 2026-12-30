from fractions import Fraction as Q
from math import isqrt,acosh
def up(x):
    return Q(isqrt(x.numerator*10**20//x.denominator)+1,10**10)
def F(t):
    return t*(48+t*t)/(192+12*t*t)
def cert(b):
    A=F(6*b)
    for _ in range(4):
        A=F(b*up(26+10*A))
        A=Q(1+int(A*10**10),10**10)
    h=Q(24,5)
    B=F(b*up(h*h+1+2*h*A))
    c=F((h-1)*b)/(h-1)
    ma=max(B*B+b/4*(1-B*B),A*A+c*(1-A*A))
    v=1/(4+6*b*b)
    mo=Q(5,4)*F(4*b)*A+b/4*(1-4*v)
    a=1-1/(4+(26+10*A)*b*b/6)
    s=3*(1-Q(289,1000)*b)/(2*b)
    def D(m):
        u=(m-a)/(1-m)
        assert -1<u<0 and m*m<a<1 and s>1
        d=(1+u-s+up((s-1-u)**2+4*(s*m-u)))/2
        z=s+d
        assert d>0 and s*(z-1-u+m)<=(z-1)*(z-u)
        return d
    spatial=b*(8*D(ma)+4*D(mo))
    def cost(t): return spatial+2*t*(1-(1-t/6)*v/2)
    assert cost(b)<3
    lo,hi=b,Q(2)
    for _ in range(36):
        mid=(lo+hi)/2
        if cost(mid)<3: lo=mid
        else: hi=mid
    assert cost(lo)<3 and lo<6
    return cost(b),lo/b,spatial
assert 12*289**2>10**6
for n in range(1,405):
    b=Q(n,1000)
    C,y,sp=cert(b)
    if n in [350,392,400,403,404]:
        print(n,float(C),float(sp),acosh(float(y)))
for n,lower in [(350,1365),(392,668),(400,404),(403,237),(404,142)]:
    x=Q(lower,1000)
    y=cert(Q(n,1000))[1]
    term=total=Q(1)
    for j in range(1,13):
        term*=x*x/((2*j-1)*(2*j))
        total+=term
    ratio=x*x/(25*26)
    assert total+term*ratio/(1-ratio)<y
def mul(p,q):
    a,b,c,d=p
    e,f,g,h=q
    return (a*e-b*f-c*g-d*h,a*f+b*e+c*h-d*g,a*g-b*h+c*e+d*f,a*h+b*g-c*f+d*e)
basis=[tuple(int(i==j) for j in range(4)) for i in range(4)]
for x in basis[1:]:
    for y in basis[1:]:
        assert sum(mul(mul(x,e),y)[i] for i,e in enumerate(basis))==0
for i in range(1,1001):
    t=Q(i,500)
    eps=t/6
    assert (1-eps)*(Q(1,4)+1/eps)<=1/eps
print('5 lower roundings, 9 quaternion basis traces and 1000 penalty checks passed')

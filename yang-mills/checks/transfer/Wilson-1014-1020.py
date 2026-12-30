from fractions import Fraction as Q
from math import isqrt,acosh
def up(x):
    return Q(isqrt(x.numerator*10**18//x.denominator)+1,10**9)
def F(t):
    return t*(48+t*t)/(192+12*t*t)
def expup(x):
    y=w=Q(1)
    for i in range(1,17):
        w*=x/i
        y+=w
    return y+w*x/(17-x)
def cert(b):
    A=F(6*b)
    for _ in range(4):
        A=F(b*up(26+10*A))
        A=Q(1+int(A*10**9),10**9)
    h=b*up(26+10*A)/6
    l=b*b*(26+10*h)
    p=F(up(l))
    d=6+36*b*b/8
    ma=b*(5*p+1)/(4+b*b*(26+10*p)/d)
    mo=b*(5*p+l/(24+l))/(4+b*b*(26-10*p)/d)
    v=1/(4+6*b*b)
    a=1-1/(4+(26+10*A)*b*b/6)
    s=3*(1-Q(289,1000)*b)/(2*b)
    t=3*(1+Q(289,1000)*b)/(2*b)
    eta=1/expup(6*b+36*b*b/8)
    # Product of external tilts. Conservative transverse and axial variances.
    v0=1/(4+25*b*b/6)
    x=25*b*b
    ax=1-3*(48+x)/(192+12*x)-F(5*b)**2
    assert 0<ax<=v0
    lower=12*v0**2-6*v0*(v0-ax)
    root=up(lower)-Q(1,10**9)
    def D(m):
        u=(m-a)/(1-m)
        assert -1<u<0 and m*m<a<1 and s>1
        def good(w):
            z=s+w
            rem=eta*((u+Q(3,4))**2+Q(3,16))/((z-u)**2*(z*z-1))
            eps=up(z*z-1)
            eps=1/(z+eps-Q(1,10**9))
            gain=max(Q(0),root-eps)**2/((z*z-1)**2*expup((b+b*b/8)*(1+F(5*b)**2)))
            extra=t/(1+t/(z-1))*gain
            return s*((z-1-u+m)/((z-1)*(z-u))-rem-extra)<=1
        lo,hi=Q(0),Q(1)
        for _ in range(25):
            mid=(lo+hi)/2
            if good(mid):hi=mid
            else:lo=mid
        assert good(hi)
        return hi
    spatial=b*(8*D(ma)+4*D(mo))
    lam=v/(1+up(Q(1,6)+36*b*b/48))
    def cost(x):
        c=(3+x-up((3+x)**2-12*x*lam))/(2*x)
        return spatial+2*x*(1-c)
    lo,hi=b,Q(2)
    for _ in range(30):
        mid=(lo+hi)/2
        if cost(mid)<3:lo=mid
        else:hi=mid
    return cost(b),lo/b,spatial,ma,mo
if __name__=='__main__':
    for n,low in [(350,1495),(392,918),(400,753),(404,653),(410,462),(414,263),(415,181)]:
        C,y,sp,ma,mo=cert(Q(n,1000))
        assert C<3 and y>1
        x=Q(low,1000)
        term=total=Q(1)
        for i in range(1,13):
            term*=x*x/((2*i-1)*(2*i))
            total+=term
        ratio=x*x/(25*26)
        assert total+term*ratio/(1-ratio)<y
        print(n,float(C),float(sp),acosh(float(y)))
    assert 12*289**2>10**6
    for z in [Q(3),Q(7,2),Q(4),Q(5)]:
        e=1/(z+up(z*z-1)-Q(1,10**9))
        for j in range(-500,501):
            x=Q(j,500)
            assert abs((z*z-1)/(z-x)-(z+x-e))<=e
    print("4004 affine tests and seven endpoint certificates passed")

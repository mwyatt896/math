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
def angular(b):
    # pi > 3.14159, using Machin and alternating series
    def atan(q,n): return sum((-1)**i*Q(1,q**(2*i+1)*(2*i+1)) for i in range(n))
    pi=Q(314159,100000)
    assert 16*atan(5,6)-4*atan(239,3)>pi
    z=(6*b)**2
    even=den=Q(1)
    odd=num=4/(3*pi)
    for i in range(1,14):
        even*=z/(4*i*(i+1))
        odd*=z*Q(2*i,2*i+3)/((2*i-1)*(2*i))
        den+=even
        num+=odd
    ratio=z/(27*28)
    return (1-(num+odd*ratio/(1-ratio))/den)/3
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
    err=b*b/24+(36*b*b/(24+36*b*b))**2
    mo=min(b*(5*p+l/(24+l))/(4+b*b*(26-10*p)/d), b*p*(5+2*p/3)/(4+b*b*(26+10*p)/d)+b*err/4)
    v=1/(4+6*b*b)
    a=1-1/(4+(26+10*A)*b*b/6)
    s=3*(1-Q(289,1000)*b)/(2*b)
    t=3*(1+Q(289,1000)*b)/(2*b)
    tstar=b*up(26+10*A)
    eta=1/expup(tstar+tstar*tstar/8)
    # Product of external tilts. Conservative transverse and axial variances.
    v0=1/(4+25*b*b/6)
    x=25*b*b
    ax=1-3*(48+x)/(192+12*x)-F(5*b)**2
    assert 0<ax<=v0
    lower=12*v0**2-6*v0*(v0-ax)
    root=up(lower)-Q(1,10**9)
    assert (4+25*b*b/6)**2<=24
    q=min(Q(1),1/(2*root))
    # Replace negative-argument exponential upper bound by reciprocal of positive Taylor lower sum.
    from math import factorial
    tilt=((1+q)*expup(b)+(1-q)/sum(b**i/factorial(i) for i in range(17)))/2
    factor=tilt*expup(b*F(5*b)**2+b*b/8*(1+F(5*b)**2))
    def D(m):
        u=(m-a)/(1-m)
        assert -1<u<0 and m*m<a<1 and s>1
        def good(w):
            z=s+w
            rem=eta*((u+Q(3,4))**2+Q(3,16))/((z-u)**2*(z*z-1))
            eps=up(z*z-1)
            eps=1/(z+eps-Q(1,10**9))
            gain=max(Q(0),root-eps)**2/((z*z-1)**2*factor)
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
    lam=angular(b)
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
    assert 12*289**2>10**6
    for n,low in [(350,1521),(392,963),(400,807),(404,716),(410,548),(415,347),(416,290),(417,219),(418,107)]:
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
    print('Next grid cost',float(cert(Q(419,1000))[0]))
    # Verify the center-valued example by summing signed vectors on each face.
    from itertools import combinations,product
    for L in (4,6,8):
        for a in range(6):
            total=0
            for p in product(range(L),repeat=3):
                def shift(i): return tuple((u+(i==j))%L for j,u in enumerate(p))
                def link(p,i): return (-1)**(p[0]*(i!=0))
                def grad(p,i): return (-1)**sum(p)*(-a if i==0 else 1)
                for i,j in combinations(range(3),2):
                    edges=[(p,i,1),(shift(i),j,1),(shift(j),i,-1),(p,j,-1)]
                    w=1
                    for q,k,_ in edges:w*=link(q,k)
                    z=[o*grad(q,k) for q,k,o in edges]
                    total+=w*(sum(x*x for x in z)-sum(z)**2)
            assert total==L**3*(4*a*a+16*a+8)
    print('18 spatial stress checks passed')

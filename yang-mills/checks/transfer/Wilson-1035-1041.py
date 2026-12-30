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
    L=1-(num+odd*ratio/(1-ratio))/den
    # axial E[Z] lower and E[Z^2] upper
    pi_hi=Q(314160,100000)
    assert 16*atan(5,7)-4*atan(239,2)<pi_hi
    zlo=num*pi/pi_hi/(den+even*ratio/(1-ratio))
    z2hi=1-3/(4+z/6)
    return L, (zlo-z2hi)/(1-zlo)
def cert(b):
    A=F(6*b)
    for _ in range(4):
        A=F(b*up(26+10*A))
        A=Q(1+int(A*10**9),10**9)
    h=b*up(26+10*A)/6
    l=b*b*(26+10*h)
    p=F(up(l))
    d=6+36*b*b/8
    assert b/2<=p<Q(1,2)
    err=b*b/24+(36*b*b/(24+36*b*b))**2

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
    h=5*b
    normal=Q(1,16)+3*(h/24)**2+6*(h/4*(Q(1,4)-1/(6+h*h/8)))**2
    q1=(normal+4*(1-2*ax)**3/27)/lower
    tilt=min(tilt,1+b*q1+(expup(b)-1-b)*q*q)
    factor=tilt*expup(b*F(5*b)**2+b*b/8*(1+F(5*b)**2))
    def D(m,s,t):
        u=(m-a)/(1-m)
        assert -1<u<0 and m*m<a<1 and s>1
        def good(w):
            z=s+w
            rem=eta*((u+Q(3,4))**2+Q(3,16))/((z-u)**2*(z*z-1))
            eps=up(z*z-1)
            eps=1/(z+eps-Q(1,10**9))
            n=(1-3*v0)**2+3*v0**2
            H=min(eps,n*(z+up(1-2/(3+5*b*b)))/(z*z-1))
            eps=up(H*(2*eps-H))
            gain=max(Q(0),root-eps)**2/((z*z-1)**2*factor)
            M=1/(z-1)
            denom=1+t*M-t*gain/(M-1/(z+1))
            assert denom>0
            extra=t/denom*gain
            return s*((z-1-u+m)/((z-1)*(z-u))-rem-extra)<=1
        lo,hi=Q(0),Q(1)
        for _ in range(25):
            mid=(lo+hi)/2
            if good(mid):hi=mid
            else:lo=mid
        assert good(hi)
        return hi
    bounds=[]
    cuts=list(map(Q,[0,4]))+[Q(9,2),Q(19,4),Q(49,10),Q(5)]
    for low,y in zip(cuts,cuts[1:]):
        extra=Q(11,100)*max(0,low-1)**2*b*b
        mult=1+extra/3
        den=4+b*b*(y*y+1+2*y*p)/d
        ma=b*(y*p+1)/den
        mo=b*p*(y+2*p/3)/den+b*err/4
        bounds.append((D(ma,s*mult,t*mult),D(mo,s*mult,t*mult)))
    spatial=b*(8*max(x for x,y in bounds)+4*max(y for x,y in bounds))
    L,shift=angular(b)
    assert 0<shift<1
    def cost(x):
        k=3/x
        c=Q(0)
        for _ in range(5):
            c=k*L/(3*(k-c+1-shift))
            c=Q(int(c*10**10),10**10)
        assert k-c>=2
        r=Q(289,1000)*b
        w=k+1-r/(1-r)
        c2=(w-up(w*w-4*k*(1-r)*v))/2
        assert 0<c2<k and (k+2-c2)*(1-r)>=2
        c=max(c,c2)
        return spatial+2*x*(1-c)-Q(517,10000)*b*b
    lo,hi=b,Q(87,100)
    for _ in range(25):
        mid=(lo+hi)/2
        if cost(mid)<3: lo=mid
        else: hi=mid
    assert 2*Q(517,10000)*b*b < spatial
    if cost(b)<3: assert cost(lo)<3
    return cost(b),lo/b,spatial

if __name__=='__main__':
    assert 12*289**2>10**6
    b=Q(429,1000)
    assert 6*b<Q(26,10) and 7-12*b-2*Q(87,100)>0
    d=Q(24,1000)
    for i in range(1000):
        z=Q(i,1000)
        Z=z+Q(1,1000)
        bracket=Q(16,100)-d-d*Q(6,10)*Q(26,10)*Z-d*d*Q(26,10)**2*Z*Z
        assert 5*d*z*z+(1-Z*Z)*bracket>=Q(11,100)
        n=1+z
        N=1+Z
        q=Q(47,100)
        assert 3*(4+n)>3*q+(6*b*up(16+10*N)+4*up(Q(4,3)+N))*up(q)
    for n,low in [(350,1560),(392,1116),(400,989),(410,800),(418,604),(420,543),(425,345),(426,290),(427,220),(428,113)]:
        C,y,sp=cert(Q(n,1000))
        assert C<3 and y>1
        x=Q(low,1000)
        term=total=Q(1)
        for i in range(1,13):
            term*=x*x/((2*i-1)*(2*i))
            total+=term
        ratio=x*x/(25*26)
        assert total+term*ratio/(1-ratio)<y
        print(n,float(C),float(sp),acosh(float(y)))
    print('Next grid cost',float(cert(Q(429,1000))[0]))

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
def G(t):
    u=t*t
    return t/(4+u/(6+u/(8+u/(10+u/12))))
def cert(b,mesh=24,sharp=True):
    mean=G if sharp else F
    A=mean(6*b)
    for _ in range(4):
        A=mean(b*up(26+10*A))
        A=Q(1+int(A*10**9),10**9)
    X=b*up(26+10*A)
    h=X*(80+X*X)/(480+16*X*X)
    if sharp:
        u=X*X
        h=X/(6+u/(8+u/(10+u/(12+u/14))))
    l=b*b*(26-2/(6+36*b*b/8)+10*h)
    p=mean(up(l))
    d=6+36*b*b/8
    assert b/2<=p<Q(11,20) and b<=Q(45,100)
    err=b*b/24+(36*b*b/(24+36*b*b))**2

    if sharp:
        U=36*b*b
        C6=(80+U)/(480+16*U)
        rho=(4+U*C6)*C6
        assert rho>Q(2,3)
        err=b*b*(1-2/d)/24+(1-Q(2,3)/rho)*l/(24+l)
    v=1/(4+6*b*b)
    a=1-1/(4+(26+10*A)*b*b/6)
    if sharp:
        L=(26+10*A)*b*b
        a=1-1/(4+L/(6+L/(8+36*b*b/10)))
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
    temporal=[]
    bounds=[]
    cuts=[Q(i,mesh) for i in range(5*mesh+1)]
    for low,y in zip(cuts,cuts[1:]):
        L=b*b*(y*y+1+2*y*A)
        a=1-1/(4+L/(6+L/(8+36*b*b/10)))
        tstar=up(L)
        h=tstar/(6+L/(8+L/(10+L/(12+L/14))))
        localD=6+b*b*(y+1)**2/8
        localL=b*b*(26-2/localD+10*h)
        p=mean(up(localL))
        assert b/2<=p<Q(11,20)
        eta=1/expup(tstar+L/8)
        xx=max(0,low-1)**2*b*b
        g=3+Q(119,1000)*xx
        r0=b*up((48+xx)/((192+12*xx)*g))
        vU=1-a
        uV=b*b*(26+10*A)
        vV=1/(4+uV/(6+uV/(8+36*b*b/10)))
        temporal.append((g,(1-r0)*(vU+vV)/2))
        s=g*(1-r0)/(2*b)
        t=g*(1+r0)/(2*b)
        den=4+b*b*(y*y+1+2*y*p)/localD
        ma=b*(y*p+1)/den
        err=b*b*(1-2/localD)/24+(1-Q(2,3)/rho)*localL/(24+localL)
        mo=b*p*(y+2*p/3)/den+b*err/4
        bounds.append((D(ma,s,t),D(mo,s,t)))
    M=5+20*(G(6*b) if sharp else F(6*b))**2
    def fit(vals,n):
        K=3/(n*b)
        pts=list(zip([x*x for x in cuts[:-1]],vals))
        # candidate slopes and exact one-sided verification
        def bound(i):
            slope=Q(i,100000)
            a=1-slope*M
            assert a>0
            q=max(y-K+K/(a+slope*x) for x,y in pts)

            top=a+25*slope
            w=K*slope/(2*top**2)
            if w<Q(14,10000):return Q(2)
            w=Q(14,10000)

            eps=Q(95,100)*w*(Q(964,1000) if sharp else Q(11,20))*(K/top/(K/a+25*w))**2
            assert eps*top<K/100
            assert slope/2>=eps*top**2/K*Q(100,99)
            assert Q(21,2)<M<11
            return q-eps
        lo,hi=0,1200
        while hi-lo>4:
            mid=(lo+hi)//2
            if bound(mid)<bound(mid+1):hi=mid+1
            else:lo=mid
        best=min(bound(i) for i in range(lo,hi+1))
        assert best<2
        return best
    A1,O=zip(*bounds)
    spatial=4*b*(fit(A1,2)+fit(A1,1)+fit(O,1))
    p=mean(up(l))
    lu=b*b*(26+10*p)
    vmean=1/(4+lu/(6+lu/(8+36*b*b/10)))
    L,shift=angular(b)
    assert 0<shift<1
    if sharp:v=1/(4+36*b*b/(6+36*b*b/(8+36*b*b/10)))
    def cost(x):
        cs=[]
        for g,delta in temporal:
            k=g/x
            w=k+2-v/delta
            c2=(w-up(w*w-4*k*delta))/2
            assert 0<c2<k and (k+2-c2)*delta>=2*v
            cs.append(c2)
        c=min(cs)
        return spatial+2*x*(1-c)
    if b==Q(447,1000):
        alpha=Q(3,100)
        term=total=Q(1)
        for j in range(1,13):
            term*=alpha**2/((2*j-1)*(2*j))
            total+=term
        rtail=alpha**2/(25*26)
        tested=cost(b*(total+term*rtail/(1-rtail)))
        print('weighted',float(tested),flush=True)
        assert tested<3
    full=cost(b)
    bond=(full-spatial)/2
    pin=b*(8*max(A1)+4*max(O))
    m=3-full
    e=3-pin-bond
    assert e>0
    q=b*b/(b*b+m*e)
    return m,e,q,spatial,pin,bond

def geometry(L):
    from collections import Counter
    def move(x,j,s):
        return tuple((a+s*(i==j))%L if i<3 else a+s*(i==j) for i,a in enumerate(x))
    def faces(e):
        x,i=e
        for j in range(3):
            if i==j:continue
            for sign in [-1,1]:
                base=x if sign==1 else move(x,j,-1)
                yield frozenset([e,(move(x,j,sign),i),(base,j),(move(base,i,1),j)])
    for axis in range(3):
        i=((0,0,0,0),axis)
        near=set().union(*faces(i))|{(move(i[0],3,s),axis) for s in (-1,1)}
        count=Counter()
        for face in faces(i):
            for j in face-{i}:
                for k in face-{i,j}:
                    other,=face-{i,j,k}
                    ext=[next(a for a in f if a!=k and a[1]==k[1]) for f in faces(k) if f!=face]
                    ext+=[(move(k[0],3,s),k[1]) for s in (-1,1)]
                    assert len(set(ext))==5 and not near.intersection(ext)
                    assert not set(ext).intersection(set().union(*faces(other))|{(move(other[0],3,s),other[1]) for s in (-1,1)})
                    assert len({(sum(x)-x[d])%2 for x,d in ext})==1
                    count.update(ext)
        assert all(m<=(4 if e[1]==axis else 2) for e,m in count.items())
        assert sum(count.values())==120
if __name__=='__main__':
    for L in [4,6,8,10]: geometry(L)
    assert 12*289**2>10**6
    for h in [Q(1,5),Q(2,5)]:
        d=Q(24,1000)
        e=(1-2*h)*d/7
        assert 18*e<=3*d
        assert h*(1-h)-d-(1-2*h)*e*9-(3*d)**2>=Q(119,1000)
    T=Q(27,10)
    assert 1-3*F(T)/T-F(T)**2>Q(12,100)
    assert 1/(4+T*T/6)>Q(19,100)
    j,v=Q(12,100),Q(19,100)
    assert 4*j*20+40*(2*v*v+2*v*j)>15*Q(95,100)
    assert 40*(v-j)**2*Q(10,11)**2>Q(16,100)
    assert 4*j*20+40*(2*v*v+2*v*j)+Q(16,100)>15*Q(964,1000)
    assert 1/Q(324,100)-Q(119,3000)-Q(32,768)>0
    for n in [447,448]:
        m,e,q,sp,pin,bond=cert(Q(n,1000),100)
        print(n,*map(float,[m,e,q,sp,pin,bond]),flush=True)
        if n<=447: assert m>0 and e>0 and q<1 and pin-sp<bond

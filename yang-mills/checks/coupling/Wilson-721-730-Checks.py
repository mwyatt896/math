"""Rational checks for Yang-Mills 721-730. Python 3, standard library."""
from fractions import Fraction as F
from math import factorial
from functools import lru_cache
def up(x,n=10**10):
    return F(-((-x*n)//1),n)
def down(x,n=10**10):
    return F((x*n)//1,n)
@lru_cache(None)
def vs(t):
    s=t*t
    l,h=F(0),F(1,30)
    for j in range(28,3,-2):
        l,h=1/(j+s*h),1/(j+s*l)
    return l,h
def high(t):return vs(t)[1]
def low(t):return vs(t)[0]
def w(t,upper):
    if not t:return F(1,96)
    v=vs(t)[int(upper)]
    return (4*v+t*t*v*v-1)/(2*t*t)
def costs(b,x,v,n=400):
    emax=dmax=F(0)
    for i in range(n):
        l,r=b*i/n,b*(i+1)/n
        curvature=(2*w(max(0,l-x),True)+w(l,True))/3
        e=up((r*x)**2*curvature)
        f=down((l*x)**2*w(r+x,False))
        assert 0<=f<=e<F(1,20)
        d=e*(1-v)+e*e/8-3*v*f
        emax=max(emax,e)
        dmax=max(dmax,d)
    return up(emax),up(dmax)
def coeffs(a,t):
    b=3*a+2*t
    assert 0<b<=F(16,5)
    u=up(b*high(b))
    y=up(a*u)
    z=up(a*u*u)
    assert b+y<=F(7,2)
    vv=down(low(b+y))
    e,d=costs(b,a,vv)
    e2,_=costs(b,y,vv)
    C={2:a/4}
    J={}
    for k,j,r in [(3,y,e),(4,z,d+e2)]:
        C[k]=up(j/4+r/2)
        J[k]=up(j*high(b-j)+r/2)
    return C,J
def margin(C,J,k,g,s,t):
    c=C[2]
    w=F(0)
    for i in range(3,k+1):
        w+=(1-w)*C[i]**2
    V=w+(1-w)*c*c
    D=1+(k-1)*J[k]
    M=V+(k-1)*(c*c*J[k]+(1-c*c)*w)
    B=D-1+V
    return (1-s+t)**2*(k-(k-1)*s/g)-M-2*t*B-t*t*D

# Flux and Gram estimates, valid over the whole parameter range.
T=F(7,2)
l=1/(6+T*T/8)
C0=(1+T/6)/5
assert 4*l-T*T*l*l/2>F(42,100)
assert 4*C0*C0>l
assert (1+T*T*C0*C0)/(4+T*T*l)<F(40,100)
B=F(16,5)
u=B*high(B)
assert 4*(1-u*u-3*u/B)/B>F(126,1000)
assert all(8*(B*(i+1)/400)*w(B*i/400,True)<F(111,1000) for i in range(400))
def cosh_hi(x):
    terms=[x**(2*i)/factorial(2*i) for i in range(13)]
    return sum(terms)+terms[-1]*x*x/(25*26-x*x)
# Spatial and time coefficients /1000, face gaps /10^6,
# test parameters /1000, raw gap /10^6, energy /1000.
rows=[
 (455,455,868920,320,873660,404,248000,1367),
 (500,500,850420,356,850070,450,150200,1047),
 (520,520,842150,373,839330,473,97300,840),
 (540,540,833870,393,828470,497,43800,562),
 (550,550,829730,403,823010,509,16000,350),
 (553,553,828490,406,821370,513,8900,254),
 (555,555,827660,408,820270,516,3500,160),
 (556,556,827250,409,819720,517,880,79),
 (350,1000,895120,340,891830,430,67300,513),
 (380,1000,884460,365,879100,462,16300,255)]
for i,j,p,r,q,z,raw,energy in rows:
    a,t=F(i,1000),F(j,1000)
    C,J=coeffs(a,t)
    g2,g3,g4=1-C[2],F(p,10**6),F(q,10**6)
    assert 3*C[2]<1 and max(C.values())<1
    m3=margin(C,J,3,g2,g3,F(r,1000))
    m4=margin(C,J,4,g3,g4,F(z,1000))
    s=4*min(g2,g3,g4)-3
    print(i,j,'margins',float(m3),float(m4),'raw',float(s-t/2),flush=True)
    assert min(m3,m4)>0
    assert s-t/2>=F(raw,10**6)
    assert 2*s>t*cosh_hi(F(energy,1000))
# Character series for the realizable antialigned face.
def alpha(k,t):
    u=F(t,2)
    terms=[u**(k-1+2*j)/(factorial(j)*factorial(j+k)) for j in range(42)]
    return sum(terms[:-1]),sum(terms)+terms[-1]
def signed(acc,lo,hi,sgn):
    if sgn<0:lo,hi=-hi,-lo
    return acc[0]+lo,acc[1]+hi
eps=F(1,10**18)
# The successive term ratio for k>=13 is at most this bound.
tail=32*13**4*(F(5,2)**12/factorial(13))**5
assert F(14,13)**4*F(5,28)**5<F(1,2) and 2*tail<eps
Z=L=Q=(-eps,eps)
for k in range(1,13):
    a,b=alpha(k,1)
    c,d=alpha(k,5)
    e,f=alpha(k+1,5)
    p,q=k*k*a*c**4,k*k*b*d**4
    sign=(-1)**(k-1)
    Z=signed(Z,p,q,sign)
    L=signed(L,p*(k-1+5*e/d),q*(k-1+5*f/c),sign)
    Q=signed(Q,p*(k*k-1)/3,q*(k*k-1)/3,sign)
assert 7652<Z[0]<=Z[1]<7653 and 26699<L[0]<=L[1]<26700
assert -2309<Q[0]<=Q[1]<-2308
assert L[1]/(L[1]-3*Q[1])<F(795,1000)
assert 0<F(24,100)<low(F(1))
print('Antialigned face trial below 0.795')

# Unit-coupling return rows. Outward rounding for positive series.
from math import isqrt
def exp_lo(x):
    return sum(x**i/factorial(i) for i in range(21))
def zlo(t):
    return sum((t*t/4)**j/(factorial(j)*factorial(j+1)) for j in range(23))
def zhi(t):
    return zlo(t)+2*(t*t/4)**23/(factorial(23)*factorial(24))
def sinh_hi(t):
    return sum(t**(2*j+1)/factorial(2*j+1) for j in range(21))+2*t**43/factorial(43)
def atan_bounds(x):
    lo=sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(8))
    return lo,lo+x**17/17
pi_lo=16*atan_bounds(F(1,5))[0]-4*atan_bounds(F(1,239))[1]
N=8192
z5=zlo(F(5))
total=0
for i in range(N):
    t=F(i+1,N)
    root=F(isqrt((N*N-i*i)*10**20)+1,N*10**10)
    total+=up((1-z5/zhi(5+t))*sinh_hi(6*t)*root)
aff=1-4*total/(N*pi_lo*zlo(F(6)))
print('Return-row base exceeds',float(down(aff)))
assert aff>F(575,1000)
assert exp_lo(F(553386,10**6))*F(575,1000)>1
assert exp_lo(F(693148,10**6))>2
M=sum(31*j**3//8 for j in (2,4,8,16,32))
assert M==145111
assert 2*M*553386+41*693148<160634*10**6
print('All checks passed')

L=32
q=[i*(L+1-i) for i in range(1,L+1)]
S=sum(q)
Q=sum(i*i for i in q)
R=sum(i*j for i,j in zip(q,q[1:]))
assert Q-R==S and F(3,(L+1)*(L+2))==F(1,374)
gamma=F(S*S,L*Q)*(F(3,1000)-F(1,374))
assert gamma==F(61,218000)
assert (F(881,400)*sinh_hi(F(759,100000)))**2<gamma
print("Strip implication passed")

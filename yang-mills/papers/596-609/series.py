"""DCII. Exact polynomial and angular checks. No interacting R^4 limit assumed."""
import sympy as s
from itertools import product

z = s.symbols("n1:4")
u = s.Matrix(z)
a = s.Symbol("a")
q = sum(x*x for x in z)
T4 = sum(x**4 for x in z)
T6 = sum(x**6 for x in z)
I = s.eye(3)
P = s.ones(3)/3
n = s.Matrix(z)
H = s.Matrix([[0,-z[2],z[1]],[z[2],0,-z[0]],[-z[1],z[0],0]])
D = I-n*n.T
C = (D.multiply_elementwise(D) + H.multiply_elementwise(H))/4
def mean(f):
    ans = 0
    for beta, c in s.Poly(f,*z).terms():
        if any(j%2 for j in beta):
            continue
        ans += c*s.prod(s.factorial2(j-1) for j in beta)/s.factorial2(sum(beta)+1)
    return s.factor(ans)
def zero_on_sphere(f):
    return s.rem(s.expand(f),q-1,z[2])==0
def moments(f):
    return mean(f),mean((15*T4-5)*f/4)
def check_matrix(f):
    p,r=moments(f)
    ref=(p*P+r*(I-P)/10)/3
    assert (C*f).applyfunc(mean)==ref
    return p,r

# Exact contraction of the amplitudes (transverse projectors on both legs).
for i,j in product(range(3),repeat=2):
    S=s.diag(*(int(i==h) for h in range(3)))
    T=s.diag(*(int(j==h) for h in range(3)))
    U=-(S*H+H*S)/2
    V=-(T*H+H*T)/2
    assert zero_on_sphere(s.trace(U.T*D*V*D)/2-C[i,j])
for f in (1,T4,T6,T4**2):
    print("weighted moments", f, check_matrix(f))
assert s.expand(sum(s.diff(T4-3*q*q/5,j,2) for j in z))==0

# Build by multiplying the three sinc Taylor series directly.
def coeff(level,rep):
    ans=0
    for beta in product(range(level+1),repeat=3):
        if sum(beta)!=level:
            continue
        term=1
        for j,t in enumerate(beta):
            c=1/s.factorial(2*t+1) if rep==1 else 2**(2*t+1)/s.factorial(2*t+2)
            term*=(-1)**t*c*z[j]**(2*t)
        ans+=term
    return ans
assert zero_on_sphere(coeff(2,1)-s.Rational(1,72)+T4/180)
assert zero_on_sphere(coeff(3,1)+s.Rational(1,1296)-T4/1080+T6/2835)
for weight in (1,(15*T4-5)/4):
    p=[mean(weight*coeff(k,1)) for k in range(5)]
    r=[mean(weight*coeff(k,2)) for k in range(5)]
    v=[r[k]-sum(p[j]*p[k-j] for j in range(k+1)) for k in range(5)]
    print("mean",p)
    print("second moment",r)
    print("variance",v)
    assert all(x==0 for x in v[:4])
    assert v[4]==(mean(weight*T4**2)-mean(weight*T4)**2)/180**2
    if weight==1:
        assert p[:3]==[1,-s.Rational(1,6),s.Rational(19,1800)]
        assert r[:3]==[1,-s.Rational(1,3),s.Rational(11,225)]
        assert v[4]==s.Rational(1,1063125)
        print("band coefficients", [r[k]*5/(5+2*k)/4**k for k in range(5)])
        print("angle loss", s.factor((s.Rational(5,9)-s.Rational(25,49))/24**2))
        print("relative energy-only error", s.factor(v[4]*5/13/256))
    else:
        assert p[2]==s.Rational(5,504) and r[2]==s.Rational(1,21)

# Exact cube rotations. R is an unoriented set of axes, represented by a rotation.
axes=[s.Matrix([1,i,j]) for i,j in product((1,-1),repeat=2)]
rot=[2*v*v.T/3-I for v in axes]
def rk(R,k):
    return sum(x**k for x in R.T*n)
def mix(k):
    return s.expand(s.Rational(13,40)*rk(I,k)+s.Rational(27,160)*sum(rk(A,k) for A in rot))
for R in rot+[I,s.Matrix([[0,-1,0],[1,0,0],[0,0,1]])]:
    assert R.T*R==I and R.det()==1
    corr=mean((T4-s.Rational(3,5))*(rk(R,4)-s.Rational(3,5)))/s.Rational(16,525)
    assert corr==(5*sum(v**4 for v in R)-9)/6
assert s.expand(mix(4)-3*q*q/5)==0
t=mix(6)
assert t.subs(dict(zip(z,[1,0,0])))==s.Rational(4,9)
print("rotated variance",mean((t-s.Rational(3,7))**2)/2835**2)
print("all exact checks passed")

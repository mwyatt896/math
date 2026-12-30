"""CDXXII. Interval verification entirely over the rationals, including moments.
Raw integrals on the unit three-sphere for the von Mises-Fisher tilt.
"""
from fractions import Fraction as F
from math import factorial, comb
if not __debug__: raise RuntimeError("Run with assertions enabled")
def haar(n):
    if n%2: return F(0)
    j=n//2
    return F(comb(2*j,j),(j+1)*4**j)
cut=20
end=F(3,2)
err=end**(cut+1)/factorial(cut+1)/(1-end/(cut+2))
coeff=[[haar(j+i)/factorial(i) for i in range(cut+1)] for j in range(5)]
def mats(h):
    a=[1]
    for k in range(cut):a.append(a[-1]*h)
    return [sum(s*t for s,t in zip(row,a)) for row in coeff]
# Positive and negative monomials bounded separately at moment interval ends.
C=F(251,1000)
M=F(26,100)
T=F(95,1000)
N=2048
lo=mats(0)
for i in range(N):
    hi=mats(end*(i+1)/N)
    _,l1,l2,l3,l4=[j/(hi[0]+err) for j in lo]
    _,h1,h2,h3,h4=[(j+err)/lo[0] for j in hi]
    lo=hi
    assert 0<=l1<=h1<=F(3,8)
    p0=l2-h1*h1
    p=h2-l1*l1
    q=1-l2
    assert 0<p0<=p<C and q/3<C
    # A=(x-m)^4, B=(x-m)^2(1-x^2), D=(1-x^2)^2, integrated
    A=h4+6*h1*h1*h2-4*l1*l3-3*l1**4
    B0=l2-h4+2*l1*l3-h1**2*(1+h2)
    B=h2-l4+2*h1*h3-l1**2*(1+l2)
    D=1-2*l2+h4
    assert A+B<M and (B+D)/3<M
    assert 2*B/3<T and 2*D/15<T
    a=T-A+p0*p0
    b=3*T-D+(1-h2)**2
    x=max(abs(B0-p*q),abs(B-p0*(1-h2)))
    assert a>0 and b>0 and a*b>x*x
print(N,'closed rational intervals for all sphere tilts passed')
beta=F(1,4)
R=F(11,8)
tail=beta**3*M*R**2/6/(1-beta*R**2/4)
root=F(309,1000)
assert root**2>T
c=F(27,400)
upper=beta*C+beta**2*T/2+tail+(beta**2*root*C+tail)**2
assert upper<c
d=1-12*c
a,b=F(159,1000),F(98,1000)
assert d>=a and d-c*c/a>=a
assert d-12*c*c/(1-6*c)>=b and d-c*c/b>=b
assert c*c/(a*b)<F(3,10)
print('One pair upper %.10f, cut rho squared upper %.10f'%(float(upper),float(c*c/(a*b))))

b2=F(1435,10000)
assert d-c*c/b>b2 and c*c/(a*b2)<F(1,5)
assert d>=2*c
x=c/F(418,1000)
assert x>d/2 and x*x-d*x+c*c<0
print('Two or more right layers give %.10f, bulk rho below .418'%(float(c*c/(a*b2))))

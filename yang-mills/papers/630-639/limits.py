"""Wilson column bounds in DCXXXVII, rational intervals only."""
from fractions import Fraction as Q
from math import factorial
def exp_bounds(x):
    k=34
    assert 0<x<3
    l=sum(x**i/factorial(i) for i in range(k+1))
    return l, l+x**(k+1)/factorial(k+1)/(1-x/(k+2))

for m,x,h,r,n,qu,cl in [
    (Q(1,64),Q(4,5),Q(4,15),Q('.589'),7,Q('.985'),Q('.724')),
    (Q(1,48),Q(3,4),Q('.03'),Q('.6226'),60,Q('.998'),Q('.718'))
]:
    z0,z1=exp_bounds(h)
    t=exp_bounds(1/x+8*x*m)[1]
    assert (t-1)/(t+1)<r and r*z1<1
    bound=12*m*x/h*((z1-1)/(1-r*z1)+(1-1/z1)/(1-r/z0))
    assert bound<qu
    lower=1-4/r**2/z0**(2*n)
    assert lower>cl
    print("m <=",m,"q <",qu,"c >",cl,"rate x ell =",h/x)

y0,y1=map(Q,['1.4764147191','1.4764147192'])
z0,z1=exp_bounds(y0)[0], exp_bounds(y1)[1]
def rhs(z):
    return 1+1/z+4/(3*(1+z))
assert y0<rhs(exp_bounds(y0)[1]) and y1>rhs(exp_bounds(y1)[0])
lo=y0/(12*(1+z1))-1/(18*(1+z0)**2)
hi=y1/(12*(1+z0))-1/(18*(1+z1)**2)
assert Q('.02095931')<lo<hi<Q('.02095932')
print('Uniform positive rate threshold of the envelope between .02095931 and .02095932.')


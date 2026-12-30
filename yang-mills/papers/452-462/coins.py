"""Verify CDLV parts 8-9 by exact binomial expectations and exhaustive trees."""
import numpy as np
from scipy.special import softmax
from scipy.stats import binom
rng=np.random.default_rng(45509)
def eq(a,b):
    np.testing.assert_allclose(a,b,atol=1.e-11,rtol=3.e-9)
def node(pi,n,m):
    if n==0:
        return 1.,0.,1.
    f,g=softmax(rng.uniform(-1.5,1.5,(2,3)),axis=1)
    P=pi*f+(1-pi)*g
    Q=(1-pi)*f+pi*g
    r=pi*f/P
    d=r*(1-pi)+pi*(1-r)
    c=r*(1-pi)/d
    u=c*(1-c)
    D=u+pi*(1-pi)*(2*c-1)**2
    eq(c,f/(f+g))
    eq(d*D,pi*(1-pi)*Q/(f+g))
    eq(Q@(1/(d*D)),2/(pi*(1-pi)))
    k=np.arange(m+1)
    t=k/m
    weights=binom.pmf(k[None,:],m,c[:,None])
    ac=(m-2)/(m-1)*t*(1-t)
    re0=.5*(2*t-1)**2
    re1=2*t*(1-t)/(m-1)
    assert (ac+np.maximum(re0,re1)<=1+1.e-12).all()
    A=weights@ac
    B=weights@(2*pi*(1-pi)*re0+(1-2*pi*(1-pi))*re1)
    eq(A+B,D)
    accepted=A/(A+B)
    gamma=1-2/m
    eq(accepted,gamma*f*g/(P*Q))
    descendants=np.array([node(x,n-1,m) for x in r])
    survive=Q@(accepted*descendants[:,0])
    cost=1+pi/(1-pi)+(1-pi)/pi+Q@((2*m/d+2)/D+accepted*descendants[:,1])
    finalvar=P@(r*(1-r)*descendants[:,2])/(pi*(1-pi))
    eq(survive,gamma**n*finalvar)
    assert cost*pi*(1-pi)<=n*(4*m+5)+1.e-10
    return survive,cost,finalvar
for i in range(40):
    n=i%4+1
    node(rng.uniform(.02,.98),n,4*n)
print('L6: binomial race probabilities and live expected costs passed on 40 trees.')

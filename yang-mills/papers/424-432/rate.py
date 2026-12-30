"""Check the loss-to-gap comparison on exactly soluble two-state systems."""
from fractions import Fraction as Q
from itertools import product
from math import exp, log, log1p
signs=(-1,1)
def K(x,n,u,v):
    return (1+u*v*x**n)/2

def trial(x,b,j,s):
    # Sum over the two exterior spins, then over the spins in the reading.
    r=x**b
    a=x**j*(1-r)/(1-r*x**(2*j))
    V=Q(0)
    q=Q(0)
    for l,v in product(signs,repeat=2):
        pair=K(x,2*j+b,l,v)
        pred=sum(K(x,j,l,g)*K(x,b,g,h)*K(x,j,h,v)*(g-h)
                 for g,h in product(signs,repeat=2))/pair
        assert pred==a*(l-v)
        V+=pair*pred**2/2
        both=K(x,s+1,l,v)
        mean=sum(t*K(x,1,l,t)*K(x,s,t,v) for t in signs)/both
        q+=both*(1-mean**2)/2
    def variance(i):
        return 2*(1-r)**2*x**(2*i)/(1-r*x**(2*i))
    assert V==variance(j)
    assert q==(1-x*x)*(1-x**(2*s))/(1-x**(2*s+2))
    observed=2*a*a*q
    assert 0<=observed<=V-variance(j+1)
    assert observed/(V-variance(j+1))==((1-x**(2*s))/(1-x**(2*s+2))*
                                     (1-r*x**(2*j+2))/(1-r*x**(2*j)))
    assert 0<=x**(2*j)*(1-r)**2<=V

tests=0
for x,b,j in product((Q(1,4),Q(9,10),Q(99,100)),(1,2,5),(1,2,4,8)):
    for s in range(1,j+1):
        trial(x,b,j,s);tests+=1
print(tests,'exact two-state interior, band, variance and comparison formulas passed.')

# Check substitution where the enlarged slabs TOUCH at time zero on a
# finite ring. Here k is measured in fine time. No infinite-volume kernel.
def ring(N,b,k,x):
    assert N>4*k+2*b
    def pred(u,v):
        return sum(K(x,k,u,s)*K(x,b,s,t)*K(x,k,t,v)*(s-t)
                   for s,t in product(signs,repeat=2))/K(x,2*k+b,u,v)
    def corr(delta):
        return (x**delta+x**(N-delta))/(1+x**N)
    target=corr(2*k)-2*corr(2*k+b)+corr(2*k+2*b)
    H=2*k+b
    vpair=V=Q(0)
    for u,v,w in product(signs,repeat=3):
        p=K(x,H,u,v)*K(x,H,v,w)*K(x,N-2*H,w,u)/(1+x**N)
        vpair+=p*pred(v,u)*pred(v,w)
        V+=p*pred(v,u)**2
    assert 0<=target==vpair<=V
tests=0
for b,k,x in product((1,2,5),(1,3,6),(Q(1,4),Q(9,10),Q(99,100))):
    for margin in (1,5):
        ring(4*k+2*b+margin,b,k,x);tests+=1
print(tests,'periodic shared-endpoint projection identities passed.')

# Numerical convergence check for positive strides and a band of size sqrt(b).
def rate(b,k,s,m=0.7):
    r=exp(-m)
    x=exp(-m/b)
    total=0.
    for j in range(1,k*b):
        lag=min(s,j)
        u=x**(2*lag)
        v=r*x**(2*j)
        ratio=(1-u)/(1-u*x*x)*(1-v*x*x)/(1-v)
        drop=(1-x*x)/(x*x*(1-v))
        total+=log1p(ratio*drop)
    return total/(2*k*m)
for b in (16,64,256,1024,4096):
    a=rate(b,80,1); w=rate(b,80,int(b**.5))
    print('b=%4d, measured rate / true energy: single %.6f, growing %.6f'%(b,a,w))
assert abs(a-.5)<.01 and abs(w-1)<.02


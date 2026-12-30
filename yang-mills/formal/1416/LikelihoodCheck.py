"""Rational enclosures from the S^3 Haar Laplace transform series."""
from fractions import Fraction as F

def Z(t,n=160):
    a=s=F(1)
    for k in range(1,n+1):
        a*=t*t/(4*k*(k+1))
        s+=a
    q=t*t/(4*(n+1)*(n+2))
    assert 0<=q<1
    return s,s+a*q/(1-q)

def cost(z,d):
    t=z**d
    return (t+1/t+2)/4

for b in map(F,["1/100","1/10","1/2","1","2","4","8","12"]):
    x,y=Z(6*b); p,q=Z(4*b)
    lo,hi=x/q,y/p
    # Truncated exponential is a strict lower bound for exp(2b).
    term=s=F(1)
    for k in range(1,161):
        term*=2*b/k
        s+=term
    assert 1<lo<=hi<s
    # Monotone derivative of log Z implies two-step comparison.
    u,v=Z(5*b)
    assert v*v<x*p
    for d in [1,2,8,32]:
        assert 1<cost(lo,d)<=cost(hi,d)<cost(s,d)
    n=10**7
    print("beta",b,"ratio between",lo*n//1,"and",hi*n//1+1,"over",n)
print("32 cost comparisons passed")

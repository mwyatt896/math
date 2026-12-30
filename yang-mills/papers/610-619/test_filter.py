"""Exact polynomial checks plus a non-asymptotic example of cancellation."""
from math import comb
from fractions import Fraction as F

def q(J,k):
    return [sum(comb(J,l)*comb(J-l,i-l)*(-1)**(i-l) for l in range(k,i+1))
            for i in range(J+1)]

def value(c,z):
    v=0
    for t in reversed(c):
        v=v*z+t
    return v

count=0
for J in (4,9,17,26,40):
    for k in range(1,J+1):
        c=q(J,k)
        assert all(x==0 for x in c[:k]) and c[k]==comb(J,k)
        assert sum(map(abs,c))<=3**J
        for i in range(17):
            z=F(i,16)
            assert value(c,z)==sum(comb(J,l)*z**l*(1-z)**(J-l) for l in range(k,J+1))
            count+=1
print("Exact binomial and monomial evaluations",count)
J,k,m=50,25,2
c=q(J,k)
zl=F(1,4); zh=F(3,4)
eps=value(c,zl)/zl**m
assert (k-m)*1 > (J-m)*zl and 0<eps<F(1,50)
for i in range(101):
    z=F(i,100)
    val=value(c,z)
    assert 0<=val<=1
    if z<=zl: assert val<=eps*z**m
    if z>=zh: assert 1-val<=eps
    assert val-eps*z**m<=int(z>=zl)
# Signed vectors, columns close in a transition interval
atoms=[F(1,10), F(49,100), F(99,100)]
v1=[1,1000,12];v2=[0,1000,11]
def product(f,g,j):
    return sum(a*b*z**j for a,b,z in zip(f,g,atoms))
direct=sum((a-b)**2*value(c,z) for a,b,z in zip(v1,v2,atoms))
moment=sum(c[j]*(product(v1,v1,j)-2*product(v1,v2,j)+product(v2,v2,j)) for j in range(J+1))
assert direct==moment and 0<direct<2
print("Minorant, tail factor and exact cancellation checks passed")
# Powers for the primary and relaxed comparison
for t in [F(i,100) for i in range(101)]:
    s=1+F(25,1000)*t
    T=1+F(4,1000)*t
    B=F(7,2)+F(1,10)*t
    assert B>=F(7,2)*s
    assert 4*(B-2*T)>=4*T+1
    losses=[B-2-F(3,2)*T, B-2-F(3,2)*s,2*(s-1), 2-T]
    assert min(losses)-3*(T-1)>=F(38,1000)*t
    assert 5*(T-1)>=F(20,1000)*t
print("Power accounting for 101 choices of log(q)/log(b) passed")

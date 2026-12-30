"""Exact finite controls for quaternion identities and the beta mixture."""
from itertools import product
from fractions import Fraction as F
from math import factorial as fac, comb
def conj(u):
    return (u[0],-u[1],-u[2],-u[3])
def mul(u,v):
    a,b,c,d=u
    e,f,g,h=v
    return (a*e-b*f-c*g-d*h,a*f+b*e+c*h-d*g,a*g-b*h+c*e+d*f,a*h+b*g-c*f+d*e)
def dot(u,v):
    return sum(i*j for i,j in zip(u,v))
def unit(u):
    return tuple(F(z,dot(u,u)) for z in conj(u))
basis=[(0,1,0,0),(0,0,1,0),(0,0,0,1)]
qs=[x for x in product(range(-1,2),repeat=4) if any(x)]
for u,v in product(qs,repeat=2):
    U=dot(u,u); V=dot(v,v)
    a=dot(v[1:],v[1:])
    b=dot(u[1:],u[1:])
    c=dot(u[1:],v[1:])
    d=a*b-c*c
    q=U*V-mul(mul(mul(u,v),conj(u)),conj(v))[0]
    assert q==2*d
    grad2=0
    for e in basis:
        z=mul(e,u)[1:]
        grad2+=(4*(a*dot(u[1:],z)-c*dot(v[1:],z)))**2
    assert grad2==16*d*(a*U-d)
print(len(qs)**2,'quaternion pairs, scaled defect and S3 tangent energy identities')
for n in range(41):
    for i in range(n+1):
        j=n-i
        assert F(fac(i)*fac(j),fac(n+1)*fac(i)**2*fac(j)**2)==F(comb(n,i),fac(n)*fac(n+1))
print('861 exact mixture coefficients')
for L in range(5,11):
    def step(x,i):
        return tuple((a+(j==i))%L for j,a in enumerate(x))
    def plaq(x,i,j):
        return {(x,i),(x,j),(step(x,i),j),(step(x,j),i)}
    U=plaq((0,0,0),0,1)
    V=plaq((L-1,L-1,0),0,1)
    assert not U&V
    links={((0,1,0),0),((L-1,L-1,0),0)}
    assert len(U&links)==len(V&links)==1
    assert all(len(plaq(x,i,j)&links)<=1 for x in product(range(L),repeat=3) for i,j in [(0,1),(0,2),(1,2)])
print('opposite plaquette patch checked at periods 5–10')

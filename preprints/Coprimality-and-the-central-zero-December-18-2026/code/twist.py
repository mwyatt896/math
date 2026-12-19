"""Enclose L(E twisted by -23,1) using the even functional equation."""
from flint import arb, ctx
from math import isqrt
import numpy as np
assert __debug__
ctx.prec=160
P=117223
T=50000
assert 4*T**3+3*T*T+316*T+1156<2**63
def prime_trace(p):
    if p==2:
        return p-sum((y*y+x*y-x**3+x*x+79*x-289)%2==0 for x in range(p) for y in range(p))
    leg=np.full(p,-1,dtype=np.int8)
    t=np.arange(1,(p+1)//2,dtype=np.int64)
    leg[t*t%p]=1
    leg[0]=0
    x=np.arange(p,dtype=np.int64)
    return -int(leg[(((4*x-3)*x-316)*x+1156)%p].sum(dtype=np.int64))
def coefficients():
    factor=[0]*(T+1)
    a=[0,1]
    for n in range(2,T+1):
        p=factor[n]
        if not p:
            for i in range(n*n,T+1,n):
                factor[i]=n
            a.append(prime_trace(n))
            assert a[-1]**2<=4*n
        else:
            d=n//p
            a.append(a[d]*a[p]-(p*a[d//p] if p not in (2,P) and d%p==0 else 0))
    assert [a[i] for i in (2,3,5,13,23,29)]==[-1,-3,-4,-6,-6,-6]
    return a

a=coefficients()
def chi(n):
    t=pow(n,11,23)
    return -1 if t==22 else t
assert chi(-2*P)==1
q=(-2*arb.pi()/(23*arb(2*P).sqrt())).exp()
part=arb(0)
for n in range(T,0,-1):
    part=(part+arb(2*a[n]*chi(n))/n)*q
tail=4*q**(T+1)/(1-q)
print(part,tail)
assert part-tail>5 and part+tail<6 and tail<arb('1e-7')

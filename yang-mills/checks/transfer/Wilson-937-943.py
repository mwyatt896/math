"""Exact checks of threshold boundaries on binary Markov paths."""
from fractions import Fraction as Q
from itertools import product
from math import comb
def run(n,h,p,rare=False):
    # n independent stationary bits. State is number of ones.
    pi=[Q(comb(n,i),2**n) for i in range(n+1)]
    T=[[sum(comb(i,a)*comb(n-i,j-a)*p**(i+j-2*a)*(1-p)**(n-i-j+2*a)
            for a in range(max(0,i+j-n),min(i,j)+1)) for j in range(n+1)] for i in range(n+1)]
    if rare:
        plus=[comb(n,i)*(1-p)**i*p**(n-i) for i in range(n+1)]
        minus=plus[::-1]
        pi=[(x+19*y)/20 for x,y in zip(plus,minus)]
        T=[[(x*a+19*y*b)/(20*z) for a,b in zip(plus,minus)]
           for x,y,z in zip(plus,minus,pi)]
    assert all(sum(row)==1 for row in T)
    event=[Q(i>n//2 if rare else i==n) for i in range(n+1)]
    post=[event]
    def step(v):return [sum(x*y for x,y in zip(row,v)) for row in T]
    for _ in range(h):post.insert(0,step(post[0]))

    err=sum(m*abs(a-b) for m,a,b in zip(pi,event,post[0]))
    def var(v):return sum(x*y*(1-y) for x,y in zip(pi,v))
    assert var(post[0])<=err
    loss=Q(0); cross=Q(0); coarea=Q(0)
    def clip(x):return max(Q(1,4),min(Q(3,4),x))
    for u,v in zip(post,post[1:]):
        d=sum(pi[i]*T[i][j]*(u[i]-v[j])**2 for i,j in product(range(n+1),repeat=2))
        assert d==var(u)-var(v)
        loss+=d
        for row,mass in zip(T,pi):
            lo=sum(x for x,y in zip(row,v) if y<=Q(1,4))
            hi=sum(x for x,y in zip(row,v) if y>=Q(3,4))
            cross+=2*mass*lo*hi
            s=t=Q(0)
            for x,y in sorted(zip(v,row)):
                coarea+=2*mass*y*(clip(x)*s-t)
                s+=y;t+=y*clip(x)
    assert loss<=err and cross<=8*err
    assert coarea**2<=16*h*err**2
    return float(err),float(cross),float(coarea)
for n,h,p,rare in product([3,5,7],[1,2,4],[Q(1,4),Q(1,8),Q(1,16)],[False,True]):
    run(n,h,p,rare)
print('54 exact posterior and conditional refresh checks passed')
r=Q(745,1000)
assert 5*r*r+3*r>5
constant=4*r*r+(1+r*r)/4
assert constant<Q(261,100)
print('log odds upper coefficient',float(constant))

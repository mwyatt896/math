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


    delta=sum(w*abs(x-y) for w,x,y in zip(pi,post[0],event))
    for k in (1,2,3):
        R=((1-p)/p)**(2*k)
        beta=(R-1)**2/(4*R)
        total=Q(0); boundary=Q(0)
        def clip(x):return max(Q(1,4),min(Q(3,4),x))
        for u,v in zip(post,post[1:]):
            for i,row in enumerate(T):
                indices=range(max(0,i-k),min(n,i+k)+1)
                variance=sum(w*(x-u[i])**2 for w,x in zip(row,v))
                radius=max(abs(u[l]-u[i]) for l in indices)
                for l in indices:
                    ratios=[a/b for a,b in zip(T[l],row)]
                    assert max(ratios)<=R*min(ratios)
                    assert sum(w*(z-1)**2 for w,z in zip(row,ratios))<=beta
                assert radius**2<=beta*variance
                total+=pi[i]*radius**2
                vals=[clip(u[l]) for l in indices]
                boundary+=pi[i]*(max(vals)-min(vals))
        assert total<=beta*delta
        extra=max(Q(0),boundary-16*beta*delta)
        assert extra**2<=32*h*beta*delta**2
    return delta
for n,h,p,rare in product([3,5,7],[1,2,4],[Q(1,4),Q(1,8),Q(1,16)],[False,True]):
    run(n,h,p,rare)
print("162 threshold-boundary and squared-oscillation cases passed")
assert 4*Q(27,1000)**2==Q(2916,1000000)

"""Exact checks of posterior stopping and adaptive edits on binary Markov paths."""
from fractions import Fraction as Q
from itertools import product
from math import comb
def run(n,h,p,k,rare=False):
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
    def evolve(masked):
        v=pi[:]
        for j in range(h):
            if masked:
                for i in range(n+1):
                    guesses=[post[j][z]>Q(1,2) for z in range(max(0,i-k),min(n,i+k)+1)]
                    if not all(b==bool(masked-1) for b in guesses):v[i]=0
            v=[sum(v[i]*T[i][z] for i in range(n+1)) for z in range(n+1)]
        return v
    assert evolve(0)==pi
    zero,one=evolve(1),evolve(2)
    fail=1-sum(y if b else x for x,y,b in zip(zero,one,event))
    err=sum(m*abs(x-y) for m,x,y in zip(pi,event,post[0]))
    # log odds change per altered bit <= 2 log((1-p)/p)
    R=((1-p)/p)**(2*k)
    assert fail <= (2+R)*err
    for v in post[:-1]:
        for x,y in zip(v,v[1:]):
            assert y>=x and y*(1-x)<=((1-p)/p)**2*x*(1-y)
    return fail,err
for n,h,p,k in product([3,5,7],[1,2,4],[Q(1,4),Q(1,8),Q(1,16)],[0,1,2]):
    run(n,h,p,k)
print("81 exact posterior path tests passed")

for k in (1,2,3):
    fail,err=run(37,8,Q(1,8),k,True)
    bound=(2+7**(2*k))*err
    assert bound<Q(1,20)
    print(k,float(fail),float(bound))
fail,err=run(25,8,Q(1,8),3,True)
assert (2+7**6)*err>1
print("25-bit loose upper bound",float((2+7**6)*err))

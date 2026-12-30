"""Exact sign controls. Three groups, keeping one per update. Independent Y."""
from fractions import Fraction as Q
from math import comb
from itertools import product
s=Q(1); lower=Q(0)
for j in range(12):
    lower+=s*(Q(j,3)-Q(18,25))
    s*=Q(9,(j+1)*(j+2))
assert lower>0  # all remaining terms positive
def check(n,t):
    p=(1+t)/2
    w=[comb(n,j)*p**j*(1-p)**(n-j) for j in range(n+1)]
    post=[(a-w[n-j])/(a+w[n-j]) for j,a in enumerate(w)]
    v=[Q(0)]*5
    total=Q(0)
    for i,j,k in product(range(n+1),repeat=3):
        mass=(w[i]*w[j]*w[k]+w[n-i]*w[n-j]*w[n-k])/2
        total+=mass
        x=Q(2*(i+j+k)-3*n,3*n)
        g=[(Q(2*s-n,n)+2*t*post[s])/3 for s in (i,j,k)]
        for l,y in enumerate([x*x,x*g[0],g[0]**2,g[0]*g[1],x*t*post[i]]):
            v[l]+=mass*y
    assert total==1
    I,c,d,e,h=v
    assert I==t*t+(1-t*t)/(3*n) and c==d
    W=sum(w[s]*(t*post[s])**2 for s in range(n+1))
    a=I**2-c**2
    b=I**2-2*c**2+(d**2+2*e**2)/3
    ratio=a*a/(I**2*b)
    probe=(h*h/(I*W))**2
    raw=(I/(t*t+(1-t*t)/n))**2
    assert 0<ratio<=1 and 0<probe<=1 and 0<raw<=1
    print(n,t,*[round(float(z),7) for z in (ratio,raw,probe)])
for n in [2,4,8,12]:
    for t in [Q(1,2),Q(3,4)]: check(n,t)

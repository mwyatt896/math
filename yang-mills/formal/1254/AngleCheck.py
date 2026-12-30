"""Exact tests of the finite seam identities and the slow-ray obstruction."""
from fractions import Fraction as Q
from itertools import product
from collections import defaultdict
def test_chain(a,b,n):
    # Positive two-state transfer kernel, periodic law proportional to product.
    weight={}
    for x in product((0,1),repeat=n):
        t=1
        for i in range(n):
            t*=a if x[i]==x[i-1] else b
        weight[x]=t
    Z=sum(weight.values())
    def inner(f,g):return sum(weight[x]*f[x]*g[x] for x in weight)/Z
    def project(f,J):
        key=lambda x: tuple(x[i] for i in J)
        num=defaultdict(int)
        den=defaultdict(int)
        for x,w in weight.items():
            num[key(x)]+=f[x]*w
            den[key(x)]+=w
        return {x:Q(num[key(x)],den[key(x)]) for x in weight}
    i=n//2
    for t in range(2,i):
        O={x:Q(2*x[t]-1) for x in weight}
        C=lambda k:inner(O,{x:O[tuple(x[(2*k-j)%n] for j in range(n))] for x in weight})
        F=project(O,[0])
        B=project(O,[0,i])
        Y=project(O,[1,i+1])
        W=project(F,[1,i+1])
        d={x:B[x]-F[x] for x in weight}
        assert inner(B,B)==C(0)
        assert inner(Y,Y)==C(1)
        assert inner(F,Y)==inner(F,F)
        D=inner(d,d)
        assert C(0)==inner(F,F)+D
        cost=inner(F,F)-inner(W,W)
        ratio=cost/inner(F,F)
        assert C(0)<=(1-ratio)*C(1)+D
        if a==2 and b==1 and n==8 and t==2:
            print("Periodic 2-state control, length 8, transfer [[2,1],[1,2]], O at 2")
            print("C0, C1, midpoint-square, antipodal defect:",C(0),C(1),inner(F,F),D)
            assert D>0
for n in (6,8,10):
    for a in (2,3,4):
        test_chain(a,1,n)
print("18 periodic-chain seam tests passed")
checks=0
for i in range(1,80):
    eta=Q(i,10)
    r=(16-eta)/(16+eta)
    t=eta/(2*(32+eta))
    for j in range(21):
        b=r+(1-r)*j/20
        for k in range(11):
            c=b*b+(b-b*b)*k/10
            h=2*(b+c)/(1+2*b+c)
            necessary=(h-t)**2/((h+t)*(1+t))
            assert necessary>1-eta/8+eta**2/(8*(32+eta)*(1+t))
            checks+=1
print(checks,"slow-ray threshold checks passed")
# A single-state check misses the sum of two states.
R=((Q(1),Q(-3,4)),(Q(-3,4),Q(1)))
# Both eigenvalues positive. Both diagonal values exceed 1/2.
assert R[0][0]*R[1][1]>R[0][1]**2 and sum(map(sum,R))/2<Q(1,2)
print("Two-state off-diagonal control passed")

"""Exact power and finite geometry checks for volume XXI. No continuum or Wilson simulation."""
from fractions import Fraction as Q
from itertools import product
from math import prod
import random
def ex(x): return Q(str(x))
B=ex(1.995)
s=ex(.52)
R=ex(.99)
l=ex(.08)
h=1+s-B
assert R*ex(4.005)<2*B and R*ex(1.005)<1
assert 1-R/2 < s
assert Q(3,2)+2-2*R+h < ex(1.05)
assert s+ex(2.5)-B < ex(1.05)
assert s+2-2*R < ex(.8) and (s+ex(1.05))/2 < ex(.8)
assert 2+h-min(B,2*R) < ex(-.20) and h/2 < ex(-.20)
assert B+ex(.20)>2 and 3+B-s>4
assert ex(.9)*ex(4.01) < B*2 and ex(.9)*ex(1.01)<1
decays={'outer quadratic':2*B+ex(.2)*l,'inner cubic':3*B-3*l,
        'face Taylor':4*B,'Hessian shells':2*B+ex(.96)*l,
        'centered cross':3+B-2*l,'polynomials':1+2*B-4*l}
assert min(decays.values()) > ex(4.005)
assert B>ex(1.8) and B>ex(1.52)
assert 4*B < 8
print("C2-C5 discarded exponents", {k:str(v) for k,v in decays.items()})
# Directly invert cross-section counts, including the half-period once.
checks=0
for L in product([4,8,10,14,16,22,32,38], repeat=3):
    bins=[0]*4
    for x in product(*(range(n) for n in L)):
        y=max(min(a,n-a) for a,n in zip(x,L))
        bins[0 if y<4 else y.bit_length()-2]+=1
    box=lambda t:prod(min(n,2*t-1) for n in L)
    assert bins==[box(4)]+[box(8*j)-box(4*j) for j in (1,2,4)]
    checks+=1
print("Shell counts verified for",checks,"wrapped geometries")
rng=random.Random(544)
for _ in range(400):
    m=rng.randrange(1,7)
    theta=Q(rng.randrange(5),5)
    lags=[Q(1)]
    for j in range(1,rng.randrange(1,20)):
        lags.append(lags[-1]*Q(rng.randrange(11),10))
    cost=sum(8**j*max(0,lags[j]-theta*lags[j-m]/8**m) for j in range(m,len(lags)))
    assert (1-theta)*sum(8**j*v for j,v in enumerate(lags)) <= Q(8**m-1,7)+cost
print('400 exact summable-error recurrences')
for a,b,c in product(range(1),range(2),range(3)):
    for m in (5,7):
        maps=set()
        for x in product(range(m),repeat=4):
            y=[x[0],0,0,0]
            for i,j in enumerate((a,b,c),start=1):
                y[i]+=x[i]
                y[j]-=x[i]
            maps.add(tuple(t%m for t in y))
        assert len(maps)==m**4
print('Six diagonal averaging trees are bijections modulo 5 and 7')

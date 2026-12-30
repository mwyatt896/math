from fractions import Fraction as F
from math import comb, factorial, log
def c(r,s):
    return F(comb(2*r-s,r),comb(2*r,r))
count=0
for r in range(1,41):
    for n in range(1,2*r+1):
        assert sum(c(r,s)*comb(n,s)*((s==n)+(-1)**(s+1)) for s in range(1,min(n,r)+1))==1
        count+=1
print(count,'monomial identities')
z=sum(F(1,factorial(i)*factorial(i+1)) for i in range(30))
print(float(z),log(float(z)))
# Shared sign, binary observation of accuracy 3/4. Compute exact loss.
for k in range(1,101):
    loss=F(0)
    for n in range(k+1):
        p=F(3**n,4**k)
        q=F(3**(k-n),4**k)
        loss+=comb(k,n)*2*p*q/(p+q)
    assert 0<loss**2<=F(3,4)**k
print('100 binary affinity controls')
# Integer collinear temporal fields. Normalizer evaluated by positive series.
def u(x):
    return log(sum((x*x/4)**i/(factorial(i)*factorial(i+1)) for i in range(40)))
from itertools import product
for a,b,d,e in product((-1,0,1),repeat=4):
    for w in range(-4,5):
        assert abs(u(w+a+d)+u(w+b+e)-u(w+a+e)-u(w+b+d))<=2*u(2)+1e-12
print('729 numerical rectangle controls')

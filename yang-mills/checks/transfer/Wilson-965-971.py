from fractions import Fraction as F
from math import comb,factorial,sqrt,log
from itertools import product
total=0
for r in range(1,16):
    for n in range(1,65):
        d=1-sum(F(comb(r,s),comb(2*r,s))*comb(n,s)*((n==s)+(-1)**(s+1)) for s in range(1,min(n,r)+1))
        a=0 if n<=2*r else (-1)**r*F(factorial(n)*factorial(n-r-1)*factorial(r),factorial(n-2*r-1)*factorial(2*r)*factorial(n))
        assert d==a
        total+=1
print(total,'exact remainder identities')
def Z(x):
    return sum((x*x/4)**i/(factorial(i)*factorial(i+1)) for i in range(35))
p=(sqrt(17)-1)/4
u=(1+3*p*p)/4
v=(6+8*p+2*p*p)/16
L=log(1+(Z(2)**4-1)*u)/4
print('exponent',L,'threshold',1/L,'M',sqrt(v)*(Z(4)**2-1),'sign rate',-.1*log(.1)-.9*log(.9)+.1*log((1+Z(4))/2))
for n in (1,2):
    for x in product(range(41),repeat=n):
        lhs=1
        for i in x: lhs*=Z(sqrt(i/10))**2
        assert lhs<=1+(Z(2)**(2*n)-1)*sum(x)/(40*n)+1e-10
print('1722 chord checks')
# Direct tiny gauge model with independent tilted signs at one star.
# Each side's two fields are rotations by signs of the same gauge.
for n in (1,2):
    labels=list(product((-1,1),repeat=n+1))
    def weight(x,y):
        ans=0
        for a,b in product((-1,1),repeat=2):
            w=(1+a*x[0]*.6)*(1+b*y[0]*.6)/4
            for i in range(1,n+1): w*=Z(a*x[i]+b*y[i])
            ans+=w
        return ans
    W={(x,y):weight(x,y) for x,y in product(labels,repeat=2)}
    bound=1+(Z(2)**(2*n)-1)*u
    assert max(W[x,y]*W[b,c]/(W[x,c]*W[b,y]) for x,y,b,c in product(labels,repeat=4))<=bound
print('4352 discrete rectangle checks')

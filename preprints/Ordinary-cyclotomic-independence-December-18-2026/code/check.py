from collections import Counter
from fractions import Fraction as F
from itertools import product

if not __debug__:
    raise RuntimeError("Enable assertions")


def multiply(A, B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]


# Check the determinant and Fricke identity over exact rationals.
for q, N in product([25, 49, 125], [11, 37, 389]):
    for a in range(1, q):
        if a % (7 if q==49 else 5)==0:
            continue
        v = -pow(a*N, -1, q) % q
        M = [[(a*N*v+1)//q,a],[N*v,q]]
        assert M[0][0]*q-a*N*v==1
        lhs = multiply([[1,F(a,q)],[0,1]],[[0,-1],[N*q*q,0]])
        rhs = multiply(M, multiply([[0,-q],[N*q,0]],[[1,F(v,q)],[0,1]]))
        assert lhs==rhs
print("Fricke matrices and determinants passed.")
for p,b in [(5,2),(5,3),(5,4),(7,2),(7,3)]:
 q=p**b
 units=[j for j in range(q) if j%p]
 tame=[j for j in units if pow(j,p-1,q)==1]
 assert len(tame)==p-1
 # counts in the two Gauss sums before orthogonality, at u=1, 2
 def reduce(c):
  return [c[i]-c[i%(q//p)+(p-1)*(q//p)] for i in range((p-1)*(q//p))]
 for u in [1,2]:
  raw=Counter()
  for i in units:
   for j in units:
    z=pow(i*j*u,p-1,q)
    raw[(i+j)%q]+=p*(z==1)-(z%(q//p)==1)
  rhs=Counter()
  for i in units:
   for w in tame:
    rhs[(i+w*pow(i*u,-1,q))%q]+=p
  assert reduce(raw)==reduce(rhs)
 h=b//2
 for c in units:
  direct=Counter((a+c*pow(a,-1,q))%q for a in units)
  short=Counter()
  for s in range(p**(b-h)):
   if (s*s-c)%p**h==0:short[(s+c*pow(s,-1,q))%q]+=p**h
  assert reduce(short)==reduce(direct) and sum(short.values())<=2*p**(b-h)
 print(q,len(units),'pass')
points = 1+sum((y*y+y-x**3-x*x+2*x)%11==0 for x in range(11) for y in range(11))
assert points == 16
print('389:',points)

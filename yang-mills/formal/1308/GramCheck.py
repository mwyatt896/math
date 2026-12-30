from itertools import combinations, product
from math import comb
w=(0,2,5,7,8,3,6,1)
U=(13,8,14,11)
for a,b in combinations(range(4),2):
 top=sum(max(w[a+4*i],w[b+4*j]) for i,j in product(range(2),repeat=2))
 assert top==U[a]+U[b]
 print('plane',a,b,'weight',top)
assert [i for i in range(8) if w[i]<w[7]]==[0]
assert [i for i in range(4) if w[i]<w[1]]==[0]
assert [i for i in range(4) if w[i]<w[2]]==[0,1]
assert all(((d+1)*comb(d,d//2))**2<=6**d for d in range(201))
def shift(v,i):
 return tuple(x+(a==i) for a,x in enumerate(v))
# Twice the nonnegative edge weights; j is (origin,axis zero)
def score(v,a):
 t=v[0]
 if a==0:
  if t:return 1/2
  return 2*int(v!=(0,0,0,0) and len({x%2 for x in v[1:]})==1)
 b,c=[i for i in (1,2,3) if i!=a]
 return (v[b]+v[c]+(t if t<=0 else t-1))%2
n=0
for v in product(range(-3,4),repeat=4):
 for a,b in combinations(range(4),2):
  edges=[(v,a),(v,b),(shift(v,b),a),(shift(v,a),b)]
  c=[score(*x) for x in edges]
  assert min(c)>=0
  assert sum(c)==(0 if ((0,0,0,0),0) in edges else 2)
  n+=1
print('Exterior certificate verified for',n,'plaquettes.')

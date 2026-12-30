"""Finite combinatorial controls and rational upper bounds. No simulation."""
from itertools import combinations,product
from fractions import Fraction as F
def check(L):
    def step(x,i):return tuple((v+(j==i))%L for j,v in enumerate(x))
    faces=[]
    for x in product(range(L),repeat=3):
        for i,j in combinations(range(3),2):
            faces.append(frozenset([(x,i),(x,j),(step(x,i),j),(step(x,j),i)]))
    nbr={}
    for p in faces:
        for i in p:nbr.setdefault(i,set()).update(p-{i})
    assert max(map(len,nbr.values()))==12
    keys=set()
    for p,q in combinations(faces,2):
        assert len(p&q)<=1
        assert all(len(q-nbr[i])>=2 for i in p-q)
        assert p^q not in keys
        keys.add(p^q)
    print(L,len(faces),len(keys))
for L in (4,6):check(L)
k=F(781,1000)
assert 2*k*k+k>2
term=S=F(1)
for i in range(1,25):
    term*=F(6,i);S+=term
assert S+term*F(6,25)/(1-F(6,26))<404
for L in (32,40,48,64):
    u=20*k**(L-2)
    eps=(1+u)**2-1
    assert eps<1
    print('length',L,'upper predictable fraction',float((eps/(1-eps))**2))
z=t=F(1)
for j in range(1,10):
    t*=F(9,j*(j+1));z+=t
assert z>20 and F(404,20)-1<20

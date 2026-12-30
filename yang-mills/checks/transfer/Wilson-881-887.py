"""Exact graph checks, rational contraction bounds, and a conditional channel control."""
from fractions import Fraction as Q
from itertools import product, combinations
from random import Random
from collections import deque
rng=Random(881)
def graph(L):
    vertices=list(product(range(L),repeat=3))
    def shift(x,i):return tuple((v+(j==i))%L for j,v in enumerate(x))
    squares=[]
    for x in vertices:
        for i,j in combinations(range(3),2):
            squares.append({(x,i),(x,j),(shift(x,i),j),(shift(x,j),i)})
    assert len([q for q in squares if q&squares[0]])==13
    edges=[(x,i) for x in vertices for i in range(3)]
    for trial in range(3):
        if trial:rng.shuffle(edges)
        adj={x:[] for x in vertices}
        lengths=[]
        for x,i in edges:
            y=shift(x,i)
            queue=deque([x]);dist={x:0}
            while queue and y not in dist:
                a=queue.popleft()
                for b in adj[a]:
                    if b not in dist:
                        dist[b]=dist[a]+1
                        queue.append(b)
            if y in dist:lengths.append(dist[y])
            adj[x].append(y);adj[y].append(x)
        V=L**3
        assert 4*lengths.count(3)>=3*V
        assert sum(d**3 for d in lengths if d>=16)<=512*V**3
        print('L, order, 3-paths:',L,trial,lengths.count(3))
for L in (4,6,8):graph(L)
def tail(x):return (1+x)/(1-x)**3-1
for L,s in [(32,25),(64,30),(128,34),(256,39)]:
    a=Q(781,1000)**s
    b=tail(a*a)/(1-tail(a))
    print('L, s, additive cap:',L,s,float(6*L**2*(L//s)*b))
# Z uniform sign. X=(A,B) independent flips given Z of means aZ,bZ.
# g=A. q=E[Z|X]. Normalized reverse gain is exactly the preceding loss factor.
for a,b in product([Q(1,10),Q(1,1000)],[Q(1,2),Q(4,5)]):
    I=c=Q(0)
    for i,j in product([-1,1],repeat=2):
        mass=(1+a*b*i*j)/4
        q=(a*i+b*j)/(1+a*b*i*j)
        I+=mass*q*q
        c+=mass*q*i
    gamma=c*c/I
    assert c==a and gamma/(a*a)==1/I
    print('a,b,capture,ratio:',a,b,float(gamma),float(gamma/(a*a)))

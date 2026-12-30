"""Exact whole-span tests of the new sequential repair on a periodic binary model."""
from fractions import Fraction as Q
from itertools import product, combinations
from collections import defaultdict
n=10
X=list(product((-1,1),repeat=n))
w=[2**sum(a==b for a,b in zip(x,x[1:]+x[:1])) for x in X]
def dot(f,g):return sum((a*b*c for a,b,c in zip(f,g,w)),Q(0))/sum(w)
def norm(f):return dot(f,f)
def sub(f,g):return [a-b for a,b in zip(f,g)]
def add(f,g):return [a+b for a,b in zip(f,g)]
def project(f,S):
    ids=[tuple(x[i] for i in S) for x in X]
    m=defaultdict(int);v=defaultdict(Q)
    for i,p,t in zip(ids,w,f):m[i]+=p;v[i]+=p*t
    return [v[i]/m[i] for i in ids]
B=5
sets=[(1,6,9,4)+s for s in [(2,3),(2,5),(3,7),(5,8)]]
def walk(f,seq):
    for s in seq:f=project(f,s)
    return f
def run(a,b):
    o=[a*x[2]+b*x[3] for x in X];r=[a*x[-2]+b*x[-3] for x in X]
    y=project(o,[1,6]);z=project(r,[9,4])
    u=project(o,[1,4]);v=project(r,[9,6])
    c=norm(project(o,[0,5]));err=dot(y,z)-c
    assert c==dot(o,r) and norm(y)==norm(z)
    assert err==dot(sub(u,y),sub(v,z)) and abs(err)<=norm(sub(u,y))==norm(u)-norm(y)
    assert project(y,[0])==project(z,[0])
    q=project(o,[0]);mid=[(s+t)/2 for s,t in zip(y,z)]
    for _ in range(2):
        t=walk(q,sets)
        assert 2*(2*dot(q,y)-norm(t)-c+norm(sub(t,mid)))==norm(y)-c+err
        q=add(q,project(walk(sub(y,t),reversed(sets)),[0]))
    print(a,b,'C1-C0',norm(y)-c,'b',err,'upper',norm(sub(u,y)))
    return err
assert any([run(a,b) for a,b in [(1,0),(0,1),(1,1),(1,-1)]])

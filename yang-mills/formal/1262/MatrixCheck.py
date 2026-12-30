"""Exact whole-span tests of the new sequential repair on a periodic binary model."""
from fractions import Fraction as Q
from itertools import product, combinations
from collections import defaultdict
n=8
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
sets=[(1,5)+s for s in [(2,3),(2,4),(2,6),(3,7),(4,6),(4,7),(6,7),(3,4)]]
def walk(f,seq):
    for s in seq:f=project(f,s)
    return f
def run(a,b):
    O=[a*x[2]+b*x[3] for x in X]
    y=project(O,[1,5]);L=project(O,[0,4])
    q=project(O,[0])
    E=sum(norm(sub(q,project(q,s))) for s in sets)/8
    old=E-norm(sub(L,q))
    def score(u):return 2*dot(y,u)-norm(walk(u,sets))-norm(L)
    assert score(q)>=old
    out=[norm(y),norm(L),old,score(q)]
    for _ in range(3):
        d=project(walk(sub(y,walk(q,sets)),reversed(sets)),[0,5])
        t=add(q,d)
        assert score(t)-score(q)==2*norm(d)-norm(walk(d,sets))>=norm(d)
        assert norm(y)-norm(L)-score(t)==norm(sub(y,walk(t,sets)))
        q=t;out.append(score(t))
    return out
def det(G):return G[0]*G[2]-G[1]**2
def psd(G):return G[0]>=0 and G[2]>=0 and det(G)>=0
def matrix(x,y,z):return [x,(z-x-y)/2,y]
def report(name,g):
    print(name, [round(float(t),9) for t in g], 'det',float(det(g)), 'PSD', psd(g))
G=[matrix(*t) for t in zip(run(1,0),run(0,1),run(1,1))]
for name,g in zip(['C1','C0','old','sweep','repair1','repair2','repair3'],G):report(name,g)
for i in range(3,len(G)): assert psd(sub(G[i],G[i-1]))
assert psd(sub(sub(G[0],G[1]),G[-1]))
assert det(G[0])>0
print('All four improvement matrices and final slack PSD, exact rational arithmetic.')
r=Q(1,10)
def basis_change(g):return [g[0],g[0]+r*g[1],g[0]+2*r*g[1]+r*r*g[2]]
last=basis_change(G[-1])
assert last[0]>0 and last[2]>0 and det(last)<0
report('repair3 on X2 and X2+X3/10',last)
assert G[1][2]>G[0][2]
print('Difference direction X3/10 fails even for the exact reflected comparison.')

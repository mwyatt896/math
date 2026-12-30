"""Exact checks for the mixing polynomial and parity counts."""
import itertools
import sympy as sp
p=sp.symbols('p1:4')
E=sp.Symbol('E')
P=sum(x*x for x in p)
s=E**2-P
L=sp.zeros(3)
for i,j in itertools.combinations(range(3),2):
    x,y,z=p[i],p[j],p[3-i-j]
    term=sp.diff(s**4,x,2,y,2)-sp.diff(s**4,E,2,z,2)
    c=E**2*z**2-x**2*y**2
    assert sp.expand(term-288*s**2+384*c)==0
    L[i,i]+=c
    L[j,j]+=c
    L[i,j]=-c
    L[j,i]=-c
assert L*sp.ones(3,1)==sp.zeros(3,1)
for i,j in itertools.combinations(range(3),2):
    A=L.extract([i,j],[i,j]).subs(E**2,P)
    assert sp.expand(A.det()-4*P*sp.prod(p)**2)==0
planes=list(itertools.combinations(range(4),2))
pairs=list(itertools.combinations_with_replacement(planes,2))
a=[sum(set(range(k)) <= (set(x)^set(y)) for x,y in pairs) for k in range(4)]
assert a==[21,9,5,3]
print('Cone derivatives, signed minors and parity counts',a)

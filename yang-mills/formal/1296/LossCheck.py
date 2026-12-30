"""Exact evidence on a fixed two-direction signal span for the frame test."""
from fractions import Fraction as Q
from itertools import product
X=list(product((-1,1),(-1,1),(0,1)))
def proj(f,key):
    return [Q(sum(y for y,z in zip(f,X) if key(z)==key(x)),sum(key(z)==key(x) for z in X)) for x in X]
def dot(a,b):
    return Q(sum(x*y for x,y in zip(a,b)),len(X))
def run(a,b):
    f=[a*x+b*y for x,y,r in X]
    g=proj(f, lambda z:(z[0]*z[2],z[1]))
    t=proj(f, lambda z:z[0]*z[2])
    assert proj(g,lambda z:z[0]*z[2])==t
    assert dot(f,f)-dot(g,g)==Q(a*a,2)
    assert dot(g,g)-dot(t,t)==b*b
    assert dot(f,f)-dot(t,t)>=dot(f,f)/2
    return dot(f,f)-dot(g,g),dot(g,g)-dot(t,t)
for a,b in product(range(-8,9),repeat=2): run(a,b)
print('Complementary losses (1,0),(0,1),(1,1):',run(1,0),run(0,1),run(1,1))
print('If the second record repeats the first, direction (0,1) loses zero in both.')

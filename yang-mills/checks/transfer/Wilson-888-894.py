"""Exact finite bridge tests. No Wilson sampling."""
from fractions import Fraction as F
from itertools import product
def mv(A,v):return [sum(a*b for a,b in zip(row,v)) for row in A]
def dot(x,y,w):return sum(a*b*p for a,b,p in zip(x,y,w))
def sub(x,y,t=1):return [a-t*b for a,b in zip(x,y)]
def test(k,l):
    P=[[7,k,1],[k,9,2],[1,2,6]]
    left=[3,l,4]; right=[l,2,5]
    M=[[left[i]*P[i][j]*right[j] for j in range(3)] for i in range(3)]
    mass=sum(map(sum,M))
    z=[F(sum(row),mass) for row in M]
    x=[F(sum(row),mass) for row in zip(*M)]
    A=[[M[i][j]/(mass*x[j]) for i in range(3)] for j in range(3)]
    R=[[M[i][j]/(mass*z[i]) for j in range(3)] for i in range(3)]
    u=[1,2,5];u=sub(u,[1]*3,dot(u,[1]*3,z))
    f=mv(A,u); h=mv(R,f); c=mv(A,h)
    I=dot(f,f,x);J=dot(u,u,z)
    b=dot(h,h,z)/I
    t=sub(c,f,b);v=dot(t,t,x)/I; rt=mv(R,t);d=dot(rt,rt,z)/I
    assert d>0 and 1<1/b<1/(b-v*v/d)==J/I
    assert J-I==I-dot(h,h,z)+dot(sub(u,h),sub(u,h),z)
    g=sub(f,t,v/d);rg=mv(R,g)
    assert dot(f,g,x)**2==J*dot(rg,rg,z)
    # Two reverse transitions starting at f in X
    j=mv(R,c)
    beta1=dot(h,h,z)/I;beta2=dot(c,c,x)/dot(h,h,z)
    assert beta1*beta2==dot(c,c,x)/I and dot(j,u,z)==dot(c,f,x)
    print(k,l,round(float(1/b),6),round(float(J/I),6))
for k,l in product((1,3,5),(1,4,7)):test(k,l)
